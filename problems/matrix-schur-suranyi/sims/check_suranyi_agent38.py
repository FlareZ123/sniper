#!/usr/bin/env python3
"""Exact independent m=7 review and two-value Suranyi certificates."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
def mul(A,B):
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)) for i in range(2))
I=((1,0),(0,1))
def mpow(A,n):
    R=I
    for _ in range(n): R=mul(R,A)
    return R
def msum(*As):return tuple(tuple(sum(A[i][j] for A in As) for j in range(2)) for i in range(2))
def tr(A):return A[0][0]+A[1][1]
def det(A):return A[0][0]*A[1][1]-A[0][1]*A[1][0]
P=((50,448),(448,4097)); Q=((4097,448),(448,50)); R=((4096,256),(256,4096))
def deficit(m):
    As=[P,Q]+[R]*(m-2); prod=I
    for A in As:prod=mul(prod,A)
    return ((m-1)*sum(tr(mpow(A,m)) for A in As), m*tr(prod), tr(mul(msum(*As),msum(*(mpow(A,m-1) for A in As)))))
assert [det(A) for A in (P,Q,R)]==[4146,4146,16711680]
assert all(A[0][0]>0 for A in (P,Q,R))
expected=[-33662151330846745877466,-2854914970151153731825253720,-26621872073211757003833262949974,-186230384433847105122600368874964052,-1147135148965066258060196361977226999890]
for m,e in zip(range(7,12),expected):
    a,b,c=deficit(m); assert a+b-c==e
print('G7 terms:',deficit(7),'deficit:',expected[0])
B=F(2263410,4352**2); D=F(1452302,3840**2); q=F(15,17)
A=F(4352-5043,4352); C=F(3840-3251,3840)
assert B>D>0 and C-D*F(7,5)>0
assert A+B*F(10,8)+(C-D*F(10,8))*q**10<0
def neg(A):return tuple(tuple(-x for x in row) for row in A)
def sub(A,B):return msum(A,neg(B))
assert mul(sub(R,P),sub(R,Q))==((32818,-1553664),(384,32818))
T=sum(tr(mul(mul(mpow(a,5),sub(a,b)),sub(a,c))) for a,b,c in [(P,Q,R),(Q,R,P),(R,P,Q)])
assert T==-1319063838043106492386
print('F5:',T)
# (kind,i,j,coefficient-vector,numerator,denominator).
# q(co)=sum co[l]*(w_l-w_last), binary words in lexicographic order.
# w: Tr A_i q* q; sq: Tr q* q; ww: Tr A_i q* A_j q.
CERTS={
'00111':[
('w',1,0,(0,1,0),13,5),('w',1,0,(1,-1,-1),2,5),('w',0,0,(1,-1,0),7,5),('w',0,0,(1,0,-1),9,5),('w',0,0,(1,0,0),1,5),('w',0,0,(1,1,-1),3,5)],
'01011':[
('w',1,0,(0,0,1),13,5),('w',1,0,(1,-1,-1),2,5),('w',0,0,(1,-1,0),7,5),('w',0,0,(1,-1,1),3,5),('w',0,0,(1,0,-1),9,5),('w',0,0,(1,0,0),1,5)],
'001111':[
('sq',0,0,(0,0,0,0,0,0,1),4,1),('sq',0,0,(1,-1,0,0,0,0,0),4,1),('sq',0,0,(1,0,0,-1,0,0,0),2,1)],
'010111':[
('sq',0,0,(1,0,0,0,0,-1,0),2,1),('ww',1,1,(0,0,1),4,1),('ww',1,1,(0,1,-1),1,1),('ww',0,0,(1,-1,0),4,1)],
'011011':[
('sq',0,0,(0,0,0,0,0,1,0),4,1),('sq',0,0,(1,0,0,0,0,-1,0),2,1),('ww',0,0,(1,-1,0),4,1)],
'000111':[
('sq',0,0,(0,0,0,0,0,0,1),15,8),('sq',0,0,(0,0,0,1,-1,-1,-1),3,4),('sq',0,0,(1,-1,0,-1,0,0,0),9,8),('sq',0,0,(1,-1,0,0,0,0,0),15,8),('sq',0,0,(1,0,0,-1,0,0,0),3,4),('sq',0,0,(1,0,0,0,0,-1,0),3,4),('ww',0,0,(1,-1,0),3,2)],
'001011':[
('sq',0,0,(0,0,0,0,0,0,1),3,4),('sq',0,0,(0,0,0,0,0,1,1),3,8),('sq',0,0,(1,-1,-1,0,1,0,-1),3,8),('sq',0,0,(1,-1,0,0,0,0,-1),3,2),('sq',0,0,(1,-1,0,0,0,0,0),9,8),('sq',0,0,(1,-1,0,1,0,-1,-1),3,8),('sq',0,0,(1,0,-1,0,0,0,0),3,8),('sq',0,0,(1,0,0,0,0,0,0),3,2),('ww',0,0,(1,-1,0),3,4)],
'010101':[
('ww',1,0,(0,0,1),3,1),('ww',1,1,(0,0,1),6,1),('ww',0,0,(1,-1,0),6,1),('ww',0,1,(1,-1,0),3,1)]}
def canon(w):return min(v[k:]+v[:k] for v in (w,w[::-1]) for k in range(len(w)))
def pmul(*ps):
    R={():F(1)}
    for p in ps:
        out=Counter()
        for w,a in R.items():
            for v,b in p.items():out[w+v]+=a*b
        R=dict(out)
    return R
def adj(p):return {w[::-1]:c for w,c in p.items()}
def reduced(p):
    c=Counter()
    for w,a in p.items():c[canon(w)]+=a
    return {w:a for w,a in c.items() if a}
def qpoly(co):
    k=2 if len(co)==3 else 3
    assert len(co)==2**k-1
    words=list(product(range(2),repeat=k))
    return {w:c for w,c in zip(words,(*co,-sum(co))) if c}
for m in (5,6):
    reps={''.join(map(str,canon(w))) for w in product(range(2),repeat=m) if 2<=w.count(0)<=m//2}
    assert reps=={w for w in CERTS if len(w)==m}, (m,reps)
for word,terms in CERTS.items():
    w=tuple(map(int,word));m=len(w);r=w.count(0);s=m-r
    target=reduced({(0,)*m:r*(s-1),(1,)*m:s*(r-1),(0,)*(m-1)+(1,):-r*s,(1,)*(m-1)+(0,):-r*s,w:m})
    rhs=Counter()
    for kind,i,j,co,n,d in terms:
        assert n>0 and d>0 and kind in ('w','sq','ww')
        p=qpoly(co);a={(i,):1};b={(j,):1}
        poly=pmul(a,adj(p),p) if kind=='w' else pmul(adj(p),p) if kind=='sq' else pmul(a,adj(p),b,p)
        assert all(len(v)==m for v in poly)
        for v,c in poly.items():rhs[v]+=F(n,d)*c
    assert reduced(rhs)==target,word
print('all',len(CERTS),'two-value certificates PASS;',sum(map(len,CERTS.values())),'positive terms')
