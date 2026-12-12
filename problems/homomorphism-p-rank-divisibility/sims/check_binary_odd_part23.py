"""Exact point-weight, circuit and neutral-padding checks for the binary cap-one spectrum."""
from itertools import combinations
from math import gcd

def rank(xs):
    b={}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in b:x^=b[h]
            else:b[h]=x;break
    return len(b)

def subspaces(n,j):
    S={frozenset([0])}
    for k in range(j):
        S={U|frozenset(x^y for y in U) for U in S for x in range(1,1<<n) if x not in U}
    return S

def gauss(n,r):
    if r<0 or r>n:return 0
    a=b=1
    for i in range(r):a*=2**(n-i)-1;b*=2**(r-i)-1
    assert a%b==0
    return a//b

def dot(x,y):return (x&y).bit_count()%2

def point_phase(n,t,es):
    if n==1:return dict(es)
    z=sum(es.values())*pow(2**n,-1,t)%t
    c=[pow(2**(n-2),-1,t)*(es.get(x,0)-z)%t for x in range(1,1<<n)]
    a={y:sum(c[x-1] for x in range(1,1<<n) if dot(x,y))%t for y in range(1,1<<n)}
    assert all(sum(a[y] for y in a if dot(x,y))%t==es.get(x,0)%t for x in range(1,1<<n))
    return a

def oldweight(U,oldchars,M):
    w=1
    for c,u in oldchars.items():
        if any(dot(c,x) for x in U):w=w*u%M
    return w

def point_poly(X,v,J,M):
    B=[0]*(J+1)
    for m in range(1<<len(X)):
        T=[X[i] for i in range(len(X)) if (m>>i)&1]
        s=rank(T)
        if s<=J:B[s]=(B[s]+pow(v,len(T),M))%M
    return B

def test(n0,m,M,u,t,points,oldchars,J):
    n=n0+m
    a=point_phase(n,t,{x:1 for x in points})
    changes=0
    for j in range(1,J+1):
        b=pow(2**(j-1),-1,t);v=(pow(u,b,M)-1)%M
        S=subspaces(n,j)
        actual=0
        for U in S:
            phase=pow(u,sum(a[y] for y in a if any(dot(x,y) for x in U)),M)
            via_points=pow(u,b*sum(x in U for x in points),M)
            assert phase==via_points
            actual=(actual+oldweight(U,oldchars,M)*phase)%M
            changes+=1
        B=point_poly(points,v,J,M)
        expect=0
        for s in range(j+1):
            C=0
            for i in range(min(n0,j-s)+1):
                ni=sum(oldweight(U,oldchars,M) for U in subspaces(n0,i))
                r=j-s-i
                if r<=m-s:C+=ni*gauss(m-s,r)*pow(2,i*(m-s-r))
            expect=(expect+B[s]*C)%M
        assert actual==expect,(n0,m,j,actual,expect)
    return changes

checks=0
for M,u,t,oldchars in [(7,2,3,{1:2,2:4,3:2}),(11,4,5,{1:2,2:3,3:7}), (13,3,3,{1:2,2:12,3:8})]:
    assert pow(u,t,M)==1
    for j in (2,3):
        basis=[1<<(2+i) for i in range(j)]
        points=basis+[sum(basis)]
        checks+=test(2,j,M,u,t,points,oldchars,min(j,3))
        independent=basis+[1<<(2+j)]
        checks+=test(2,j+1,M,u,t,independent,oldchars,min(j,3))
print('weighted subspaces checked',checks)

for j in range(2,7):
    basis=[1<<i for i in range(j)];C=basis+[sum(basis)];I=basis+[1<<j]
    for M in [3,5,7,9,11,13,25,27,49]:
        for v in range(M):
            c=point_poly(C,v,j+1,M);i=point_poly(I,v,j+1,M)
            assert c[:j]==i[:j]
            assert (c[j]-i[j])%M==pow(v,j+1,M)
            assert (c[j+1]-i[j+1])%M==(-pow(v,j+1,M))%M
print('circuit identities PASS')
