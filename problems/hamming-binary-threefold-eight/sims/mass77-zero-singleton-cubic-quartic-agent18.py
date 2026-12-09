"""Exact low-support cubic/quartic rank bounds from the quadratic census."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

ZERO = (0, 0)
def neg(a): return a[1], a[0]
def add(a,b):
    p,q=a; r,s=b
    return ((p&~(r|s))|(r&~(p|q))|(q&s),
            (q&~(r|s))|(s&~(p|q))|(p&r))
def mul(a,v): return a if v==1 else neg(a) if v==2 else ZERO
def trit(a,i): return 1 if a[0]>>i&1 else 2 if a[1]>>i&1 else 0

def basis(columns):
    """Return quotient reducer tracking relations, and exact nullspace basis."""
    B={}; ker=[]
    def reduce(v,coef=ZERO):
        for i,(b,c) in sorted(B.items(),reverse=True):
            x=trit(v,i)
            if x:
                v=add(v,mul(b,3-x));coef=add(coef,mul(c,3-x))
        return v,coef
    for j,col in enumerate(columns):
        v,c=reduce(col,(1<<j,0))
        if v==ZERO:
            ker.append(c);continue
        k=(v[0]|v[1]).bit_length()-1
        if trit(v,k)==2:v=neg(v);c=neg(c)
        B[k]=v,c
    return reduce,ker,len(B)

def affine_rank(S,n):
    mask=(1<<n)-1
    return basis([(1|(((~x)&mask)<<1),(x&mask)<<1) for x in S])[2]

def high_columns(n,degree):
    M=[m for m in range(1<<n) if m.bit_count()>degree]
    allbits=(1<<len(M))-1
    C=[]
    for x in range(1<<n):
        a=sum((not ((x&m).bit_count()%2))<<i for i,m in enumerate(M))
        C.append((a,allbits^a))
    return C

def split_obstruction(S,n,degree):
    """Assert no <=floor((23-|S|)/2) nonzero outside coefficients sum to zero in quotient."""
    C=high_columns(n,degree)
    reduce,ker,rank=basis([C[x] for x in S])
    O=[x for x in range(1<<n) if x not in S]
    V=[reduce(C[x])[0] for x in O]
    bound=(23-len(S))//2
    assert 0<=bound<=3
    if bound>=1:assert ZERO not in V
    lookup={}
    if bound>=2:
        for x,v in zip(O,V):
            assert v not in lookup and neg(v) not in lookup
            lookup[v]=x
    if bound>=3:
        for i,j in combinations(range(len(V)),2):
            for v in (V[j],neg(V[j])):
                a=add(V[i],v)
                for b in (a,neg(a)):
                    assert b not in lookup or lookup[b] in (O[i],O[j])
    return ker,rank

def orbits(words):
    """Exact signed-coordinate-permutation/global-sign orbits on six signs."""
    flip=sum(1<<x for x in range(64) if x&1)
    swaps=[]
    for i in range(5):
        m=sum(1<<x for x in range(64) if (x>>i&3)==1);n=1<<i
        swaps.append((m,m<<n,n))
    def f(x):return ((x&flip)>>1)|((x&~flip)<<1)
    def s(x,lo,hi,n):return (x&~(lo|hi))|((x&lo)<<n)|((x&hi)>>n)
    reps=[]
    while words:
        root=min(words); orbit={root}; queue=[root]
        for a,b in queue:
            for v in [(b,a),(f(a),f(b))]+[(s(a,*v),s(b,*v)) for v in swaps]:
                if v not in orbit:orbit.add(v);queue.append(v)
        words-=orbit;reps.append(root)
    return reps

def support(a,b,n):return [x for x in range(1<<n) if (a|b)>>x&1]

def cubics(reps):
    out=set();stats=Counter();ranks=Counter()
    for d1,d2 in reps:
        S=support(d1,d2,6);m=len(S)
        r=affine_rank(S,6);ranks[m,r]+=1
        assert r<=6
        ker,rank=split_obstruction(S,6,3)
        K=[ZERO]
        for k in ker:K=K+[add(v,k) for v in K]+[add(v,neg(k)) for v in K]
        assert len(set(K))==3**len(ker)
        D=(sum((d1>>x&1)<<i for i,x in enumerate(S)),
           sum((d2>>x&1)<<i for i,x in enumerate(S)))
        for A in K:
            p=m+((A[0]&D[0])|(A[1]&D[1])).bit_count()
            if not 16<=p<=23:continue
            plus=add(A,D)
            def embed(a):return sum((a>>i&1)<<x for i,x in enumerate(S))
            Q=(embed(plus[0])|(embed(A[0])<<64),embed(plus[1])|(embed(A[1])<<64))
            assert not Q[0]&Q[1] and (Q[0]|Q[1]).bit_count()==p
            out.add(Q);stats[p]+=1
    print('quadratic orbit ranks',sorted(ranks.items()))
    print('cubic generation',sorted(stats.items()),'unique',len(out))
    assert stats=={16:40,20:432,21:170,22:418} and len(out)==1060
    return out

def main(path):
    words={tuple(int(a,16) for a in l.split()[2:]) for l in Path(path).read_text().splitlines()}
    assert len(words)==2642
    reps=orbits(words)
    assert len(reps)==22
    Q=cubics(reps);stats=Counter()
    for a,b in Q:
        S=support(a,b,7);r=affine_rank(S,7)
        assert r<=7
        split_obstruction(S,7,4)
        stats[len(S),r]+=1
    print('cubic ranks and quartic outside-support tests',sorted(stats.items()))
    assert stats=={(16,5):40,(20,6):432,(21,6):170,(22,6):418}
    print('PASS: cubic affine rank <=7 and quartic affine rank <=7 at weights16..23')

if __name__=='__main__':main(sys.argv[1])
