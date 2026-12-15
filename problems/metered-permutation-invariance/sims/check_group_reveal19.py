#!/usr/bin/env python3
"""Independent literal FIFO check of all projected vector entries and raw ratios."""
import argparse
import itertools
import math
import os
import subprocess
from fractions import Fraction

CAP = 65520


def compositions(n):
    if n == 0:
        yield ()
    else:
        for k in range(1, n + 1):
            for tail in compositions(n-k):
                yield (k,) + tail


def check(exe, n, t, quotas, caps, horizon, sign):
    L = sum(caps)
    groups = tuple(j for j, k in enumerate(caps) for _ in range(k)) + (len(caps),)*(n-L)
    def proj(q):
        return (sum(1 << x for x in q if x < L),
                tuple(tuple(x for x in q if groups[x] == j)[:k] for j,k in enumerate(quotas)),
                tuple(groups[x] for x in q))
    states = [list(itertools.permutations(range(n),p)) for p in range(t+1)]
    keys = [sorted(set(map(proj, layer))) for layer in states]
    ids = [{k:i for i,k in enumerate(layer)} for layer in keys]
    rows = []
    for p,layer in enumerate(states):
        r0 = []
        for q in layer:
            succ = []
            # Enumerate literal preference letters; no gap/row formulas.
            for a in range(n):
                y = next((y for y in range(a,-1,-1) if y not in q),None)
                if y is not None:
                    dest = (q[1:] if p==t else q)+(y,)
                    succ.append(ids[min(p+1,t)][proj(dest)])
            r0.append((ids[p][proj(q)],succ))
        rows.append(r0)
    # Independent state census using the literal partition, not the native rank code.
    args = [exe,str(n),str(t),str(horizon),str(sign),str(999 if sign==1 else 1),str(1 if sign==1 else 999),'999',*(f"{c}:{k}" for c,k in zip(caps,quotas))]
    proc = subprocess.run(args,check=True,capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'1'})
    dumps = {}
    stats = {}
    for line in proc.stdout.splitlines():
        if line.startswith('D '):
            _,h,p,*v=line.split(); dumps[int(h),int(p)]=list(map(int,v))
        elif line.startswith('h='):
            z={k:int(v) for k,v in (part.split('=') for part in line.split())}; stats[z['h']]=z
    old=[[CAP]*len(k) for k in keys]
    for p,v in enumerate(old):
        assert dumps[0,p]==v
    for h in range(1,horizon+1):
        d=(n*max(map(max,old))+CAP-1)//CAP
        new=[]; ratios=[]
        for p,row in enumerate(rows):
            raw=[None]*len(keys[p]); src=old[min(p+1,t)]
            for i,successors in row:
                x=sign*sum(src[j] for j in successors)
                raw[i]=x if raw[i] is None else min(raw[i],x)
            assert all(x is not None for x in raw)
            ratios.extend(Fraction(sign*x,old[p][i]) for i,x in enumerate(raw))
            vals=[sign*(x//d) for x in raw]
            assert vals==dumps[h,p],(n,t,quotas,caps,sign,h,p,next((i for i,(a,b) in enumerate(zip(vals,dumps[h,p])) if a!=b),None))
            new.append(vals)
        q=stats[h]; expected=min(ratios) if sign>0 else max(ratios)
        assert q['divisor']==d and q['empty']==new[0][0]
        assert q['min']==min(map(min,new)) and q['max']==max(map(max,new))
        assert Fraction(q['ratio_num'],q['ratio_den'])==expected
        old=new
    return sum(map(len,states))*horizon,sum(map(len,keys))*horizon


def main():
    ap=argparse.ArgumentParser();ap.add_argument('exe');ap.add_argument('--max-n',type=int,default=6);ap.add_argument('--horizon',type=int,default=4);args=ap.parse_args()
    configs=literal=projected=0
    for n in range(3,args.max_n+1):
        for t in range(2,n):
            for L in range(n+1):
                for caps in compositions(L):
                    for quotas in itertools.product(*(range(1,c+1) for c in caps)):
                        for sign in (-1,1):
                            # No early cert, including all-hidden and all-visible boards.
                            a,b=check(args.exe,n,t,quotas,caps,args.horizon,sign)
                            configs+=1;literal+=a;projected+=b
        print(f'n={n}: configs={configs} literal={literal} projected={projected}',flush=True)
    print(f'PASS {configs} configurations, {literal} literal state-iterations, {projected} projected state-iterations')

if __name__=='__main__':main()
