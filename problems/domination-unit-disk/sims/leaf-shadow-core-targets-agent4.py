#!/usr/bin/env python3
"""Generate exact leaf-core target vectors from the degree-bounded cyclotomic census."""
from pathlib import Path
from collections import Counter
from math import comb
import importlib.util
import sys
p=Path(__file__).with_name('minimum-nonbinomial-agent49.py')
spec=importlib.util.spec_from_file_location('census',p)
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)

def shadow(r,k,a):
    return m.kk_min(r-k,a) # complement converts upper shadow to lower shadow

def minnext(r,k,u,a,q):
    f=[shadow(r,k,i) for i in range(min(a,comb(r,k))+1)]
    if not u:return f[a]+q*a
    if u==1:
        return min(f[b]+f[a-b]+(q-1)*a+b for b in range((a+1)//2,min(a,len(f)-1)+1) if a-b<len(f))
    dp=[0]+[10**9]*a
    for _ in range(1<<u):
        dp=[min((dp[j-i]+f[i] for i in range(min(j,len(f)-1)+1)),default=10**9) for j in range(a+1)]
    return dp[a]+(q-u)*a+(u*a+1)//2

def one_support(c,t):
    n,p,e,d,md,q,g=c;r=n-t-1
    assert q==t
    out=[];a=[0]*(r+1);b=[0]*(r+1)
    def rec(i):
        if i>r:
            for k in range(r+2,n+1):
                z=sum(comb(t,j)*a[k-j-1] for j in range(t+1) if 0<=k-j-1<=r)+(b[k-t] if 0<=k-t<=r else 0)
                if z!=d[k]:return
            out.append((tuple(a),tuple(b)));return
        cap=comb(r,i);alow=shadow(r,i-1,a[i-1]) if i else 0;blow=shadow(r,i-1,b[i-1]) if i else 0
        if i>=r-2:alow=cap
        if i>=r-1:blow=cap
        z=d[i+1]-sum(comb(t,j)*a[i-j] for j in range(1,min(t,i)+1))
        if t==1:
            for ai in range(max(alow,(z+1)//2,0),min(cap,z-blow)+1):
                bi=z-ai
                if bi<=cap and bi>=blow:a[i]=ai;b[i]=bi;rec(i+1)
        else:
            ai=z-(b[i+1-t] if i+1>=t else 0)
            if not alow<=ai<=cap:return
            a[i]=ai
            for bi in range(blow,ai+1):b[i]=bi;rec(i+1)
    rec(0);return out

def main():
    cs=m.cyclotomic_candidates(13);lookup={(c[0],c[1]):c for c in cs};allp=Counter();passp=Counter()
    outdir=Path(sys.argv[1]) if len(sys.argv)>1 else Path('.')
    outdir.mkdir(parents=True,exist_ok=True)
    for n,p,ts,d in m.leaf_survivors(cs,13):
        if n<12:continue
        c=lookup[n,p];q=c[5];g=c[6];s=len(ts);r=n-q-s;k=g-s;u=ts.count(1)
        allp[n]+=1
        if minnext(r,k,u,d[g],q)>d[g+1]:continue
        passp[n]+=1
        assert s==1
        vec=one_support(c,q)
        name=f'leaf-{n}-{q}.dat';print(name,len(vec),c[2]);assert len(vec)=={(12,1):86,(13,1):1261,(13,2):3}[n,q]
        assert comb(q,2)-p[n-3]>0 # there is a size-three minimal neighborhood
        with (outdir/name).open('w') as f:
            print(len(vec),file=f)
            for a,b in vec:print(*a,*b,file=f)
    print('initial leaf profiles',allp,'shadow survivors',passp)
    assert allp==Counter({12:5,13:13})
    assert passp==Counter({12:1,13:2})
    leafless=[c for c in cs if 12<=c[0]<=13 and c[4]>=3]
    assert len(leafless)==2 and all(c[0]==13 for c in leafless)
    print('leafless profiles',[(c[2],c[4:]) for c in leafless])
if __name__=='__main__':main()
