#!/usr/bin/env python3
"""Exact certificate: no 2-coloring of K3^5 avoids monochromatic C3,C4,C6.
No third-party packages, no SAT/MILP solver. Ternary index sum 3^i*x_i.
The gluing criterion and symmetry reduction are proved in the adjacent report.
"""
from itertools import product
from functools import cache

def graph(n):
    N=3**n
    lines=[]
    for i in range(n):
        p=3**i
        lines += [(x,x+p,x+2*p) for x in range(N) if x//p%3==0]
    adj=[[] for _ in range(N)]
    for line in lines:
        for x in line:
            adj[x].extend(y for y in line if y!=x)
    return lines,adj

def cycle_masks(adj,lengths=(3,4,6)):
    out=set()
    def dfs(s,path,mask,length):
        if len(path)==length:
            if s in adj[path[-1]]:
                out.add(mask)
            return
        for y in adj[path[-1]]:
            if y>s and not (mask>>y&1):
                dfs(s,path+[y],mask|(1<<y),length)
    for length in lengths:
        for s in range(len(adj)):
            dfs(s,[s],1<<s,length)
    return sorted(out)

def valid(b,masks):
    return all((b&k)!=0 and (b&k)!=k for k in masks)

def path_mask(b,adj):
    """One bit per distinct unordered endpoints, color, with mono path length 1 or 2."""
    N=len(adj)
    mask=0
    for x in range(N):
        a=b>>x&1
        for y in adj[x]:
            if b>>y&1==a:
                if y>x:
                    mask|=1<<(x*N+y+a*N*N)
                for z in adj[y]:
                    if z>x and b>>z&1==a:
                        mask|=1<<(x*N+z+a*N*N)
    return mask

def profile(b,lines):
    return tuple(sum((b>>x&1)<<i for i,x in enumerate(line)) for line in lines)

def orbit_reps(F,n):
    N=3**n
    full=set(F)
    pending=full.copy()
    gens=[]
    for i in range(n):
        p=3**i
        for a,b in [(0,1),(1,2)]:
            gens.append([x+(b-a)*p if x//p%3==a else
                         x+(a-b)*p if x//p%3==b else x for x in range(N)])
    for i in range(n-1):
        p=3**i
        q=3*p
        gens.append([x+(x//q%3-x//p%3)*(p-q) for x in range(N)])
    reps=[]
    sizes=[]
    while pending:
        a=min(pending)
        orbit={a}
        queue=[a]
        for b in queue:
            images=[b^((1<<N)-1)]
            images += [sum((b>>v&1)<<w for v,w in enumerate(g)) for g in gens]
            for c in images:
                assert c in full
                if c not in orbit:
                    orbit.add(c)
                    queue.append(c)
        reps.append(a)
        sizes.append(len(orbit))
        pending-=orbit
    return reps,sizes

def main():
    L2,A2=graph(2)
    M2=cycle_masks(A2)
    F2=[b for b in range(1<<9) if valid(b,M2)]
    assert len(M2)==63 and len(F2)==72
    L3,A3=graph(3)
    M3=cycle_masks(A3)
    assert len(M3)==972
    F3=[a|(b<<9)|(c<<18) for a,b,c in product(F2,repeat=3)
        if valid(a|(b<<9)|(c<<18),M3)]
    assert len(F3)==7056
    F3.sort()
    reps,sizes=orbit_reps(F3,3)
    assert reps==[22370146,22370699,22370723,22427041,22427043]
    assert sizes==[2592,2592,864,144,864]
    print('72 two-dimensional, 7056 three-dimensional colorings; five orbits',flush=True)
    F2set=set(F2)
    T={(a,b):sum(1<<c for c in range(8) if (a|(b<<3)|(c<<6)) in F2set)
       for a,b in product(range(8),repeat=2)}
    P3={b:path_mask(b,A3) for b in F3}
    Q3={b:profile(b,L3) for b in F3}

    @cache
    def compat(a):
        return tuple(b for b in F3 if not P3[a]&P3[b])

    @cache
    def third(a,b):
        return tuple(T[x,y] for x,y in zip(Q3[a],Q3[b]))

    def admits(t,c):
        return all(mask>>z&1 for mask,z in zip(t,Q3[c]))

    R4=[]
    ext_counts=[]
    for a in reps:
        C=compat(a)
        before=len(R4)
        for j,b in enumerate(C):
            t=third(a,b)
            if 0 in t:
                continue
            for c in C[j+1:]:
                if not P3[b]&P3[c] and admits(t,c):
                    R4.append(a|(b<<27)|(c<<54))
        ext_counts.append(len(R4)-before)
    assert ext_counts==[42,28,30,42,33]
    assert len(R4)==175
    print('175 normalized four-dimensional colorings',flush=True)
    L4,A4=graph(4)
    bit27=(1<<27)-1
    raw_B=kept_B=max_B=solutions=0
    for a in R4:
        a0,a1,a2=[(a>>(27*i))&bit27 for i in range(3)]
        C0,C1,C2=compat(a0),compat(a1),compat(a2)
        Pa=path_mask(a,A4)
        Qa=profile(a,L4)
        Bs=[]
        # A candidate second slice decomposes into three 3D slices,
        # each compatible with the corresponding slice of a.
        for b0 in C0:
            for b1 in C1:
                if P3[b0]&P3[b1]:
                    continue
                t=third(b0,b1)
                if 0 in t:
                    continue
                p=P3[b0]|P3[b1]
                for b2 in C2:
                    if p&P3[b2] or not admits(t,b2):
                        continue
                    b=b0|(b1<<27)|(b2<<54)
                    raw_B+=1
                    Pb=path_mask(b,A4)
                    if not Pa&Pb:
                        Bs.append((b,Pb,profile(b,L4)))
        kept_B+=len(Bs)
        max_B=max(max_B,len(Bs))
        for j,(b,Pb,Qb) in enumerate(Bs):
            t=tuple(T[x,y] for x,y in zip(Qa,Qb))
            if 0 in t:
                continue
            for c,Pc,Qc in Bs[j+1:]:
                if not Pb&Pc and all(mask>>z&1 for mask,z in zip(t,Qc)):
                    solutions+=1
    print('raw second slices',raw_B,'compatible',kept_B,'max per first',max_B,
          'five-dimensional solutions',solutions,flush=True)
    assert (raw_B,kept_B,max_B,solutions)==(24713,2827,63,0)

if __name__=='__main__':
    main()
