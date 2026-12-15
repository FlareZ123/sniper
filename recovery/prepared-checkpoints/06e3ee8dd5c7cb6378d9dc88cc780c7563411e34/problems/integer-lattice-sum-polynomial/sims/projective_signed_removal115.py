#!/usr/bin/env python3
"""Exact diagnostic for universal signed projective removal (Agent 115).
No floating point. Analytic proof is independent of these finite samples.
"""
from fractions import Fraction as F
from itertools import product, combinations
from math import isqrt
from random import Random

FIELDS={2:(2,[0]),3:(3,[0]),4:(2,[1,1]),5:(5,[0]),
        7:(7,[0]),8:(2,[1,1,0]),9:(3,[1,0]),16:(2,[1,1,0,0])}

def field(q):
    p,mod=FIELDS[q]
    k=len(mod)
    def digits(a):
        v=[]
        for i in range(k):
            v.append(a%p); a//=p
        return v
    def encode(v):
        return sum(x*p**i for i,x in enumerate(v))
    ds=[digits(a) for a in range(q)]
    add=[[encode([(x+y)%p for x,y in zip(ds[a],ds[b])])
          for b in range(q)] for a in range(q)]
    mul=[]
    for a in range(q):
        row=[]
        for b in range(q):
            c=[0]*(2*k-1)
            for i,x in enumerate(ds[a]):
                for j,y in enumerate(ds[b]):
                    c[i+j]=(c[i+j]+x*y)%p
            for i in range(2*k-2,k-1,-1):
                for j,v in enumerate(mod):
                    c[i-k+j]=(c[i-k+j]-c[i]*v)%p
            row.append(encode(c[:k]))
        mul.append(row)
    assert all(1 in mul[a] for a in range(1,q)), (q,"field")
    return add,mul

def projective(q,r):
    add,mul=field(q)
    pts=[t for t in product(range(q),repeat=r)
         if next((a for a in t if a),0)==1]
    def dot(t,g):
        ans=0
        for a,b in zip(t,g):
            ans=add[ans][mul[a][b]]
        return ans
    A=[[int(dot(t,g)!=0) for g in pts] for t in pts]
    assert len(pts)==(q**r-1)//(q-1)
    assert all(sum(row)==q**(r-1) for row in A)
    return pts,A

def bound(q,s):
    m=F((q-1)*s,q)
    T=m+F(1,q)
    D=(m.numerator+m.denominator-1)//m.denominator
    a=T.numerator//T.denominator
    b=q*T-q*a
    assert b.denominator==1 and 0<=b<q and 1<=a<=D
    P=m*(a+1-T)/a
    R=m*(T-a)/(a+1)
    U=1-P-R
    assert min(P,R)>=0 and U>0
    assert U+P+R==1 and a*P+(a+1)*R==m
    assert a*a*P+(a+1)**2*R==m*T
    if b==0: assert U==F(1,q*a)
    else: assert U==F(q*a-(b-1)*(q-b),q*q*a*(a+1))
    return m,T,D,a,U,P,R

def check(q,r,A,z,ys):
    s=sum(z)
    if s<=0: return (0,0)
    N=q**r; C=(q-1)*s
    W=[sum(w*x for w,x in zip(row,z)) for row in A]
    weights=[0]+[v for w in W for v in [w]*(q-1)]
    assert len(weights)==N
    Fv=[C-q*w for w in weights]
    neg=sum(-v for v in z if v<0)
    assert sum(Fv)==0
    assert sum(f*f for f in Fv)==N*(q-1)*sum(v*v for v in z)
    assert max(Fv)<=C+q*neg and all((f+s)%q==0 for f in Fv)
    m,T,D,a,U,P,R=bound(q,s)
    truncated=sum(w*w if w>=0 else D*w for w in weights)
    assert F(truncated,N)>=m*T,(q,r,z,"moment")
    if neg and s>1: assert F(truncated,N)>m*T
    indicator=all(v in (0,1) for v in z)
    equality=False
    if indicator:
        zero=weights.count(0)
        d=0
        while zero<N:
            zero*=q
            d+=1
        assert zero==N
        full=(q**d-1)//(q-1)
        equality=(s==full or (d>=2 and s==full-1) or d==2)
        assert equality==all(w in (0,a,a+1) for w in weights),(q,r,z,"support")
    for y in ys:
        val=sum((y**w for w in weights),F(0))/N
        lb=U+P*y**a+R*y**(a+1)
        assert val>=lb and (val==lb)==equality,(q,r,z,y,val,lb)
    return (1,int(equality))

def run():
    rng=Random(11520261215)
    total=eq=0
    cases=[(2,2),(2,3),(2,4),(2,5),(3,2),(3,3),(3,4),
           (4,2),(4,3),(5,2),(5,3),(7,2),(8,2),(8,3),(9,2),(9,3),(16,2)]
    for q,r in cases:
        pts,A=projective(q,r)
        n=len(pts)
        count=ties=0
        def add(z,ys=(F(3,2),F(2))):
            nonlocal count,ties
            u,v=check(q,r,A,z,ys)
            count+=u; ties+=v
        # Exhaustive small signed grids and all indicators in small projective spaces.
        if n<=5:
            for z in product(range(-2,3),repeat=n): add(z)
        elif n<=7:
            for z in product(range(-1,2),repeat=n): add(z)
        if n<=13:
            for z in product((0,1),repeat=n): add(z,(F(5,4),))
        # Arbitrary signed mass, including repeated coefficients and very negative weights.
        for _ in range(160):
            z=[0]*n
            for j in range(rng.randint(1,min(30,n+8))):
                z[rng.randrange(n)]+=rng.randint(-5,5)
            if sum(z)<=0: z[rng.randrange(n)]+=1-sum(z)+rng.randrange(8)
            add(z)
        # Exact equality constructions: simplex, punctured simplex, every line size.
        for j in range(1,r+1):
            S=[i for i,g in enumerate(pts) if all(x==0 for x in g[j:])]
            z=[int(i in S) for i in range(n)]
            add(z)
            if j>=2:
                for i in S[:min(len(S),8)]:
                    z[i]=0; add(z); z[i]=1
            if j==2:
                for s in range(2,q+2):
                    for _ in range(3):
                        U=set(rng.sample(S,s)); add([int(i in U) for i in range(n)])
        print("FIELD",q,"RANK",r,"VECTORS",count,"EQUALITY",ties,flush=True)
        total+=count; eq+=ties
    # Arithmetic impossibility of equality with b>1 in dimension >=3.
    arithmetic=0
    for q in (2,3,4,5,7,8,9,11,13,16,17,19,23,25,27,29,31,32,49,64,81,125,128):
        for d in range(3,13):
            for b in range(2,q):
                C=(b-1)*(q-b); B=q**(d-1)-1
                disc=B*B-4*q**(d-2)*C
                if disc>=0:
                    u=isqrt(disc)
                    assert u*u!=disc or (B+u)%2==1
                arithmetic+=1
    print("PASS SIGNED_VECTORS",total,"EQUALITY_CASES",eq,"ARITHMETIC_EXCLUSIONS",arithmetic)

if __name__=="__main__":
    run()
