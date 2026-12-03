#!/usr/bin/env python3
"""Direct graph replay of the coset-rematched endpoint construction.
Coordinates i*a+j*b, m*a=0, d*b=h*a, -r<=j<=r.
Uses actual retained edges, not the contracted arithmetic test.
"""
from math import gcd


def direct(m, d, h, C, ell):
    r = (d - 1) // 2
    H = (h - 2*C) % m
    g = gcd(m, H)
    q = m // g
    k = H // g
    assert m >= 3 and m % 2 and d >= 3 and d % 2
    assert 0 <= C <= r and 1 <= ell <= (g-1)//2
    residues = set(range(1, ell+1)) | set(range(g-ell, g))
    X = [x for x in range(m) if x % g in residues]
    assert len(X) == 2*ell*q
    # Vertex encoding; sums checked by reduction of the carry.
    def v(i,j): return (i % m) + (j+r)*m
    def dec(u): return u % m, u//m-r
    def norm(i,j):
        carry, j0 = divmod(j+r, d)
        return (i+carry*h) % m, j0-r
    allowed = {(0,0), (1,0), (0,1)}
    adj = [[] for _ in range(m*d)]
    def edge(u,w):
        assert u != w and w not in adj[u]
        i,j = dec(u); x,y = dec(w)
        assert norm(i+x,j+y) in allowed
        adj[u].append(w); adj[w].append(u)
    p = [0] + [v0 % m for i in range(1,(m+1)//2) for v0 in (i,-i)]
    S = set(X)
    for u,w in zip(p,p[1:]):
        if (u+w) % m != 0 or u not in S:
            edge(v(u,0),v(w,0))
    shift=0
    for j in range(1,r+1):
        e = int(j<=C)
        entries={(-x-shift)%m for x in X}
        for i in entries:
            edge(v(-i,-(j-1)),v(i,j))
        for i in range(m):
            for color in (0,1):
                if color==e and i in entries:
                    continue
                edge(v(i,j),v(color-i,-j))
        shift+=e
    W={(x+shift)%m for x in X}
    for x in W:
        y=(h-x)%m
        assert y in W and x!=y
        if x<y: edge(v(x,-r),v(y,-r))
    ends={v(0,0),v((m+1)//2,0)}
    assert all(len(a)==(1 if u in ends else 2) for u,a in enumerate(adj))
    seen=set();sizes=[]
    for u in range(m*d):
        if u in seen: continue
        todo=[u]; seen.add(u); count=0
        while todo:
            x=todo.pop();count+=1
            for y in adj[x]:
                if y not in seen: seen.add(y);todo.append(y)
        sizes.append(count)
    c=2*ell*k-1-2*(r-2*C)
    assert len(sizes)==(gcd(c,2*ell*q)+1)//2
    return len(sizes)==1


def older(m,d,h):
    """Published-in-repository sufficient tests, not a necessity test."""
    r=(d-1)//2
    for h in {h,(d-h)%m}:
        if h<=d or (2*h-d)%m==0: return True
        if d%4==3 and any((h-(m+1)//2-2*C)%m==0 for C in range(r+1)):
            return True
        for C in range(r+1):
            H=(h-2*C)%m
            if H<3:continue
            for q in range(2,m//2+1):
                if q*(H-1)<=m<=q*H and (r-2*C-1)%q==0:return True
    return False


def parameters(m,d,h):
    for hh in {h,(d-h)%m}:
        for C in range((d-1)//2+1):
            H=(hh-2*C)%m; g=gcd(m,H); q=m//g;k=H//g
            for ell in range(1,(g-1)//2+1):
                if gcd(2*ell*k-1-2*((d-1)//2-2*C),2*ell*q)==1:
                    return hh,C,ell
    return None

if __name__=='__main__':
    cases=vertices=positive=new=0
    for m in range(3,62,2):
        for d in range(3,16,2):
            for h in range(m):
                for C in range((d-1)//2+1):
                    g=gcd(m,(h-2*C)%m)
                    for ell in range(1,(g-1)//2+1):
                        positive+=direct(m,d,h,C,ell)
                        cases+=1;vertices+=m*d
                if parameters(m,d,h) and not older(m,d,h):new+=1
    for q in range(7,102,2):
        m=3*q;h=(m-3)//2
        assert not older(m,3,h) and direct(m,3,h,0,1)
    print(f'{cases} direct factors, {vertices} vertices, {positive} connected; {new} parameter triples beyond previous tests; 48 infinite-family instances PASS')
