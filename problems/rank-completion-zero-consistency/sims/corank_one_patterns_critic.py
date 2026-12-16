#!/usr/bin/env python3
"""Exact small-pattern regression for the corank-one classification."""
from itertools import permutations, combinations, product


def covers(n, h):
    return [(r,c) for r in range(n) for c in range(n)
            if all(x==r or y==c for x,y in h)]


def width_test(n, h, pos):
    nb = [{c for r,c in h if r==i} for i in range(n)]
    rows = [r for r in range(n) if nb[r]]
    cv = covers(n,h)
    cap = n-pos
    if max(len(rows), len({c for r,c in h})) >= cap or any(x in h for x in cv):
        return False
    for order in permutations(rows):
        idx = {r:i for i,r in enumerate(order)}
        if any(idx[x]>=idx.get(r,n) for r,c in cv for x,y in h if y==c):
            continue
        if all(i+1+len(set().union(*(nb[r] for r in order[i:])))<=cap
               for i in range(len(order))):
            return True
    return False


def permutation_test(n, h, pos):
    cv = covers(n,h)
    rr,cc = {r for r,c in h},{c for r,c in h}
    for pi in permutations(range(n)):
        if any(pi[r]!=c for r,c in cv):
            continue
        anchors = [r for r in range(n) if r not in rr and pi[r] not in cc]
        if pos and not anchors:
            continue
        inv = {c:r for r,c in enumerate(pi)}
        edges = [(r,inv[c]) for r,c in h]
        alive = set(range(n))
        while alive:
            src = alive-{j for i,j in edges if i in alive}
            if not src:
                break
            alive -= src
        if not alive:
            return pi, anchors[0] if pos else -1
    return None


def det(a):
    a = [list(row) for row in a]
    n = len(a)
    s,d = 1,1
    for i in range(n-1):
        p = next((j for j in range(i,n) if a[j][i]),None)
        if p is None:
            return 0
        if p!=i:
            a[p],a[i]=a[i],a[p]; s=-s
        p=a[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                v=p*a[j][k]-a[j][i]*a[i][k]
                assert v%d==0
                a[j][k]=v//d
            a[j][i]=0
        d=p
    return s*a[-1][-1]


def check(n,h,pos,w):
    pi,anchor=w
    a=[[int(pos)+int(pi[i]==j and i!=anchor) for j in range(n)] for i in range(n)]
    d=det(a)
    assert abs(d)==1
    for r,c in covers(n,h):
        assert det([[v for j,v in enumerate(row) if j!=c] for i,row in enumerate(a) if i!=r])!=0
    for vs in product((0,1),repeat=len(h)):
        b=[r[:] for r in a]
        for (r,c),v in zip(h,vs): b[r][c]=v
        assert det(b)==d
    i,c=h[0]; j=pi.index(c)
    assert i!=j and (j,pi[i]) not in h
    for m in (2,3,7):
        b=[[m*v for v in row] for row in a]
        b[i][c]+=m*m; b[j][pi[i]]+=1
        assert det(b)==0
        assert all(m*b[k][pi[i]]==b[k][c]+((m-1)*b[k][pi[anchor]] if pos else 0) for k in range(n))
        assert all(v>=pos for row in b for v in row)
    return 2**len(h)


def main():
    total=corners=0
    for n in range(2,6):
        cells=list(product(range(n),repeat=2))
        patterns=(h for k in range(1,len(cells)+1) for h in combinations(cells,k)) if n<=4 else combinations(cells,3)
        counts=[0,0]; maxholes=[0,0]
        for h in patterns:
            total+=1
            for pos in (0,1):
                w=permutation_test(n,h,pos)
                assert width_test(n,h,pos)==bool(w),(n,h,pos,w)
                if w:
                    counts[pos]+=1; maxholes[pos]=max(maxholes[pos],len(h)); corners+=check(n,h,pos,w)
        print(n,counts,maxholes,flush=True)
    for n in (5,6,7):
        for pos in (0,1):
            m=n-pos
            h=tuple((i,j) for i in range(m) for j in range(i+1,m))
            assert width_test(n,h,pos) and permutation_test(n,h,pos)
            if len(h)<=12: corners+=check(n,h,pos,permutation_test(n,h,pos))
    print('PASS',total,'patterns;',corners,'exact determinant corners',flush=True)

if __name__=='__main__': main()
