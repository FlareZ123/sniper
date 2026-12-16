from fractions import Fraction as F
from math import prod
from itertools import combinations
from functools import lru_cache

@lru_cache(None)
def dd(u,nodes,q):
    z=[prod(x-q**i for i in range(u)) for x in nodes]
    for k in range(1,len(nodes)):
        z=[F(z[i+1]-z[i],nodes[i+k]-nodes[i]) for i in range(len(z)-1)]
    return z[0]

def qint(k,q):return (q**k-1)//(q-1)
def h(m,variables):
    a=[1]+[0]*m
    for x in variables:
        for k in range(1,m+1):a[k]+=x*a[k-1]
    return a[m]

def det(A):
    if not A:return 1
    z=[list(map(F,row)) for row in A];ans=1;n=len(z)
    for i in range(n):
        if not z[i][i]:
            p=next((k for k in range(i+1,n) if z[k][i]),None)
            if p is None:return 0
            z[i],z[p]=z[p],z[i];ans=-ans
        v=z[i][i];ans*=v
        for k in range(i+1,n):
            t=z[k][i]/v
            for j in range(i+1,n):z[k][j]-=t*z[i][j]
    return ans

def main():
    mc=ic=dc=0
    for q in (2,3,5):
        for n in range(1,11):
            E=tuple(q**(2*i) for i in range(n+1));O=tuple(q**(2*i+1) for i in range(n))
            a=[F((q-1)*q**(n+j-1)*prod(qint(2*i-1,q) for i in range(1,j+2))*prod(qint(2*i-1,q) for i in range(1,n-j+1)),prod(qint(2*i,q) for i in range(1,j+1))*prod(qint(2*i,q) for i in range(1,n-j))) for j in range(n)]
            S=[]
            for k in range(n):
                lhs=sum(a[j]*prod(O[j]-O[i] for i in range(k)) for j in range(k,n))
                rhs=(q-1)**(k+1)*q**(n+k-1+k*k)*prod(qint(2*i-1,q) for i in range(1,k+2))*h(n-1-k,[1,q]+[q**(2*i) for i in range(1,k+2)])
                assert lhs==rhs;S.append(rhs);mc+=1
            c=q**(n-1)*qint(n,q)
            for u in range(2*n+3):
                H=dd(u,E,q);R=F(q)**(2*n-u-1)*qint(u,q)*H
                assert R==c*H+sum(S[k]*dd(u,E+O[:k+1],q) for k in range(n));ic+=1
                for j in range(n):
                    assert dd(u,E+(O[j],),q)==sum(dd(u,E+O[:k+1],q)*prod(O[j]-O[i] for i in range(k)) for k in range(j+1));ic+=1
            if n<=5:
                for order in (2,3):
                    for ranks in combinations(range(n+1),order-1):
                        for rows in combinations(range(n,2*n+1),order):
                            Hrows=[[dd(u,tuple(q**(2*i) for i in range(v+1)),q) for v in ranks] for u in rows]
                            Hn=[dd(u,E,q) for u in rows];Rn=[F(q)**(2*n-u-1)*qint(u,q)*H for u,H in zip(rows,Hn)]
                            target=det([row+[R] for row,R in zip(Hrows,Rn)])
                            rhs=c*det([row+[H] for row,H in zip(Hrows,Hn)])
                            for k in range(n):
                                minor=det([row+[dd(u,E+O[:k+1],q)] for u,row in zip(rows,Hrows)])
                                assert minor>=0;rhs+=S[k]*minor
                            assert target==rhs and target>=0;dc+=1
    print('Exact moment, interpolation, mixed determinant identities:',mc,ic,dc)
if __name__=='__main__':main()
