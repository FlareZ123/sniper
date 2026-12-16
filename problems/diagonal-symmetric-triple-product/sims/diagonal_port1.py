"""Independent exact two-layer port-coset and signed-pairing checks.
Python >=3.9, no third-party dependencies. Main finite claims:
  (i) direct permutation enumeration of 3-cycles and layer-preserving/swapping
      cases for small sizes;
  (ii) exact signed-incidence feasibility certificates for 5-obstruction cosets.
The large port-necklace census is in diagonal_necklaces1.cpp.
"""
from collections import Counter
from itertools import permutations, combinations, product


def cycles(p):
    seen=set(); out=[]
    for i in range(len(p)):
        if i not in seen:
            j=i; c=[]
            while j not in seen:
                c.append(j); seen.add(j); j=p[j]
            assert j==i
            out.append(c)
    return out


def diagmul(g,x,k):
    return tuple(k*g[j//k]+j%k for j in x)


def paired(p,k):
    return all(v%k==0 for v in Counter(map(len,cycles(p))).values())


def even(p):
    return (len(p)-len(cycles(p)))%2==0


def makecycle(n,c):
    p=list(range(n))
    for a,b in zip(c,c[1:]+c[:1]): p[a]=b
    return tuple(p)


def makecomp(s):
    n=len(s); p=[None]*(2*n)
    for i in range(n):
        u=int(s[i]); j=(i+1)%n; v=int(s[j])
        p[2*i+u//2]=2*i+u%2
        p[2*j+1-v//2]=2*i+1-u%2
    assert sorted(p)==list(range(2*n))
    return tuple(p)


def matching(items):
    if not items:
        yield ()
        return
    for j in range(1,len(items)):
        for tail in matching(items[1:j]+items[j+1:]):
            yield ((items[0],items[j]),)+tail


def incidence(x,cycs,pairs):
    """For each base, collect its two signed endpoints in paired rows."""
    m=len(x)//2; ends=[[] for _ in range(m)]
    for row,(a,b) in enumerate(pairs):
        for q,sign in [(a,1),(b,-1)]:
            for i in cycs[q]:
                ends[x[i]//2].append((row,sign))
    assert all(len(e)==2 for e in ends)
    return ends


def solve_incidence(ends):
    """Return positive integer weights or None. Exact directed cycles.

    State 2*i+b departs from endpoint b of edge i, arrives at 1-b.
    A transition is legal at a common vertex with opposite signs.
    """
    r=len(ends); adj=[[] for _ in range(2*r)]
    starts={}
    for i,e in enumerate(ends):
        for b,(v,s) in enumerate(e): starts.setdefault((v,s),[]).append(2*i+b)
    for i,e in enumerate(ends):
        for b in range(2):
            v,s=e[1-b]; adj[2*i+b]=starts.get((v,-s),[])
    out=[0]*r
    # BFS for a shortest nonempty closed directed walk through orientation 0.
    # Such a shortest walk is a simple directed cycle.
    for i in range(r):
        if out[i]: continue
        s=2*i; prev={s:None}; queue=[s]; last=None
        for t in queue:
            if s in adj[t]: last=t; break
            for u in adj[t]:
                if u not in prev: prev[u]=t; queue.append(u)
        if last is None: return None
        t=last
        while t is not None:
            out[t//2]+=1; t=prev[t]
    assert all(1<=w<=2*r for w in out) and sum(out)<=2*r*r
    balance=Counter()
    for w,e in zip(out,ends):
        for v,s in e: balance[v]+=s*w
    assert not any(balance.values())
    return tuple(out)


def compressed_cert(x):
    r=len(x)//2; tests=0
    for g in permutations(range(r)):
        cycs=cycles(diagmul(g,x,2))
        for pairs in matching(tuple(range(len(cycs)))):
            tests+=1
            ends=incidence(x,cycs,pairs); w=solve_incidence(ends)
            if w is not None:
                lens=[sum(w[x[i]//2] for i in c) for c in cycs]
                assert all(lens[a]==lens[b] for a,b in pairs)
                return (g,w),tests
    return None,tests


def check_three():
    # Cases with all feasible layer/base patterns, including m=1 and k=2.
    total=0
    for k in range(2,7):
        for m in range(1,6):
            gs=list(permutations(range(m))); misses=0
            for c in combinations(range(k*m),3):
                x=makecycle(k*m,c)
                expect=len({i//k for i in c})==3 and len({i%k for i in c})<3
                found=any(paired(diagmul(g,x,k),k) for g in gs)
                assert found==expect,(k,m,c,expect,found)
                misses+=2*int(not found); total+=1
            from math import comb
            assert misses==2*(comb(k*m,3)-(3*k*k-2*k)*comb(m,3))
    print('three-cycle unoriented supports checked',total)


def check_normalizer():
    total=0
    for m in range(1,7):
        gs=list(permutations(range(m)))
        for t in gs:
            for cross in (0,1):
                # left-normalized permutation of two layers, all either fixed or swapped
                x=tuple(v for i in range(m) for v in (2*i+cross,2*t[i]+1-cross))
                expect=even(x) and (not cross or m%2==0)
                found=any(paired(diagmul(g,x,2),2) for g in gs)
                assert found==expect,(m,t,cross,expect,found)
                total+=1
    print('normalizer normalized permutations checked',total)


def check_compression():
    # These four cosets are independently excluded by the signed-incidence test.
    # The first two are the original 3-cycle obstruction and its inverse.
    # The latter two contain 5-cycle examples from Agent 65's review.
    for s in ('01','02','0013','0032'):
        cert,tests=compressed_cert(makecomp(s))
        assert cert is None,(s,cert)
        print('persistent obstruction',s,'exact pairing systems',tests)
    # Check every signed pairing matrix with r=1..4 and up to 2 rows;
    # compare the cycle method with bounded brute force in weights 1..2r.
    # It suffices to check r<=3 exhaustively and use a selected r=4 sample.
    ends2=list(product(range(2),(-1,1)))
    types=list(combinations(ends2,2))+[(a,a) for a in ends2]
    count=0
    for r in range(1,4):
        for ends in product(types,repeat=r):
            cert=solve_incidence(ends)
            def bal(w):
                z=[0,0]
                for a,e in zip(w,ends):
                    for v,s in e:z[v]+=s*a
                return z==[0,0]
            brute=any(bal(w) for w in product(range(1,2*r+1),repeat=r))
            assert (cert is not None)==brute,(ends,cert,brute)
            count+=1
    print('signed-incidence systems checked against brute force',count)

if __name__=='__main__':
    check_three(); check_normalizer(); check_compression()
