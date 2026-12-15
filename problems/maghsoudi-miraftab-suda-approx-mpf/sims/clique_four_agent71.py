"""Exact scalar certificate for n <= 4e (ordinary Boolean clique product).

Every computation uses fractions.Fraction; no numerical tolerance or graph
sampling.  The accompanying proof gives the reduction and soundness of every
rejection rule.  k=1,...,15 is min(b,c); k=16 denotes both maxima >=16.
For e>=20 the continuous rational boxes cover all normalized possibilities.
For e<20 the finite integer enumeration covers the exact parameter lattice.
"""
from fractions import Fraction as F
from collections import Counter

Z, O = F(0), F(1)
K = 16
E0 = 20


def saving(ph, den):
    """Lower bound for the nonnegative saving 1-P/(M-d_other)."""
    return max(Z, 1-ph/den) if den > 0 else Z


def finite(box, k):
    """Reject a five-dimensional box for fixed smaller induced maximum k."""
    (pl, ph), (hl, hh), (ql, qh), (wl, wh), (zl, zh) = box
    if (pl-k*hh > qh or (k-1)*pl > k*wh or ql+zl > 1
            or wl+zl > 1 or ph < k*k*hl):
        return 'domain'
    ml = 2+ql+wl+zl+2*hl
    mh = 2+qh+wh+zh+2*hh
    PL, PH = pl+hl, ph+hh
    U = min(O, 1-wl-zl, 2*qh-(pl-2*k*hh if k > 1 else Z))
    V = min(O, 1-ql-zl, 2*wh-(F(k-2,k)*pl if k >= 2 else Z))
    if U < 0 or V < 0:
        return 'eligible'
    fr = max(Z, 1-qh-zh)
    fc = max(Z, 1-wh-zh)+max(Z, F(k-1,k)*pl-(k-1)*zh)
    if fc > 1:
        return 'defects'
    slack = F(max(0,k-2),2)*max(Z, pl/k-zh)
    # The row-only active-defect saving is nonnegative.  Avoid division
    # by zero at the h=0 asymptotic face by using zero when hl=0.
    if hl > 0 and k > 1:
        slack += max(Z,k-zh/hl)*max(Z,pl/k-2*hh)/2
    S = 3-slack
    den = 2-PL/mh
    assert den > 0
    rmin = max(4, 2*(k//2+1))
    D, DP = (1-F(k,rmin))*ml, Z
    assert 1-U/(k*ml) > 0
    cap = min(1+U, (1+U*(1-F(1,k)))/(1-U/(k*ml)))
    cap2 = 1+V
    # Two monotone tightening rounds.  D,DP are lower bounds and
    # cap,cap2 upper bounds on d,d'.  Updating them never loses a feasible point.
    for _ in range(2):
        dv = max(ml-cap2, 1+ql-wh+zl+2*hl+(F(k-2,k)*pl if k>=2 else Z))
        du = max(ml-cap, 1+wl-qh+zl+2*hl+(pl-2*k*hh if k>=2 else Z))
        D = max(D, (ml-PH+fr*saving(PH,dv))/den)
        DP = max(DP, (ml-PH+fc*saving(PH,du))/den)
        if D > cap or DP > cap2 or D+DP > S:
            return 'directed'
        cap, cap2 = min(cap,S-DP), min(cap2,S-D)
    return None


def large(box):
    """Reject a four-dimensional box when both induced maxima are >= K."""
    (pl,ph),(hl,hh),(ql,qh),(zl,zh) = box
    if (2-F(1,K))*pl-K*hh > qh or ql+2*zl > 2 or ph < K*K*hl:
        return 'domain'
    ml, mh = 2+ql+zl+2*hl, 2+qh+zh+2*hh
    PL, PH = pl+hl, ph+hh
    eh = 1+min(O,2*qh-(2-F(2,K))*pl+2*K*hh)/2
    if eh < 1:
        return 'eligible'
    den = 2-PL/mh
    assert den > 0
    D0 = (ml-PH)/den
    if D0 > eh:
        return 'baseline'
    dm = min(F(2),2*eh-D0)
    f = max(Z,2-qh-2*zh)
    low = ml-PH-2*eh+PL*eh/mh+f*saving(PH,ml-dm)/2
    if low > 0:
        return 'directed'
    return None


def prove_large_error(k):
    hmax = min(F(1,k*k), F(1,E0))
    if k == K:
        initial = ((Z,O),(Z,hmax),(Z,F(2)),(Z,O))
        rule = large
    else:
        initial = ((Z,O),(Z,hmax),(Z,O),(Z,O),(Z,O))
        rule = lambda box: finite(box,k)
    count = Counter()
    stack = [(initial,0)]
    max_depth = 0
    while stack:
        box, dep = stack.pop()
        count['boxes'] += 1
        max_depth = max(max_depth,dep)
        ans = rule(box)
        if ans:
            count[ans] += 1
            continue
        j = max(range(len(box)),key=lambda i:box[i][1]-box[i][0])
        lo, hi = box[j]
        if dep >= 70 or lo == hi:
            raise AssertionError(('unclosed box',k,box,dep))
        mid = (lo+hi)/2
        for interval in ((lo,mid),(mid,hi)):
            child = box[:j]+(interval,)+box[j+1:]
            stack.append((child,dep+1))
    leaves = sum(v for name,v in count.items() if name != 'boxes')
    assert count['boxes'] == 2*leaves-1
    return dict(count),max_depth


def prove_small_error():
    """All integer support parameters, no assumption of the old five bound."""
    survivors = []
    total = 0
    for e in range(1,E0):
        tested, remain = 0, []
        for b in range(1,e+1):
            for c in range(b,e//b+1):
                p,h = F(b*c,e),F(1,e)
                for q in range(b*c-b,e):
                    for w in range(b*c-c,e):
                        for i in range(min(e-q,e-w)+1):
                            box = tuple((x,x) for x in (p,h,F(q,e),F(w,e),F(i,e)))
                            tested += 1
                            if finite(box,b) is None:
                                remain.append((e,b,c,q,w,i))
        print('small',e,'tested',tested,'survivors',remain,flush=True)
        total += tested
        survivors.extend(remain)
    # The manuscript eliminates this last tuple by both full-degree caps.
    # r,s >= 4, m >= 20 imply D_B,D_C >= 10; e=7, u,v <=4,
    # D_B <= 7+(1-1/r)*u and D_B >= m*(1-2/r) imply r=4,u=4,m=20.
    # The transpose forces v=4; then u+v=8>e.  Exact arithmetic below
    # also checks the endpoint r=4 and monotonic exclusion r>=6.
    assert survivors == [(7,2,2,2,2,0)]
    assert 20*(1-F(2,4)) == 7+(1-F(1,4))*4 == 10
    assert 20*(1-F(2,6)) > 7+(1-F(1,6))*4
    assert 20-40*F(1,6) - (11-4*F(1,6)) == 3
    assert 4+4 > 7
    return total


if __name__ == '__main__':
    for k in range(1,K+1):
        result, depth = prove_large_error(k)
        print('large',k,'boxes',result,'depth',depth,flush=True)
    total = prove_small_error()
    print('PASS: all interval boxes and',total,'exact small-error tuples',flush=True)
