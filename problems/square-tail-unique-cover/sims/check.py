"""Finite exact regressions for square-tail and polynomial-tail constructions."""
from math import isqrt
from itertools import combinations


def divisors(d):
    out = []
    for e in range(1, isqrt(d) + 1):
        if d % e == 0:
            out.append(e)
            if e * e != d:
                out.append(d // e)
    return out


def collision_points(poly, a, fa, b, fb):
    # Strictly increasing, strictly increasing gaps for n >= 1.
    if a > b:
        return collision_points(poly, b, fb, a, fa)
    assert a < b and min(fa, fb) >= 1
    delta = b - a
    out = set()
    for gap in divisors(delta):
        lo = max(fb, fa-gap)
        hi = lo + delta + 1
        while lo < hi:
            m = (lo + hi) // 2
            if poly(m+gap) - poly(m) < delta:
                lo = m + 1
            else:
                hi = m
        m = lo
        if poly(m+gap)-poly(m) == delta:
            out.add(a+poly(m+gap))
    assert len(out) <= len(divisors(delta))
    return out


def member(poly, a, f, z):
    if z < a+poly(f):
        return False
    lo = f
    hi = max(f, z-a+1)
    while lo < hi:
        n = (lo+hi)//2
        if a+poly(n) < z:
            lo = n+1
        else:
            hi = n
    return a+poly(lo) == z


def greedy(poly, radius, mod=1, residues=(0,)):
    tails = []
    doubled = set()
    for x in [0]+[v for k in range(1, radius+1) for v in (k,-k)]:
        if any(member(poly,a,f,x) for a,f in tails):
            continue
        f = max(1, (tails[-1][1]+1) if tails else 1)
        while True:
            a = x-poly(f)
            if a % mod not in residues or any(a >= b for b,_ in tails) or a+poly(f+1) <= 0:
                f += 1
                continue
            overlaps = set().union(*(collision_points(poly,a,f,b,g) for b,g in tails))
            if overlaps & doubled or any(z <= 0 for z in overlaps):
                f += 1
                continue
            tails.append((a,f))
            doubled |= overlaps
            break
    for z in range(-radius,radius+1):
        reps = sum(member(poly,a,f,z) for a,f in tails)
        assert 1 <= reps <= 2 and (z > 0 or reps == 1)
    complete = set()
    for (a,f),(b,g) in combinations(tails,2):
        points = collision_points(poly,a,f,b,g)
        assert not complete & points, 'triple collision'
        complete |= points
    assert complete == doubled and all(z > 0 for z in doubled)
    return len(tails), len(doubled), tails[-1][1]


def main():
    checked = 0
    for a in range(-12,13):
        for b in range(a+1,13):
            for f in range(1,5):
                for g in range(1,5):
                    exact = collision_points(lambda n:n*n,a,f,b,g)
                    D=b-a
                    literal={a+n*n for n in range(f,D+1)} & {b+m*m for m in range(g,D+1)}
                    assert exact == literal
                    H=max(abs(a),abs(b))
                    assert all(z <= H+(2*H)**2 for z in exact)
                    checked += 1
    assert checked == 4800
    print('square pair intersection cases:',checked)
    for name,p,mod,res in [('square',lambda n:n*n,2,(0,)),('cube',lambda n:n**3,1,(0,)),('quadratic',lambda n:2*n*n+n,4,(0,))]:
        assert { (r+p(n))%mod for r in res for n in range(mod)} == set(range(mod))
        size,doubles,maxf=greedy(p,24,mod,res)
        print(f'{name}: all 49 targets, {size} tails, {doubles} positive double points, largest cutoff {maxf}')
    print('finite greedy and literal intersection checks PASS')

if __name__ == '__main__':
    main()
