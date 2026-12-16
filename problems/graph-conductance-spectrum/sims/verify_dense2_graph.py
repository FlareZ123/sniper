"""Independent graph-edge check for the degree-two complement theorem.
No profile recurrence is used here. Every excluded finite component multiset
gets an explicit balanced cut; every survivor gets all original-graph cuts.
"""
from collections import Counter
from fractions import Fraction


def component_multisets(n, lo=2):
    if n == 0:
        yield ()
        return
    # Code 2*l = path of length l vertices, 2*l+1 = cycle.
    for c in range(lo, 2*n+2):
        l, t = divmod(c, 2)
        if t and l < 3:
            continue
        for tail in component_multisets(n-l, c):
            yield (c,) + tail


def graph_and_cut(parts):
    n = sum(c//2 for c in parts)
    q = sum(c%4 == 3 for c in parts) # odd cycle
    p = sum(c%4 == 2 for c in parts) # odd path
    a = q//2 if n%2 == 0 else max(0, (q-p-1)//2)
    a_path = (q+p)//2-a
    # For odd order floor((q+p)/2) larger alternating sides are selected.
    # For even order the cycle larger-side choices are as balanced as possible.
    k = n//2
    H = [0]*n
    mask = 0
    i = 0
    for c in parts:
        l,t = divmod(c,2)
        for j in range(l-1):
            H[i+j] |= 1 << (i+j+1)
            H[i+j+1] |= 1 << (i+j)
        if t:
            H[i] |= 1 << (i+l-1)
            H[i+l-1] |= 1 << i
        big = False
        if l%2:
            if t and a:
                big=True
                a-=1
            elif not t and a_path:
                big=True
                a_path-=1
        for j in range(l):
            if j%2 == (0 if big or l%2==0 else 1):
                mask |= 1 << (i+j)
        i += l
    assert a == a_path == 0 and mask.bit_count() == k
    G = [((1<<n)-1) ^ (1<<v) ^ H[v] for v in range(n)]
    return G, mask


def cut(G, S):
    vol = sum(G[v].bit_count() for v in range(len(G)) if S>>v&1)
    total = sum(g.bit_count() for g in G)
    c = sum((G[v]&~S).bit_count() for v in range(len(G)) if S>>v&1)
    return c, min(vol,total-vol)


def exact_score(G):
    n=len(G)
    full=(1<<n)-1
    degrees=[g.bit_count() for g in G]
    total=sum(degrees)
    # Enumerate one representative of every complementary pair of cuts,
    # retaining the highest vertex outside the selected side.
    size=1<<(n-1)
    vol=[0]*size
    inside=[0]*size
    p,q=1,1
    for S in range(1,size):
        bit=S & -S
        v=bit.bit_length()-1
        T=S^bit
        vol[S]=vol[T]+degrees[v]
        inside[S]=inside[T]+(G[v]&T).bit_count()
        c=vol[S]-2*inside[S]
        b=min(vol[S],total-vol[S])
        if c==0 or b==0:
            return Fraction(0,1)
        if c*q < p*b:
            p,q=c,b
    return Fraction(p,q)


def check():
    vals=Counter();total=survivors=direct_cuts=0
    for n in range(2,20):
        hist=Counter();cnt=pruned=0
        for ps in component_multisets(n):
            cnt+=1;total+=1
            G,mask=graph_and_cut(ps)
            a,b=cut(G,mask)
            if 9*a <= 5*b:
                pruned+=1
                continue
            # No positive margin can occur in the all-order exclusion range.
            assert n<=10 or (n%2 and n<=17), (n,ps,a,b)
            h=exact_score(G)
            assert h>Fraction(5,9), (n,ps,h)
            hist[h]+=1; vals[h]+=1;survivors+=1;direct_cuts+=(1<<(n-1))-1
        print(n,cnt,pruned,sorted(hist.items()))
    print('TOTAL',total,'survivors',survivors,'direct-cut representatives',direct_cuts)
    print('VALUES',len(vals),sorted(vals))
    assert len(vals)==22 and survivors==110

if __name__ == '__main__':
    check()
