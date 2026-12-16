#!/usr/bin/env python3
"""Exact necessary spectral enumeration and Gewirtz square-space certificate.
See im-results/triangle-free-d5-spectral-agent16.md. Python 3, stdlib only.
"""
from fractions import Fraction
from itertools import combinations
from math import isqrt
from collections import Counter


def eigenmultiplicities(k, g, r, p):
    n = 1 + k + Fraction(k * (k-1), g)
    if n.denominator != 1:
        return None
    N = int(n) * (r-1)
    m = k-g-(r-1)*p
    if m < 0 or p < g or (0 < m < g):
        return None
    # Nonfiber polynomial X^3 - s X^2 - B X + k*s.
    s = m-p
    B = k + g*(k-1)
    roots = [t for t in range(-k, k+1) if t**3-s*t*t-B*t+k*s == 0]
    if not roots:
        # An irreducible monic cubic forces equal multiplicities of all
        # conjugates, hence trace zero gives s=0, contradicting no root.
        return None
    t = roots[0]
    q = s-t
    z = t*t-s*t-B
    discriminant = q*q-4*z
    if discriminant <= 0 or t*t-q*t+z == 0:
        return None
    rt = isqrt(discriminant)
    if rt*rt == discriminant:
        if (q-rt) % 2:
            return None
        vals = [t, (q-rt)//2, (q+rt)//2]
        if len(set(vals)) != 3 or min(vals) < -k or max(vals) > k:
            return None
        mult = []
        for i, x in enumerate(vals):
            y,w = [v for j,v in enumerate(vals) if i!=j]
            mu = Fraction(N*(k+y*w),(x-y)*(x-w))
            if mu <= 0 or mu.denominator != 1:
                return None
            mult.append((x,int(mu)))
        assert sum(mu for _,mu in mult)==N
        assert sum(x*mu for x,mu in mult)==0
        assert sum(x*x*mu for x,mu in mult)==N*k
        return mult
    mu = Fraction(N*(k+z),t*t-q*t+z)
    nu = (N-mu)/2
    if min(mu,nu) <= 0 or mu.denominator != 1 or nu.denominator != 1:
        return None
    if mu*t+nu*q != 0 or mu*t*t+nu*(q*q-2*z)!=N*k:
        return None
    # Both real quadratic roots in [-k,k]: vertex within the interval,
    # polynomial nonnegative at the endpoints.
    if abs(q)>2*k or k*k-q*k+z<0 or k*k+q*k+z<0:
        return None
    return [(t,int(mu)),(f"roots of X^2 - ({q})X + ({z})",int(nu))]


def enumerate_pairs(k,g):
    for r in range(2,(k-g)//g+2):
        for p in range(g,(k-g)//(r-1)+1):
            m = k-g-(r-1)*p
            M = eigenmultiplicities(k,g,r,p)
            if M is not None:
                yield r,p,m,M


# Gewirtz graph literal disjointness model (MathWorld, GewirtzGraph).
WORDS='''abcilu abdfrs abejop abgmnq acdghp acfjnt ackmos
ademtu adjklq aefgik aehlns afhoqu aglort ahijmr
aipqst aknpru bcdekn bchjqs bcmprt bdgijt bdhlmo
beflqt beghru bfhinp bfjkmu bgklps bikoqr bnostu
cdfimq cdjoru cefpsu cegjlm cehiot cfhklr cginrs
cgkqtu clnopq degoqs deilpr dfglnu dfkopt dhiksu
dhnqrt djmnps efmnor ehkmpq eijnqu ejkrst fghmst
fgjpqr fijlos ghjkno gimopu hjlptu iklmnt lmqrsu'''.split()


def rank_gf2(rows):
    pivots={}
    for v in rows:
        while v:
            p=v.bit_length()-1
            if p not in pivots:
                pivots[p]=v
                break
            v^=pivots[p]
    return len(pivots)


def gewirtz():
    n=len(WORDS); W=list(map(set,WORDS))
    assert n==56 and len(set(WORDS))==n
    N=[{j for j in range(n) if W[i].isdisjoint(W[j])} for i in range(n)]
    assert all(len(s)==10 for s in N)
    assert all(len(N[i]&N[j])==(0 if j in N[i] else 2) for i in range(n) for j in range(i))
    edges={e:i for i,e in enumerate((i,j) for i in range(n) for j in sorted(N[i]) if i<j)}
    assert len(edges)==280
    def edge(a,b):
        return 1 << edges[tuple(sorted((a,b)))]
    squares=set(); hist=Counter()
    for x,y in combinations(range(n),2):
        if y in N[x]:continue
        a,b=sorted(N[x]&N[y]); squares.add(edge(x,a)^edge(a,y)^edge(y,b)^edge(b,x))
        L=N[x]-N[y]; R=N[y]-N[x]
        H={u:N[u]&R for u in L}|{v:N[v]&L for v in R}
        assert all(len(s)==2 for s in H.values())
        todo=set(H); sizes=[]
        while todo:
            C={todo.pop()}; stack=list(C)
            while stack:
                new=H[stack.pop()]&todo
                C|=new;todo-=new;stack.extend(new)
            sizes.append(len(C)//2)
        hist[tuple(sorted(sizes))]+=1
    assert hist=={(4,4):1260}
    assert len(squares)==630
    assert all(v.bit_count()==4 for v in squares)
    # SRG with mu=2 is connected; noncomplete-bipartite with diameter 2
    # is not bipartite. Thus its even cycle subspace has dimension E-V.
    rank=rank_gf2(sorted(squares))
    assert rank==len(edges)-n==224
    print('Gewirtz:',n,'vertices,',len(edges),'edges,',len(squares),'squares, rank',rank,'terminal blocks',hist)


def main():
    cases=[('C5',2,1,[(2,1,0)]),('Petersen',3,1,[(2,1,1),(2,2,0)]),
           ('Clebsch',5,2,[(2,3,0)]),('Hoffman-Singleton',7,1,[(2,6,0)]),
           ('Gewirtz',10,2,[(2,4,4),(2,8,0),(4,2,2)]),('M22',16,4,[(2,12,0)]),
           ('Higman-Sims',22,6,[(2,16,0)]),('hypothetical Moore',57,1,[(2,56,0)])]
    for name,k,g,expected in cases:
        rows=list(enumerate_pairs(k,g))
        assert [x[:3] for x in rows]==expected
        print(name,k,g,rows)
    gewirtz()
    print('PASS: eight spectral enumerations and exact GF(2) square-space certificate')

if __name__=='__main__':main()
