#!/usr/bin/env python3
"""Agent46: exact finite exceptional census for the five-mode length-two theorem.

The proof reduces all mixed five-frequency supports with an opposite pair
to four analytic cases and these 40 primitive supports, without a frequency
cutoff. The finder is untrusted: verify every explicit integer identity by
multiplication, and compare two independent coefficient recurrences.
Python 3.9+, standard library only.
"""
import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import gcd, lcm
from pathlib import Path
import json
import sys
import laurent_short_returns13 as core

def rows(n, d=5):
    if d == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for m in rows(n-i,d-1):
                yield (i,)+m

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def form(m):
    return (m[0]-m[1],m[2]-m[3],m[4])

def cross(a,b):
    return tuple(a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3] for i in range(3))

def canon(t):
    if all(x<0 for x in t): t=tuple(-x for x in t)
    if min(t)<=0 or len(set(t))!=3: return None
    p,q,r=t
    g=gcd(*t)
    return (min(p,q)//g,max(p,q)//g,r//g)

def census():
    out=set()
    for n in (3,4):
        for m in rows(n):
            if m[-1]:
                t=canon(cross((2,-1,0),form(m)))
                if t is not None: out.add(t)
    for w in rows(3):
        if not w[-1]: continue
        for n in range(3,6):
            for m in rows(n):
                t=canon(cross(form(w),form(m)))
                if t is not None and t[1]!=2*t[0]: out.add(t)
    return sorted(out)

def census_independent():
    # Every signed cross product has coordinates <= 3*5=15 in magnitude.
    # This bounded scan is only a second implementation of that proven census.
    allrows={j:list(rows(j)) for j in (3,4,5)}
    ans=[]
    for p in range(1,16):
        for q in range(p+1,16):
            for r in range(1,16):
                if r in (p,q) or gcd(p,q,r)!=1: continue
                s=(p,-p,q,-q,r)
                R={j:[m for m in ms if dot(m,s)==0] for j,ms in allrows.items()}
                if q==2*p:
                    ok=any(m[-1] for j in (3,4) for m in R[j])
                else:
                    ok=any(w[-1] and any(cross(form(w),form(m)))
                           for w in R[3] for j in (3,4,5) for m in R[j])
                if ok: ans.append((p,q,r))
    return sorted(ans)

def means_sparse(S,N):
    ret=[m for n in range(1,(N+1)//2+1) for m in rows(n,len(S)) if dot(m,S)==0]
    allowed={u for m in ret for u in product(*(range(v+1) for v in m)) if any(u)}
    C={}
    for m in sorted(allowed,key=lambda x:(sum(x),x)):
        d=sum(m); max_t=N-2*d+1; freq=dot(m,S)
        if d==1:
            vals=[-1]
            for t in range(1,max_t+1): vals.append(-freq*vals[-1])
        else:
            vals=[0]*(max_t+1)
            for u in product(*(range(v+1) for v in m)):
                if not any(u) or u==m: continue
                v=tuple(a-b for a,b in zip(m,u))
                if u>v: continue
                A,B=C[u],C[v]; mult=1 if u==v else 2
                for t in range(max_t+1):
                    vals[t]-=mult*sum(A[j]*B[t-j] for j in range(t+1))
            for t in range(1,max_t+1): vals[t]-=freq*vals[t-1]
        C[m]=vals
    H=[{} for _ in range(N+1)]
    for m in ret:
        for t,c in enumerate(C[m]):
            if c: H[2*sum(m)-1+t][m]=c
    return H

def means_dense(S,N):
    # Independent full polynomial recursion, with no pruning by return degree.
    e=[tuple(int(i==j) for i in range(len(S))) for j in range(len(S))]
    W=[{},dict.fromkeys(e,-1)]
    for j in range(1,N):
        p={m:-dot(S,m)*c for m,c in W[j].items() if dot(S,m)}
        for a in range(1,j//2+1):
            b=j-a
            p=core.add(p,core.mul(W[a],W[b]),-1 if a==b else -2)
        W.append(p)
    return [{m:c for m,c in p.items() if dot(S,m)==0} for p in W]

def reduced(H,N):
    assert all(not h for j,h in enumerate(H[:N+1]) if j%2==0)
    out=[{(1,1,1,1):1,core.ZERO:-1}]
    # v_p=1, v_-p=x, v_q=y, v_-q=-x/y, v_r=z.
    # H3 enforces this after a nonzero complex translation. Strip a common
    # Laurent monomial and nonzero integer content only.
    for h in H[:N+1]:
        a=defaultdict(int)
        for (_,i,j,k,l),c in h.items(): a[(i+k,j-k,l,0)]+=c*(-1)**k
        a={m:c for m,c in a.items() if c}
        if not a: continue
        shift=tuple(min(t[i] for t in a) for i in range(4))
        d=gcd(*a.values())
        out.append({tuple(t[i]-shift[i] for i in range(4)):c//d for t,c in a.items()})
    return out

def factor_check():
    # Twice the triple second moment W=2P; D=dnum/6.
    # E*6480 = -12960(p^4+p^2q^2+q^4)+1890 W^2
    #           +(5W-12(p^2+q^2))(-2520(p^2+q^2)+840 dnum(q^2-p^2)).
    p={(1,0):1}; q={(0,1):1}
    add=core.add; mul=core.mul
    def sc(a,n): return {m:n*c for m,c in a.items() if n*c}
    pp=mul(p,p); qq=mul(q,q); pq=mul(p,q)
    s=add(pp,qq); delta=add(qq,pp,-1)
    f=add(add(mul(pp,pp),mul(pp,qq)),mul(qq,qq))
    A=[(sc(pp,12),-4,sc(mul(mul(add(sc(p,2),q,-1),add(sc(p,2),q)),add(sc(pp,13),sc(qq,10),-1)),5760)),
       (sc(pp,3),-3,sc(mul(mul(add(p,sc(q,2),-1),add(p,sc(q,2))),add(sc(pp,15),sc(qq,44),-1)),270)),
       (sc(add(s,pq),4),0,sc(mul(mul(add(p,sc(q,2)),add(sc(p,2),q)),add(s,sc(pq,6),-1)),-1440)),
       (sc(add(s,pq,-1),4),0,sc(mul(mul(add(p,sc(q,2),-1),add(sc(p,2),q,-1)),add(s,sc(pq,6))),-1440))]
    for W,dnum,rhs in A:
        lhs=add(add(sc(f,-12960),sc(mul(W,W),1890)),
                mul(add(sc(W,5),sc(s,12),-1),add(sc(s,-2520),sc(delta,840*dnum))))
        assert lhs==rhs,(lhs,rhs)

def generate(s,H):
    for N in (7,9,11):
        F=reduced(H,N)
        C=core.find_certificate(F)
        if C is None: continue
        D=lcm(*(Fraction(v).denominator for p in C for v in p.values()))
        C=[{k:int(v*D) for k,v in p.items()} for p in C]
        assert core.check(F,C,D),s
        return dict(S=list(s),N=N,den=D,multipliers=[[[*k,v] for k,v in sorted(p.items())] for p in C])
    raise RuntimeError(f"No certificate by H11: {s}")

def verify(z,s,H):
    assert tuple(z["S"])==s and z["N"] in (7,9,11)
    assert type(z["den"]) is int and z["den"]>0
    C=[]
    for p in z["multipliers"]:
        assert all(len(t)==5 and all(type(v) is int for v in t) and min(t[:4])>=0 for t in p)
        c={tuple(t[:4]):t[4] for t in p}
        assert len(c)==len(p)
        C.append(c)
    assert core.check(reduced(H,z["N"]),C,z["den"]),s

def main():
    if hasattr(sys,"set_int_max_str_digits"): sys.set_int_max_str_digits(0)
    ap=argparse.ArgumentParser()
    ap.add_argument("--output",type=Path)
    ap.add_argument("--verify",type=Path)
    a=ap.parse_args()
    factor_check()
    S=census(); assert len(S)==40 and S==census_independent()
    data=json.loads(a.verify.read_text()) if a.verify else []
    if a.verify: assert len(data)==len(S)
    count=Counter()
    for i,s in enumerate(S):
        p,q,r=s; freqs=(p,-p,q,-q,r)
        H=means_sparse(freqs,11)
        assert H==means_dense(freqs,11),s
        if not a.verify: data.append(generate(s,H))
        verify(data[i],s,H)
        count[data[i]["N"]]+=1
        print(s,"identity through H"+str(data[i]["N"]),flush=True)
    assert count=={11:40},count
    print("All 40 integer identities; independent census, recurrences, and generic factors PASS.",flush=True)
    if a.output: a.output.write_text(json.dumps(data,separators=(",",":"))+"\n")

if __name__=="__main__":
    main()
