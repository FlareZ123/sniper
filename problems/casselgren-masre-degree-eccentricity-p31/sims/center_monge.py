"""Exact rational implementation of the center-saturated Monge minimum.
For integer a<0, b>0. The mathematical recurrence is valid for real exponents.
"""
from fractions import Fraction as Q
from bounds import min_index


def monotone_minima(rows, cols, value):
    """Return leftmost minimizing column for each row, for a Monge matrix."""
    out = {}
    def rec(i, j, lo, hi):
        if i >= j:
            return
        k = (i+j)//2
        r = rows[k]
        v, c = min((value(r, cols[p]), p) for p in range(lo, hi+1))
        out[r] = (cols[c], v)
        rec(i, k, lo, c)
        rec(k+1, j, c, hi)
    if rows and cols:
        rec(0, len(rows), 0, len(cols)-1)
    return out


def center_min(n, Delta, a, b):
    if Delta == 2:
        return min_index(n, Delta, a, b)
    C = Delta-1
    f = [Q(1+d)**a for d in range(n+1)]
    g = [Q(e)**b for e in range(n+1)]
    penalty = n*g[n-1]+1
    def B(k,l):
        q,u = divmod(l,k)
        return (k-u)*f[q]+u*f[q+1]
    best = None
    for D in range(2,n):
        R = D//2
        w = (D+1)//2
        # All rows after center: k>=2, m=n_remaining_after_current_layer.
        nxt = {(k,0):k*g[D] for k in range(2,n+1)}
        # For odd D root pair t=0 is handled separately, forcing saturation.
        for t in range(R-1,0,-1):
            cur = {}
            for m in range(2,n-1):
                cols = [l for l in range(2,m+1) if (l,m-l) in nxt]
                rows = list(range(2,n-m+1))
                if not rows or not cols:
                    continue
                def value(k,l):
                    return g[w+t]*B(k,l)+nxt[l,m-l]+penalty*max(0,l-C*k)
                for k,(l,z) in monotone_minima(rows,cols,value).items():
                    if l <= C*k:
                        cur[k,m] = z
            nxt = cur
        if D%2 == 0:
            z = nxt.get((Delta,n-1-Delta))
            if z is not None:
                z += f[Delta-1]*g[w]
                best = z if best is None else min(best,z)
        else:
            for l in range(C+1,min(2*C,n-2)+1):
                z = nxt.get((l,n-2-l))
                if z is not None:
                    z += (f[C]+f[l-C])*g[w]
                    best = z if best is None else min(best,z)
    return best


if __name__ == '__main__':
    from time import perf_counter
    import sys
    upper = int(sys.argv[1]) if len(sys.argv)>1 else 18
    t = perf_counter(); count=0
    for n in range(3,upper+1):
        for Delta in range(2,n):
            for a,b in [(-1,1),(-2,1),(-1,2),(-3,4),(-4,1)]:
                u=center_min(n,Delta,a,b);v=min_index(n,Delta,a,b)
                assert u==v,(n,Delta,a,b,u,v)
                count+=1
        print(n,count,flush=True)
    print('PASS',count,'exact comparisons',round(perf_counter()-t,2),'seconds')
