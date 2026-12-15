"""Exact second-Weyr-column distribution for unmarked endpoint matchings.

Each ordinary base edge has one endpoint of each color. Contract the
base matching, choose a cyclic orientation, and encode the outgoing
endpoint colors by a binary word. The two marked wrap coefficients can
change any local Weyr column by at most two.
"""
from collections import Counter
from functools import lru_cache as cache
from math import comb, factorial

def run_lengths(word):
    n=len(word)
    cuts=[i for i in range(n) if word[i]!=word[i-1]]
    if not cuts:return ()
    return tuple((cuts[(j+1)%len(cuts)]-i)%n for j,i in enumerate(cuts))

def run_second(lengths):
    if not lengths:return 0
    long=[i for i,v in enumerate(lengths) if v>1]
    if not long:return 1
    gaps=[(long[(j+1)%len(long)]-i-1)%len(lengths) for j,i in enumerate(long)]
    return (len(long)-sum(g%2 for g in gaps))//2

@cache(None)
def word_counts(s,C):
    """Histogram X -> cyclic binary words (fixed indexed positions).
    C = number of cross target edges = number of equal adjacent bits.
    X = second local Weyr column. Reversal/complement invariant.
    """
    if not 0<=C<=s or (s-C)%2:return ()
    if C==s:return ((0,2),)
    if C==0:return ((1,2),)
    m=s-C;hist=Counter()
    for h in range(1,min(C,m)+1):
        G=m-h
        for O in range(G%2,min(h,G)+1,2):
            X=(h-O)//2
            assert X>=0
            num=2*s*comb(h,O)*comb((G-O)//2+h-1,h-1)*comb(C-1,h-1)
            q,r=divmod(num,h); assert r==0,(s,C,h,O)
            hist[X]+=q
    assert sum(hist.values())==2*comb(s,C),(s,C,hist)
    return tuple(sorted(hist.items()))

@cache(None)
def component_counts(s,C):
    """Connected target matchings on a specified s-element base-edge set."""
    out=[]
    for X,W in word_counts(s,C):
        z=W*factorial(s-1);q,r=divmod(z,2);assert r==0
        out.append((X,q))
    return tuple(out)

@cache(None)
def unmarked(N,l,o,C):
    """Exact histogram (J,X)->count, J inactive components, X second Weyr.
    The distinguished smallest base label fixes a component; recursion
    uses only integer binomial selections, with no labeling factorial loss.
    Intended for selected high-rank cells, not all N,l,o,C simultaneously.
    """
    if N==0:return (((0,0),1),) if (l,o,C)==(0,0,0) else ()
    if not (1<=l<=N and 0<=o<=l and 0<=C<=N and C%2==o%2 and N%2==o%2 and N>=2*l-o):return ()
    out=Counter()
    for s in range(1,N-l+2):
        if not 0<=o-s%2<=l-1:continue
        f=comb(N-1,s-1)
        for c in range(max(0,C-(N-s)),min(C,s)+1):
            if (s-c)%2:continue
            tail=unmarked(N-s,l-1,o-s%2,C-c)
            if not tail:continue
            for x,v in component_counts(s,c):
                for (j,z),w in tail:out[j+(c==0),z+x]+=f*v*w
    return tuple(sorted(out.items()))

@cache(None)
def marked(N,l,o,cat,C,q,kind):
    """Exact histogram (J,X)->count, matching A-mark fixed and B-mark free.
    q = number of DISTINCT inactive marked components. Kind is total,
    cross, same, or special (cross, sole cross edge of a distinct odd
    B-mark component). X excludes wrap modifications; actual X <= X+2.
    """
    if cat not in ('se','so','ee','eo','oo') or kind not in ('total','cross','same','special'):raise ValueError((cat,kind))
    if not (1<=l<=N and 0<=o<=l and 0<=C<=N and 0<=q<=2):return ()
    out=Counter()
    same=cat[0]=='s'
    for s in range(1,N+1):
        for c in range(max(0,C-(N-s)),min(C,s)+1):
            if (s-c)%2:continue
            A=component_counts(s,c)
            if not A:continue
            fa=comb(N-1,s-1)
            if same:
                if cat[1]!=('o' if s%2 else 'e') or q!=int(c==0) or kind=='special':continue
                f=fa*({'total':s,'cross':c,'same':s-c}[kind])
                if not f:continue
                for x,v in A:
                    for (j,z),w in unmarked(N-s,l-1,o-s%2,C-c):out[j+(c==0),z+x]+=f*v*w
                continue
            for t in range(1,N-s+1):
                if ''.join(sorted(('o' if s%2 else 'e','o' if t%2 else 'e')))!=cat:continue
                if not 0<=o-s%2-t%2<=l-2:continue
                fb=fa*comb(N-s,t)
                for d in range(max(0,C-c-(N-s-t)),min(C-c,t)+1):
                    if (t-d)%2 or q!=int(c==0)+int(d==0):continue
                    if kind=='special':
                        if not(t%2 and d==1):continue
                        f=fb
                    else:f=fb*({'total':t,'cross':d,'same':t-d}[kind])
                    if not f:continue
                    B=component_counts(t,d)
                    tail=unmarked(N-s-t,l-2,o-s%2-t%2,C-c-d)
                    for x,v in A:
                        for y,u in B:
                            for (j,z),w in tail:out[j+(c==0)+(d==0),z+x+y]+=f*v*u*w
    return tuple(sorted(out.items()))
