"""Exact certificates for restricted-minimum three-type pinwheel covering.

No third-party packages. Default: verify the claimed sharp thresholds for
minimum period m=4,...,15. The proof explains why the finite search is
exhaustive except for prefixes handled by explicit balanced calendars.
"""
from fractions import Fraction as Q
from itertools import permutations
from collections import Counter
from math import gcd
import sys


def ceil(q):
    return -(-q.numerator // q.denominator)


def density(teams):
    return sum((Q(x, a) for a, x in teams), Q(0))


def threshold(m):
    return 1 + max(Q(r, m*(r+1))-Q(r, m*(m+1)) for r in range(1, m))


def pair_params(first, second):
    a, x = first; b, y = second
    t = 1-Q(x,a); b1=ceil(b*t)
    if y>=b1: return None
    u=1-Q(y,b1)
    return t*u, (1-Q(1,t.denominator))*u+1-Q(1,u.denominator)


def folds(teams):
    """Single whole-team fold into the exact two-type theorem."""
    for i, (a,x) in enumerate(teams):
        if x>=a:return True
        (b,y),(c,z)=[t for j,t in enumerate(teams) if j!=i]
        b1=(b*(a-x)+a-1)//a; c1=(c*(a-x)+a-1)//a
        if y*c1+z*b1>=b1*c1:return True
    return False


def check_word(teams,word,rate):
    """Independently check team capacities and balanced holes in all windows."""
    L=len(word); h=word.count('.')
    assert L>0 and h>0 and set(word)<=set('AB.') and Q(h,L)<=rate
    for i,(p,x) in enumerate(teams):
        ch=chr(65+i); q,r=divmod(p,L)
        assert all(q*word.count(ch)+sum(word[(j+s)%L]==ch for s in range(r))<=x for j in range(L))
    for j in range(L):
        n=0
        for r in range(1,L):
            n+=word[(j+r-1)%L]=='.'
            assert n*L<=r*h+L-1
    return True


def fill(teams,L,h):
    """Find a periodic word on a prescribed balanced hole calendar.

    This is only a witness generator, NOT a source of negative certificates.
    Integer potentials solve upper difference constraints on cumulative A.
    Every returned word is checked by check_word independently.
    """
    (a,x),(b,y)=teams
    H=[((i+1)*h)//L-(i*h)//L for i in range(L)]
    def Hsum(t,p):return ((t+p)*h)//L-(t*h)//L
    lo=max(0,L-h-(L*y)//b);hi=min(L-h,(L*x)//a)
    for k in range(lo,hi+1):
        edges=[]
        def edge(u,v,w):edges.append((u%L,v%L,w-(v//L-u//L)*k))
        for i in range(L):
            edge(i,i+1,1-H[i]);edge(i+1,i,0)
            edge(i,i+a,x);edge(i+b,i,y-b+Hsum(i,b))
        d=[0]*L
        for _ in range(L):
            changed=False
            for u,v,w in edges:
                if d[v]>d[u]+w:d[v]=d[u]+w;changed=True
            if not changed:break
        else:continue
        word=''.join('.' if H[i] else 'A' if d[(i+1)%L]+((i+1)//L)*k-d[i] else 'B' for i in range(L))
        assert check_word(teams,word,Q(h,L))
        return word
    return None


def find_word(teams,rate,cap=120):
    D=density(teams)
    for coprime in (True,False):
        for L in range(1,cap+1):
            for h in range(max(1,ceil((1-D)*L)),min(L,(rate*L).numerator//(rate*L).denominator)+1):
                if (gcd(L,h)==1)!=coprime:continue
                w=fill(teams,L,h)
                if w is not None:
                    assert check_word(teams,w,rate)
                    return w
    return None


def verify(m,T):
    """All finite residual cases and all unbounded prefixes."""
    bmax=ceil(1/(T-1))-1
    stats=Counter(); exceptional=[]; unbounded=[]
    for a in range(m,bmax+1):
        for b in range(a+1,bmax+1):
            for x in range(1,a):
                t=1-Q(x,a);q=ceil(b*t)
                if 1+(1-Q(1,t.denominator))/b<=T:continue
                for y in range(1,q):
                    pair=((a,x),(b,y));D=density(pair)
                    if D>=1:continue
                    opts=[pair_params(*o) for o in permutations(pair)]
                    if None in opts:continue
                    stats['prefix']+=1
                    bounds=[ceil(e/(T-D-s))-1 for s,e in opts if D+s<T]
                    if not bounds:
                        unbounded.append(pair)
                        continue
                    cmax=min(bounds);stats['maxc']=max(stats['maxc'],cmax)
                    gap=T-D
                    for c in range(b+1,cmax+1):
                        z=(gap.numerator*c+gap.denominator-1)//gap.denominator
                        if z>=c:continue
                        stats['cases']+=1
                        teams=pair+((c,z),)
                        if not folds(teams):exceptional.append(teams)
    for pair in unbounded:
        w=find_word(pair,T-density(pair))
        assert w is not None,('unbounded',m,pair)
        stats['unbounded']+=1
    for teams in exceptional:
        for i,(p,x) in enumerate(teams):
            pair=tuple(t for j,t in enumerate(teams) if i!=j)
            w=find_word(pair,Q(x,p))
            if w is not None:break
        else:raise AssertionError(('finite exception',m,teams))
        stats['exceptional']+=1
    return dict(stats)

EXPECTED={
    4:(6193,450,171,7,0),5:(13333,774,412,10,0),
    6:(18500,981,835,8,0),7:(23462,1284,890,13,0),
    8:(32495,1582,1159,10,0),9:(46435,2215,1696,15,0),
    10:(69686,2980,3643,17,0),11:(96999,3699,7919,26,0),
    12:(110753,4369,2397,22,0),13:(211788,5345,30818,24,0),
    14:(176055,6371,5243,28,2),15:(220016,7548,4674,31,0),
}

if __name__=='__main__':
    for m in map(int,sys.argv[1:] or range(4,16)):
        T=threshold(m);s=verify(m,T)
        got=tuple(s.get(k,0) for k in ('cases','prefix','maxc','unbounded','exceptional'))
        if m in EXPECTED:assert got==EXPECTED[m],(m,got,EXPECTED[m])
        print(m,T,got,'PASS',flush=True)
