from fractions import Fraction

def paths(n):
    def rec(h):
        if len(h) == 2*n+1:
            if h[-1] == 0:
                yield tuple(h)
            return
        k = len(h)-1
        if h[-1] < 2*n-k:
            yield from rec(h+[h[-1]+1])
        if h[-1] > 0:
            yield from rec(h+[h[-1]-1])
    return sorted(rec([0]), key=sum, reverse=True)

def count(h,p):
    # Number of opposite-color matchings with opener-count path p
    # for any orientation with absolute imbalance path h.
    v=1
    for j in range(1,len(h)):
        if h[j]>p[j]:
            return 0
        if p[j]<p[j-1]:
            v *= (p[j-1]+h[j-1]*(1 if h[j]<h[j-1] else -1))//2
    return v

def solve(w):
    ps=[p for p in paths((len(w)-1)//2) if all(x<=y for x,y in zip(p,w))]
    weights=[]
    for h in ps:
        weights.append((Fraction(1)-sum(count(h,p)*z for p,z in zip(ps,weights)))/count(h,h))
    return dict(zip(ps,weights))

if __name__ == '__main__':
    w=(0,1,2,3,2,3,2,3,2,1,0)
    h=(0,1,2,1,0,1,0,1,2,1,0)
    z=solve(w)
    assert z[h] == Fraction(-1,108)
    # Verify every equation of the uniquely triangular system.
    assert all(sum(count(k,p)*v for p,v in z.items())==1 for k in z)
    print('Exact negative profile weight:', z[h])
