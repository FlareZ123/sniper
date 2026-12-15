"""Exact Kruskal marked-copy recursion for multigraphs; standard library only."""
from fractions import Fraction as F
from functools import lru_cache


def probabilities(n, bundles, marked):
    """Bundles are (u,v,positive integer multiplicity); marked indices differ.
    Returns marginal and joint probabilities for ONE specified copy in each.
    """
    e, f = marked
    assert e != f
    assert all(0 <= u < v < n and isinstance(w,int) and w>0 for u,v,w in bundles)
    assert len({(u,v) for u,v,_ in bundles}) == len(bundles)
    @lru_cache(None)
    def dp(P):
        crossing = [(k,u,v,w) for k,(u,v,w) in enumerate(bundles) if P[u]!=P[v]]
        Q = sum(w for _,_,_,w in crossing)
        if not Q: return F(0),F(0),F(0)
        a=b=j=F(0)
        for k,u,v,w in crossing:
            lo,hi=sorted((P[u],P[v]))
            child=tuple(lo if x==hi else x for x in P)
            labels={}
            child=tuple(labels.setdefault(x,len(labels)) for x in child)
            x,y,z=dp(child)
            a+=w*x+(k==e)
            b+=w*y+(k==f)
            j+=w*z+(y if k==e else x if k==f else 0)
        return a/Q,b/Q,j/Q
    return dp(tuple(range(n)))


def hubs(s, mark_rate, hub_rate):
    return probabilities(4+s, [(0,1,mark_rate),(2,3,mark_rate)]+[(u,v,hub_rate) for u in range(4) for v in range(4,4+s)], (0,1))


def adjacent():
    return probabilities(5, [(0,1,11),(0,2,11)]+[(u,v,9 if u==0 else 2) for u in range(3) for v in (3,4)],(0,1))


def ratio(probs):
    a,b,j=probs
    return j/(a*b)


if __name__ == '__main__':
    old=F(13938405,13872419)
    for s,k,l in [(2,1,1),(3,1,1),(3,4,3),(3,19,14),(3,23,17),(4,4,3)]:
        p=hubs(s,k,l); R=ratio(p)
        print('hubs, marked, unmarked:',s,k,l,'marginals/joint:',p,'ratio:',R,'approx:',float(R),'improves old:',R>old)
    p=adjacent(); print('adjacent',p,ratio(p),float(ratio(p)))
    assert ratio(hubs(3,1,1)) == old
    assert ratio(hubs(3,4,3)) == F(1198188487699528745083660,1192269207152372078973049) > old
    assert ratio(hubs(3,23,17)) == F(458146045255821711806761002579501181,455882434929036397164041418223165932) > old
    assert ratio(adjacent()) == F(32417843515968,32371678652887) > 1
