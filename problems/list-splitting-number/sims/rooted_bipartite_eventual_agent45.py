#!/usr/bin/env python3
"""Exact local checks for the fractional distributions in the rooted theorem.
Not an enumeration of all list assignments or a proof of LP rounding.
"""
from fractions import Fraction as F
from itertools import product, permutations


def transport(q):
    """Joint probabilities (excluded label, chosen label), each row sum 1/3."""
    third=F(1,3)
    t=max(F(0),q[1]-third,third-q[2])
    assert t<=min(third,q[1],2*third-q[2])
    u=2*third-q[2]-t
    v=t+third-q[1]
    P=((0,t,third-t),(u,0,third-u),(v,third-v,0))
    assert all(x>=0 for row in P for x in row)
    assert all(sum(row)==third for row in P)
    assert tuple(sum(P[a][b] for a in range(3)) for b in range(3))==tuple(q)
    return P


def opposite(k,m):
    d=tuple(k-x for x in m); D=sum(d)
    r=[[F(int(a!=b),2) for b in range(3)] for a in range(3)]
    if D:
        q=[F(D-x,2*D) for x in d]
        low=[a for a in range(3) if q[a]<F(1,12)]
        assert len(low)<=1
        if low:
            a=low[0]; delta=D*(F(1,12)-q[a])
            b,c=[i for i in range(3) if i!=a]
            for i,j in [(b,c),(c,b)]:
                change=delta/(2*m[i]); assert change<=F(1,16)
                r[i][a]-=change; r[i][j]+=change
            q[a]+=delta/D; q[b]-=delta/(2*D); q[c]-=delta/(2*D)
        assert all(F(1,12)<=x<=F(1,2) for x in q) and sum(q)==1
        q1=[(x-F(1,36))/F(11,12) for x in q]
        assert all(F(2,33)<=x<=F(17,33) for x in q1)
        q2=[(x-F(1,30))/F(9,10) for x in q1]
        P=transport(q2)
        Q=[[F(1,10)*F(1,2)+F(9,10)*3*P[c][b] if c!=b else F(0) for b in range(3)] for c in range(3)]
        assert all(sum(row)==1 for row in Q)
        assert all(Q[c][b]>=F(1,20) for c,b in permutations(range(3),2))
        assert all(F(1,36)+F(11,36)*sum(Q[c][b] for c in range(3))==q[b] for b in range(3))
    else:
        q=[F(1,3)]*3
    for a in range(3):
        assert r[a][a]==0 and sum(r[a])==1
        for b in range(3):
            if a!=b:
                assert F(7,16)<=r[a][b]<=F(9,16)
                ell=(r[a][b]-F(3,8))*4
                assert F(1,4)<=ell<=F(3,4)
    assert all(sum(m[a]*r[a][b] for a in range(3))+D*q[b]==k for b in range(3))
    two_largest=sorted(range(3),key=lambda a:m[a],reverse=True)[:2]
    for a in two_largest:
        assert F(11,720)*D+F(m[a],16)>=F(k,36)
    for i,j in permutations(range(3),2):
        assert F(D,72)+F(m[i]+m[j],24)>=F(k,36)


def main():
    total=0
    for k in range(1,19):
        for m in product(range(k+1),repeat=3):
            opposite(k,m); total+=1
    assert F(3,4)*F(1,9)+F(1,4)==F(1,3)
    assert F(3,4)*F(1,2)*F(8,9)==F(1,3)
    assert F(1,12)*F(1,3)*F(1,2)==F(1,72)
    assert F(3,4)*F(1,2)*F(1,9)==F(1,24)
    assert F(1,4)*F(1,4)==F(1,16)
    assert F(11,12)*F(1,3)*F(1,20)==F(11,720)>F(1,72)
    for n in range(2,100):
        M=6*(n-1); k=432*(n-1)
        assert F(k,36)==2*M
    for n in range(1,25):
        for chi in range(1,n+1):
            for s in range(chi+1,chi+7):
                M=3*n*(s-1); k=6*n*chi*(s-1)**2
                assert F(k,chi*(s-1))==2*M
    print(f'{total} exact opposite-side and root-side count profiles; transport, marginals, arc capacities and cutoffs PASS')

if __name__=='__main__': main()
