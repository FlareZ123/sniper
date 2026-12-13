#!/usr/bin/env python3
"""Exact minimal-transitive-group census and normalized K4,4/P3 CNFs.
Run in a scratch directory with Python 3; then CaDiCaL --lrat and CheckLRAT85.lean.
No external group tables are used."""
import itertools as it
import json
from pathlib import Path

D = [tuple((s*i+j)%4 for i in range(4)) for s in (1,-1) for j in range(4)]
def wreath(shore):
    return sorted({tuple(x+4*sw for x in a)+tuple(x+4*(1-sw) for x in b)
                   for a,b in it.product(shore,repeat=2) for sw in (0,1)})
P = wreath(D)
assert len(P)==128 and P[0]==tuple(range(8))
idx = {p:i for i,p in enumerate(P)}
def comp(a,b): return tuple(a[x] for x in b)
T = [[idx[comp(a,b)] for b in P] for a in P]
def elems(bits):
    while bits:
        low=bits&-bits
        yield low.bit_length()-1
        bits^=low

def extend(H,g):
    """Closure <H,g> by traversing left cosets rH with right H,g products."""
    h=list(elems(H)); seen=H; queue=[0]
    while queue:
        r=queue.pop()
        for x in h:
            y=T[T[r][x]][g]
            if seen>>y&1: continue
            for z in h: seen|=1<<T[y][z]
            queue.append(y)
    return seen

def trans(H): return len({P[i][0] for i in elems(H)})==8

def census():
    seen={1}; queue=[1]; transitive=set()
    for H in queue:
        for g in range(1,128):
            if H>>g&1: continue
            K=extend(H,g)
            if K in seen: continue
            seen.add(K)
            if trans(K): transitive.add(K)
            else: queue.append(K)
    assert (len(seen),len(queue),len(transitive))==(576,491,85)
    mins=[]
    for H in sorted(transitive,key=lambda h:(h.bit_count(),h)):
        if not any(H&K==K for K in mins): mins.append(H)
    assert len(mins)==35
    assert sum(H.bit_count()==8 for H in mins)==32
    assert sum(H.bit_count()==32 for H in mins)==3
    A=wreath(list(it.permutations(range(4))))
    assert len(A)==1152
    remaining=set(mins); orbits=[]
    while remaining:
        H=min(remaining); ps=[P[i] for i in elems(H)]; orb=set()
        for p in A:
            inv=tuple(p.index(x) for x in range(8))
            q=[comp(comp(p,g),inv) for g in ps]
            if all(g in idx for g in q): orb.add(sum(1<<idx[g] for g in q))
        hit=remaining&orb
        assert H in hit
        remaining-=hit
        orbits.append({'order':H.bit_count(),'concrete':len(hit),'perms':ps})
    assert [(x['order'],x['concrete']) for x in orbits]==[(8,4),(8,12),(8,6),(8,2),(8,4),(8,2),(8,2),(32,1),(32,2)]
    return orbits

def normalized(p):
    """p[h] is the unique permutation in a regular group sending h to 0."""
    n=0; K={}; S={}; cl=[]
    def var():
        nonlocal n
        n+=1
        return n
    def one(v):
        cl.append(v)
        cl.extend([-a,-b] for a,b in it.combinations(v,2))
    for i in range(2):
        for c in range(1,8):
            v=[]
            for x in range(1,8):
                if c==x: continue
                K[i,c,x]=var(); v.append(n)
            one(v)
    for b in range(8):
        C=[c for c in range(1,8) if c!=b]
        for c in C: S[b,c]=var()
        for h in range(1,8):
            if h==b: continue
            for c,d in it.combinations([c for c in C if c!=h],2):
                s=1 if h<4 else -1
                cl.append([-s*S[b,c],-s*S[b,d],K[0,p[h][c],p[h][0]],K[1,p[h][c],p[h][b]],K[0,p[h][d],p[h][0]],K[1,p[h][d],p[h][b]]])
    assert n==133 and len(cl)==749
    return n,cl

def main():
    cases=census()
    Path('minimal-transitive.json').write_text(json.dumps(cases,indent=2)+'\n')
    for k,v in enumerate(cases):
        if v['order']==8:
            p=[next(a for a in v['perms'] if a[h]==0) for h in range(8)]
            assert all(p[h][h]==0 for h in range(8))
            n,cl=normalized(p)
            Path(f'transitive-{k}.cnf').write_text(f'p cnf {n} {len(cl)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in cl))
            print(k,v['order'],v['concrete'],n,len(cl),flush=True)
        else:
            stabilizer=[g for g in v['perms'] if g[0]==0 and g[2]==2]
            fixed={x for x in range(8) if all(g[x]==x for g in stabilizer)}
            assert fixed=={0,2}
            print(k,v['order'],v['concrete'],'fixed-pair obstruction',sorted(fixed),flush=True)
if __name__=='__main__': main()
