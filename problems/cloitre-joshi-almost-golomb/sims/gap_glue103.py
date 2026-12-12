#!/usr/bin/env python3
"""Finite certificates for full literal regular branches, with generic slope-pair gluing.
The manuscript proves why these finite conditions give every rank and automaticity.
No external solver is needed for verification.
"""
from itertools import accumulate
from pathlib import Path
import json, base64, zlib
from fractions import Fraction

def bits(word,n):
    z=int(word,16);assert 0<=z<2**n
    return tuple(map(int,format(z,f'0{n}b'))) if n else ()

def decode(row):
    s,p,q,R,C,A0,B0,f0,fw,g0,gw,P0,pw=row
    X,Y,K=2*p+q,2*(p+q),p+q
    N,L=X*C-R-s,X*C-R
    assert len(A0)==q and len(B0)==2*p and len(P0)==s+2
    F=tuple(accumulate(bits(fw,2*R),initial=f0))
    G=tuple(accumulate(bits(gw,2*R),initial=g0))
    P=tuple(P0[:-1])+tuple(accumulate(bits(pw,N-len(P0)),initial=P0[-1]))
    def A(t):
        d,r=divmod(t,q);return p*d+A0[r]
    def B(t):
        d,r=divmod(t,2*p);return q*d+B0[r]
    def f(t):return B(t) if t<-R else A(t) if t>R else F[t+R]
    def g(t):return A(t) if t<-R else B(t) if t>R else G[t+R]
    def a(n):
        if n<=0:return 0
        if n<N:return P[n]
        c=C
        while n>=2*X*c-R:c*=2
        return K*c+f(n-X*c) if n<Y*c-R else X*c+g(n-Y*c)
    return A,B,f,g,a,P,F,G

def verify(row):
    s,p,q,R,C,*_=row
    X,Y,K=2*p+q,2*(p+q),p+q;N,L=X*C-R-s,X*C-R
    assert s>0 and p>0 and p<q<2*p and R>0 and C>0 and N>s+2
    A,B,f,g,a,P,F,G=decode(row)
    assert len(P)==N and P[:2]==(0,1)
    assert all(x<=y for x,y in zip(P,P[1:]))
    assert all(y-x in (0,1) for x,y in zip(P[s+1:],P[s+2:]))
    assert P[-1]<=a(N)<=P[-1]+1
    assert all(A(t+1)-A(t) in (0,1) and B(A(t)+A(t-s))==t for t in range(q))
    assert all(B(t+1)-B(t) in (0,1) and A(B(t)+B(t-s))==t for t in range(2*p))
    assert (F[0],F[-1],G[0],G[-1])==(B(-R),A(R),A(-R),B(R))
    for t in range(-R-1,R+s+1):
        assert f(t+1)-f(t) in (0,1) and g(t+1)-g(t) in (0,1)
        assert g(f(t)+f(t-s))==t and f(g(t)+g(t-s))==t
    for h in (f,g):
        assert h(-R)+h(-R-s)<=-R and h(R+s)+h(R)>=R
    assert q*C>2*R+s and 2*p*C>2*R+s
    assert Y*C+f(-R)+f(-R-s)>=X*C+R
    assert 2*X*C+g(-R)+g(-R-s)>=Y*C+R
    assert q*C-R-1-s>=R and 2*p*C-R-1-s>=R
    assert Y*C+f(q*C-R-1)+f(q*C-R-1-s)<=2*X*C-R
    assert 2*X*C+g(2*p*C-R-1)+g(2*p*C-R-1-s)<=2*Y*C-R
    for n in range(s+1,L):assert a(a(n)+a(n-s))==n,(s,n)
    return (s,p,q,R,C,N,all(y-x<=1 for x,y in zip(P,P[1:])),str(min(Fraction(X,Y),Fraction(K,X))),str(max(Fraction(X,Y),Fraction(K,X))))

if __name__=='__main__':
    rows=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('gap_cert_data103.b64').read_text())))
    assert len({r[0] for r in rows})==len(rows)
    assert set(range(16,48,2))<={r[0] for r in rows}
    for row in rows:print('PASS',*verify(row))
