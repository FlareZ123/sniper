"""Constructive two-defect theorem and exact homogeneous support search.
Standard library; sibling parity_flow_agent6.py provides integral circulation.
Run --test for deterministic exhaustive and seeded literal checks.
"""
from collections import deque, Counter
from itertools import permutations, product, combinations
import random, argparse
from parity_flow_agent6 import circulation, solve_group, fixed_cut, odd_gap


def signs(C):
    return {x: 1-2*(j%2) for j,x in enumerate(C)}


def graph(R,B,eps):
    sr,sb=signs(R),signs(B)
    G={x:set() for x in R if sr[x]*sb[x]==eps}
    for C,sgn in ((R,1),(B,-1)):
        for x,y in zip(C,C[1:]):
            if x in G and y in G:
                if sr[x]!=sgn: x,y=y,x
                assert sr[x]==sgn and sr[y]==-sgn
                G[x].add(y)
    return G


def path(G,s,t,omit=None):
    Q=deque([s]); prev={s:None}
    while Q:
        x=Q.popleft()
        if x==t:
            out=[]
            while x is not None:out.append(x);x=prev[x]
            return out[::-1]
        for y in G[x]:
            if (x,y)!=omit and y not in prev:prev[y]=x;Q.append(y)
    return None


def cycle_support(G,minimum=4):
    digons=[]
    for x in G:
        for y in G[x]:
            if x in G[y] and x<y:digons.append({x,y})
            P=path(G,y,x,(y,x))
            if P is not None:
                assert len(P)>=4 and len(P)%2==0
                return set(P)
    if minimum==2 and digons:return digons[0]
    for A,B in combinations(digons,2):
        if A.isdisjoint(B):return A|B
    return None


def wrap_support(R,B,G):
    U={B[0],B[-1]};V={R[0],R[-1]}
    if not U<=G.keys() or not V<=G.keys():return None
    if U==V:
        H={x:Y-U for x,Y in G.items() if x not in U}
        A=cycle_support(H,2)
        return None if A is None else U|A
    ix={x:i for i,x in enumerate(G)};m=len(G);s,t=2*m,2*m+1
    E=[(2*i,2*i+1,0,1) for i in range(m)]
    E += [(2*ix[x]+1,2*ix[y],0,1) for x,Y in G.items() for y in Y]
    E += [(s,2*ix[x],0,1) for x in U]
    E += [(2*ix[x]+1,t,0,1) for x in V]
    E.append((t,s,2,2))
    f=circulation(2*m+2,E)
    if f is None:return None
    W={x for x,i in ix.items() if f[i]}
    assert len(W)>=4 and len(W)%2==0
    return W


def support(R,B,eps):
    G=graph(R,B,eps);W=cycle_support(G)
    if W is None and eps==1:W=wrap_support(R,B,G)
    if W is not None:
        assert len(W)>=4 and len(W)%2==0 and W<=G.keys()
        assert all(odd_gap(set(R)-W,C) for C in (R,B))
    return W


def split_support(R,B,W):
    sr=signs(R);d=sum(sr[x] for x in W)
    assert d in (0,2)
    out=solve_group([x for x in R if x in W],[x for x in B if x in W],
                    {x:sr[x] for x in W},2+d//2,2-d//2)
    assert out is not None
    return out+[set(R)-W]


def check(R,B,A):
    assert len(A)==5 and set().union(*A)==set(R) and sum(map(len,A))==len(R)
    assert all(odd_gap(S,C) for S in A for C in (R,B))


def common_edge(R,B):
    H={frozenset((x,y)) for x,y in zip(B,B[1:]+B[:1])}
    return next((set((x,y)) for x,y in zip(R,R[1:]+R[:1]) if frozenset((x,y)) in H),None)


def hard_support(R,B,stats):
    """Two defects, no common edge. Return cuts and support, or four literal singletons."""
    W=support(R,B,1)
    if W is not None:stats['initial support']+=1;return R,B,W,False
    G=graph(R,B,1);sr=signs(R);Q=set(R)-G.keys()
    a=next(x for x in Q if sr[x]==1);b=next(x for x in Q if sr[x]==-1)
    s,=[x for x in G if not G[x]]
    t,=[x for x in G if all(x not in Y for Y in G.values())]
    assert s!=t
    if R[0]!=s:R=R[::-1]
    if B[0]!=t:B=B[::-1]
    assert R[:2]==[s,b] and B[:2]==[t,a]
    any_wrap=False
    for C,D in product((R,R[2:]+R[:2]),(B,B[2:]+B[:2])):
        H=graph(C,D,1)
        assert len(H)==len(R)-2
        any_wrap |= {C[0],C[-1],D[0],D[-1]}<=H.keys()
        W=support(C,D,1)
        if W is not None:stats['shifted support']+=1;return C,D,W,False
    assert not any_wrap,(R,B)
    W={a,b,s,t}
    assert len(W)==4 and all(odd_gap(set(R)-W,C) for C in (R,B))
    stats['four-endpoint exception']+=1
    return R,B,W,True


def near_cover(R,B,stats=None):
    if stats is None:stats=Counter()
    assert len(R)==len(B) and len(R)>=5 and len(R)%2==1 and set(R)==set(B)
    R=list(R);B=list(B);original=(R,B);stack=[]
    while True:
        sr,sb=signs(R),signs(B);P={x for x in R if sr[x]==sb[x]};Q=set(R)-P
        assert len(Q)<=2 or len(P)==1
        if len(R)==5:A=[{x} for x in R];stats['base']+=1;break
        if len(P)==1:
            A=split_support(R,B,Q);stats['opposite parity']+=1;break
        if not Q:
            A=fixed_cut(R,B,5);assert A is not None;stats['compatible']+=1;break
        W=common_edge(R,B)
        if W is not None:
            stack.append((R,B,W));R=[x for x in R if x not in W];B=[x for x in B if x not in W]
            stats['common-edge lift']+=1;continue
        C,D,W,literal=hard_support(R,B,stats)
        A=([{x} for x in W]+[set(R)-W]) if literal else split_support(C,D,W)
        break
    check(R,B,A)
    while stack:
        R,B,W=stack.pop()
        i=next(i for i,S in enumerate(A) if odd_gap(S|W,R) and odd_gap(S|W,B))
        A[i]|=W;check(R,B,A)
    check(*original,A)
    return A


def brute_support(R,B,eps):
    sr,sb=signs(R),signs(B);G=[x for x in R if sr[x]*sb[x]==eps]
    return any(all(odd_gap(set(R)-set(W),C) for C in (R,B))
               for k in range(4,len(G)+1,2) for W in combinations(G,k))


def compatible_orders(R):
    for E,O in product(permutations(R[::2]),permutations(R[1::2])):
        yield [E[j//2] if j%2==0 else O[j//2] for j in range(len(R))]


def tests():
    stats=Counter();total=0;comp=0;rng=random.Random(6062026)
    for n in (5,7,9):
        R=list(range(n))
        for B in compatible_orders(R):
            for i,j in product(range(0,n,2),range(1,n,2)):
                C=B[:];C[i],C[j]=C[j],C[i]
                near_cover(R,C,stats);total+=1
        print('exhaustive n',n,'total',total,flush=True)
    for n in (11,13,17,25,51,101):
        R=list(range(n))
        for _ in range(500):
            E,O=R[::2],R[1::2];rng.shuffle(E);rng.shuffle(O)
            B=[E[j//2] if j%2==0 else O[j//2] for j in R]
            i,j=rng.choice(range(0,n,2)),rng.choice(range(1,n,2));B[i],B[j]=B[j],B[i]
            near_cover(R,B,stats);total+=1
    # Independent exhaustive subset test of the exact fixed-cut support criterion.
    for n in (5,7):
        R=list(range(n))
        for B in permutations(R):
            if B[0]!=0:continue
            B=list(B)
            for eps in (1,-1):
                assert (support(R,B,eps) is not None)==brute_support(R,B,eps),(R,B,eps)
                comp+=1
    for n in (9,11,13,15):
        R=list(range(n))
        for _ in range(300):
            B=R[:];rng.shuffle(B)
            for eps in (1,-1):
                assert (support(R,B,eps) is not None)==brute_support(R,B,eps),(R,B,eps)
                G=graph(R,B,eps)
                if len(G)>=4 and all(G[x] and any(x in Y for Y in G.values()) for x in G):
                    assert cycle_support(G) is not None
                comp+=1
    print('PASS',total,'two-defect literal partitions;',comp,'support decisions;',dict(stats))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true')
    if ap.parse_args().test:tests()
