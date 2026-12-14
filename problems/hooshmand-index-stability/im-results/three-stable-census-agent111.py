#!/usr/bin/env python3
"""Independent exact check of the finite k=3 classification of A35.

Central C2 extensions use a spanning-tree section gauge, not a basis
of cocycles modulo coboundaries. Maximal independent sets are enumerated
as maximal cliques of the complementary graph via Bron--Kerbosch.
"""
from itertools import product, permutations
from collections import Counter
import math, random

def cyclic(n):
    return tuple(tuple((a+b)%n for b in range(n)) for a in range(n))

def direct(A,B):
    n=len(B)
    return tuple(tuple(A[x//n][y//n]*n+B[x%n][y%n]
                       for y in range(len(A)*n)) for x in range(len(A)*n))

def cyclic_action(m,n,a):
    return tuple(tuple(((x//n+pow(a,x%n,m)*(y//n))%m)*n+(x+y)%n
                       for y in range(m*n)) for x in range(m*n))

def vector_action(p,d,n,act):
    V=list(product(range(p),repeat=d))
    idx={v:i for i,v in enumerate(V)}
    pw=[V]
    for _ in range(1,n): pw.append([act(v) for v in pw[-1]])
    assert [act(v) for v in pw[-1]]==V
    return tuple(tuple(idx[tuple((a+b)%p for a,b in
                          zip(V[x//n],pw[x%n][y//n]))]*n+(x+y)%n
                       for y in range(len(V)*n)) for x in range(len(V)*n))

def Q8():
    return tuple(tuple(((x//2+(-1)**(x%2)*(y//2)+2*(x%2)*(y%2))%4)*2
                       +(x+y)%2 for y in range(8)) for x in range(8))

def heis3():
    V=list(product(range(3),repeat=3)); idx={v:i for i,v in enumerate(V)}
    return tuple(tuple(idx[((a+x)%3,(b+y)%3,(c+z+a*y)%3)]
                       for x,y,z in V) for a,b,c in V)

def bfs(T,a,b):
    order=[0]; seen={0}
    for v in order:
        for t in (a,b):
            w=T[v][t]
            if w not in seen:
                order.append(w);seen.add(w)
    return order

def genpairs(T):
    n=len(T)
    if any(len(bfs(T,a,a))==n for a in range(1,n)):return []
    return [(a,b) for a in range(1,n) for b in range(1,n)
            if a!=b and len(bfs(T,a,b))==n]

def canon(T,ps=None):
    if ps is None:ps=genpairs(T)
    def model(a,b):
        order=bfs(T,a,b); pos={v:i for i,v in enumerate(order)}
        return tuple(tuple(pos[T[x][y]] for y in order) for x in order)
    return min(model(a,b) for a,b in ps)

def gauge_extensions(T):
    n=len(T); a,b=genpairs(T)[0]; k=(n-1)**2
    def var(x,y):
        return 0 if not x or not y else 1<<((x-1)*(n-1)+y-1)
    equations=[var(x,y)^var(T[x][y],z)^var(y,z)^var(x,T[y][z])
               for x in range(1,n) for y in range(1,n) for z in range(1,n)]
    # Select a section by lifting each BFS spanning-tree path. Any central
    # extension admits such a section, so the added gauge constraints
    # cannot remove an isomorphism class.
    seen={0}; order=[0]
    for x in order:
        for t in (a,b):
            y=T[x][t]
            if y not in seen:
                seen.add(y);order.append(y);equations.append(var(x,t))
    # RREF with LOWEST pivot; update earlier rows to clear each new pivot.
    R={}
    for v in equations:
        for p in sorted(R):
            if (v>>p)&1:v^=R[p]
        if not v:continue
        p=(v&-v).bit_length()-1
        for j in R:
            if (R[j]>>p)&1:R[j]^=v
        R[p]=v
    free=[j for j in range(k) if j not in R]
    for bits in range(1<<len(free)):
        v=sum(((bits>>i)&1)<<j for i,j in enumerate(free))
        for p,row in R.items():
            if (v&row).bit_count()%2:v^=1<<p
        assert all(not ((v&e).bit_count()%2) for e in equations)
        def f(x,y):
            return int(bool(v&var(x,y)))
        E=tuple(tuple(2*T[x//2][y//2]+((x+y+f(x//2,y//2))%2)
                      for y in range(2*n)) for x in range(2*n))
        # Verify group table literally as well as solving the equations.
        assert all(E[0][i]==E[i][0]==i for i in range(2*n))
        assert all(len(set(row))==2*n for row in E)
        assert all(E[E[x][y]][z]==E[x][E[y][z]]
                   for x in range(2*n) for y in range(2*n) for z in range(2*n))
        yield E

def neighborhoods(T,A,left=False):
    n=len(T); inv=[T[x].index(0) for x in range(n)]
    if left:
        D={T[a][inv[b]] for a in A for b in A}
        return tuple(sum(1<<T[v][d] for d in D) for v in range(n))
    D={T[inv[a]][b] for a in A for b in A}
    return tuple(sum(1<<T[d][v] for d in D) for v in range(n))

def sizes(N):
    n=len(N); full=(1<<n)-1; comp=[full^r for r in N]
    ans=set()
    def go(p,x,k):
        if len(ans)>1:return
        if not (p|x):ans.add(k);return
        # Standard Bron--Kerbosch with maximum intersection pivot.
        px=p|x
        pivot=max((i for i in range(n) if (px>>i)&1),
                  key=lambda i:(p&comp[i]).bit_count())
        cand=p&~comp[pivot]
        while cand:
            b=cand&-cand; i=b.bit_length()-1; cand^=b
            go(p&comp[i],x&comp[i],k+1)
            p^=b;x|=b
            if len(ans)>1:return
    go(full,0,0)
    assert ans
    return ans

def stable(T,full=False):
    for a in range(1,len(T)):
        for b in range(a+1,len(T)):
            A=(0,a,b); s=sizes(neighborhoods(T,A))
            if len(s)!=1:return False
            if full and sizes(neighborhoods(T,A,True))!=s:return False
    return True

def check_census():
    parents=[direct(cyclic(2),cyclic(2))]
    expected=[
        [direct(cyclic(4),cyclic(2)),cyclic_action(4,2,3),Q8()],
        [vector_action(2,2,4,lambda v:(v[1],v[0])),
         cyclic_action(4,4,3),cyclic_action(8,2,3)],
        []]
    expected_counts=[[(8,7,7)],[(4,3,3),(8,7,2),(8,7,5)],
                     [(4,3,0),(8,7,0),(16,15,0)]]
    for n,wanted,wcounts in zip((8,16,32),expected,expected_counts):
        survived=set(); counts=[]
        for T in parents:
            c=[0,0,0]
            for E in gauge_extensions(T):
                c[0]+=1
                ps=genpairs(E)
                if not ps:continue
                c[1]+=1
                if stable(E):c[2]+=1;survived.add(canon(E,ps))
            counts.append(tuple(c))
        assert sorted(counts)==sorted(wcounts),(n,counts)
        assert survived=={canon(T) for T in wanted}
        assert all(stable(T,True) for T in survived)
        parents=sorted(survived)
        print("order",n,"section-gauge counts",sorted(counts),
              "stable types",len(parents),flush=True)
    for n in (3,4,5,6,7,8,11):assert stable(cyclic(n),True)
    assert stable(cyclic_action(3,2,2),True)
    print("C3,C4,C5,C6,C7,C8,C11,S3 all four indices PASS")

def check_ab():
    cases=[(4,4),(8,2),(6,2),(6,3),(5,5),(7,7),(11,11)]
    for m,n in cases:
        T=direct(cyclic(m),cyclic(n))
        ans=sizes(neighborhoods(T,(0,n,1)))
        assert len(ans)==2
        print("abelian witness",m,n,sorted(ans))
    assert stable(direct(cyclic(3),cyclic(3)),True)

def check_small():
    S3=cyclic_action(3,2,2)
    for T,a,b in [(heis3(),3,9),(direct(S3,cyclic(2)),2,5),
                  (direct(S3,cyclic(3)),3,7),(cyclic_action(3,4,2),1,4),
                  (vector_action(3,2,4,lambda v:(-v[1]%3,v[0])),1,4)]:
        s=sizes(neighborhoods(T,(0,a,b)))
        assert len(s)==2
        print("small witness",len(T),a,b,sorted(s))

# Large semidirect groups: direct left products of the seven elements
# A^-1 A, with vectors in base-p digit coordinates. No full n^2 table.
def module_neighborhoods(p,r,coeff):
    d=len(coeff); n=p**d
    digits=[tuple((v//p**j)%p for j in range(d)) for v in range(n)]
    def encode(v):return sum((a%p)*p**j for j,a in enumerate(v))
    def add(x,y):return encode(a+b for a,b in zip(digits[x],digits[y]))
    def neg(x):return encode(-a for a in digits[x])
    def act(v):
        a=digits[v]
        return encode((a[j-1] if j else 0)-a[-1]*coeff[j] for j in range(d))
    pw=[list(range(n))]
    for _ in range(1,r):pw.append([act(v) for v in pw[-1]])
    assert [act(v) for v in pw[-1]]==pw[0]
    assert act(1)!=1 and d==next(j for j in range(1,r) if pow(p,j,r)==1)
    def mul(x,y):
        v,i=divmod(x,r);w,j=divmod(y,r)
        return add(v,pw[i][w])*r+(i+j)%r
    def inv(x):
        v,i=divmod(x,r); j=(-i)%r
        return pw[j][neg(v)]*r+j
    A=(0,r,1)
    D={mul(inv(a),b) for a in A for b in A}
    N=[{mul(t,x) for t in D} for x in range(n*r)]
    assert all(x in N[y] for x,nb in enumerate(N) for y in nb)
    return N

def greedy(N,order):
    dominated=set(); S=set()
    for x in order:
        if x not in dominated:S.add(x);dominated.update(N[x])
    assert len(dominated)==len(N)
    assert all(N[x]&S=={x} for x in S)
    return len(S)

def check_modules():
    cases=[(2,3,[1,1]),(2,5,[1]*4),(2,7,[1,1,0]),(2,11,[1]*10),
           (3,5,[1]*4),(3,7,[1]*6),(3,11,[2,2,1,2,0]),
           (5,2,[1]),(7,2,[1]),(7,3,[5]),(11,2,[1]),(11,5,[8])]
    # Independently search deterministic affine orderings and reversals.
    for p,r,c in cases:
        N=module_neighborhoods(p,r,c); n=len(N); found={}
        for step in range(1,min(n,6)):
            if math.gcd(step,n)!=1:continue
            for shift in range(min(n,3)):
                for sign in (1,-1):
                    a=greedy(N,((shift+sign*step*j)%n for j in range(n)))
                    found.setdefault(a,(step,shift,sign))
                    if len(found)>1:break
                if len(found)>1:break
            if len(found)>1:break
        # A deterministic shuffled ordering is still a literal finite witness.
        if len(found)==1:
            for seed in range(100):
                order=list(range(n));random.Random(seed).shuffle(order)
                a=greedy(N,order);found.setdefault(a,("shuffle",seed))
                if len(found)>1:break
        assert len(found)>1,(p,r,found)
        print("module witness",p,r,n,sorted(found.items()),flush=True)
if __name__=="__main__":
    check_census()
    check_ab()
    check_small()
    check_modules()
    print("Independent finite group census PASS")
