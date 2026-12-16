"""Exact shifted-skew path Pfaffian and linear coefficient (Agent 70)."""
from fractions import Fraction as Q
from math import comb, factorial
from random import Random
import argparse

def choose(n,k): return comb(n,k) if 0<=k<=n else 0

def ideals_h(l,m):
    n=sum(l)-sum(m); r=len(l)
    cur={m:{-1:[1]}}
    for k in range(n):
        nex={}
        for p,polys in cur.items():
            for i in range(r):
                if p[i]==l[i] or (i>0 and p[i-1]<=p[i]+1): continue
                q=p[:i]+(p[i]+1,)+p[i+1:]
                val=nex.setdefault(q,{}).setdefault(i,[0]*(k+1))
                for j,poly in polys.items():
                    for d,x in enumerate(poly):
                        val[d+int(j>i)]+=x
        cur=nex
    return [sum(p[d] for p in cur[l].values()) for d in range(n)]

def linear_h(h,n):
    return Q(sum((-1)**d*factorial(d)*factorial(n-1-d)*a
                 for d,a in enumerate(h)),factorial(n))

def order_h(h,n,t): return sum(x*choose(t+n-1-j,n) for j,x in enumerate(h))

def pf(a):
    a=[list(map(Q,row)) for row in a]; s=Q(1); n=len(a)
    assert n%2==0
    for k in range(0,n,2):
        j=next((j for j in range(k+1,n) if a[k][j]),None)
        if j is None: return Q(0)
        if j!=k+1:
            a[j],a[k+1]=a[k+1],a[j]
            for row in a: row[j],row[k+1]=row[k+1],row[j]
            s=-s
        p=a[k][k+1]; s*=p
        for i in range(k+2,n):
            for j in range(i+1,n):
                a[i][j]-=(a[k][i]*a[k+1][j]-a[k][j]*a[k+1][i])/p
                a[j][i]=-a[i][j]
    return s

def matrices(l,m,t):
    r=len(l); s=sum(x>0 for x in m); d=r-s
    A=[[choose(t-1+l[i]-m[j]+i-j,l[i]-m[j]) for j in range(s)] for i in range(r)]
    V=[[choose(k+l[i]+i-r,l[i]-1) for k in reversed(range(t+d-1))] for i in range(r)]
    return A,V,s,d

def count_pf(l,m,t):
    A,V,s,d=matrices(l,m,t); r=len(l); N=len(V[0]); odd=d%2
    B=[[0]*r for _ in range(r)]
    for i in range(r):
        for j in range(i+1,r):
            si=sj=val=0
            for a in range(N):
                val+=si*V[j][a]-sj*V[i][a]; si+=V[i][a]; sj+=V[j][a]
            B[i][j]=val; B[j][i]=-val
    F=[row+([sum(V[i])] if odd else []) for i,row in enumerate(A)]
    q=s+odd
    mat=[B[i]+F[i] for i in range(r)]+[[-F[i][j] for i in range(r)]+[0]*q for j in range(q)]
    p=pf(mat)*(-1)**(q*(q-1)//2)
    assert p.denominator==1
    return p.numerator

def derivative_at_zero(vals):
    out=Q(0)
    for j in range(1,len(vals)):
        vals=[b-a for a,b in zip(vals,vals[1:])]
        out+=Q((-1)**(j-1)*vals[0],j)
    return out

def linear_pf(l,m):
    r=len(l); s=sum(x>0 for x in m); d=r-s
    assert d>=1 and all(a>b for a,b in zip(l,m)) and all(l[j+1]>=m[j] for j in range(r-1))
    A,V,_,_=matrices(l,m,0); D=[a+v for a,v in zip(A,V)]
    assert all(x==0 for x in D[0])
    assert all(D[i][i-1]==1 and all(D[i][j]==0 for j in range(i,r-1)) for i in range(1,r))
    ell=[0]*r
    for j in range(r-2,-1,-1):
        ell[j+1]=(0 if j<s else (-1)**j)-sum(ell[i]*D[i][j] for i in range(j+2,r))
    N0=d-1
    C1=Q((-1)**s*factorial(l[0]-s-1)*factorial(s),factorial(l[0]))
    b=(-1)**s*C1 if d%2 else Q(0)
    for i in range(1,r):
        sp=sq=val=0; vals=[0] if N0==0 else []
        deg=l[0]+l[i]
        for k in range(N0+deg):
            p=choose(k+l[0]-r,l[0]-1); q=choose(k+l[i]+i-r,l[i]-1)
            val+=p*sq-q*sp; sp+=p; sq+=q
            if k+1>=N0: vals.append(val)
        assert len(vals)==deg+1
        b+=ell[i]*derivative_at_zero(vals)
    return b

def random_shape(rng, mode):
    r=rng.randint(2,12)
    if mode==0:
        l=tuple(sorted(rng.sample(range(1,2*r+10),r),reverse=True))
        s=rng.randint(max(0,r-4),r-1)
        m=tuple(sorted(rng.sample(range(1,2*r+8),s),reverse=True))+(0,)*(r-s)
        m=tuple(min(a-1,b) for a,b in zip(l,m))
    else:
        if mode==1: l=tuple(range(r,0,-1)); gap=5
        else:
            l=[rng.randint(1,5)]
            for j in range(r-1): l.append(l[-1]+rng.randint(1,5))
            l=tuple(l[::-1]); gap=8
        s=rng.randint(max(0,r-5 if mode==1 else r-4),r-1)
        m=[max(0,l[i]-rng.randint(1,min(l[i],gap))) for i in range(s)]+[0]*(r-s)
        for i in range(1,r): m[i]=max(0,min(m[i],m[i-1]-1))
        m=tuple(m)
    return l,m

def connected(l,m):
    return (any(x==0 for x in m) and all(a>b for a,b in zip(l,m))
            and all(l[j+1]>=m[j] for j in range(len(l)-1)))

def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--screen',type=int,default=0)
    args=ap.parse_args(); rng=Random(70091); done=derivatives=0
    for trial in range(1000):
        l,m=random_shape(rng,trial%3); n=sum(l)-sum(m)
        if n<1 or n>20: continue
        h=ideals_h(l,m)
        for t in (1,2,3,7): assert count_pf(l,m,t)==order_h(h,n,t),(l,m,t)
        done+=1
        if connected(l,m):
            assert linear_pf(l,m)==linear_h(h,n),(l,m)
            derivatives+=1
    print('PASS counts:',done,'shapes; derivatives:',derivatives,'connected shapes',flush=True)
    rng=Random(7110); seen=set(); done=0
    while done<args.screen:
        l,m=random_shape(rng,done%3)
        if (l,m) in seen or not connected(l,m): continue
        seen.add((l,m)); b=linear_pf(l,m); done+=1
        if b<0:
            print('COUNTEREXAMPLE',l,m,b); return
    print('Screened',done,'distinct connected shapes; no negative coefficient of t',flush=True)

if __name__=='__main__': main()
