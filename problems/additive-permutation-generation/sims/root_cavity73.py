"""Exact diagnostics for root-conditioned entropy-cavity improvement.
Not an asymptotic proof. Python standard library only.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import permutations, product, combinations
from math import factorial


def aux(k, nreal, edges):
    m=1
    b=nreal-k
    pools=[tuple(range(nreal+i*b,nreal+(i+1)*b)) for i in range(k-1)]
    real=set(range(nreal)); weights={tuple(sorted(e)):Q(k,nreal)*w for e,w in edges.items()}
    for v in real:
        for ds in product(*pools):
            weights[tuple(sorted((v,)+ds))]=Q(b,nreal*b**(k-1))
    hs=[]
    for e in edges:
        free=sorted(real-set(e))
        for maps in product(*(list(permutations(pool)) for pool in pools)):
            h=tuple(sorted([tuple(sorted(e))]+[tuple(sorted((v,)+tuple(m[i] for m in maps))) for i,v in enumerate(free)]))
            w=Q(1)
            for f in h:w*=weights[f]
            hs.append((h,w))
    return weights,hs,tuple(range(nreal+(k-1)*b))


def root_conditioning(k,weights,hs,vertices,group):
    """Exhaustive full orders (small examples), conditional histories.
    Count weighted current-edge distributions with/without all-group-root event.
    Counts for each fixed history must be proportional; no future priorities
    are included in the history. Histories where all-root is impossible omitted.
    """
    normal=defaultdict(lambda:defaultdict(int)); conditioned=defaultdict(lambda:defaultdict(int))
    roots_by_matching=[0]*len(hs)
    # The tests use unequal matching weights; multiply by common denominator.
    from math import lcm
    den=lcm(*(w.denominator for _,w in hs))
    intw=[int(w*den) for _,w in hs]
    blocks=[{v:f for f in h for v in f} for h,_ in hs]
    for order in permutations(vertices):
        pos={v:i for i,v in enumerate(order)}
        for j,(h,w) in enumerate(hs):
            B=blocks[j]
            ok=all(all(pos[v]<=pos[u] for u in B[v]) for v in group)
            roots_by_matching[j]+=ok
            revealed=[]
            known=set()
            for i,v in enumerate(order):
                if v in known:continue
                f=B[v]
                if v in group:
                    key=(order[:i+1],tuple(revealed))
                    normal[key][f]+=intw[j]
                    if ok:conditioned[key][f]+=intw[j]
                revealed.append(f);known.update(f)
    assert all(c*k**len(group)==factorial(len(vertices)) for c in roots_by_matching)
    for key,counts in conditioned.items():
        base=normal[key];s0=sum(base.values());s1=sum(counts.values())
        assert all(base[f]*s1==counts[f]*s0 for f in base)
    return len(conditioned),sum(roots_by_matching)


def availability_variance(k,weights,hs,vertices):
    pair={uv:sum(w for f,w in weights.items() if set(uv)<=set(f)) for uv in combinations(vertices,2)}
    m2=max(pair.values());count=0
    for h,_ in hs:
        B={v:i for i,f in enumerate(h) for v in f}
        for v in vertices:
            # only good candidates: distinct blocks, including the v block
            good=[(f,w,tuple(B[u] for u in f if u!=v)) for f,w in weights.items() if v in f and len({B[u] for u in f})==k]
            for x in (Q(1,4),Q(1,2),Q(3,4),Q(1)):
                fresh=x**k
                ids=tuple(i for i in range(len(h)) if i!=B[v])
                beta=k*(k-1)
                for dummy_only in (False,True):
                    # dummy family is simply a subset; use deterministic subset
                    # selection to exercise the same variance bound on both.
                    S=[g for g in good if not dummy_only or sum(g[0])%2==0]
                    mean=Q(0);second=Q(0)
                    for bits in product((False,True),repeat=len(ids)):
                        active={i for i,b in zip(ids,bits) if b}
                        pr=fresh**len(active)*(1-fresh)**(len(ids)-len(active))
                        a=sum((w for _,w,bb in S if set(bb)<=active),Q(0))
                        mean+=pr*a;second+=pr*a*a
                    assert mean==x**beta*sum((w for _,w,_ in S),Q(0))
                    assert second-mean*mean<=k*(k-1)*m2*x**beta
                    count+=1
    return count


def main():
    # k=2 has 6 vertices; unequal weights give nontrivial Bayes test.
    e={(0,1):Q(1,2),(1,2):Q(1,3),(2,3):Q(1,4)}
    w,h,V=aux(2,4,e)
    a,b=root_conditioning(2,w,h,V,(0,3))
    checks=availability_variance(2,w,h,V)
    # k=3 has 9 vertices and 8 weighted auxiliary perfect matchings.
    e={(0,1,2):Q(1,2),(0,3,4):Q(1,3)}
    w,h,V=aux(3,5,e)
    c,d=root_conditioning(3,w,h,V,(1,3))
    checks+=availability_variance(3,w,h,V)
    print(f'PASS: {a+c} nonzero prefix conditional distributions; {b+d} matching/order root events; {checks} exact availability variance bounds')

if __name__=='__main__':main()
