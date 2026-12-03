#!/usr/bin/env python3
"""Independent exact checks for rank-three characteristic-three coefficients.
Run next to rectangular_third_order_counts_agent17.py; no external packages.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial
from rectangular_third_order_counts_agent17 import Field


def formulas(q):
    m=q-1; N=q*q+q+1; L=q*(q*q-1)//24
    GL=(q**3-1)*(q**3-q)*(q**3-q*q)
    T=lambda t: comb(N,t)-N*comb(q+1,t)
    W={}
    W[3,3]=(1-m*m)*T(3)
    for t in (3,4): W[4,t]=-q*T(t)*comb(N-t,4-t)
    for t in (3,4,5):
        W[5,t]=(T(t)*comb(N-t,5-t)-N*comb(q+1,4)*q*q*comb(4,t-1)
                  -N*L*(q**4*comb(5,t)-comb(4,t)*q**(6-t)))
    P64=N*L*comb(q*q,2)
    L63=N*comb(q+1,3)*q*q*m*m*(q+2)//6+4*P64
    W[6,3]=T(3)*m*m*q*(q*q+5*q+2)//6
    P6,rem=divmod(W[6,3]+L63,20); assert rem==0
    for t in range(3,7):
        W[6,t]=comb(6,t)*P6-(L63 if t==3 else P64 if t==4 else 0)
    LO=q*m//6
    X=N*L*4*q*LO//2
    Y=N*L*(q-3)*q*LO
    Cstar=(q-4)*(q-9) if q%4==1 else (q-3)*(q-12)
    Z,rem=divmod(T(3)*m*m*Cstar,24*35); assert rem==0
    P7=X+Y+Z
    for t in range(3,8):
        W[7,t]=comb(7,t)*P7-((8*X+5*Y) if t==3 else (2*X+Y) if t==4 else 0)
    coeff={}
    for (M,t),w in W.items():
        g,r=divmod(m**M*factorial(t)*factorial(M-t)*w,GL); assert r==0,(q,M,t,w)
        coeff[t,M-t]=g
    return W,coeff,(P6,P7,X,Y,Z,Cstar)


def geom(F):
    q=F.q; mul,add,sub=F.mul,F.add,F.sub
    P=[(1,a,b) for a,b in product(range(q),repeat=2)]+[(0,1,a) for a in range(q)]+[(0,0,1)]
    def per2(a,b,i,j): return add[mul[a[i]][b[j]]][mul[a[j]][b[i]]]
    def per3(a,b,c):return F.sum([mul[a[i]][per2(b,c,(i+1)%3,(i+2)%3)] for i in range(3)])
    def det(a,b,c):return F.sum([mul[a[i]][sub(mul[b[(i+1)%3]][c[(i+2)%3]],mul[b[(i+2)%3]][c[(i+1)%3]])] for i in range(3)])
    def norm(a):
        x=next((x for x in a if x),None)
        return tuple(F.div(y,x) for y in a) if x else None
    def proj(P0,v):
        i=next(i for i,x in enumerate(P0) if x)
        return tuple(sub(v[j],mul[P0[j]][F.div(v[i],P0[i])]) for j in range(3) if j!=i)
    def cross(a,b):return sub(mul[a[0]][b[1]],mul[a[1]][b[0]])
    def subline4(A):
        a,b,c,d=A
        return add[mul[cross(a,c)][cross(b,d)]][mul[cross(a,d)][cross(b,c)]]==0
    def good_center(H,p):
        C=[norm(proj(p,v)) for v in H if v!=p]
        if len(C) not in (3,4) or len(set(C))!=len(C):return False
        return len(C)==3 or subline4(C)
    def span(H):return any(det(*x) for x in combinations(H,3))
    def pure(H):
        I=next((x for x in combinations(H,3) if det(*x)),None)
        if I is None:return False
        a,b,c=I; d=det(a,b,c); X=[]
        for v in H:
            if v in I:continue
            X.append(tuple(F.div(x,d) for x in (det(v,b,c),det(a,v,c),det(a,b,v))))
        return not any(per3(*x) for x in combinations(X,3))
    return P,per2,per3,det,good_center,span,pure


def projective_test(F,full=False):
    q=F.q; P,per2,per3,det,good_center,span,pure=geom(F)
    W,coef,counts=formulas(q)
    axes={(1,0,0),(0,1,0),(0,0,1)}
    D3=0
    for X in combinations([v for v in P if v not in axes],3):
        if per3(*X):continue
        if not all(any(per2(a,b,i,j) for a,b in combinations(X,2)) for i,j in [(0,1),(0,2),(1,2)]):continue
        D3+=1
    assert D3*6==(q-1)**2*q*(q*q+5*q+2),(q,D3)
    print('systematic distinct minimal triples',q,D3)
    if not full:return
    actual={}; primitive=Counter()
    for M in range(3,8):
        for H in combinations(P,M):
            if not pure(H):continue
            c=sum(not span([w for w in H if w!=v]) for v in H)
            d=sum(good_center(H,p) for p in P)
            w=1-c-d+comb(c,2)
            if c==d==0:primitive[M]+=1
            for t in range(3,M+1):
                st=sum(span(A) for A in combinations(H,t))
                actual[M,t]=actual.get((M,t),0)+w*st
    assert actual==W,(q,actual,W)
    assert primitive[6]==counts[0] and primitive[7]==counts[1]
    print('complete projective W table',q,sorted(actual.items()),'primitive',primitive)
    print('gamma',sorted(coef.items()))
    for n in range(3,7):
        fail=0
        dirs=[(0,0,0)]+P
        for idx in combinations_with_replacement(range(len(dirs)),n):
            rows=[dirs[i] for i in idx]
            if any(per3(*x) for x in combinations(rows,3)):continue
            C=Counter(idx)
            mult=factorial(n)
            for k in C.values():mult//=factorial(k)
            fail+=mult*(q-1)**(n-C.get(0,0))
        k=3;m=q-1
        P1=k
        P2=-comb(k,2)+sum(comb(k,t)*comb(n,3-t)*m**2 for t in range(2,4))+sum(comb(k,t)*comb(n,4-t)*m**3 for t in range(2,5))
        P3=sum(g*comb(k,t)*comb(n,b) for (t,b),g in coef.items())
        pred=P1*q**(2*n)+P2*q**n+P3
        assert fail==pred,(n,fail,pred,P3)
        print('exact full failure',q,n,k,fail,'/',q**(3*n))


def char_test(F):
    q=F.q; target=F.neg[1]; ds=Counter()
    for a,b in product(range(1,q),repeat=2):
        if a==1 or b==1:continue
        ds[F.add[a][b],F.add[F.inv[a]][F.inv[b]]]+=1
    total=sum(c*ds[F.sub(target,s),F.sub(target,t)] for (s,t),c in list(ds.items()))
    D=sum(F.chi[F.prod([u,F.sub(u,1),v,F.sub(v,1),F.sub(v,u)])] for u,v in product(range(q),repeat=2))
    assert D==(1+F.chi[F.neg[1]])*q
    star=total-4*(q-3)-1
    assert star==formulas(q)[2][-1] and total==q*q-11*q+25+D
    print('character sum and distinct ordered count',q,D,star)


if __name__=='__main__':
    fields=[Field(3),Field(3,[1,0,1]),Field(3,[1,2,0,1]),Field(3,[2,1,0,0,1])]
    for F in fields:
        char_test(F)
        if F.q<=9:projective_test(F,full=(F.q==3))
    print('PASS')
