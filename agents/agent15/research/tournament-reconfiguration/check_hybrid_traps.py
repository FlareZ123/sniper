#!/usr/bin/env python3
"""Literal independent tests of the hybrid trap/strong recursion.
A hybrid move is a directed slide or an addition/deletion; size >= floor.
The algorithm under test uses only quotient support masks and child tables.
"""
from random import Random
from functools import lru_cache
from check_modular_reach import tournament,acyclic,substitute,literal_graph,reachable,compositions


def reverse_tournament(T):
    n=len(T)
    return tuple(((1<<n)-1) ^ (1<<i) ^ x for i,x in enumerate(T))


def reverse_graph(G):
    H={x:[] for x in G}
    for x,edges in G.items():
        for y in edges:H[y].append(x)
    return H


def multireach(G,starts):
    seen=set(starts);stack=list(seen)
    while stack:
        for y in G[stack.pop()]:
            if y not in seen:seen.add(y);stack.append(y)
    return seen


def strong(G):
    if not G:return False
    x=next(iter(G))
    return len(reachable(G,x))==len(G)==len(reachable(reverse_graph(G),x))


@lru_cache(maxsize=512)
def literal_tables(T):
    n=len(T);alpha=max(s.bit_count() for s in range(1<<n) if acyclic(T,s))
    bad=[set(),set()];sc=set()
    for r in range(alpha+1):
        G=literal_graph(T,r,alpha);GR=reverse_graph(G)
        if strong(G):sc.add(r)
        for a in range(r,alpha+1):
            larger=[x for x in G if x.bit_count()>a]
            for i,D in enumerate([GR,G]):
                seen=multireach(D,larger)
                if any(x.bit_count()==a and x not in seen for x in G):bad[i].add((r,a))
    return alpha,bad[0],bad[1],sc


@lru_cache(maxsize=16384)
def _support_graph(Q,alpha,H,floor):
    """H held occupied and excluded from light counts; cap each other at alpha."""
    q=len(Q)
    weight=[sum(alpha[i] for i in range(q) if I>>i&1) for I in range(1<<q)]
    G={I:[] for I in range(1<<q) if not I&H and acyclic(Q,I|H) and weight[I]>=floor}
    for I in G:
        for i in range(q):
            if I>>i&1:
                K=I^(1<<i)
                if K in G:G[I].append(K)
                if weight[K]+1>=floor:
                    for j in range(q):
                        if not ((I|H)>>j&1) and Q[i]>>j&1:
                            J=K|(1<<j)
                            if J in G:G[I].append(J)
            elif not H>>i&1:
                J=I|(1<<i)
                if J in G:G[I].append(J)
    return G,weight


def support_graph(Q,alpha,H,floor):
    return _support_graph(tuple(Q),tuple(alpha),H,floor)

def trap_table(Q,alphas,child_bad):
    q=len(Q);n=sum(alphas);bad=set()
    for h in range(n+1):
        for H in range(1<<q):
            if not acyclic(Q,H):continue
            sums={0}
            for i in range(q):
                if H>>i&1:
                    sizes=[s for s in range(h+2,alphas[i]+1) if (s-h,s) in child_bad[i]]
                    sums={x+s for x in sums for s in sizes}
                    if not sums:break
            if not sums:continue
            avail=sum(1<<i for i in range(q) if not H>>i&1 and alphas[i]<=h+1)
            J=avail
            while True:
                if acyclic(Q,H|J):
                    L=sum(alphas[i] for i in range(q) if J>>i&1)
                    G,W=support_graph(Q,alphas,H,max(0,L-h))
                    assert J in G
                    if max(W[I] for I in reachable(G,J))<=L:
                        bad.update((a-h,a) for s in sums if (a:=s+L)>=h)
                if J==0:break
                J=(J-1)&avail
    return bad


def composite_tables(Q,child):
    alphas=[x[0] for x in child];q=len(Q)
    alpha=max(sum(alphas[i] for i in range(q) if I>>i&1) for I in range(1<<q) if acyclic(Q,I))
    f=trap_table(Q,alphas,[x[1] for x in child])
    b=trap_table(reverse_tournament(Q),alphas,[x[2] for x in child])
    sc=set()
    for r in range(alpha+1):
        if any((r,a) in f or (r,a) in b for a in range(r,alpha)):continue
        G,W=support_graph(Q,alphas,0,r)
        if not strong(G):continue
        ok=True
        for i in range(q):
            if not any(I>>i&1 for I in G):continue
            lo=0 if any(not I>>i&1 for I in G) else min(max(1,r-W[I^(1<<i)]) for I in G)
            if lo not in child[i][3]:ok=False;break
        if ok:sc.add(r)
    return alpha,f,b,sc


def ordered_sum_tables(child):
    alpha=sum(c[0] for c in child);bad=[set(),set()]
    for h in range(alpha+1):
        for d in (0,1):
            sums={0}
            for cap,*rest in child:
                feasible=[s for s in range(cap+1) if (max(0,s-h),s) in rest[d]]
                sums={a+s for a in sums for s in feasible}
            bad[d].update((a-h,a) for a in sums if a>=h)
    sc=set()
    for r in range(alpha+1):
        if any((r,a) in bad[0] or (r,a) in bad[1] for a in range(r,alpha)):continue
        if all(max(0,r-(alpha-c[0])) in c[3] for c in child):sc.add(r)
    return alpha,*bad,sc


def check_instance(Q,children,tables=None):
    if tables is None:tables=[literal_tables(T) for T in children]
    T,_,_=substitute(Q,children)
    actual=literal_tables(T);pred=composite_tables(Q,tables)
    assert actual==pred,('trap/strong',Q,children,actual,pred)
    if Q==tournament(len(Q),0):
        assert ordered_sum_tables(tables)==actual,('ordered sum',Q,children,actual)
    alpha=actual[0]
    for r in range(alpha):
        assert strong(literal_graph(T,r,r+1))==(r in actual[3]),('contraction',Q,children,r)
    return T,actual


def main():
    rng=Random(1516075);instances=0;cells=0;intervals=0
    pool=[]
    one=tournament(1,0);tab=literal_tables(one)
    for q in range(1,6):
        for bits in range(1<<(q*(q-1)//2)):
            Q=tournament(q,bits)
            T,actual=check_instance(Q,[one]*q,[tab]*q)
            instances+=1;cells+=(actual[0]+1)*(actual[0]+2);intervals+=actual[0]+1
            if len(pool)<100 or rng.randrange(32)==0:pool.append((T,actual))
        print('singleton quotients',q,'PASS',instances,flush=True)
    for q in range(2,4):
        for bits in range(1<<(q*(q-1)//2)):
            Q=tournament(q,bits)
            for total in range(q,8):
                for n in compositions(total,q):
                    ch=[tournament(m,0) for m in n]
                    T,actual=check_instance(Q,ch)
                    instances+=1;cells+=(actual[0]+1)*(actual[0]+2);intervals+=actual[0]+1
    nonpure,_,_=substitute(tournament(3,2),[one,one,tournament(2,0)])
    pool += [(nonpure,literal_tables(nonpure))]
    recursive=0
    for _ in range(210):
        q=rng.randrange(2,6)
        parts=[rng.choice(pool) for _ in range(q)]
        if sum(len(T) for T,_ in parts)>10:continue
        Q=tournament(q,rng.randrange(1<<(q*(q-1)//2)))
        T,actual=check_instance(Q,[T for T,_ in parts],[d for _,d in parts])
        instances+=1;recursive+=1;cells+=(actual[0]+1)*(actual[0]+2);intervals+=actual[0]+1
        if len(T)<=6:pool.append((T,actual))
    for q in (2,3):
        for bits in range(1<<(q*(q-1)//2)):
            Q=tournament(q,bits)
            for mask in range(1<<q):
                ch=[nonpure if mask>>i&1 else one for i in range(q)]
                if sum(map(len,ch))>10:continue
                T,actual=check_instance(Q,ch)
                instances+=1;cells+=(actual[0]+1)*(actual[0]+2);intervals+=actual[0]+1
    print('hybrid trap/strong PASS',instances,'instances',cells,'forward/reverse table entries',intervals,'strong floors',recursive,'seeded recursive instances',flush=True)


if __name__=='__main__':main()
