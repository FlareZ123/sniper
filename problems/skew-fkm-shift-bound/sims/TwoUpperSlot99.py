#!/usr/bin/env python3
"""Exact compressed shift-word certificate for +^a -^b +^c, initial s=2."""
from collections import Counter
from math import comb
from itertools import product
import argparse

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0
def rf(start,n):
    return tuple(range(start,start+n))
def term(w,k=1):
    return Counter({tuple(sorted(w)):k}) if k else Counter()
def mul(P,Q):
    out=Counter()
    for p,m in P.items():
        for q,n in Q.items():
            out[tuple(sorted(p+q))]+=m*n
    return out
def E(r,L,h):
    if h==0:return term(rf(r,L))
    out=Counter()
    for l in range(1,min(h,L)+1):
        out.update(term(rf(0,l)+rf(r+l,L-l),C(h-1,l-1)*C(L,l)))
    return out
def poly(W,degree):
    out=[0]*(degree+1)
    for w,m in W.items():
        assert len(w)==degree and m>0 and all(x>=0 for x in w)
        q=[1]
        for x in w:
            q=[x*q[0]]+[q[i-1]+x*q[i] for i in range(1,len(q))]+[q[-1]]
        for i,k in enumerate(q):out[i]+=m*k
    return out
def check_words(W,d,A):
    assert all(len(w)==d and all(0<=v<=A for v in w) and m>0 for w,m in W.items())
def carry_linear(n,S,A):
    assert 0<=S<=n*A
    q,z=divmod(S,A)
    out=term((0,A),q)
    if z:out.update(term((0,z)))
    out.update(term((0,0),n-q-(z>0)))
    return out
def carry_product(B,D1,D2,v,l,A):
    assert B>0 and D1>=B and 0<=l<=A and 0<=v<=A
    out=term((1,A),B)
    q,z=divmod(B,A);qtot=q+(z>0)
    out.update(term((1,A),q))
    if z:out.update(term((1,z)))
    T=D1*v+D2*l-qtot
    out.update(carry_linear(D1+D2-qtot,T,A))
    raw=term((1,A+1),B)+term((0,v),D1)+term((0,l),D2)
    assert poly(out,2)==poly(raw,2)
    return out
def transfer(r,s,w):
    """Independent literal one-step rank recurrence."""
    g=[[0] for _ in range(r+s-1)];g[r-1]=[1]
    for sign in w:
        if sign=='-':g=g[::-1]
        h=[[0]*(len(g[0])+1)];p=[0]*len(g[0])
        for i,old in enumerate(g):
            p=[a+b for a,b in zip(p,old)]
            h.append([a+b for a,b in zip([(i+1)*v for v in old]+[0],[0]+p)])
        g=h[::-1] if sign=='-' else h
    return g
def certificate(r,a,b,c):
    R=r+a;u=R+c;A=max(u-1,b+1);n=a+b+c
    out=[Counter() for _ in range(r+n+1)]
    special=u==3 and A==2
    for h in range(2):
        for g in range(R+h):
            v=R+h-g
            for k in range(2-h+b+g):
                j=v+c+k-u
                if A==u-1 and j>=1 and ((h==1 and g in (0,1)) or (special and h==0 and g==0)):
                    continue
                P=mul(mul(E(r,a,h),E(2-h,b,g)),E(v,c,k))
                out[v+c+k-1].update(P)
    if A>=u:return A,out
    base=rf(r+1,a-1)+rf(2,b-1)
    for j in range(1,b+2):
        target=u+j-1
        Q=Counter()
        if j==1:
            H=rf(R+1,c-1)
            if special:
                assert (r,a,b,c)==(1,1,1,1)
                quad=term((2,2))+term((1,1))+term((0,1))
                Q.update(mul(term(base+H+(0,)),quad))
            else:
                quad=term((2,2))+term((1,u-4))+term((0,0),b*c-1)
                Q.update(mul(term(base+H+(0,),a),quad))
        else:
            for l in range(1,min(j-1,c)+1):
                M=C(j-2,l-1);B=M*C(c,l)
                D1=b*B;D2=b*M*C(c,l+1)
                if l==c:
                    assert D2==0
                    Q.update(term(base+(0,1)+rf(0,c),a*B))
                    Q.update(term(base+(0,0)+rf(0,c),a*D1))
                else:
                    H=rf(0,l)+rf(R+l+1,c-l-1)
                    quad=carry_product(B,D1,D2,R+l,l,A)
                    Q.update(mul(term(base+H+(0,),a),quad))
        if special and j!=1:
            Q.update(mul(mul(E(r,a,0),E(2,b,0)),E(R,c,j)))
        out[target].update(Q)
    return A,out
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max',type=int,default=5)
    args=ap.parse_args();cases=ranks=words=0
    for r,a,b,c in product(range(1,args.max+1),repeat=4):
        A,W=certificate(r,a,b,c)
        expected=transfer(r,2,'+'*a+'-'*b+'+'*c)
        assert len(W)==len(expected)
        for v,(P,Q) in enumerate(zip(W,expected),1):
            check_words(P,a+b+c,A)
            assert poly(P,a+b+c)==Q,(r,a,b,c,v,A,P,Q)
            ranks+=1;words+=len(P)
        cases+=1
    print(f'PASS {cases} parameter quadruples, {ranks} final ranks, {words} compressed word types; exact integer coefficients')
if __name__=='__main__':main()
