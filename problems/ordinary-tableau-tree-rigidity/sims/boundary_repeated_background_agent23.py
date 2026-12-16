"""Finite diagnostics for the repeated-background boundary reconstruction lemmas.
The proofs are uniform; these tests are not the proofs.
"""
from collections import Counter, defaultdict
from itertools import product
from functools import lru_cache


def shape(runs):
    width = sum(runs[1::2]); out=[]
    for b,a in zip(runs[::2],runs[1::2]):
        out.extend([width]*b); width-=a
    return tuple(out)


@lru_cache(None)
def down(lam, M):
    v={lam:1}; out=[1]
    for _ in range(M):
        nxt=defaultdict(int)
        for p,c in v.items():
            for i,x in enumerate(p):
                if i+1==len(p) or p[i+1]<x:
                    q=p[:i] if x==1 else p[:i]+(x-1,)+p[i+1:]
                    nxt[q]+=c
        v=nxt; out.append(sum(v.values()))
    return tuple(out)


def first_other(L,U,r):
    return max(U,r*L)+1 if U>L else max(L,U+(r-1)*L)+1


def revkey(w):
    w=tuple(w); return min(w,w[::-1])


def cluster_counts(a,b,q):
    return Counter(min((i,q-i),(q-i,i)) for i in range(q+1)
                   if i<=a and q-i<=b)


def graph_subwords(edges, gaps, known):
    # Distinct gap labels: graph components with known anomaly edges determine
    # all contiguous subwords using only those anomalies and the L background.
    # Use 0 for the background; all anomaly labels are positive and distinct.
    adj=defaultdict(list)
    for u,a,b in edges:
        if u in known: adj[a].append((u,b));adj[b].append((u,a))
    count=Counter()
    for a in gaps:
        for q in range(1,a+1): count[(0,)*q]+=a-q+1
    done=set()
    for a in gaps:
        if len(adj[a])!=1 or a in done: continue
        seq=[]; cur=a; prev=None
        while True:
            done.add(cur); seq.extend([0]*cur)
            nxt=[x for x in adj[cur] if x[1]!=prev]
            if not nxt: break
            assert len(nxt)==1
            u,b=nxt[0]; seq.append(u); prev,cur=cur,b
        for i in range(len(seq)):
            for j in range(i+1,len(seq)+1):
                w=seq[i:j]
                if any(w): count[revkey(w)]+=1
    return count


def test():
    cases=0
    for a in range(8):
        for b in range(a,8):
            for c in range(8):
                for d in range(c,8):
                    if (a,b)==(c,d): continue
                    q=min(q for q in range(16) if cluster_counts(a,b,q)!=cluster_counts(c,d,q))
                    expect=(min(a,c)+1 if a!=c else min(b,d)+1)
                    assert q==expect
                    diff=cluster_counts(a,b,q).copy();diff.subtract(cluster_counts(c,d,q))
                    assert {x for x,v in diff.items() if v}=={(0,q)}
                    assert abs(diff[(0,q)]) in (1,2)
                    cases+=1
    print('one-anomaly neighboring-gap first-event identities',cases,flush=True)
    from itertools import permutations
    graph_cases=0
    for k in range(1,5):
        for g in permutations(range(k+1)):
            w=[]
            for i,x in enumerate(g):
                w.extend([0]*x)
                if i<k:w.append(i+1)
            edges=[(i+1,g[i],g[i+1]) for i in range(k)]
            for mask in range(1<<k):
                known={i+1 for i in range(k) if mask>>i&1}
                actual=Counter(revkey(w[i:j]) for i in range(len(w)) for j in range(i+1,len(w)+1)
                               if set(w[i:j])-{0}<=known)
                assert graph_subwords(edges,g,known)==actual
                graph_cases+=1
    print('known-anomaly graph subword identities',graph_cases,flush=True)
    checks=0
    for r in range(1,4):
        W=list(product(range(1,4),repeat=2*r))
        targets=[]
        for L,U in permutations(range(1,4),2):
            for pos in range(2*r):
                w=[L]*(2*r);w[pos]=U; targets.append((tuple(w),first_other(L,U,r)))
        for M in sorted(set(m for _,m in targets)):
            census=defaultdict(set)
            for w in W:census[down(shape(w),M)].add(revkey(w))
            for w,m in targets:
                if m==M:
                    assert census[down(shape(w),M)]=={revkey(w)},(w,M,census[down(shape(w),M)])
                    checks+=1
    print('one-anomaly target certificates against all 1..3 run words',checks,flush=True)


if __name__=='__main__':test()
