"""Finite diagnostics for the mixed-block grouping/repair reduction."""
from itertools import product, combinations
from random import Random
from math import ceil


def diagfree(M):
    p, q = len(M), len(M[0])
    for i, j in combinations(range(p), 2):
        seen = False
        for k in range(q):
            if M[i][k] == 1 and M[j][k] == 0:
                seen = True
            elif M[i][k] == 0 and M[j][k] == 1 and seen:
                return False
    return True


def grouped(n, rng, contiguous):
    a = list(range(n))
    if not contiguous:
        rng.shuffle(a)
    groups = []
    while a:
        k = rng.randint(1, len(a))
        groups.append(sorted(a[:k])); del a[:k]
    return sorted(groups, key=lambda G: G[0])


def span_depth(groups, n):
    return max([0] + [sum(g[0] <= t < g[-1] for g in groups) for t in range(n-1)])


def switches(M, rows, cols):
    return sum(any(M[i][k] > M[j][k] for k in cols) and
               any(M[i][k] < M[j][k] for k in cols)
               for i,j in combinations(rows,2))


def canonical(n, lo, hi, t):
    out = []
    def go(a,b):
        if b <= lo or hi <= a: return
        if lo <= a and b <= hi:
            out.append((a,b)); return
        s = ceil((b-a)/t)
        for c in range(a,b,s): go(c,min(b,c+s))
    go(0,n)
    return out


def repair(rows, cols, holes, t):
    """Repair complete block at group level using row interval hierarchy."""
    rh = sorted({i for i,j in holes}); ch = sorted({j for i,j in holes})
    goodr = sorted(set(rows)-set(rh)); goodc = sorted(set(cols)-set(ch))
    out=[]
    if goodr and cols: out.append((goodr,cols))
    if rh and goodc: out.append((rh,goodc))
    requests = {}
    for j in ch:
        bad = [i for i,r in enumerate(rh) if (r,j) in holes]
        for l,h in zip([-1]+bad, bad+[len(rh)]):
            if l+1<h:
                for node in canonical(len(rh),l+1,h,t):
                    requests.setdefault(node,[]).append(j)
    for (l,h), js in requests.items(): out.append((rh[l:h],js))
    return out


def rect_check(rects, target):
    found = set()
    for a,b in rects:
        assert len(a)==len(set(a)) and len(b)==len(set(b))
        for x in product(a,b):
            assert x in target and x not in found
            found.add(x)
    assert found==target


def check(M, R, C, contiguous, rng):
    p,q=len(M),len(M[0]); U,V=len(R),len(C)
    pure = [[int(all(M[x][y] for x in r for y in c)) for c in C] for r in R]
    mixed={(i,j) for i,r in enumerate(R) for j,c in enumerate(C)
           if any(M[x][y] for x in r for y in c) and not pure[i][j]}
    reps=[[M[r[0]][c[0]] for c in C] for r in R]
    assert diagfree(reps)
    if contiguous: assert diagfree(pure)
    A=sum(switches(M,R[i],C[j]) for i,j in mixed)
    assert A<=span_depth(C,q)*sum(len(r)*(len(r)-1)//2 for r in R)
    # Partition representative quotient by row stars, repair mixed cells;
    # expand group labels, then resolve mixed row unions by literal row stars.
    rects=[]; repairs=0
    for i in range(U):
        cols=[j for j in range(V) if reps[i][j]]
        h={(i,j) for j in cols if (i,j) in mixed}
        rr=repair([i],cols,h,2)
        rect_check(rr,set(product([i],cols))-h)
        for a,b in rr:
            rects.append(([x for k in a for x in R[k]], [y for k in b for y in C[k]]))
        repairs+=len(rr)
    for i,r in enumerate(R):
        d=[y for j,c in enumerate(C) if (i,j) in mixed for y in c]
        for x in r:
            ones=[y for y in d if M[x][y]]
            if ones: rects.append(([x],ones))
    rect_check(rects,{(i,j) for i in range(p) for j in range(q) if M[i][j]})
    # Check repair on arbitrary holes and group weight costs separately.
    n,m=rng.randint(1,15),rng.randint(1,15)
    holes={(i,j) for i,j in product(range(n),range(m)) if rng.random()<0.2}
    t=rng.randint(2,8); rr=repair(list(range(n)),list(range(m)),holes,t)
    rect_check(rr,set(product(range(n),range(m)))-holes)
    a,b=rng.randint(1,20),rng.randint(1,20)
    h=len(holes); depth=0; z=1
    while z<max(1,h): z*=t; depth+=1
    cost=sum(a*len(r)+b*len(c) for r,c in rr)
    assert cost<=2*(a*n+b*m)+(depth+1)*a*h+2*(depth+1)*t*b*(2*h)
    return len(mixed),repairs


def main():
    rng=Random(84065); matrices=cases=blocks=repairs=0
    for p,q in [(1,4),(2,4),(3,3),(3,4),(4,3),(4,4)]:
        for bits in product(range(2),repeat=p*q):
            M=[bits[i*q:(i+1)*q] for i in range(p)]
            if not diagfree(M): continue
            matrices+=1
            for contiguous in [True,False]:
                R=grouped(p,rng,contiguous); C=grouped(q,rng,contiguous)
                B,D=check(M,R,C,contiguous,rng); blocks+=B; repairs+=D; cases+=1
    # Larger actual line/point matrices, with exact integer comparisons.
    for _ in range(1200):
        p,q=rng.randint(2,20),rng.randint(2,20)
        lines=sorted([(rng.randrange(10),rng.randrange(-20,21)) for _ in range(p)],reverse=True)
        pts=sorted([(rng.randrange(15),rng.randrange(-20,121)) for _ in range(q)])
        M=[[int(a*x+b>=y) for x,y in pts] for a,b in lines]
        # Equal (slope, intercept) labels and equal point coordinates are permitted.
        assert diagfree(M)
        for contiguous in [True,False]:
            B,D=check(M,grouped(p,rng,contiguous),grouped(q,rng,contiguous),contiguous,rng)
            blocks+=B; repairs+=D; cases+=1
    print(f'PASS matrices={matrices+1200} grouping/repair_cases={cases} mixed_blocks={blocks} quotient_repair_rectangles={repairs}')

if __name__=='__main__': main()
