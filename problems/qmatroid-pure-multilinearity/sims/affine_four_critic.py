"""Exact binary affine-four/Pluecker diagnostic. No external dependencies."""
from itertools import combinations
from functools import reduce
from operator import xor

def rank(rows):
    basis = {}
    for x in rows:
        while x:
            p=x.bit_length()-1
            if p in basis: x^=basis[p]
            else: basis[p]=x; break
    return len(basis)

def planes(n):
    return sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,1<<n),2)})

def lin(cols,x):
    return reduce(xor,(v for i,v in enumerate(cols) if (x>>i)&1),0)

def mul(x,y,n,poly):
    z=0
    while y:
        if y&1: z^=x
        y>>=1; x<<=1
        if x>>n: x^=poly
    return z

def quotient(n,R):
    a,b,_=R
    basis=[a,b]
    for i in range(n):
        if rank(basis+[1<<i])>len(basis): basis.append(1<<i)
    return [0]+[0]*((1<<n)-1) if False else {lin(basis,t):t>>2 for t in range(1<<n)}

def run(n,rows,search_all=False):
    d=n-2; N=1<<n; mask=(1<<d)-1
    assert len(rows)==N and all(rank(rows[z])==d for z in range(1,N))
    counts=[0]*5
    def unpack(M): return [(M>>(i*d))&mask for i in range(d)]
    def det(M): return int(rank(unpack(M))==d)
    # enumerate every matrix of rank <= d-2 exactly via row subspaces
    low=set()
    from itertools import product
    subspaces={frozenset([0])}
    for _ in range(d-2):
        subspaces={S|frozenset(x^v for x in S) for S in subspaces for v in range(1,1<<d) if v not in S}
    for S in subspaces:
        for rr in product(S,repeat=d):
            low.add(sum(v<<(i*d) for i,v in enumerate(rr)))
    for R in planes(n):
        counts[0]+=1
        Q=quotient(n,R)
        D=[sum(Q[v]<<(i*d) for i,v in enumerate(rr)) for rr in rows]
        assert len(set(D))==N
        P=[0]*n
        for i,j in combinations(range(n),2):
            bit=reduce(xor,(det(D[z]) for z in range(N) if z&((1<<i)|(1<<j))==0),0)
            P[i]|=bit<<j; P[j]|=bit<<i
        passed=rank(P)==2
        counts[1]+=passed
        if not passed and not search_all: continue
        # exact quotient by the linear matrix image
        piv={}
        def reduceM(x):
            for p,v in sorted(piv.items(),reverse=True):
                if (x>>p)&1: x^=v
            return x
        for i in range(n):
            x=reduceM(D[1<<i]); assert x
            piv[x.bit_length()-1]=x
        bad={reduceM(M) for M in low}
        reps=[0]
        for j in range(d*d):
            if j not in piv: reps += [x^(1<<j) for x in reps]
        good=[F for F in reps if F not in bad]
        assert not good or passed
        counts[2]+=bool(good); counts[3]+=len(good)
        for F in good:
            S=[z for z in range(N) if det(F^D[z])]
            assert len(S)==4 and reduce(xor,S,0)==0
            u,v=S[0]^S[1],S[0]^S[2]
            for i,j in combinations(range(n),2):
                assert ((P[i]>>j)&1)==(((u>>i)&1)*((v>>j)&1)^((u>>j)&1)*((v>>i)&1))
            counts[4]+=len(S)
    return counts

if __name__=="__main__":
    for n,poly in [(5,0b100101),(6,0b1000011)]:
        rows=[tuple(mul(z,1<<j,n,poly) for j in range(n-2)) for z in range(1<<n)]
        print("field",n,run(n,rows,n==5))
    # A companion multiplication map over GF(32); B is an arbitrary F_2-linear map.
    for B in ([21,13,5,22,9],[15,19,17,3,9],[18,24,26,25,15],[13,29,24,19,18],[7,3,31,12,29],[16,18,15,7,12],[18,10,28,15,6],[13,15,20,30,31]):
        rows=[(z,mul(z,2,5,0b100101),lin(B,z)) for z in range(32)]
        print("random",B,run(5,rows,True))
