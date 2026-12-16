"""Determinant-sign selector and rank-two fourth-root gate diagnostics."""
from itertools import product,combinations
from math import gcd

def rank(xs):
    b={}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in b:x^=b[h]
            else:b[h]=x;break
    return len(b)

def det2(x,y):return int(rank((x,y))==2)

def gate2(x,y,z):
    return (int(rank((x,y,z))==2)+det2(x,y)+det2(x,z)+det2(y,z))%2

for x,y,z in product(range(4),repeat=3):
    g=gate2(x,y,z)
    if z==0:assert g==0
    else:assert g==det2(x^(z if det2(x,z) else 0),y)
for x,z in product(range(4),repeat=2):
    S=sum((-1)**gate2(x,y,z) for y in range(4))
    assert S==(4 if not x or not z else 0)
print('fourth-root gated determinant truth table PASS')

checks=0
for j in range(3,7):
    z=[1<<i for i in range(j)]
    for x in range(1<<j):
        n=1
        for I in combinations(z,j-2):
            c=sum((-1)**(rank((x,y)+I)==j) for y in range(1<<j))
            assert c in (0,1<<j)
            n*=c;checks+=1
        assert bool(n)==(x==0)
print('higher-rank Fourier constraints',checks)

def test_sectors(j,B,n0):
    q=1<<j;basis=tuple(1<<i for i in range(j));aux=0
    I=list(combinations(range(j),j-2)) if j>=3 else [()]
    aux=B*(n0+(B-1)*j)*len(I)
    sums={}
    for rows in product(range(q),repeat=n0+(B-1)*j):
        old=rows[:n0];rest=rows[n0:];blocks=[basis]+[rest[i*j:(i+1)*j] for i in range(B-1)]
        full=tuple(b for b,Z in enumerate(blocks) if rank(Z)==j)
        n=1
        for b,Z in enumerate(blocks):
            others=old+tuple(x for c,W in enumerate(blocks) if c!=b for x in W)
            for x in others:
                for inds in I:
                    if j==2:
                        if x and Z[0]:n=0
                        else:n*=q
                    else:
                        C=tuple(Z[i] for i in inds)
                        if rank((x,)+C)==j-1:n=0
                        else:n*=q
                    if not n:break
                if not n:break
            if not n:break
        if n:assert not any(old) and not any(rest)
        sums[full]=sums.get(full,0)+n
    assert sums[(0,)]==q**aux
    assert all(v==0 for k,v in sums.items() if k!=(0,))
    return len(sums),q**aux
for args in [(2,2,1),(2,3,0),(3,2,1),(4,2,0)]:print('selector sectors',args,test_sectors(*args))

def subspaces(n,j):
    S={frozenset([0])}
    for _ in range(j):S={U|frozenset(x^y for y in U) for U in S for x in range(1,1<<n) if x not in U}
    return S

def add_gate(weights,coords,mult,t):
    for a in range(1,1<<len(coords)):
        chi=sum(1<<c for i,c in enumerate(coords) if (a>>i)&1)
        weights[chi]=(weights.get(chi,0)+mult)%t

def weight(U,weights,u,M):
    e=sum(a for c,a in weights.items() if any((c&x).bit_count()%2 for x in U))
    return pow(u,e,M)
for j,M,u,t in [(2,5,2,4),(3,7,6,2)]:
    weights={1:1};old=0;z=list(range(1,j+1));aux=j+1
    if j==2:
        y=aux;add_gate(weights,[old,y,z[0]],1,t)
        for pair in [(old,y),(old,z[0]),(y,z[0])]:add_gate(weights,pair,2,t)
        n=aux+1;tg=2
    else:
        for I in combinations(z,j-2):add_gate(weights,[old,aux]+list(I),1,t);aux+=1
        n=aux;tg=1
    changed=weights.copy();add_gate(changed,z,tg,t)
    for i in range(1,j+1):
        S=subspaces(n,i)
        diff=(sum(weight(U,changed,u,M)-weight(U,weights,u,M) for U in S))%M
        expected=(-2*pow(2,j*(n-j-1),M))%M if i==j else 0
        assert diff==expected,(j,i,diff,expected)
        print('literal subspace check',j,i,len(S))

for k in range(1,5):
    M=3**k;L=3*M;m=2*3**k
    seen=set()
    for r in range(0,m+1,2):
        h1=pow(2,m,6*M);h2=pow(2,2*m-r,6*M)
        N=(h2-3*h1+2)%(6*M);assert N%6==0
        seen.add(N//6)
    assert len(seen)==M
print('3-adic alternating rank-two spectrum PASS')
