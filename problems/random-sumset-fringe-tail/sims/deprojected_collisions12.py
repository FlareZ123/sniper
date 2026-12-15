"""Exact finite checks for the deprojected sparse collision theorem (A12).
No floating point, random simulation, or dependency outside the standard library.
The connected-cumulant and asymptotic probability arguments are analytic.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import comb

def h(r):
    return comb(max(r-1, 0), 3)

def q(r):
    return comb(r, 4)

def stats(A, diff):
    reps = defaultdict(list)
    pairs = combinations(A, 2) if diff else combinations_with_replacement(A, 2)
    for x, y in pairs:
        reps[y-x if diff else x+y].append((x,y))
    N = H = Q4 = 0
    triple_pairs, quad_pairs = defaultdict(int), defaultdict(int)
    for group in reps.values():
        H += h(len(group))
        Q4 += q(len(group))
        for pp in combinations(group, 3):
            u = sorted(set(x for p in pp for x in p))
            if len(u) < 6:
                N += 1
                for xy in combinations(u, 2):
                    triple_pairs[xy] += 1
        for pp in combinations(group, 4):
            u = sorted(set(x for p in pp for x in p))
            for xy in combinations(u, 2):
                quad_pairs[xy] += 1
    return N,H,Q4,triple_pairs,quad_pairs

def check_two_anchors():
    checks = 0
    for n in range(2, 9):
        A = [tuple(i for i in range(n) if mask >> i & 1)
             for mask in range(1 << n)]
        for diff in (False, True):
            rows = [stats(a,diff) for a in A]
            for mask, B in enumerate(A):
                for x,y in product(range(n),repeat=2):
                    X,Y = mask | 1<<x, mask | 1<<y
                    U = X | Y
                    row = rows[U]
                    dn,dh,dq = [row[j]-rows[X][j]-rows[Y][j]+rows[mask][j] for j in range(3)]
                    if x==y:
                        assert dn == -(rows[X][0]-rows[mask][0])
                        assert abs(dh) <= rows[X][2]-rows[mask][2]
                    elif x in B or y in B:
                        assert (dn,dh,dq)==(0,0,0)
                    else:
                        xy=tuple(sorted((x,y)))
                        assert dn==row[3][xy]
                        assert dq==row[4][xy]
                        assert 0<=dh<=dq
                    checks+=1
    return checks

def check_scalar():
    checks=0
    for r,a,b,c in product(range(11),repeat=4):
        lhs=h(r+a+b+c)-h(r+a)-h(r+b)+h(r)
        rhs=q(r+a+b+c)-q(r+a)-q(r+b)+q(r)
        assert 0<=lhs<=rhs
        checks+=1
    return checks

def deficits(A):
    m=len(A)
    S=m*(m+1)//2-len({x+y for x in A for y in A})
    D=m*(m-1)+1-len({x-y for x in A for y in A})
    return S,D-4*S

def check_projection():
    checks=0
    for n in range(2,11):
        for m in range(1,n):
            rows=[(A,deficits(A)) for A in combinations(range(n),m)]
            N=len(rows)
            count=comb(n-1,m-1)
            for k in (0,1):
                mu=sum(F(v[k],N) for _,v in rows)
                f=[sum(F(v[k],count) for A,v in rows if x in A)-mu for x in range(n)]
                assert sum(f)==0
                g=[F(n-1,n-m)*fx for fx in f]
                P=[sum(g[x] for x in A) for A,_ in rows]
                G=[v[k]-mu-z for (_,v),z in zip(rows,P)]
                assert sum(G)==0 and sum(P)==0
                for x in range(n):
                    assert sum(z for (A,_),z in zip(rows,G) if x in A)==0
                    checks+=1
                VP=sum(z*z for z in P)/N
                VG=sum(z*z for z in G)/N
                assert VP == F(m*(n-m),n*(n-1))*sum(z*z for z in g)
                assert VP+VG==sum((v[k]-mu)**2 for _,v in rows)/N
                assert sum(z*w for z,w in zip(P,G))==0
                checks+=3
    return checks

def check_budget():
    checks=0
    for a,b,l in product(range(11),range(11),range(7)):
        r,R=a+b,a+2*b
        if not r or r+l<3:
            continue
        for s in range(2 if b else 1,R+1):
            for c in range(min(r,s,(s+a)//2)+1):
                if c==r and s!=R:
                    continue
                if c+1==r and R>s+(2 if b else 1):
                    continue
                if 2*s<R:
                    if b:
                        assert 2*(c+1)<=2*s+a+l
                    else:
                        assert 3*s+1<=4*s
                elif 2*s==R:
                    assert 2*(c+1)<2*r+l or (a,b,l,s,c)==(2,1,0,2,2)
                    if (a,b,l,s,c)==(2,1,0,2,2):
                        assert 2*6<4*s+2*r
                elif s<R:
                    assert 2*(2*s+c+1)<=4*s+2*r+l
                # at s=R the support-incidence inequality is universal and
                # checked separately in DeprojectedCollision12.lean.
                checks+=1
    return checks

def check_iid_kernel():
    """Exact iid first-order degeneracy, including repeated site values."""
    checks=0
    for n in range(3,9):
        def kernel(xs):
            a,b,c,d=sorted(xs)
            return int(a<b<c<d and a+d==b+c)
        count=sum(kernel(xs) for xs in product(range(n),repeat=4))
        loc=[sum(kernel((x,)+ys) for ys in product(range(n),repeat=3))
             for x in range(n)]
        assert sum(loc)==count
        # g multiplied by n**4: n**4 K + 3 count - n sum loc.
        conditional=[0]*n
        for xs in product(range(n),repeat=4):
            residual=n**4*kernel(xs)+3*count-n*sum(loc[x] for x in xs)
            conditional[xs[0]]+=residual
            checks+=1
        assert conditional==[0]*n
        assert count==24*sum(1 for a,b,c,d in combinations(range(n),4)
                             if a+d==b+c)
    return checks

if __name__=="__main__":
    a=check_two_anchors()
    b=check_scalar()
    c=check_projection()
    d=check_budget()
    e=check_iid_kernel()
    print(f"PASS: {a} literal two-anchor checks; {b} scalar mixed differences; {c} exact finite-population projection identities; {d} connected-rank budgets; {e} iid kernel degeneracy checks.")
