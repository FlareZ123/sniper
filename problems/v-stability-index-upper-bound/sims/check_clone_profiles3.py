#!/usr/bin/env python3
"""Exact aggregate onset algorithm plus independent literal C++ recursion.
Run with path to the compiled clone_capacity3 executable.
"""
from itertools import product
from math import gcd
from pathlib import Path
import subprocess,sys

def ceil(x,a): return -((-x)//a)

def profiles(d,e,w,t):
    assert d%e==0 and sum(w)+e==d and len(w)>=1 and t>=2
    a=d//e;L=d//gcd(d,e,*w);Cmax=t*(a-1);R=L-a+Cmax;m=len(w)
    prof={}
    for r in product(range(d),repeat=m):
        for C in range(Cmax+1):
            cap=[];aug=[[] for _ in range(m+1)];first=[{} for _ in aug]
            for z in range(R+1):
                c=tuple(ceil(z*w[j]-r[j],d) for j in range(m))+(max(0,ceil(z-C,a)),)
                cap.append(c)
                for i in range(m+1):
                    b=list(c)
                    if i<m:b[i]=ceil(z*w[i]-r[i]-1,d)
                    else:b[i]=max(-int(C==Cmax),ceil(z-C-1,a))
                    b=tuple(b);aug[i].append(b);first[i].setdefault(z-sum(b),z)
            for gain in set.intersection(*(set(f) for f in first)):
                gamma=gain-1
                if gamma<0:continue
                zs=[f[gain] for f in first]
                q=tuple(max(aug[i][zs[i]][j] for i in range(m+1)) for j in range(m+1))
                best=max(z-sum(c) for z,c in enumerate(cap) if all(x<=y for x,y in zip(c,q)))
                if best!=gamma:continue
                k=sum(q)+gamma+1
                E=sum(r)+e*C+t*(e-1)-d*(gamma+1)+1
                assert E>=0 and k>=1
                prof[E]=min(prof.get(E,k),k)
    assert prof and max(prof.values())<=R+int(m>2),(d,e,w,t,R,prof)
    return R,prof

def main():
    cases=[]
    # Bounds are on literal grid size, not on observed outcomes.
    for d in range(2,7):
        for e in range(1,d):
            if d%e:continue
            for t in (2,3,4):
                ws=[(d-e,)]+[(x,d-e-x) for x in range(1,(d-e)//2+1)]
                for w in ws:
                    L=d//gcd(d,e,*w);R=L-d//e+t*(d//e-1)
                    if (d*(R+2)+1)**(t+len(w))<=2000000:
                        cases.append((d,e,t,w))
    data=''.join(f'{d} {e} {t} {len(w)} '+ ' '.join(map(str,w))+'\n' for d,e,t,w in cases)
    out=subprocess.check_output([sys.argv[1]],input=data,text=True).splitlines()
    p=states=socles=layers=0
    for d,e,t,w in cases:
        h=out[p].split();p+=1;assert h[0]=='CASE'
        d0,e0,t0,m,R,K,N,count=map(int,h[1:]);assert (d0,e0,t0,m)==(d,e,t,len(w))
        R0,prof=profiles(d,e,w,t);assert R0==R
        for k in range(1,K+1):
            row=list(map(int,out[p].split()));p+=1;assert row[0]==k
            assert set(row[1:])=={E for E,K0 in prof.items() if K0<=k},(d,e,t,w,k,row,prof)
            layers+=1
        states+=N;socles+=count
    assert p==len(out)
    print(f'PASS {len(cases)} literal cases, {layers} powers, {states} grid states, {socles} socles; exact aggregate profiles equal literal recursion')
    wide=0
    for d in range(2,11):
        for e in range(1,d):
            if d%e:continue
            for t in (2,3,5):
                for w in [(d-e,)]+[(x,d-e-x) for x in range(1,(d-e)//2+1)]:
                    profiles(d,e,w,t);wide+=1
    print(f'PASS {wide} wider exact aggregate cases, all onsets <=R (not independent literal evidence)')

if __name__=='__main__':main()
