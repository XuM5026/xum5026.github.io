#!/sh
# Rebuild Packages from all debs/ (latest version per Package), then Release.
# Prefix convention: com.XuM5026.<suffix>  (case-sensitive, do not lowercase)
set -e
cd "$(dirname "$0")"
PREFIX="com.XuM5026"
python3 - <<'PY'
import os,hashlib,subprocess,re,shutil
root='debs'; best={}
for dp,dn,fn in os.walk(root):
    for f in sorted(fn):
        if not f.endswith('.deb'): continue
        p=os.path.join(dp,f)
        ctrl=subprocess.run(['dpkg-deb','-f',p],capture_output=True,text=True)
        if ctrl.returncode!=0:
            print('skip (bad deb):',p); continue
        kv={}
        for line in ctrl.stdout.split('\n'):
            if ':' in line: k,v=line.split(':',1); kv[k.strip()]=v.strip()
        pkg=kv['Package']
        if not pkg.startswith(PREFIX+'.'):
            print('WARN prefix mismatch:',pkg,'in',p)
        best[pkg]=ctrl.stdout.strip()+'\nFilename: ./'+p.replace(os.sep,'/')+'\nSize: %d\nMD5sum: %s'%(os.path.getsize(p),hashlib.md5(open(p,'rb').read()).hexdigest())
open('Packages','w').write('\n'.join(best[k] for k in sorted(best))+('\n' if best else ''))
print('packages:',', '.join(sorted(best)) or '(none)')
PY
sh gen-release.sh
