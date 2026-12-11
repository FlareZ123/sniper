"""Independent exact checks of the LLT leading-cycle theorem, including its
normalized type-I quasisymmetric power-sum coefficient witness."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb
from random import Random
import argparse

def ordered_colorings(n):
    out=[]
    for k in range(1,n+1):
        for f in product(range(k),repeat=n):
            if len(set(f))<k: continue
            parts=[f.count(i) for i in range(k)]
            m=0;s=0
            for a in parts[:-1]:
                s+=a;m|=1<<(s-1)
            out.append((f,m))
    return out

def diagrams(n):
    for a in product(range(n),repeat=n):
        if any(a[i]-1>a[(i+1)%n] for i in range(n)):continue
        E=[(i,(i+d)%n) for i,x in enumerate(a) for d in range(1,x+1)]
        cor=[(i,(i+x+1)%n) for i,x in enumerate(a) if x<n-1 and a[(i+1)%n]>=x]
        for marks in product(range(3),repeat=len(cor)):
            yield E,[e for e,m in zip(cor,marks) if m==1],[e for e,m in zip(cor,marks) if m==2]

def defect(n,E,S,W,cols):
    g=Counter();r=Counter()
    for f,m in cols:
        if all(f[u]<f[v] for u,v in S) and all(f[u]>=f[v] for u,v in W):
            g[m,sum(f[u]<f[v] for u,v in E)]+=1
        if all(f[u]<=f[v] for u,v in S) and all(f[u]>f[v] for u,v in W):
            r[m,sum(f[u]<=f[v] for u,v in E)]+=1
    delta=r.copy()
    for (m,j),v in g.items():
        k=m; sign=(-1)**(n-1-m.bit_count())
        while True:
            delta[k,j]-=v*sign
            if k==0:break
            k=(k-1)&m
    q=Counter()
    for (m,j),v in delta.items():
        for k in range(j+1):q[m,k]+=comb(j,k)*v
    return {k:v for k,v in q.items() if v}

def cycles(n,E):
    adj=[[] for _ in range(n)]
    for u,v in E:adj[u].append(v)
    def dfs(s,p):
        for v in adj[p[-1]]:
            if v==s:yield tuple(p)
            elif v>s and v not in p:yield from dfs(s,p+[v])
    for s in range(n):yield from dfs(s,[s])

def parts_from_mask(n,m):
    c=[0]+[i+1 for i in range(n-1) if m>>i&1]+[n]
    return tuple(y-x for x,y in zip(c,c[1:]))

def mask_from_parts(alpha):
    s=0;m=0
    for a in alpha[:-1]:s+=a;m|=1<<(s-1)
    return m

def psi_coefficients(n,mon):
    # U_alpha = Psi_alpha/z_alpha = sum_{beta coarsens alpha}
    # M_beta / pi(alpha,beta), pi = product of block partial sums.
    left={m:Fraction(mon.get(m,0)) for m in range(1<<(n-1))}
    ans={}
    for m in sorted(left,key=int.bit_count,reverse=True):
        alpha=parts_from_mask(n,m)
        z=left[m]
        for a in alpha:z*=a
        ans[m]=z
        if not z:continue
        sub=m
        while True:
            p=1;s=0;pos=0
            for a in alpha:
                s+=a;pos+=a;p*=s
                if sub>>(pos-1)&1:s=0
            left[sub]-=z/p
            if sub==0:break
            sub=(sub-1)&m
        assert left[m]==0
    return ans

def certificate(n,E,S,W,Zs,r):
    M=S+W;succ=dict(M);heads=set(succ.values());paths=[]
    for x in range(n):
        if x in heads:continue
        p=[x]
        while p[-1] in succ:p.append(succ[p[-1]])
        paths.append(p)
    assert sum(map(len,paths))==n
    mu=tuple(sorted(map(len,paths),reverse=True))
    if r==1:return mu,(-1)**len(W)
    options=[]
    for Z in Zs:
        z=set(Z); untouched=[];pre=[];out=0
        for path in paths:
            hit=[i for i,v in enumerate(path) if v in z]
            if not hit:untouched.append(len(path));continue
            b,e=hit[0],hit[-1];assert hit==list(range(b,e+1))
            pre.append((b,b>0 and (path[b-1],path[b]) in W));out+=len(path)-e-1
        assert len(pre)==r
        bmax=max(b for b,_ in pre);h=len(Z)+out+bmax
        for i,(b,_) in enumerate(pre):
            if b!=bmax:continue
            others=[(v,w) for j,(v,w) in enumerate(pre) if j!=i and v]
            lam=tuple(sorted(untouched+[h]+[v for v,_ in others],reverse=True))
            weak=sorted(v for v,w in others if w);rest=untouched+[v for v,w in others if not w]
            d=1+rest.count(h);rest=[v for v in rest if v!=h]
            alpha=tuple(sorted(rest,reverse=True)+[h]*d+weak)
            options.append((lam,len(weak),alpha))
    lam=max(x[0] for x in options)
    k=min(x[1] for x in options if x[0]==lam)
    a=next(x[2] for x in options if x[:2]==(lam,k))
    return a,(-1)**(len(W)-k)

def check(n,E,S,W,cols):
    M=S+W;assert len(set(u for u,v in M))==len(M)==len(set(v for u,v in M))
    d=defect(n,E,S,W,cols);Z=list(cycles(n,E+M));Eset=set(E)
    if not Z or (list(cycles(n,S)) and list(cycles(n,W))):
        assert not d,(n,E,S,W,d);return 'zero'
    counts=[sum((u,v) in Eset for u,v in zip(z,z[1:]+z[:1])) for z in Z]
    r=min(counts);rr=min((k for m,k in d),default=-1)
    assert r==rr,(n,E,S,W,r,rr)
    if r:
        alpha,sgn=certificate(n,E,S,W,[z for z,k in zip(Z,counts) if k==r],r)
        psi=psi_coefficients(n,{m:v for (m,k),v in d.items() if k==r})
        v=psi[mask_from_parts(alpha)]
        assert v*sgn>0,(n,E,S,W,r,alpha,sgn,v)
    return r

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--max-n',type=int,default=5);parser.add_argument('--random',type=int,default=0);args=parser.parse_args()
    rng=Random(1875)
    for n in range(1,args.max_n+1):
        cols=ordered_colorings(n);stats=Counter()
        for E,S,W in diagrams(n):stats[check(n,E,S,W,cols)]+=1
        print('circular',n,dict(stats),flush=True)
    for n in range(2,7):
        cols=ordered_colorings(n);stats=Counter()
        for j in range(args.random):
            perm=list(range(n));rng.shuffle(perm)
            M=[(u,v) for u,v in enumerate(perm) if u!=v and rng.randrange(5)>0]
            S=[e for e in M if rng.randrange(2)];W=[e for e in M if e not in S]
            E=[(u,v) for u in range(n) for v in range(n) if u!=v and (u,v) not in M and rng.randrange(5)<2]
            stats[check(n,E,S,W,cols)]+=1
        if args.random:print('random',n,dict(stats),flush=True)
if __name__=='__main__':main()
