"""Exact certificate for all tournament targets of orders 6 and 7.
Python 3 standard library. No heuristic search or external isomorphism package.
"""
from itertools import permutations, combinations
from functools import lru_cache

PAL = (7, 11, 19, 23, 31)
CIR = ((11,1),(13,1),(13,5),(17,5),(19,5),(25,141))


def bits(s):
    while s:
        b=s&-s
        yield b.bit_length()-1
        s^=b


def adjacency(mask, n):
    A=[0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if mask>>k&1: A[i]|=1<<j
        else: A[j]|=1<<i
    return tuple(A)


def mask_of(A,S):
    return sum((A[i]>>j&1)<<k for k,(i,j) in enumerate(combinations(S,2)))


def class_table(n):
    pairs=list(combinations(range(n),2))
    idx={e:k for k,e in enumerate(pairs)}
    maps=[]
    for p in permutations(range(n)):
        sign=0; dest=[]
        for k,(i,j) in enumerate(pairs):
            x,y=p[i],p[j]
            if x>y:
                x,y=y,x; sign|=1<<k
            dest.append(idx[x,y])
        maps.append((sign,dest))
    cl=[-1]*(1<<len(pairs)); reps=[]
    for a in range(len(cl)):
        if cl[a]>=0: continue
        label=len(reps); reps.append(a)
        for sign,dest in maps:
            b=sign^sum((a>>j&1)<<i for i,j in enumerate(dest))
            assert cl[b] in (-1,label)
            cl[b]=label
    assert min(cl)==0 and max(cl)==len(reps)-1
    return cl,reps


def circulant(n,R):
    R=set(R)
    assert 0 not in R and len(R)==(n-1)//2
    assert R.isdisjoint({(-r)%n for r in R})
    return tuple(sum(1<<j for j in range(n) if (j-i)%n in R) for i in range(n))


def paley(q):
    return circulant(q,{i*i%q for i in range(1,q)})


def signed_circulant(q,mask):
    return circulant(q,{d if mask>>(d-1)&1 else q-d for d in range(1,(q+1)//2)})


def flip(A,i,j):
    B=list(A);B[i]^=1<<j;B[j]^=1<<i
    return tuple(B)


def finite_saturated(A,k,cl,arc_transitive=False):
    n=len(A)
    if n<k: return set()
    # Translations put some vertex of any induced target at vertex 0.
    before={cl[mask_of(A,(0,)+s)] for s in combinations(range(1,n),k-1)}
    # In a Paley tournament every arc normalizes to 0->1; in a general
    # circulant every arc normalizes to 0->d for one d in N+(0).
    ds=(1,) if arc_transitive else tuple(bits(A[0]))
    ans=None
    for d in ds:
        B=flip(A,0,d)
        others=[i for i in range(n) if i not in (0,d)]
        after={cl[mask_of(B,(0,d)+s)] for s in combinations(others,k-2)}
        ans=(after-before) if ans is None else ans&after
    return ans


def partitions(S):
    if not S:
        yield ();return
    x,*rest=S
    for P in partitions(rest):
        yield ((x,),)+P
        for i in range(len(P)):
            yield P[:i]+((x,)+P[i],)+P[i+1:]


def uniform_between(A,P):
    return all(all((A[i]>>j&1)==(A[a[0]]>>b[0]&1) for i in a for j in b)
               for a,b in combinations(P,2))


def quotient(A,P):
    return tuple(sum((A[a[0]]>>b[0]&1)<<j for j,b in enumerate(P) if i!=j)
                 for i,a in enumerate(P))


def embeds(Q,A,root=None):
    # Exact induced embedding by branching on the smallest current domain.
    m=len(Q);n=len(A);U=(1<<n)-1
    I=tuple(U^(1<<i)^A[i] for i in range(n))
    domains=[U]*m
    if root is not None:
        i,j,u,v=root
        assert i!=j and u!=v
        domains[i]=1<<u;domains[j]=1<<v
    def search(D,remaining):
        if not remaining: return True
        i=min(remaining,key=lambda i:D[i].bit_count())
        rest=[j for j in remaining if j!=i]
        for u in bits(D[i]):
            nd=D[:]
            for j in rest:
                nd[j]&=A[u] if Q[i]>>j&1 else I[u]
                if not nd[j]: break
            else:
                if search(nd,rest): return True
        return False
    return search(domains,list(range(m)))


def lex_witness(A,B):
    # L(B): eventually periodic countable lexicographic sequences.
    S=tuple(range(len(A)))
    @lru_cache(None)
    def age(D,s):
        if len(s)<=1: return True
        for P in partitions(s):
            if 2<=len(P)<=len(B) and uniform_between(D,P):
                if all(age(D,tuple(sorted(p))) for p in P) and embeds(quotient(D,P),B):
                    return True
        return False
    if age(A,S):return None
    for u,w in combinations(S,2):
        F=flip(A,u,w)
        if not (F[u]>>w&1):u,w=w,u
        for P in partitions(S):
            if not 2<=len(P)<=len(B):continue
            i=next(i for i,p in enumerate(P) if u in p)
            j=next(i for i,p in enumerate(P) if w in p)
            if i==j or not uniform_between(F,P):continue
            if all(age(F,tuple(sorted(p))) for p in P) and embeds(quotient(F,P),B,(i,j,0,1)):
                return (u,w,P)
    return None


def transitive(A):
    return all(not ((A[i]>>j&1)==(A[j]>>k&1)==(A[k]>>i&1))
               for i,j,k in combinations(range(len(A)),3))


def solve(k):
    cl,reps=class_table(k)
    assert len(reps)=={6:56,7:456}[k]
    solved={}
    for q in PAL:
        for i in finite_saturated(paley(q),k,cl,True):solved.setdefault(i,("Paley",q))
    for q,m in CIR:
        for i in finite_saturated(signed_circulant(q,m),k,cl):solved.setdefault(i,("circulant",q,m))
    finite_count=len(solved)
    for i,m in enumerate(reps):
        if i in solved:continue
        A=adjacency(m,k)
        for u,w in combinations(range(k),2):
            if transitive(flip(A,u,w)):
                assert not transitive(A)
                solved[i]=("rational order",u,w);break
    rational_count=len(solved)-finite_count
    for i,m in enumerate(reps):
        if i in solved:continue
        A=adjacency(m,k)
        for q in (3,7,11,19,23):
            witness=lex_witness(A,paley(q))
            if witness is not None:
                solved[i]=("lexicographic Paley",q,witness);break
    missing=set(range(len(reps)))-set(solved)
    assert not missing, [(i,reps[i]) for i in sorted(missing)]
    print(f"Order {k}: {len(reps)} classes; finite {finite_count}; rational {rational_count}; lex {len(solved)-finite_count-rational_count}; ALL PASS",flush=True)
    return reps,solved


def t7_witness():
    A=signed_circulant(25,141)
    orders={1:[1,21,0,15,16,4,19],3:[3,11,6,0,1,4,19],4:[4,2,17,5,0,20,18],8:[5,8,6,21,9,24,0],13:[9,24,12,13,2,0,3],14:[11,24,14,12,2,0,15],15:[2,15,10,5,0,3,18],16:[2,16,17,5,6,0,20],18:[2,17,5,18,6,21,0],19:[6,19,9,7,22,10,0],20:[2,17,5,6,20,21,0],23:[7,22,10,23,11,0,1]}
    assert set(orders)==set(bits(A[0]))
    @lru_cache(None)
    def t(s):
        return 0 if not s else 1+max(t(s&A[v]) for v in bits(s))
    assert t(A[0])==5  # vertex-transitive, hence transitive number 6
    for d,order in orders.items():
        B=flip(A,0,d)
        assert len(set(order))==7 and all(B[i]>>j&1 for i,j in combinations(order,2))
    print("Explicit T7 circulant: all 12 arc classes PASS",flush=True)


if __name__=="__main__":
    t7_witness()
    for k in (6,7):solve(k)
