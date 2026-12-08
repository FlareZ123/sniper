"""Exact strict-negative order-79 certificate, extension of strict_bound_agent87.
No external Python libraries. Run alongside the pinned predecessor script.
The predecessor excludes orders 5..74; this script checks orders 75..78.
All DP states are necessary relaxations, never asserted graphical.
"""
from functools import lru_cache as memo
from itertools import combinations, combinations_with_replacement
from fractions import Fraction
import strict_bound_agent87 as b

@memo(None)
def linklower(l, x, vmax):
    z = b.lower2(l, x)
    if z == 0 or z >= b.INF:
        return z
    lo = b.min_order(l, x)
    return max(z, min((b.lower_n(l, x, v, 1)
                       for v in range(lo, min(2*l, vmax)+1)), default=b.INF))

@memo(None)
def possible(t, q, p, v, h):
    """Necessary feasibility: p is an upper bound, v is exact triangle support,
    h is a lower bound for each supported vertex's triangle incidence."""
    if min(t, q, p) < 0:
        return False
    if q == 0:
        return True
    if (q > b.U(t) or v < max(b.S4[1][q], b.S3[1][t]) or 3*t < v*h
        or q > b.T(5,v,4) or t > b.T(5,v,3)):
        return False
    if b.global_lower(t,q) > p:
        return False
    if q <= b.U4(t):
        return True
    for l in range(h, min(3*t//v, b.T(4,v-1,2))+1):
        for x in range(max(0,q-b.U(t-l),q-b.T(5,v-1,4)),
                       min(q,b.u(l),b.T(4,v-1,3))+1):
            y = b.lower2(l,x)
            if y + b.global_lower(t-l,q-x) > p:
                continue
            y = max(y,linklower(l,x,v-1))
            if y + b.global_lower(t-l,q-x) > p:
                continue
            if l > v-2:
                if possible(t-l,q-x,p-y,v-1,l-v+2):
                    return True
            else:
                if t-l == 0 and q-x == 0:
                    return True
                for w in range(max(b.S3[1][t-l],b.S4[1][q-x]),v):
                    if possible(t-l,q-x,p-y,w,1):
                        return True
    return False

@memo(None)
def mincore_possible(t,q,p,v):
    """Necessary feasibility for vertex-minimal induced 2p-q>0 core."""
    D = 2*p-q
    assert D > 0
    if (v < 14 or 3*t < 30*v or q > b.T(5,v,4)
        or t > b.T(5,v,3) or p > b.T(5,v,5)):
        return False
    if b.global_lower(t,q) > p:
        return False
    for l in range(30,3*t//v+1):
        for x in range(max(0,q-b.U(t-l),q-b.T(5,v-1,4)),
                       min(q,b.u(l),b.T(4,v-1,3))+1):
            y = max(b.lower2(l,x),(x+D+1)//2,22)
            if y+b.global_lower(t-l,q-x)>p:
                continue
            y=max(y,linklower(l,x,v-1))
            if y+b.global_lower(t-l,q-x)>p or x<b.C[3][y] or l<b.C[2][y]:
                continue
            assert l>v-2
            if possible(t-l,q-x,p-y,v-1,l-v+2):
                return True
    return False

CAP=30
@memo(None)
def local_min(x,y):
    if y and b.C[3][y]>x:
        return b.INF
    lo=max(b.A[2][x],b.C[2][y])
    for e in range(lo,CAP+1):
        if b.lower2(e,x)<=y:
            return e
    return b.INF

@memo(None)
def growth(x,y):
    """Lower bound for added triangles with x added K4, y added K5,
    conditional on total added triangles <= CAP."""
    if x==0 and y==0:
        return 0
    z=local_min(x,y)
    for a in range(x+1):
        for c in range(y+1):
            if (a,c)==(0,0) or (a,c)==(x,y):
                continue
            z=min(z,local_min(a,c)+growth(x-a,y-c))
    return z

def core14():
    """Exact clique vectors for all 14-vertex K6-free positive cores
    with 130<=p<=146; use expansion lemma to get five parts."""
    partlist=[a for a in combinations_with_replacement(range(1,11),5)
              if sum(a)==14 and sum(Fraction(1,x) for x in a)<2]
    assert partlist==[(2,2,3,3,4),(2,3,3,3,3)]
    out=set()
    for parts in partlist:
        pp=[i for i,n in enumerate(parts) for _ in range(n)]
        E=[(i,j) for i in range(14) for j in range(i+1,14) if pp[i]!=pp[j]]
        allc={k:[frozenset(combinations(C,2)) for C in combinations(range(14),k)
                 if len({pp[i] for i in C})==k] for k in (3,4,5)}
        masks=[sum(1<<j for j,C in enumerate(allc[5]) if edge in C) for edge in E]
        assert min((a|c|d).bit_count() for a,c,d in combinations(masks,3))>len(allc[5])-130
        for k in range(3):
            for rem in combinations(E,k):
                rem=set(rem)
                t,q,p=(sum(not(C&rem) for C in allc[j]) for j in (3,4,5))
                if 130<=p<=146 and 2*p>q:
                    out.add((p,q,t))
    assert out=={(132,260,201),(144,276,208)}
    return out

def main():
    assert all(b.S5[4][p]>=2*p for p in range(1,130))
    assert b.S5[3][130]==201
    assert all(b.C[3][y]>=2*y for y in range(1,22))
    assert b.C[2][22]==30
    base=core14()
    print('Exact 14-vertex core vectors (p,q,t):',sorted(base))
    expected={75:5,76:18,77:27,78:41}
    for n in range(75,79):
        tested=0; remain=[]
        for p,D,e,t,q in b.candidates(n):
            if b.global_lower(t,q)>p:
                continue
            tested+=1
            assert 130<=p<=146 and 201<=t<=220 and q<=291
            assert t-201<=CAP
            hits=[]
            for pp,qq,tt in base:
                if pp<=p and qq<=q and tt+growth(q-qq,p-pp)<=t:
                    hits.append((pp,qq,tt,14))
            for pp in range(130,p+1):
                for qq in range(b.S5[4][pp],min(q,2*pp-1)+1):
                    hi=t-growth(q-qq,p-pp)
                    for tt in range(max(b.S5[3][pp],b.S4[3][qq]),hi+1):
                        if b.global_lower(tt,qq)>pp:
                            continue
                        for v in range(15,3*tt//30+1):
                            if mincore_possible(tt,qq,pp,v):
                                hits.append((pp,qq,tt,v))
            if hits:
                remain.append((p,D,t,q,hits))
        assert tested==expected[n]
        print(n,'tested',tested,'survivors',len(remain),flush=True)
        assert not remain,remain
    print('PASS: all 91 predecessor survivors excluded; exact strict minimum 79.')
if __name__=='__main__':main()
