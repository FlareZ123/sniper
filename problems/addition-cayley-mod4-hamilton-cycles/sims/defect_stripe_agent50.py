#!/usr/bin/env python3
"""General antiperiodic even stripe defect criterion and direct checks."""
from math import gcd
from random import Random
from staircase_agent50 import DSU

def theory(n,r,s,eta):
    assert r>1 and r%2==1 and gcd(r,s)==1 and gcd(n,r)==1 and n%2==1
    assert len(eta)==r and all(eta[i]==eta[-i-1] for i in range(r))
    a=(r-1)//2;D=r+s;m=(n-1)//2;w=pow(n,-1,2*r)
    def f(x):
        u=(w*x+a)%r-a;z=(w*x-u)//r
        return (z+eta[u+a])%2
    J=(n*pow(s,-1,r))%r
    p=[0];d=[]
    for j in range(r):
        de=f(p[-1])^f(p[-1]+s);d.append(de);p.append(p[-1]+s+r*de)
    Q=p[-1]//(2*r);assert Q>0 and p[-1]==2*r*Q
    E=[f(p[j])!=f(n-p[j]) for j in range(r)]
    if any(E[(j+1)%r] and not d[j] for j in range(r)):return None,f
    S=[((n-p[j]-p[(J-j)%r])//r)%(2*Q) for j in range(r)]
    C=(S[0]+E[0])%(2*Q)
    assert C%2==0 and all((v+e)% (2*Q)==C for v,e in zip(S,E))
    inv=pow(s,-1,r)
    def lab(x):
        j=x*inv%r
        return ((x-p[j])//r)%(2*Q)
    missing=[]
    for x in range(m+1-D,m+1-s):
        j=x*inv%r
        if E[(j+1)%r]:missing.append(lab(x))
    assert len(set(missing))==len(missing)==sum(E)
    M=set(missing)
    assert all((C-q)%(2*Q) in M for q in M)
    assert sum((C-q)%(2*Q)==q for q in M)==1
    ds=DSU(2*Q)
    for q in range(2*Q):
        ds.join(q,-q%(2*Q))
        if q not in M:ds.join(q,(C-q)%(2*Q))
        else:ds.join((q-1)%(2*Q),(C-q-1)%(2*Q))
    g=gcd(2*Q,C);types=sorted(min(q%g,(-q)%g) for q in M if q!=(C-q)%(2*Q))
    spread=types==[i for i in range(1,g//2) for _ in range(2)]
    if spread:assert ds.c==2
    return (ds.c-1,Q,C,M,g,spread),f

def dual(n,r,s,f):
    m=(n-1)//2;D=r+s;colors=[f(i) for i in range(m+1)]
    ds=DSU(m+1);E=0
    for d in (r,s,D):
        for i in range(m+1-d):
            j=i+d
            if colors[i]==colors[j]:ds.join(i,j);E+=1
        for i in range(1,(d-1)//2+1):
            j=d-i
            if j<=m and colors[i]==colors[j]:ds.join(i,j);E+=1
        for i in range(max(1,n-d-m),(n-d-1)//2+1):
            j=n-d-i
            if i<j<=m and colors[i]==colors[j]:ds.join(i,j);E+=1
    return E,ds.c-1

def primal(n,r,s,f):
    D=r+s;center=s*pow(2,-1,n)%n
    def fold(x):
        x%=n;return min(x,n-x)
    ds=DSU(n);degree=[0]*n
    for a in (0,r,D):
        for v in range(n):
            z=(a-v)%n
            if z<=v:continue
            def face(x):
                j=x if a==0 else (-x if a==r else x-r)
                return f(fold(j-center))
            if face(v)!=face(z):
                ds.join(v,z);degree[v]+=1;degree[z]+=1
    assert degree==[2]*n,(n,r,s,degree)
    return ds.c

def main():
    R=Random(5012688);good=bad=direct=ham=spread=nontrivial=0;examples=[]
    for _ in range(25000):
        r=R.randrange(3,62,2);s=R.randrange(r+2,180,2)
        if gcd(r,s)>1:continue
        n=R.randrange(2*(r+s)+1,8*(r+s)+1,2)
        if gcd(n,r)>1:continue
        a=(r-1)//2
        if R.randrange(2)==0:
            c=R.randrange(a);eta=[int(abs(i)<=c) for i in range(-a,a+1)]
        else:
            half=[R.randrange(2) for _ in range(a+1)];eta=half[:0:-1]+half
        result,f=theory(n,r,s,eta);E,C=dual(n,r,s,f)
        if result is None:
            assert E>(n-1)//2-1;bad+=1;continue
        want,Q,K,M,g,sp=result
        assert E==(n-1)//2-1 and C==want,(n,r,s,eta,result,E,C)
        good+=1;spread+=sp;nontrivial+=sp and len(M)>1
        if sp and len(M)>1 and n%4==1 and len(examples)<15:examples.append((n,r,s,eta,Q,K,sorted(M),g))
        if R.randrange(5)==0:
            assert primal(n,r,s,f)==want;direct+=1;ham+=want==1
    print(f'{good} good dual identities; {bad} rejected excess-edge patterns; {direct} primal factors ({ham} Hamilton); {spread} spread certificates ({nontrivial} nontrivial): PASS')
    for v in examples:print(v)
if __name__=='__main__':main()
