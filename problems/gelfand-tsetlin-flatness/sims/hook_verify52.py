"""Exact all-degree hook-sector certificate for k=6,7. Python stdlib only."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product, combinations_with_replacement
from functools import lru_cache
from math import factorial, prod, gcd

DATA = {
 (4,1,1): [((0,0,1,1,0),(1,1,1,1,1,2),33),((0,0,1,0,1),(1,1,1,1,1,3),26),((0,0,0,2,0),(1,1,1,1,2,2),17),((0,0,0,1,1),(1,1,1,1,1,4),33),((0,2,0,0,1),(1,1,1,1,2,3),41),((0,0,0,0,2),(1,1,1,1,1,5),33)],
 (5,1,1): [((0,0,1,0,1,0),(1,1,1,1,1,1,2),147),((0,0,1,0,0,1),(1,1,1,1,1,1,3),147),((0,0,0,1,1,0),(1,1,1,1,1,2,2),153),((0,0,0,1,0,1),(1,1,1,1,1,1,4),147),((0,0,0,0,2,0),(1,1,1,1,1,2,3),152),((0,0,0,0,1,1),(1,1,1,1,1,1,5),147),((1,2,0,0,0,1),(1,1,1,1,1,2,4),152),((0,0,0,0,0,2),(1,1,1,1,1,1,6),147)],
 (4,1,1,1): [((0,0,0,2,0,0),(1,1,1,1,1,1,2),153),((0,0,0,1,1,0),(1,1,1,1,1,1,3),153),((1,0,1,0,1,0),(1,1,1,1,1,2,2),41),((0,0,0,1,0,1),(1,1,1,1,1,1,4),153),((0,0,0,0,2,0),(1,1,1,1,1,2,3),153),((1,0,1,0,0,1),(1,1,1,1,1,2,3),41),((0,0,0,0,1,1),(1,1,1,1,1,1,5),153),((0,1,1,0,0,1),(1,1,1,1,1,3,3),881),((0,3,0,0,0,1),None,(5,7)),((0,0,0,0,0,2),(1,1,1,1,1,1,6),153)]
}

def cyc(p):
    seen=set();out=[]
    for i in range(len(p)):
        if i not in seen:
            j=i;block=[]
            while j not in seen:
                seen.add(j);block.append(j);j=p[j]
            out.append(tuple(block))
    return out

@lru_cache(None)
def char(mu,typ):
    l=len(mu);target=tuple(mu[i]+l-i-1 for i in range(l));out=0
    for a in product(range(l),repeat=len(typ)):
        sums=[0]*l
        for i,v in zip(a,typ):sums[i]+=v
        delta=tuple(t-s for t,s in zip(target,sums))
        if sorted(delta)==list(range(l)):
            out+=(-1)**sum(delta[i]<delta[j] for i in range(l) for j in range(i+1,l))
    return out

def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def minus(a,b):return tuple(x-y for x,y in zip(a,b))
def lcm(a,b):return tuple(max(x,y) for x,y in zip(a,b))
def divides(a,b):return all(x<=y for x,y in zip(a,b))
def degree(a):return sum(i*v for i,v in enumerate(a,1))
def lead(A):return max(A,key=lambda a:a[::-1])
def addmul(A,B,c,shift):
    for b,d in B.items():
        a=plus(b,shift);A[a]=A.get(a,F(0))+c*d
        if not A[a]:del A[a]
def mul(A,B):
    out=defaultdict(F)
    for a,c in A.items():
        for b,d in B.items():out[plus(a,b)]+=c*d
    return {a:c for a,c in out.items() if c}

def polyprod(factors,Z):
    a={Z:F(1)}
    for b in factors:a=mul(a,b)
    return a

def reduce(A,G):
    A=A.copy();out={}
    while A:
        m=lead(A);c=A[m]
        for g,B in G.items():
            if divides(g,m):addmul(A,B,-c,minus(m,g));break
        else:out[m]=A.pop(m)
    return out

def verify(mu,steps):
    k=sum(mu);v=k-1;Z=(0,)*v;N=factorial(k)
    assert mu[1:]==(1,)*(len(mu)-1)
    def smooth(n):
        n=abs(n)
        while n>1 and gcd(n,N)>1:n//=gcd(n,N)
        return n==1
    def unit(c):return smooth(c.numerator) and smooth(c.denominator)
    P=list(permutations(range(k)));CY=[cyc(p) for p in P]
    inv=[tuple(p.index(i) for i in range(k)) for p in P]
    C={p:char(mu,tuple(sorted(map(len,c)))) for p,c in zip(P,CY)}
    # Symbolic arcs (1,...,1,j): coefficients of p_{j+c} times low p_i.
    R=[Counter() for _ in range(k)]
    for s,blocks in zip(P,CY):
        mark=next(b for b in blocks if v in b);off=len(mark)-1
        m=tuple(sum(len(b)==i for b in blocks if b!=mark) for i in range(1,k))
        R[off][m]+=C[s]
    d=R[v][Z];assert d==(-1)**(len(mu)-1)*factorial(v) and unit(F(d))
    assert all(not c or m==Z for m,c in R[v].items())
    A=[{m:F(-c,d) for m,c in r.items() if c} for r in R[:v]]
    assert all(degree(m)==v-i for i,a in enumerate(A) for m in a)
    maxn=max(degree(m) for m,_,_ in steps)
    Q=[None]+[{tuple(int(i==j) for i in range(1,k)):F(1)} for j in range(1,k)]
    for n in range(k,maxn+1):
        a={}
        for i,b in enumerate(A):addmul(a,mul(b,Q[n-v+i]),F(1),Z)
        Q.append(a)
    G={};history=[];last_arc=None
    for m,arcs,row in steps:
        if arcs is not None:
            assert len(arcs)==k and min(arcs)>0 and sum(arcs)==degree(m) and 0<=row<len(P)
            if arcs!=last_arc:oldG=G.copy();last_arc=arcs
            tau=P[row];rel=Counter()
            for i,blocks in zip(inv,CY):
                c=C[tuple(tau[j] for j in i)]
                if c:rel[tuple(sorted(sum(arcs[j] for j in b) for b in blocks))]+=c
            a={}
            for t,c in rel.items():
                if c:addmul(a,reduce(polyprod([Q[i] for i in t],Z),oldG),F(c),Z)
        else:
            x,y=(history[i] for i in row);m0=lcm(x,y);a={}
            addmul(a,G[x],F(1),minus(m0,x));addmul(a,G[y],F(-1),minus(m0,y))
            last_arc=None
        a=reduce(a,G);assert a and lead(a)==m and unit(a[m]),(mu,m,lead(a) if a else None,a.get(m))
        c=a[m];a={b:q/c for b,q in a.items()};assert all(smooth(q.denominator) and degree(b)==degree(m) for b,q in a.items())
        assert m not in G;G[m]=a;history.append(m)
        print(mu,'pivot',m,'unit',c)
    # Exact Hilbert numerator: inclusion-exclusion over lcm lattice.
    L={Z:1}
    for g in G:
        B=L.copy()
        for m,c in L.items():
            b=lcm(m,g);B[b]=B.get(b,0)-c
        L={m:c for m,c in B.items() if c}
    num=Counter()
    for m,c in L.items():num[degree(m)]+=c
    # Noncontainment: length <=r OR width <=s; intersection rectangle.
    r=len(mu)-1;s=mu[0]-1;expected=Counter()
    def term(c,shift,skip):
        a=Counter({shift:c})
        for i in range(skip+1,k):
            b=a.copy()
            for j,u in a.items():b[j+i]-=u
            a=b
        expected.update(a)
    term(1,0,r);term(1,0,s)
    for w in combinations_with_replacement(range(s+1),r):term(-1,sum(w),0)
    assert all(num[i]==expected[i] for i in num.keys()|expected.keys()),(mu,num,expected)
    print(mu,'EXACT ALL-DEGREE HILBERT IDENTITY',dict(sorted((i,c) for i,c in num.items() if c)))
    return {i:c for i,c in num.items() if c}

if __name__=='__main__':
    for mu,steps in DATA.items():verify(mu,steps)
    print('All three hook certificates passed.')
