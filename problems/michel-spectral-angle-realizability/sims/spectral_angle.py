"""Exact angular tests for directed zero, exact, and fixed-sign patterns.
Rows are indexed by target, columns by source. Entries 0, +/-1; signs
ignored in permissive/exact modes. All calculations use integers/Fraction.
"""
from fractions import Fraction
from itertools import product, combinations


def sccs(A):
    n = len(A)
    reach = [set([j]) | {i for i in range(n) if A[i][j]} for j in range(n)]
    for k in range(n):
        for j in range(n):
            if k in reach[j]:
                reach[j].update(reach[k])
    unseen = set(range(n))
    while unseen:
        i = min(unseen)
        C = sorted(j for j in unseen if j in reach[i] and i in reach[j])
        unseen.difference_update(C)
        yield [[A[i][j] for j in C] for i in C]


def permissive_component(A, q=None):
    """All-active forced-phase closure. q=None means generic order."""
    n = len(A)
    N = [[j for j in range(n) if A[i][j]] for i in range(n)]
    if not n or any(not row for row in N):
        return False
    label = list(range(n))
    h = [0]*n
    def norm(a):
        return a if q is None else a % q
    while True:
        changed = False
        for i, row in enumerate(N):
            j = row[0]
            if not all(label[k] == label[j] and norm(h[k]-h[j]) == 0 for k in row):
                continue
            # Required phase_j = phase_i + theta.
            if label[i] == label[j]:
                if norm(h[j]-h[i]-1) != 0:
                    return False
            else:
                c, d = label[i], label[j]
                offset = h[i]+1-h[j]
                for k in range(n):
                    if label[k] == d:
                        h[k] = norm(h[k]+offset)
                        label[k] = c
                changed = True
        if not changed:
            return True


def permissive(A, q=None):
    return any(permissive_component(C,q) for C in sccs(A))


def row_unsigned(inputs, target, M, exact):
    """Projective phases modulo M; target=None means zero vector."""
    m = len(inputs)
    if m == 0:
        return target is None
    D = set(inputs)
    if len(D) == 1:
        if target is None:
            return not exact or m >= 2
        return target in D
    if not exact or len(D) >= 3:
        return True
    a,b = sorted(D)
    for single,other in [(a,b),(b,a)]:
        if inputs.count(single) == 1 and (target is None or target == other):
            return False
    return True


def row_signed(inputs,target,M):
    """Oriented phases modulo 2M, target=None means zero vector."""
    D = sorted(set(inputs))
    if not D:
        return target is None
    if len(D) == 1:
        return target == D[0]
    if len(D) == 2 and (D[1]-D[0]) == M:
        return target is None or target in D
    for k,a in enumerate(D):
        b = D[(k+1)%len(D)]
        gap = (b-a)%(2*M)
        if gap >= M:
            # Complementary arc [b,a] of length <= M; strict interior.
            return target is not None and 0 < (target-b)%(2*M) < (a-b)%(2*M)
    # No semicircle contains the inputs.
    return True


def grid_test(A, t, mode='exact'):
    """Any rational t=theta/pi in (0,1); exact finite grid theorem."""
    t = Fraction(t)
    assert 0 < t < 1 and mode in ('permissive','exact','signed')
    n = len(A)
    for s in range(1,n+1):
        M = t.denominator*s
        shift = t.numerator*s
        P = 2*M if mode == 'signed' else M
        for S in combinations(range(n),s):
            active = set(S)
            rows = [[(j, (M if mode == 'signed' and A[i][j] < 0 else 0))
                     for j in S if A[i][j]] for i in range(n)]
            if any(not rows[i] for i in S):
                continue
            if mode != 'permissive' and any(len(rows[i]) == 1 for i in range(n) if i not in active):
                continue
            for tail in product(range(P), repeat=s-1):
                x = dict(zip(S,(0,)+tail))
                ok=True
                for i,R in enumerate(rows):
                    ins=[(x[j]+d)%P for j,d in R]
                    y=(x[i]+shift)%P if i in active else None
                    if mode=='signed':
                        b=row_signed(ins,y,M)
                    else:
                        b=row_unsigned(ins,y,M,mode=='exact')
                    if not b:
                        ok=False
                        break
                if ok:
                    return True
    return False


def farey(n):
    return sorted({Fraction(a,b) for b in range(1,n+1) for a in range(b+1)})


def signed_cells(A):
    """Return exact accepted grid points and open-cell endpoints."""
    F=farey(len(A))
    pts=[t for t in F[1:-1] if grid_test(A,t,'signed')]
    cells=[]
    for a,b in zip(F,F[1:]):
        t=Fraction(a.numerator+b.numerator,a.denominator+b.denominator)
        if grid_test(A,t,'signed'):
            cells.append((a,b))
    return pts,cells


def cycle(n,negative=False):
    A=[[0]*n for _ in range(n)]
    for j in range(n):
        A[(j+1)%n][j]=-1 if negative and j==0 else 1
    return A


def tests():
    nchecks=0
    for n in (1,2,3):
        for bits in product((0,1),repeat=n*n):
            A=[bits[i*n:(i+1)*n] for i in range(n)]
            for q in range(2,n+2):
                expected=permissive(A,q if q<=n else None)
                t=Fraction(1,q)
                assert grid_test(A,t,'permissive')==expected,(A,t)
                exact=grid_test(A,t,'exact')
                assert not exact or expected
                if q>n:
                    assert exact==expected,(A,t)
                # Irrational-class denominator and numerator invariance.
                if q==3:
                    assert grid_test(A,Fraction(2,3),'exact')==exact
                nchecks+=1
    print('exhaustive zero patterns n<=3: %d pattern/denominator checks'%nchecks)
    for n in range(2,5):
        for neg in (False,True):
            A=cycle(n,neg)
            pts,cells=signed_cells(A)
            expect=[Fraction(k,n) for k in range(1,n) if k%2==int(neg)]
            assert pts==expect and not cells,(n,neg,pts,cells)
            for t in farey(n)[1:-1]:
                assert grid_test(A,t,'exact')==((n*t).denominator==1)
    print('signed and unsigned cycles n=2..4: sharp Farey boundary checks')
    # Two diagonal loops and opposite-signed off-diagonals.
    # trace sign fixes which half plane; zero diagonal trace gives imaginary axis.
    for a,d in product((-1,0,1),repeat=2):
        A=[[a,1],[-1,d]]
        for t in (Fraction(1,4),Fraction(1,2),Fraction(3,4)):
            traces={0} if a==d==0 else ({1} if a>=0 and d>=0 else ({-1} if a<=0 and d<=0 else {-1,0,1}))
            assert grid_test(A,t,'signed')==((1 if t<Fraction(1,2) else (-1 if t>Fraction(1,2) else 0)) in traces),(A,t)
    print('2x2 signed diagonal/negative-cycle analytic checks: 27')
    # Six-vertex support obstruction is analytic, test at graph level only for permissive.
    A=cycle(6); A[0][3]=A[0][4]=1
    assert permissive(A,2) and all(permissive(A,q) for q in range(2,7)) and permissive(A,None)
    print('six-cycle common-anchor permissive full angle test passed')

if __name__=='__main__':
    tests()
