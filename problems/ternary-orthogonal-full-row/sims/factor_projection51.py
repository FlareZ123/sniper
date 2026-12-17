#!/usr/bin/env python3
"""Exact arithmetic and PG(2,9) polarity checks for actual-factor projection bounds."""
from itertools import combinations
from math import gcd,lcm,isqrt

def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))

def subsets(m):
    C=list(range(2,m,2))
    return [s for k in range(1,len(C)+1) for s in combinations(C,k)]

def screen(m,p,C):
    K=lcm(*C); L=lcm(m,K); g=L//K
    if gcd(p,L)!=1 or g==1:
        return None
    r=(L//m)*pow(p,-1,g)%g
    assert 0<r<g
    ds=[d for d in range(r,L,g) if d and (m*p-1)*r*(g-r) <= (L-d)*(d-2*r+g)]
    return L,g,r,ds

def cases(m):
    subs=subsets(m)
    assert all(lcm(m,*C)>lcm(*C) for C in subs)
    upper=max(((lcm(m,*C)+lcm(m,*C)//lcm(*C)-2)**2//(4*(lcm(m,*C)//lcm(*C)-1))+1)//m for C in subs)
    rows={}
    for p in range(3,upper+1,2):
        if not prime(p) or p==m or m%p==0 or any(c%p==0 for c in range(2,m,2)):
            continue
        hit=[C for C in subs if screen(m,p,C)[-1]]
        if hit: rows[p]=hit
    return upper,rows

def field_add(x,y):
    return (x%3+y%3)%3+3*((x//3+y//3)%3)

def field_mul(x,y):
    a,b=x%3,x//3; c,d=y%3,y//3
    return (a*c-b*d)%3+3*((a*d+b*c)%3)

def rank_mod(A,p):
    A=[[x%p for x in row] for row in A]
    r=0
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None: continue
        A[r],A[k]=A[k],A[r]
        x=pow(A[r][j],-1,p); A[r]=[(x*v)%p for v in A[r]]
        for k in range(r+1,len(A)):
            if A[k][j]:
                x=A[k][j]; A[k]=[(u-x*v)%p for u,v in zip(A[k],A[r])]
        r+=1
    return r

def pg9(hermitian=False):
    pts=[(1,a,b) for a in range(9) for b in range(9)]+[(0,1,a) for a in range(9)]+[(0,0,1)]
    def dot(u,v):
        ans=0
        for x,y in zip(u,v):
            if hermitian: y=y%3+3*((-(y//3))%3)
            ans=field_add(ans,field_mul(x,y))
        return ans
    S=[[int(dot(u,v)==0) for v in pts] for u in pts]
    assert len(S)==91 and all(sum(row)==10 for row in S)
    for i in range(91):
        for j in range(91):
            assert S[i][j]==S[j][i]
            assert sum(a*b for a,b in zip(S[i],S[j]))==1+9*(i==j)
    A=sum(S[i][i] for i in range(91))
    rank=rank_mod(S,3); rank_bal=rank_mod([[1-x for x in row] for row in S],3)
    rank2=rank_mod([[int(i==j)+1+S[i][j] for j in range(91)] for i in range(91)],2)
    assert rank==37 and rank_bal==36
    print('PG(2,9)', 'unitary' if hermitian else 'orthogonal','absolute',A,'3-rank',rank,'balanced rank',rank_bal,'binary projector rank',rank2)
    return A,S

def main():
    for m in (3,5,7,9):
        U,R=cases(m)
        print('m',m,'uniform p bound',U,'surviving primes',list(R))
        for p,Cs in R.items():
            mandatory=set.intersection(*(set(C) for C in Cs))
            print(' ',p,'subsets',Cs,'mandatory',sorted(mandatory))
        if m==7:
            assert list(R)==[5,11,13,17,19,23,37,47]
            for p,Cs in R.items():
                assert Cs==([(6,),(2,6),(4,6),(2,4,6)] if p in (5,13) else [(4,6),(2,4,6)])
        if m==9:
            assert U==74
            assert list(R)==[5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71]
            for p,Cs in R.items():
                if p>=23: assert all(6 in C and 8 in C for C in Cs)
                if p in (11,13,19): assert all(6 in C for C in Cs)
    assert screen(7,13,(6,))==(42,7,1,[15,22])
    assert screen(7,13,(2,6))==(42,7,1,[15,22])
    absvals=[a for a in range(1,92) if (286-a)%12==0 and (a-1)**2<=729]
    assert absvals==[10,22]
    for a in absvals:
        r=(286-a)//6; pairs=[(r-1-b,b) for b in range(36,r,2) if r-1-b>=1]
        print('91 missing52: absolute',a,'rank',r,'(weight26,weight78) counts',pairs)
    A,S=pg9(); assert A==10
    A,S=pg9(hermitian=True); assert A==28
    for a in range(3,30,2):
        q=a*a; v=q*q+q+1; B=(q-1)//2
        assert 2*B*B+B==q*(q-1)//2
        assert (v+q+1)//(q+2)==q
        assert 2*(q-a+1)<=q*q-1
    print('all exact actual-factor and plane checks passed')

if __name__=='__main__': main()
