"""Generate bounded-deficiency projected skeletons from port-labelled trees.
The structural theorem reduces ell<=3 to the seed cases listed below.
This generator uses only the standard library.
"""
from itertools import product, permutations, combinations
from functools import lru_cache
import sys

def dist(a,b):return sum(x!=y for x,y in zip(a,b))
def valid(T):
    p=len(T[0]);S=len(T)
    if len(set(T))!=S:return False
    if not all(sum(1<<(p-dist(a,b)) for b in T if b!=a)==1<<p for a in T):return False
    return all(any(len({x,y,z})==3 for x,y,z in zip(a,b,c)) for a,b,c in combinations(T,3))

def orbit(T):
    p=len(T[0]);out=set()
    # Normalize any distinguished word to zero. Other two colors may swap.
    orders=list(permutations(range(p)))
    for t in T:
        U=[tuple((x-y)%3 for x,y in zip(w,t)) for w in T]
        for flips in product((1,2),repeat=p):
            V=[tuple(x*f%3 for x,f in zip(w,flips)) for w in U]
            for order in orders:
                out.add(tuple(sorted(tuple(w[i] for i in order) for w in V)))
    return out

def normalized_census(p,S):
    # Independent small binary-box traversal: all cells of A_0, MRV.
    W=list(product(range(3),repeat=p));P=1<<p
    def cell(w):
        return sum(1<<i for i in range(P) if all(x==0 or x!=1+(i>>j&1) for j,x in enumerate(w)))
    masks=[cell(w) for w in W]
    inc=[[i for i,m in enumerate(masks) if i and m>>j&1] for j in range(P)]
    def rainbow(a,b,c):return any(len({x,y,z})==3 for x,y,z in zip(W[a],W[b],W[c]))
    def dfs(T,R,C):
        if not R:
            if len(T)==S:yield tuple(W[t] for t in T)
            return
        if len(T)>=S or len(T)+R.bit_count()<S:return
        j=min((i for i in range(P) if R>>i&1),key=lambda i:sum(t in C for t in inc[i]))
        for t in inc[j]:
            if t not in C:continue
            D={u for u in C if not masks[u]&masks[t] and all(rainbow(v,t,u) for v in T if v)}
            yield from dfs(T+[t],R^masks[t],D)
    yield from dfs([0],(1<<P)-1,set(range(1,len(W))))

@lru_cache(None)
def seeds(maxk):
    out={0:[((0,),(1,),(2,))]}
    specs=[(1,3,6,8),(2,4,8,192),(3,4,9,8),(3,5,10,2320)]
    for k,p,S,count in specs:
        if k>maxk:continue
        T=list(normalized_census(p,S));seen=set();C=[]
        assert len(T)==count,(k,p,S,len(T))
        for t in T:
            t=tuple(sorted(t))
            if t not in seen:
                O=orbit(t);seen.update(O);C.append(min(O))
        out.setdefault(k,[]).extend(sorted(C))
        print('seed deficiency',k,'dimension',p,'normalized',len(T),'isomorphism classes',len(C),file=sys.stderr)
    return out

def rootcode(A,v,parent=-1):
    return '('+''.join(sorted(rootcode(A,u,v) for u in A[v] if u!=parent))+')'
def treecode(A):return min(rootcode(A,v) for v in range(len(A)))
@lru_cache(None)
def trees(n):
    if n==1:return (((),),)
    out={}
    for A in trees(n-1):
        for v in range(n-1):
            B=[list(x) for x in A]+[[v]];B[v].append(n-1)
            B=tuple(tuple(sorted(x)) for x in B)
            out.setdefault(treecode(B),B)
    return tuple(out.values())

def encode(A,Ts,ports):
    # For every surviving port, follow the path from each other seed vertex.
    n=len(A);path={}
    for v in range(n):
        Q=[(u,v,u) for u in A[v]]
        while Q:
            u,par,first=Q.pop();path[v,u]=first
            Q.extend((w,u,first) for w in A[u] if w!=par)
    W=[]
    for v,T in enumerate(Ts):
        for i,t in enumerate(T):
            if i in ports[v].values():continue
            W.append(sum((t if w==v else Ts[w][ports[w][path[w,v]]]
                          for w in range(n)),()))
    return tuple(sorted(W))

def partitions(k,lo=1):
    if k==0:yield ()
    for t in range(lo,k+1):
        for u in partitions(k-t,t):yield (t,)+u

def make(p,k):
    S=SEEDS
    out=set()
    for special in partitions(k):
      for seeds0 in product(*(S[t] for t in special)):
        L=p-sum(len(T[0]) for T in seeds0)
        if L<0:continue
        n=L+len(special)
        if n<1:continue
        for A in trees(n):
            for places in permutations(range(n),len(special)):
                Ts=[S[0][0]]*n
                for v,T in zip(places,seeds0):Ts[v]=T
                if any(len(A[v])>len(Ts[v]) for v in range(n)):continue
                choices=[([tuple(range(len(A[v])))] if len(Ts[v])==3 else permutations(range(len(Ts[v])),len(A[v]))) for v in range(n)]
                for picks in product(*choices):
                    ports=[dict(zip(A[v],picks[v])) for v in range(n)]
                    T=encode(A,Ts,ports)
                    assert len(T)==p+k+2 and all(len(w)==p for w in T)
                    assert all(len({w[i] for w in T})==3 for i in range(p))
                    # Shift a word to zero for a cheap labelled normalization.
                    t=T[0];U=tuple(sorted(tuple((x-y)%3 for x,y in zip(w,t)) for w in T))
                    out.add(U)
    return sorted(out)

def number(w):
    z=0
    for x in w:z=z*3+x
    return z

if __name__=='__main__':
    cap=int(sys.argv[1]) if len(sys.argv)>1 else 8
    assert cap in (7,8)
    maxp=cap+2
    SEEDS=seeds(maxp-7)
    for p in range(7,maxp+1):
        for k in range(maxp-p+1):
            W=make(p,k)
            print('projected dimension',p,'deficiency',k,'representations',len(W),file=sys.stderr)
            for T in W:
                assert valid(T)
                print(p,len(T),*(number(w) for w in T))
