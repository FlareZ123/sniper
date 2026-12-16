"""Exact diagnostics for two shelling-order theorems; no external solver."""
from itertools import combinations
import random, math, sys, time

def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l

def masks(n,r):
    return [sum(1<<j for j in c) for c in combinations(range(n),r)]

def conn(g,s):
    if not s:return False
    reach=s&-s;q=reach
    while q:
        l=q&-q;q^=l;x=l.bit_length()-1
        t=g[x]&s&~reach;q|=t;reach|=t
    return reach==s

def compmax(g,s):
    best=0
    while s:
        reach=s&-s;q=reach
        while q:
            l=q&-q;q^=l;x=l.bit_length()-1
            t=g[x]&s&~reach;q|=t;reach|=t
        best=max(best,reach.bit_count());s^=reach
    return best

def check_lq(order,n):
    """For each later generator, all earlier ones hit a singleton witness."""
    m=len(order);pos={x:i for i,x in enumerate(order)}
    assert len(pos)==m
    incidence=[0]*n
    for i,B in enumerate(order):
        for v in bits(B):incidence[v]|=1<<i
    full=(1<<n)-1
    for i,B in enumerate(order):
        cover=0
        for x in bits(full^B):
            bx=B|(1<<x)
            if any(pos.get(bx^(1<<y),m)<i for y in bits(B)):
                cover|=incidence[x]
        prefix=(1<<i)-1
        if cover&prefix!=prefix:
            bad=(prefix&~cover); j=(bad&-bad).bit_length()-1
            return False,(order[j],B)
    return True,None

def local_clique(h):
    n=len(h)
    for u,v in combinations(range(n),2):
        C=h[u]&h[v]
        if not (h[u]>>v&1):
            if C.bit_count()>1:return False
        elif any(C&~(h[x]|(1<<x)) for x in bits(C)):return False
    return True

def triangle(h,s):
    return any(h[u]&h[v]&s for u,v in combinations(bits(s),2) if h[u]>>v&1)

def local_clique_order(h,r):
    n=len(h);full=(1<<n)-1
    assert local_clique(h) and r>=4
    g=[full^(1<<i)^h[i] for i in range(n)]
    groups=[[],[],[]]
    for B in masks(n,r):
        if not conn(g,B):continue
        common=full
        for x in bits(B):common&=h[x]
        group=2 if common else (1 if any(all(((B^(1<<z))&~(h[x]|(1<<x)))==0 for x in bits(B^(1<<z))) for z in bits(B)) else 0)
        groups[group].append(B)
    # masks() uses lex order of sorted vertex tuples.
    return groups[0]+groups[1]+groups[2]

def random_local_clique(n,rng):
    # Start with disjoint cliques, then greedily add edges preserving induced-(C4,diamond)-freeness.
    h=[0]*n
    if rng.random()<.7:
        k=0
        while k<n:
            j=min(n,k+rng.randrange(1,5))
            for u,v in combinations(range(k,j),2):
                h[u]|=1<<v;h[v]|=1<<u
            k=j
    E=list(combinations(range(n),2));rng.shuffle(E)
    for u,v in E:
        if h[u]>>v&1 or rng.random()<.25:continue
        h[u]|=1<<v;h[v]|=1<<u
        if not local_clique(h):h[u]^=1<<v;h[v]^=1<<u
    assert local_clique(h)
    return h

def anchored_key(g,B,K):
    assert K and B&K==K and conn(g,K) and conn(g,B)
    prefix=K;key=[]
    while prefix!=B:
        N=0
        for u in bits(prefix):N|=g[u]
        cand=B&~prefix&N
        assert cand
        x=(cand&-cand).bit_length()-1
        key.append(x);prefix|=1<<x
    return tuple(key)

def extension_order(g,r,K,U,base):
    n=len(g);full=(1<<n)-1;R=full^U
    assert K&U==K and K
    assert all(not(g[v]&R) for v in bits(U^K))
    assert all((g[v]&K)==K^(1<<v) for v in bits(K))
    C=[B for B in masks(n,r) if conn(g,B)]
    assert set(base)=={B for B in C if B&U==B}
    tail=[B for B in C if B&R]
    for B in tail:assert B&K
    def key(B):
        L=B&K
        return ((B&R).bit_count(),-L.bit_count(),tuple(bits(L)),anchored_key(g,B&U,L),anchored_key(g,B&(R|K),L))
    return base+sorted(tail,key=key)

def gapfree(g,C,r):
    full=(1<<len(g))-1
    for B in C:
        N=0
        for v in bits(B):N|=g[v]
        if compmax(g,full&~(B|N))>=r:return False
    return True

def greedy_lq(C,n):
    # deterministic forward search; only successful orders used as certificates.
    full=(1<<n)-1;P=set();out=[];R=set(C)
    while R:
        for B in sorted(R):
            W=0
            for x in bits(full^B):
                bx=B|(1<<x)
                if any((bx^(1<<y)) in P for y in bits(B)):W|=1<<x
            if all(A&W for A in out):break
        else:return None
        R.remove(B);P.add(B);out.append(B)
    return out

def diag_c4(seed=31,count=30):
    rng=random.Random(seed);nc=ng=tri=0;t=time.monotonic()
    for n in range(6,14):
        for z in range(count):
            h=random_local_clique(n,rng);ng+=1;tri+=triangle(h,(1<<n)-1)
            for r in range(4,min(n,7)+1):
                O=local_clique_order(h,r);assert check_lq(O,n)==(True,None),(n,r,h,check_lq(O,n))
                nc+=1
    print('induced-(C4,diamond)-free theorem PASS',ng,'graphs',tri,'with triangles',nc,'(graph,r) instances',round(time.monotonic()-t,2),'seconds',flush=True)

def diag_clique(seed=31,count=500):
    rng=random.Random(seed);passed=0;skips=0;t=time.monotonic()
    for z in range(count):
        k=rng.randrange(1,5);a=rng.randrange(1,5);b=rng.randrange(1,5);n=k+a+b
        K=(1<<k)-1;U=(1<<(k+a))-1;R=((1<<n)-1)^U
        g=[0]*n
        for u,v in combinations(range(n),2):
            if (K>>u&1 and K>>v&1) or (((U>>u&1 and U>>v&1) or ((K|R)>>u&1 and (K|R)>>v&1)) and rng.random()<.5):
                g[u]|=1<<v;g[v]|=1<<u
        for r in range(2,min(6,n)+1):
            if compmax(g,R)>=r:continue
            C=[B for B in masks(n,r) if conn(g,B)]
            if not gapfree(g,C,r):continue
            base=greedy_lq([B for B in C if B&U==B],n)
            if base is None:skips+=1;continue
            O=extension_order(g,r,K,U,base)
            assert set(O)==set(C) and check_lq(O,n)==(True,None),(n,r,K,U,g,check_lq(O,n))
            passed+=1
    print('clique separator theorem PASS',passed,'instances, unresolved base orders',skips,round(time.monotonic()-t,2),'seconds',flush=True)

if __name__=='__main__':
    if sys.argv[1]=='c4':diag_c4(count=int(sys.argv[2]))
    else:diag_clique(count=int(sys.argv[2]))
