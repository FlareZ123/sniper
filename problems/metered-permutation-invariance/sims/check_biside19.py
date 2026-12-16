#!/usr/bin/env python3
"""Independent literal FIFO check of in-place phase coordinates, robust rows, and folded anchors."""
import argparse
import itertools
import os
import subprocess
from fractions import Fraction
CAP=65520

def compositions(n):
    if n==0:
        yield ()
    else:
        for k in range(1,n+1):
            for tail in compositions(n-k):
                yield (k,)+tail

def check(exe,n,t,caps,visible,horizon,sign):
    group=tuple(j for j,k in enumerate(caps) for _ in range(k))
    starts=list(itertools.accumulate((0,)+caps))
    def proj(q):
        code=0; stride=1; tracks=[]
        for g,(c,v) in enumerate(zip(caps,visible)):
            a=[x-starts[g] for x in q if group[x]==g]
            if v:
                code+=stride*sum(1<<x for x in a);stride*=1<<c
                tracks.append(tuple(a if len(a)<=1 else [a[0],a[-1]]))
            else:
                code+=stride*len(a);stride*=c+1
                tracks.append(())
        return code,tuple(group[x] for x in q),tuple(tracks)
    states=[list(itertools.permutations(range(n),p)) for p in range(t+1)]
    keys=[sorted(set(map(proj,layer))) for layer in states]
    ids=[{k:i for i,k in enumerate(layer)} for layer in keys]
    rows=[]
    for p,layer in enumerate(states):
        rr=[]
        for q in layer:
            succ=[]
            for a in range(n):
                y=next((x for x in range(a,-1,-1) if x not in q),None)
                if y is not None:
                    dest=(q[1:] if p==t else q)+(y,)
                    succ.append(ids[min(p+1,t)][proj(dest)])
            rr.append((ids[p][proj(q)],succ))
        rows.append(rr)
    args=[exe,str(n),str(t),str(horizon),str(sign),str(999 if sign==1 else 1),str(1 if sign==1 else 999),'0','1','1',*(f'{c}:{v}' for c,v in zip(caps,visible))]
    proc=subprocess.run(args,check=True,capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'1'})
    dumps={};stats={};rates={}
    for line in proc.stdout.splitlines():
        if line.startswith('D '):
            _,h,*v=line.split();dumps[int(h)]=list(map(int,v))
        elif line.startswith('rate '):
            z={k:int(v) for k,v in (part.split('=') for part in line.split()[1:])};rates[z['h']]=z
        elif line.startswith('h='):
            z={k:int(v) for k,v in (part.split('=') for part in line.split())};stats[z['h']]=z
    def raw(p,src):
        z=[None]*len(keys[p])
        for i,succ in rows[p]:
            x=sign*sum(src[j] for j in succ)
            z[i]=x if z[i] is None else min(z[i],x)
        assert all(x is not None for x in z)
        return z
    old=[CAP]*len(keys[t]);assert dumps[0]==old
    for h in range(1,horizon+1):
        d=(n*max(old)+CAP-1)//CAP
        z=raw(t,old);ratio=(min if sign==1 else max)(Fraction(sign*x,y) for x,y in zip(z,old))
        new=[sign*(x//d) for x in z]
        assert new==dumps[h],(n,t,caps,visible,sign,h,next((i for i,(a,b) in enumerate(zip(new,dumps[h])) if a!=b),None))
        assert stats[h]['min']==min(new) and stats[h]['max']==max(new) and stats[h]['divisor']==d
        q=rates[h-1];assert Fraction(q['ratio_num'],q['ratio_den'])==ratio,(n,t,caps,visible,sign,h,q,ratio)
        v=old
        for p in range(t-1,-1,-1):
            v=[sign*(x//(d if p==t-1 else n)) for x in raw(p,v)]
        assert v==[q['anchor']],(n,t,caps,visible,sign,h,v,q)
        old=new
    return sum(map(len,states))*horizon,sum(map(len,keys))*horizon

def main():
    ap=argparse.ArgumentParser();ap.add_argument('exe');ap.add_argument('--max-n',type=int,default=5);ap.add_argument('--cycles',type=int,default=2);args=ap.parse_args()
    configs=literal=projected=0
    for n in range(2,args.max_n+1):
        for t in range(1,n):
            for caps in compositions(n):
                for visible in itertools.product((0,1),repeat=len(caps)):
                    for sign in (-1,1):
                        a,b=check(args.exe,n,t,caps,visible,args.cycles*t+1,sign)
                        configs+=1;literal+=a;projected+=b
        print(f'n={n}: configs={configs} literal={literal} projected={projected}',flush=True)
    print(f'PASS {configs} configs, {literal} literal and {projected} projected state-iterations')
if __name__=='__main__':main()
