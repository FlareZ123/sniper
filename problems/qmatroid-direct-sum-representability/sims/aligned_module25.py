#!/usr/bin/env python3
"""Independent rank check for the degree-eleven polynomial-module criterion.

Test arbitrary injective pair products Q=C*D, not just compatible quadruples.
Restrict to dim M_2 <= 2. Compare the predicted product rank of each quartic
hyperplane h P_2 + <k> with direct field-column elimination, including h with
a root at infinity or a repeated root. Prime fields only.
"""
import argparse
import itertools
from collections import Counter
import random
from aligned_progression25 import Field

def rank_ker_cols(cols,n,p):
    piv={};ker=[];k=len(cols)
    for i,c in enumerate(cols):
        v=list(c);w=[int(j==i) for j in range(k)]
        for j in range(n):
            a=v[j]
            if not a:continue
            if j not in piv:
                inv=pow(a,-1,p)
                piv[j]=([x*inv%p for x in v],[x*inv%p for x in w])
                break
            u,t=piv[j]
            v=[(x-a*y)%p for x,y in zip(v,u)]
            w=[(x-a*y)%p for x,y in zip(w,t)]
        else:ker.append(w)
    return len(piv),ker

def proj_vec(n,p):
    for i in range(n):
        for tail in itertools.product(range(p),repeat=n-i-1):
            yield (0,)*i+(1,)+tail

def dot(a,b,p):
    return sum(x*y for x,y in zip(a,b))%p

def transpose(A):
    return list(zip(*A))

def ideal_cols(h,d):
    return [[0]*i+list(h)+[0]*(d-i-2) for i in range(d-1)] if d>=2 else []

def perp(cols,n,p):
    return rank_ker_cols(transpose(cols) if cols else [()]*n,len(cols),p)[1]

def trim(a):
    while a and not a[-1]:a.pop()
    return a

def gcd_degree(a,b,p):
    a=trim(list(a));b=trim(list(b))
    while b:
        inv=pow(b[-1],-1,p)
        while len(a)>=len(b):
            shift=len(a)-len(b);c=a[-1]*inv%p
            for i,v in enumerate(b):a[i+shift]=(a[i+shift]-c*v)%p
            trim(a)
        a,b=b,a
    return len(a)-1

def unit_line(h,k,p):
    return not(h[-1]==0 and k[-1]==0) and gcd_degree(h,k,p)==0

def test_spaces(p):
    for h in proj_vec(3,p):
        H=ideal_cols(h,4)
        ext=list(H);comp=[]
        for i in range(5):
            e=[int(j==i) for j in range(5)]
            if rank_ker_cols(ext+[e],5,p)[0]>len(ext):
                ext.append(e);comp.append(e)
        assert len(comp)==2
        ks=[]
        for xy in proj_vec(2,p):
            k=[dot(xy,v,p) for v in transpose(comp)]
            if unit_line(h,k,p):ks.append(k)
        yield h,H,ks

def pcode(v,p):
    return sum(a*p**i for i,a in enumerate(v))

def module(F,Q):
    p=F.p;cols=[];basis=[];lc=[];dims=[]
    for d in range(12):
        cols.extend(F.mul(p**d,u) for u in Q)
        r,ker=F.rank_kernel(cols);dims.append(len(ker))
        for v in ker:
            top=v[4*d:4*d+4]
            if rank_ker_cols(lc+[top],4,p)[0]>len(lc):
                lc.append(top);basis.append((d,[v[4*j:4*j+4] for j in range(d+1)]))
        if len(lc)==4 and d>=4:break
    ds=[d for d,_ in basis]
    assert len(ds)==4 and sum(ds)==11 and all(
        v==sum(max(0,d-di+1) for di in ds) for d,v in enumerate(dims))
    return ds,basis,dims

def z_candidate(h,basis,p):
    equations=[]
    for d,rows in basis[:3]:
        H=ideal_cols(h,d)
        for t in perp(H,d+1,p):
            equations.append([dot(t,v,p) for v in transpose(rows)])
    ker=rank_ker_cols(transpose(equations),len(equations),p)[1]
    assert len(ker)<=1
    return ker[0] if ker else None

def raw_field(p):
    # For p>=5 avoid a full field logarithm table. Locate an irreducible
    # monic degree-eleven polynomial by the prime-degree Frobenius test.
    F=Field.__new__(Field);F.p=p;F.m=11;F.n=p**11
    F.mul=F.rawmul
    def pow_raw(x,k):
        v=1
        while k:
            if k&1:v=F.mul(v,x)
            x=F.mul(x,x);k//=2
        return v
    for lower in range(1,10000):
        if lower%p==0:continue
        F.lower=lower
        if pow_raw(p,p**11)!=p:continue
        if any(gcd_degree(F.digits(lower)+[1],[-t%p,1],p)>0 for t in range(p)):continue
        return F
    raise AssertionError("no modulus found")

def run(p,trials,seed):
    F=Field(p,11,5 if p==2 else 11) if p<=3 else raw_field(p)
    rng=random.Random(seed);sp=list(test_spaces(p));counts=Counter()
    pairs=[(rng.randrange(p,F.n),rng.randrange(p,F.n)) for _ in range(trials)]
    # Structured low-degree examples deliberately enrich rare profiles.
    pols=list(range(1,p**3))
    pairs += [(p,rng.choice(pols)) for _ in range(trials//5)]
    for c,d in pairs:
        Q=[1,c,d,F.mul(c,d)]
        if F.rank_kernel(Q)[0]!=4:counts["pair noninjective"]+=1;continue
        ds,basis,dims=module(F,Q)
        if dims[2]>2:counts["M2 > 2"]+=1;continue
        profile=tuple(ds)
        assert profile in ((1,3,3,4),(2,2,3,4),(2,3,3,3)),profile
        counts[("profile",profile)]+=1
        direct=F.rank_kernel([F.mul(p**i,u) for i in range(4) for u in Q])[0]
        assert direct==11
        collapsed=0
        for h,H,ks in sp:
            z=z_candidate(h,basis,p) if ds[-1]==4 else None
            if z is not None:
                collapsed+=1
                r4=[dot(v,z,p) for v in basis[-1][1]]
                assert unit_line(h,r4,p)
                counts["collapsed h"]+=1
            for k in ks:
                P=H+[k]
                r=F.rank_kernel([F.mul(pcode(v,p),u) for v in P for u in Q])[0]
                pred=10 if z is not None and rank_ker_cols(P+[r4],5,p)[0]==4 else 11
                assert r==pred,(p,c,d,ds,h,k,z,r,pred)
                counts[("rank",r)]+=1
        assert collapsed<=15
    print("q",p,"modulus lower",F.lower,"pair visits",len(pairs),
          "counts",dict(sorted(counts.items(),key=lambda x:str(x[0]))),flush=True)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--q",type=int,choices=[2,3,5,7],required=True)
    ap.add_argument("--trials",type=int,default=200)
    ap.add_argument("--seed",type=int,default=20261208)
    a=ap.parse_args();run(a.q,a.trials,a.seed)
