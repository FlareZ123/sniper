"""Exact directed-flow solver for cut-parity-homogeneous common odd-gap classes.

Python 3, standard library only. Run with --test for deterministic diagnostics.
"""
from collections import deque
from itertools import permutations, product, combinations
import random
import argparse


def circulation(n, edges):
    """Integer lower/upper bounded circulation; edges (u,v,lo,hi)."""
    N = n + 2
    adj = [[] for _ in range(N)]
    arcs = []
    def add(u,v,c):
        i = len(arcs)
        arcs.extend([[v,c],[u,0]])
        adj[u].append(i); adj[v].append(i+1)
        return i
    bal = [0]*n
    ids=[]
    for u,v,lo,hi in edges:
        if lo > hi or lo < 0: return None
        ids.append(add(u,v,hi-lo)); bal[u]-=lo;bal[v]+=lo
    s,t=n,n+1
    target=0
    for v,b in enumerate(bal):
        if b>0:
            add(s,v,b);target+=b
        elif b<0: add(v,t,-b)
    value=0
    while value<target:
        prev=[-1]*N;prev[s]=-2;Q=deque([s])
        while Q and prev[t]==-1:
            u=Q.popleft()
            for i in adj[u]:
                v,c=arcs[i]
                if c and prev[v]==-1:
                    prev[v]=i;Q.append(v)
        if prev[t]==-1: return None
        d=target-value;v=t
        while v!=s:
            i=prev[v];d=min(d,arcs[i][1]);v=arcs[i^1][0]
        v=t
        while v!=s:
            i=prev[v];arcs[i][1]-=d;arcs[i^1][1]+=d;v=arcs[i^1][0]
        value+=d
    f=[lo+arcs[i^1][1] for (_,_,lo,_),i in zip(edges,ids)]
    assert all(lo<=w<=hi for (_,_,lo,hi),w in zip(edges,f))
    bb=[0]*n
    for (u,v,_,_),w in zip(edges,f):bb[u]-=w;bb[v]+=w
    assert not any(bb)
    return f


def signed_prefix(seq,sign):
    vals=[0]
    for x in seq:vals.append(vals[-1]+sign[x])
    return vals


def aggregate_network(R,B,sign,a,b):
    """Select positive aggregate U; X\\U is negative aggregate.

    R,B are linear lists on X; sign is consistent in both lists.
    a,b are numbers of positive and negative odd classes.
    """
    m=len(R)
    assert len(B)==m and set(R)==set(B)==set(sign)
    if not m: return (0,[],[]) if a==b==0 else None
    if a<0 or b<0 or sum(sign.values())!=a-b or a+b>m:return None
    pr=signed_prefix(R,sign);pb=signed_prefix(B,sign)
    # Red event vertices 0..m-1, blue m..2m-1.
    edges=[]
    def bound(s):return max(0,s),min(a,s+b)
    for j in range(1,m):
        lo,hi=bound(pr[j]);edges.append((j-1,j,lo,hi))
        lo,hi=bound(pb[j]);edges.append((m+j,m+j-1,lo,hi))
    # End connector: exact a, start connector: zero (can omit).
    edges.append((m-1,2*m-1,a,a))
    ids=[];pos={x:i+m for i,x in enumerate(B)}
    for j,x in enumerate(R):
        u,v=(pos[x],j) if sign[x]==1 else (j,pos[x])
        ids.append(len(edges));edges.append((u,v,0,1))
    return 2*m,edges,ids


def factor_positive(R,B,sign,k):
    """Decompose a nonnegative k-bounded signed-prefix aggregate into k unit layers."""
    if k==0:
        assert not R
        return []
    net=aggregate_network(R,B,sign,k,0)
    if net is None: return None
    n,edges,ids=net
    f=circulation(n,edges)
    if f is None:return None
    layers=[]
    for h in range(k,0,-1):
        e1=[(u,v,int(w==h),int(w>0)) for (u,v,lo,hi),w in zip(edges,f)]
        g=circulation(n,e1)
        assert g is not None
        A={x for x,i in zip(R,ids) if g[i]}
        assert A and sum(sign[x] for x in A)==1
        for C in (R,B):
            v=signed_prefix([x for x in C if x in A],sign)
            assert set(v)<={0,1} and v[-1]==1
        layers.append(A)
        f=[x-y for x,y in zip(f,g)]
        assert all(0<=w<=h-1 for w in f)
    assert not any(f)
    return layers


def solve_group(R,B,sign,a,b):
    net=aggregate_network(R,B,sign,a,b)
    if net is None:return None
    if not R:return []
    n,edges,ids=net
    f=circulation(n,edges)
    if f is None:return None
    U={x for x,i in zip(R,ids) if f[i]};V=set(R)-U
    def restrict(C,A):return [x for x in C if x in A]
    A=factor_positive(restrict(R,U),restrict(B,U),{x:sign[x] for x in U},a)
    Z=factor_positive(restrict(R,V),restrict(B,V),{x:-sign[x] for x in V},b)
    assert A is not None and Z is not None
    return A+Z


def odd_gap(A,C):
    n=len(C);p=[j for j,x in enumerate(C) if x in A]
    return bool(p) and (n+p[0]-p[-1])%2==1 and all((v-u)%2==1 for u,v in zip(p,p[1:]))


def fixed_cut(R,B,k=5):
    """Exact for partitions whose classes have constant relative cut parity."""
    n=len(R);assert n%2==1 and set(R)==set(B)
    if k<1 or k>n or k%2!=1:return None
    sr={x:1-2*(i%2) for i,x in enumerate(R)}
    sb={x:1-2*(i%2) for i,x in enumerate(B)}
    P={x for x in R if sr[x]==sb[x]};Q=set(R)-P
    def solve(A,a,b):
        return solve_group([x for x in R if x in A],[x for x in B if x in A],{x:sr[x] for x in A},a,b)
    for h in range((k-1)//2+1):
        a=(k+1)//2-h;b=a-1
        if len(P)<a+b or len(Q)<2*h:continue
        p=solve(P,a,b)
        if p is None:continue
        q=solve(Q,h,h)
        if q is None:continue
        out=p+q
        assert len(out)==k and sum(map(len,out))==n and set().union(*out)==set(R)
        assert all(odd_gap(A,R) and odd_gap(A,B) for A in out)
        return out
    return None


def all_cuts(R,B,k=5):
    for r in range(len(R)):
        C=R[r:]+R[:r]
        for b in range(len(B)):
            D=B[b:]+B[:b]
            out=fixed_cut(C,D,k)
            if out is not None:return out,r,b
    return None


def brute_group(R,B,sign,a,b):
    m=len(R);k=a+b
    if not k:return not m
    if not m:return False
    # Enumerate U choices and verify aggregate condition independently. The
    # stricter full-layer brute is in brute_partitions below.
    for mask in range(1<<m):
        U={R[j] for j in range(m) if mask>>j&1};V=set(R)-U
        if sum(sign[x] for x in U)!=a:continue
        if sum(sign[x] for x in V)!=-b:continue
        ok=True
        for C in (R,B):
            p=signed_prefix([x for x in C if x in U],sign)
            q=signed_prefix([x for x in C if x in V],sign)
            if min(p)<0 or max(p)>a or min(q)<-b or max(q)>0:ok=False;break
        if ok and (a or not U) and (b or not V):return True
    return False


def brute_partitions(R,B,k,pure=True):
    n=len(R);sr={x:j%2 for j,x in enumerate(R)};sb={x:j%2 for j,x in enumerate(B)}
    valid=[]
    for mask in range(1,1<<n,1):
        if mask.bit_count()%2==0:continue
        A={R[i] for i in range(n) if mask>>i&1}
        if pure and len({sr[x]^sb[x] for x in A})!=1:continue
        if odd_gap(A,R) and odd_gap(A,B):valid.append(mask)
    by=[[] for _ in range(n)]
    for mask in valid:
        for i in range(n):
            if mask>>i&1:by[i].append(mask)
    def rec(S,k):
        if k==0:return S==0
        if S.bit_count()<k:return False
        i=(S&-S).bit_length()-1
        for mask in by[i]:
            if mask&S==mask and rec(S^mask,k-1):return True
        return False
    return rec((1<<n)-1,k)


def tests():
    rng=random.Random(63126)
    groups=0;partitions=0;compatible=0
    for m in range(1,10):
        for _ in range(250):
            R=list(range(m));B=R[:];rng.shuffle(B)
            sign={x:rng.choice([-1,1]) for x in R}
            d=sum(sign.values())
            for a in range(m+1):
                b=a-d
                if b<0 or a+b>m:continue
                x=solve_group(R,B,sign,a,b)
                y=brute_group(R,B,sign,a,b)
                assert (x is not None)==y,(R,B,sign,a,b,x,y)
                groups+=1
    for n in (3,5,7):
        R=list(range(n))
        for B0 in permutations(R):
            # Fixed first position for cyclic normal form; shift enough to test both cuts.
            if B0[0]!=0:continue
            B=list(B0)
            for k in range(1,n+1,2):
                assert (fixed_cut(R,B,k) is not None)==brute_partitions(R,B,k),(R,B,k)
                partitions+=1
    for n in (9,11):
        R=list(range(n))
        for _ in range(150):
            B=R[:];rng.shuffle(B)
            for k in (3,5,7):
                assert (fixed_cut(R,B,k) is not None)==brute_partitions(R,B,k),(R,B,k)
                partitions+=1
    for n in (5,7,9,15,31,101,501):
        R=list(range(n))
        for _ in range(25):
            E=R[::2];O=R[1::2];rng.shuffle(E);rng.shuffle(O)
            B=[E[i//2] if i%2==0 else O[i//2] for i in R]
            for k in sorted({1,3,5,min(9,n),n}):
                assert fixed_cut(R,B,k) is not None,(n,k,B)
                compatible+=1
    rng=random.Random(63127)
    balanced=0
    for m in (4,6,8,10,14,20,30,50,100):
        for _ in range(250):
            R=list(range(m));B=R[:];rng.shuffle(B)
            pos=set(rng.sample(R,m//2));sign={x:1 if x in pos else -1 for x in R}
            D=max(abs(s) for C in (R,B) for s in signed_prefix(C,sign))
            k=min(2*D,m//2)
            assert solve_group(R,B,sign,k,k) is not None
            balanced+=1
    R=list(range(31))
    B=[11,12,9,19,20,22,30,25,13,24,16,5,0,14,1,7,26,4,2,23,27,6,8,29,28,10,18,3,15,21,17]
    assert all_cuts(R,B,5) is None
    A=[{11},{12},{19},{20},set(R)-{11,12,19,20}]
    assert all(odd_gap(a,C) for a in A for C in (R,B))
    print('PASS',groups,'group aggregate comparisons,',partitions,'literal partition comparisons,',compatible,'compatible examples,',balanced,'balanced discrepancy examples, and all-cut obstruction')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true');args=ap.parse_args()
    if args.test:tests()
