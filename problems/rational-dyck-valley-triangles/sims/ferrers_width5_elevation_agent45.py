"""Width-five real-rootedness: sparse exact Newton positive-multiplier certificate.
Run without python -O: assertions enforce the certificate. No third-party packages.
The imported primitives are from the preceding degree-five proof in this directory.
"""
from functools import lru_cache
from itertools import permutations
from rook_degree5_certificate_agent45 import (
    width, hermite, det, polys, ordered, minima,
)


def neighbors(e):
    return [e] + [e[:i]+(t+1,)+e[i+1:] for i,t in enumerate(e)]


def elevate(P, maxk=14):
    """Return exponent and exact memo state count, or fail.
    Only descendants of negative coefficients can become negative.
    L=1+sum y_i; multiplication recurrence in the Newton basis is exact.
    """
    @lru_cache(None)
    def val(k,e):
        if k == 0:
            return P.get(e,0)
        s = (1+sum(e))*val(k-1,e)
        for i,t in enumerate(e):
            if t:
                s += t*val(k-1,e[:i]+(t-1,)+e[i+1:])
        return s

    neg = {e for e,a in P.items() if a<0}
    if not neg:
        return 0,0
    for k in range(1,maxk+1):
        candidates = {f for e in neg for f in neighbors(e)}
        neg = {e for e in candidates if val(k,e)<0}
        if not neg:
            return k,val.cache_info().currsize
    raise AssertionError(("elevation did not certify",len(neg),maxk))


def certify():
    Ps,C = polys("width")
    assert [len(P) for P in Ps] == [1,19,441,5802,45818]
    assert len(C)==42
    cells=guards_total=nontrivial=nonzero=largest=states=0
    for perm in permutations(range(5)):
        pp=[ordered(p,perm) for p in Ps]
        cc=ordered(C,perm)
        guards=minima(cc)
        for g in guards:
            x=[0]*5
            for j,i in enumerate(perm):
                x[i]=sum(g[:j+1])
            c=width(tuple(x))
            assert c[-1]>0
            H=hermite(c)
            for i in range(1,6):
                assert det([r[:i] for r in H[:i]])>0
        exps,counts=zip(*(elevate(P) for P in pp))
        cells+=1
        guards_total+=len(guards)
        nontrivial+=any(exps)
        nonzero+=sum(k>0 for k in exps)
        largest=max(largest,max(exps))
        states+=sum(counts)
        print("PASS","".join(map(str,perm)),len(guards),list(exps),list(counts),flush=True)
    summary=(cells,guards_total,nontrivial,nonzero,largest,states)
    assert summary==(120,784,31,57,14,142213),summary
    print("ALL PASS",summary)


if __name__=="__main__":
    certify()
