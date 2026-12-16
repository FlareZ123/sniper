#!/usr/bin/env python3
import hashlib,os,subprocess,sys,tempfile,time
from multiprocessing import Pool
from cnf41 import make
BASE=os.path.dirname(os.path.abspath(__file__))
CADICAL=os.environ.get('CADICAL','/tmp/lean/lean-4.36.0-rc2-linux/bin/cadical')
CHECK=os.environ.get('CHECK_RUP',os.path.join(BASE,'check_rup'))
LIMIT=int(os.environ.get('LIMIT','120'))

def sha(path):
    h=hashlib.sha256()
    with open(path,'rb') as f:
        for chunk in iter(lambda:f.read(1<<20),b''):h.update(chunk)
    return h.hexdigest()

def task(mask):
    start=time.monotonic()
    mode='all' if mask in [873568,5050592] else 'twins'
    c=make(mask,sym=mode)
    if c is None:return (mask,'trivial',0,0,'-','-','-',round(time.monotonic()-start,3))
    with tempfile.TemporaryDirectory(prefix=f'flat9-{mask}-') as d:
        cnf=os.path.join(d,'in.cnf');proof=os.path.join(d,'out.lrat');log=os.path.join(d,'solver.log')
        c.write(cnf)
        with open(log,'w') as f:r=subprocess.run([CADICAL,'--lrat','--no-binary','-t',str(LIMIT),cnf,proof],stdout=f,stderr=subprocess.STDOUT)
        if r.returncode!=20:
            return (mask,'SAT' if r.returncode==10 else 'unknown',c.n,len(c.clauses),sha(cnf),'-','-',round(time.monotonic()-start,3))
        v=subprocess.run([CHECK,cnf,proof],capture_output=True,text=True)
        if v.returncode!=0:
            return (mask,'CHECK-FAIL',c.n,len(c.clauses),sha(cnf),sha(proof),v.stderr.strip().replace('\n',' '),round(time.monotonic()-start,3))
        return (mask,'verified',c.n,len(c.clauses),sha(cnf),sha(proof),v.stdout.strip(),round(time.monotonic()-start,3))
if __name__=='__main__':
    source=sys.argv[1] if len(sys.argv)>1 else os.path.join(BASE,'leaves.txt')
    masks=[int(l.split('\t')[0]) for l in open(source) if len(l.strip()) and (len(l.split('\t'))==1 or '\tunknown\t' in l or '\tCHECK-FAIL\t' in l)]
    with Pool(int(os.environ.get('WORKERS','4'))) as p:
        for r in p.imap_unordered(task,masks):print(*r,sep='\t',flush=True)
