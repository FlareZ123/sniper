#!/usr/bin/env python3
"""All groups of order 16 via elementary central C2 extensions of order 8.
No external group library. Tables have identity 0. Exact GF(2) linear algebra.
"""
from itertools import product, permutations, combinations
from collections import Counter, defaultdict
import sys

def abelian(moduli):
    E=list(product(*(range(k) for k in moduli))); ix={x:i for i,x in enumerate(E)}
    return [[ix[tuple((x+y)%k for x,y,k in zip(a,b,moduli))] for b in E] for a in E]

def dihedral(m):
    return [[(a%m+(-1 if a//m else 1)*(b%m))%m+m*((a//m+b//m)%2) for b in range(2*m)] for a in range(2*m)]

def quaternion():
    # i^a j^b, i^4=e, j^2=i^2, ji=i^-1 j.
    return [[(a%4+(-1 if a//4 else 1)*(b%4)+2*(a//4)*(b//4))%4+4*((a//4+b//4)%2) for b in range(8)] for a in range(8)]

def validate(T):
    n=len(T); E=list(range(n));assert T[0]==E and [r[0] for r in T]==E
    assert all(sorted(r)==E for r in T) and all(sorted(r[i] for r in T)==E for i in E)
    assert all(T[T[a][b]][c]==T[a][T[b][c]] for a,b,c in product(E,repeat=3))

def xor_basis(vecs):
    piv={}
    for x in vecs:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return piv

def reduce_vec(x,piv):
    for j in sorted(piv,reverse=True):
        if x>>j&1:x^=piv[j]
    return x

def null_basis(rows,N):
    piv=xor_basis(rows)
    free=[j for j in range(N) if j not in piv]
    B=[]
    for f in free:
        x=1<<f
        for j in sorted(piv):
            if (piv[j]&x).bit_count()%2:x|=1<<j
        assert all((r&x).bit_count()%2==0 for r in rows)
        B.append(x)
    return B

def extensions(H):
    n=len(H);N=(n-1)**2
    def v(a,b):return 0 if a==0 or b==0 else 1<<((a-1)*(n-1)+b-1)
    rows=[v(a,b)^v(H[a][b],c)^v(b,c)^v(a,H[b][c]) for a,b,c in product(range(n),repeat=3)]
    Z=null_basis(rows,N)
    # coboundary of delta_j: f(a,b)=delta_j(a)+delta_j(b)+delta_j(ab)
    B=[sum(v(a,b) for a,b in product(range(1,n),repeat=2) if ((a==j)+(b==j)+(H[a][b]==j))%2) for j in range(1,n)]
    assert all((r&b).bit_count()%2==0 for r in rows for b in B)
    span=xor_basis(B);rankB=len(span);complement=[]
    for z in Z:
        zz=reduce_vec(z,span)
        if zz:span[zz.bit_length()-1]=zz;complement.append(zz)
    assert rankB+len(complement)==len(Z)
    print('quotient',n,'Z2 dim',len(Z),'B2 dim',rankB,'classes',2**len(complement),file=sys.stderr)
    for coefficients in range(1<<len(complement)):
        f=0
        for j,c in enumerate(complement):
            if coefficients>>j&1:f^=c
        assert all((r&f).bit_count()%2==0 for r in rows)
        # element a + n*x, central kernel C2
        T=[[H[a%n][b%n]+n*((a//n+b//n+bool(f&v(a%n,b%n)))%2) for b in range(2*n)] for a in range(2*n)]
        validate(T);yield T

def orders(T):
    out=[]
    for a in range(len(T)):
        x=a;k=1
        while x:x=T[x][a];k+=1
        out.append(k)
    return out

def invariants(T):
    O=orders(T);n=len(T)
    return tuple(sorted((O[a],sum(T[a][b]==T[b][a] for b in range(n))) for a in range(n)))

def generators(T):
    # deterministic minimal generating tuple; n=16, at most 4 generators
    n=len(T)
    def closure(gs):
        E=[0];seen={0}
        for a in E:
            for b in gs:
                c=T[a][b]
                if c not in seen:seen.add(c);E.append(c)
        return seen
    for k in range(1,5):
        for gs in combinations(range(1,n),k):
            if len(closure(gs))==n:return gs
    assert False

def iso(T,U):
    n=len(T);O=orders(T);P=orders(U);gs=generators(T)
    C=[sum(T[a][b]==T[b][a] for b in range(n)) for a in range(n)]
    D=[sum(U[a][b]==U[b][a] for b in range(n)) for a in range(n)]
    domains=[[b for b in range(1,n) if (O[a],C[a])==(P[b],D[b])] for a in gs]
    # every homomorphism is determined by generator images. Check all candidates.
    for hs in product(*domains):
        if len(set(hs))!=len(hs):continue
        mapping={0:0};used={0};queue=[0];ok=True
        for a in queue:
            for g,h in zip(gs,hs):
                b=T[a][g];v=U[mapping[a]][h]
                if b in mapping:
                    if mapping[b]!=v:ok=False;break
                elif v in used:ok=False;break
                else:mapping[b]=v;used.add(v);queue.append(b)
            if not ok:break
        if ok and len(mapping)==n:
            assert all(mapping[T[a][b]]==U[mapping[a]][mapping[b]] for a,b in product(range(n),repeat=2))
            return True
    return False

def reps16():
    Q=[abelian([8]),abelian([4,2]),abelian([2,2,2]),dihedral(4),quaternion()]
    B=defaultdict(list);counts=0
    for H in Q:
        validate(H)
        for T in extensions(H):
            counts+=1;I=invariants(T)
            if not any(iso(T,U) for U in B[I]):B[I].append(T)
    reps=[T for bucket in B.values() for T in bucket]
    print('extension classes',counts,'isomorphism classes',len(reps),file=sys.stderr)
    assert len(reps)==14
    reps.sort(key=invariants)
    nonab=[T for T in reps if any(T[a][b]!=T[b][a] for a,b in product(range(16),repeat=2))]
    assert len(nonab)==9
    return nonab

if __name__=='__main__':
    for i,T in enumerate(reps16()):
        print('nonabelian',i,'orders',dict(sorted(Counter(orders(T)).items())), 'center',sum(all(T[a][b]==T[b][a] for b in range(16)) for a in range(16)),file=sys.stderr)
        print(len(T));print('\n'.join(' '.join(map(str,row)) for row in T))
