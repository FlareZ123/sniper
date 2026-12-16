#!/usr/bin/env python3
"""Exact threshold CNF for binary-cell radius profiles; all integer starts."""
import argparse, concurrent.futures, hashlib, json, os, pathlib, re, subprocess, tempfile

class CNF:
    def __init__(self):self.n=0;self.cls=[];self.d={};self.v={}
    def var(self):self.n+=1;return self.n
    def bit(self,p):
        if p not in self.d:self.d[p]=self.var()
        return self.d[p]
    def thresh(self,s,x):
        k=s.bit_count()
        if x<=-k:return True
        if x>3*k:return False
        key=(s,x)
        if key not in self.v:self.v[key]=self.var()
        return self.v[key]
    def add(self,*lits):
        if True in [x for x in lits if isinstance(x,bool)]:return
        self.cls.append([x for x in lits if x is not False])
    def neg(self,x):return not x if isinstance(x,bool) else -x
    def save(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cls)}\n')
            for cl in self.cls:f.write(' '.join(map(str,cl))+' 0\n')
    def finish(self):
        for p,v in self.d.items():
            if p+1 in self.d:self.add(-v,-self.d[p+1])

def gen(rads,target,start_cut=False):
    """SAT iff a tiling has unrestricted greedy subset reach < target."""
    c=CNF();n=len(rads);N=1<<n;L=[0]*N
    for s in range(1,N):
        b=s&-s;L[s]=L[s^b]+2*rads[b.bit_length()-1]
    if start_cut:c.add(-c.bit(0))
    def eval_tree(a,r):
        vals={}
        def read(p):
            if p in vals:return vals[p]
            if vals.get(p-1)==1 or vals.get(p+1)==1:return 0
            raise KeyError(p)
        def loop():
            try:
                p=a-read(a);A=p+1+read(p+1)+r;B=A-read(A);C=B-read(B-1)+r;F=C+read(C)
                yield F,tuple((q,b) for q,b in vals.items())
            except KeyError as e:
                q=e.args[0]
                for b in (0,1):
                    vals[q]=b;yield from loop()
                del vals[q]
        yield from loop()
    for s in range(N):
        k=s.bit_count()
        for x in range(-k+1,3*k+1):
            c.add(c.neg(c.thresh(s,x)),c.thresh(s,x-1))
        for j,r in enumerate(rads):
            b=1<<j
            if s&b:continue
            for x in range(-k,3*k+1):
                p=L[s]+x;pre=c.thresh(s,x)
                for F,vals in eval_tree(p,r):
                    y=F-L[s|b];post=c.thresh(s|b,y)
                    if post is True:continue
                    lits=[c.neg(pre),post]+[(-c.bit(q) if v else c.bit(q)) for q,v in vals]
                    c.add(*lits)
    c.add(c.neg(c.thresh(N-1,target-L[-1])))
    c.finish();return c,L[-1]

def profile(q):return [q,2*q-1,2*q,4*q-2,4*q-1,4*q,4*q+1]

def loss(H,base_exact=True):
    if H<=10:return 0 if base_exact else 2*(H-1)
    a,t=divmod(H+6,8)
    return loss(a,base_exact)+2*a+2*t

def groups(H):
    if H<=10:return [list(range(H))]
    a,t=divmod(H+6,8)
    return groups(a)+[profile(q) for q in range(a,2*a-1)]+[[4*a-3]]+[[r] for r in range(8*a-6,H)]

def run_certificate(args,out):
    out.mkdir(parents=True,exist_ok=True)
    representatives=[];by_hash={}
    for q in range(2,47):
        r=profile(q);c,T=gen(r,2*sum(r)+5);p=out/f'q{q}.cnf';c.save(p)
        buf=p.read_bytes();digest=hashlib.sha256(buf).hexdigest()
        # Hash only selects candidates; deduplication requires exact byte equality.
        old=next((x for x in by_hash.get(digest,[]) if (out/f'q{x}.cnf').read_bytes()==buf),None)
        if old is None:
            representatives.append((q,digest,c.n,len(c.cls)))
            by_hash.setdefault(digest,[]).append(q)
        else:p.unlink()
    assert [q for q,_,_,_ in representatives]==list(range(2,33))
    def verify(row):
        q,digest,n,clauses=row;p=out/f'q{q}.cnf';a=out/f'q{q}.lrat'
        z=subprocess.run([args.cadical,'-q','--lrat',str(p),str(a)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=args.timeout)
        if z.returncode!=20:raise RuntimeError(f'q={q}: not UNSAT: {z.stdout[-1000:]}')
        v=subprocess.run([args.lean,'--run',str(args.checker),str(p),str(a)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=args.timeout)
        if v.returncode or 'PASS: Lean Std LRAT checker accepted UNSAT certificate' not in v.stdout:
            raise RuntimeError(f'q={q}: {v.stdout}')
        actions=int(re.search(r'LRAT actions: (\d+)',v.stdout)[1])
        if not args.keep_proofs:a.unlink()
        return dict(q=q,sha256=digest,variables=n,clauses=clauses,actions=actions)
    with concurrent.futures.ThreadPoolExecutor(args.workers) as e:
        records=list(e.map(verify,representatives))
    for row in records:print(json.dumps(row),flush=True)
    print(json.dumps(dict(complete=True,distinct=len(records),actions=sum(x['actions'] for x in records))),flush=True)
    (out/'results.json').write_text(json.dumps(records,indent=2)+'\n')

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cadical',default=os.environ.get('CADICAL','cadical'))
    p.add_argument('--lean',default=os.environ.get('LEAN','lean'))
    p.add_argument('--checker',type=pathlib.Path,default=pathlib.Path(__file__).with_name('CheckTerminalLRAT.lean'))
    p.add_argument('--workers',type=int,default=2)
    p.add_argument('--timeout',type=int,default=300)
    p.add_argument('--out',type=pathlib.Path)
    p.add_argument('--keep-proofs',action='store_true')
    p.add_argument('--single',type=int,help='Generate one profile CNF instead of checking all')
    p.add_argument('--offset',type=int,default=5)
    p.add_argument('--start-cut',action='store_true')
    args=p.parse_args()
    if args.single is not None:
        if args.out is None:p.error('--single requires --out (CNF file)')
        r=profile(args.single);c,_=gen(r,2*sum(r)+args.offset,args.start_cut);c.save(args.out)
        print(c.n,len(c.cls));return
    if args.out:run_certificate(args,args.out)
    else:
        with tempfile.TemporaryDirectory() as d:run_certificate(args,pathlib.Path(d))
if __name__=='__main__':main()
