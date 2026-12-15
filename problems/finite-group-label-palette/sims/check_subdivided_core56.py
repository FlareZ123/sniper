#!/usr/bin/env python3
"""Independent literal witness reconstruction for Agent56's suppressed-core theorem.
Finite regression only; all-order proof is analytic. No external dependencies.
"""
from collections import Counter
from itertools import combinations
from random import Random
import sys
RNG = Random(5612076)

def components(n, edges, deleted=()):
    seen=set(deleted); adj=[[] for _ in range(n)]
    for a,b in edges:
        adj[a].append(b); adj[b].append(a)
    out=[]
    for a in range(n):
        if a in seen: continue
        s={a}; seen.add(a); todo=[a]
        while todo:
            for b in adj[todo.pop()]:
                if b not in seen: seen.add(b); s.add(b); todo.append(b)
        out.append(s)
    return out

def balanced_pair(n, edges, a,b):
    cs=components(n,edges,(a,b))
    return len(cs)==2 and all(sum((u==w and v in s) or (v==w and u in s)
        for u,v in edges)==2 for s in cs for w in (a,b))

def make(n, edges, colors, specs, rigid=False):
    c=list(colors); paths=[]; degree=[0]*n
    for (a,b),(ell,j,sgn) in zip(edges,specs):
        vs=[a]+list(range(len(c),len(c)+ell))+[b]
        for k in range(1,ell+1):
            c.append((c[a]^(k&1)) if j<0 or k<=j else (c[b]^((ell+1-k)&1)))
        if j<0: assert c[a]^c[b]==((ell+1)&1)
        paths.append((vs,j,sgn)); degree[a]+=1; degree[b]+=1
    degree += [2]*(len(c)-n)
    assert len(c)%2==0 and all(d%2==0 for d in degree)
    N=[RNG.randrange(2) for _ in c]
    F=[0 if rigid else int(RNG.random()<0.20) for _ in c]
    E=sum(len(vs)-1 for vs,j,s in paths); S=sum(s for vs,j,s in paths)&1
    N[-1]^=(sum(c)+S+sum(N))&1
    F[-1]^=(1+E+sum(c)+S+sum(F))&1
    physical=[]; genuine=[]; passive_deg=[0]*len(c)
    for vs,j,s in paths:
        for k,(a,b) in enumerate(zip(vs,vs[1:])):
            if k==j: physical.append((a,b,s)); passive_deg[a]+=1; passive_deg[b]+=1
            else: physical.append((a,b,0)); genuine.append((a,b)); assert c[a]!=c[b]
    assert max(passive_deg)<=1 and len(components(len(c),genuine))==1
    assert (sum(c)+S+sum(N))%2==0 and (E+sum(c)+S+sum(F))%2==1
    return n,edges,c,paths,degree,N,F,physical,genuine

def affine_bits(n, edges, sig, p, pins):
    """Signed parity solver: independent cycle-space enumeration."""
    adj=[[] for _ in range(n)]
    for i,(a,b) in enumerate(edges): adj[a].append((b,i)); adj[b].append((a,i))
    order=[0]; par={0:(-1,-1)}; route=[0]*n; tree=set()
    for a in order:
        for b,i in adj[a]:
            if b not in par:
                par[b]=(a,i); route[b]=route[a]^(1<<i); order.append(b); tree.add(i)
    assert len(order)==n
    need=list(p); base=0; basis=[]
    for i,(a,b) in enumerate(edges):
        if i not in tree:
            need[b]^=sig[i]; basis.append((1<<i)^route[a]^route[b])
    for b in reversed(order[1:]):
        a,i=par[b]; at_b=need[b]; at_a=at_b^sig[i]
        if (at_a if edges[i][0]==a else at_b): base|=1<<i
        need[a]^=at_a
    assert need[0]==0
    tests=[]
    for v,allowed in pins.items():
        mask=sum(1<<i for _,i in adj[v]); off=sum(1<<i for _,i in adj[v]
            if edges[i][1]==v and sig[i])
        tests.append((mask,off,allowed))
    x=base
    for z in range(1<<len(basis)):
        if all(((x^off)&mask).bit_count() in allowed for mask,off,allowed in tests): return x
        if z+1<1<<len(basis): x ^= basis[((z+1)&-(z+1)).bit_length()-1]
    return None

def literal_witness(inst, phase, eta, targets):
    n,edges,c,paths,degree,N,F,physical,genuine=inst
    assert sum(phase)%2==1
    low=[a^eta^b for a,b in zip(c,phase)]
    p=[l^((d//2)&1)^f for l,d,f in zip(low,degree,F)]
    sig=[(s+sum(p[x] for x in vs[1:-1]))&1 for vs,j,s in paths]
    pins={}
    for v,h in targets.items():
        assert low[v]==0 and v<n
        if not F[v]:
            mid=degree[v]//2
            pins[v]={mid} if h==((mid+N[v])&1) else {mid-2,mid+2}
    x=affine_bits(n,edges,sig,p[:n],pins)
    if x is None: return False
    red=[0]*len(c); actual=[]
    for i,(vs,j,s) in enumerate(paths):
        bit=(x>>i)&1
        for k,(a,b) in enumerate(zip(vs,vs[1:])):
            right=bit^(s if k==j else 0)
            actual.append((a,b,bit,right)); red[a]+=bit; red[b]+=right
            bit=right^p[b]
    assert all(r%2==z for r,z in zip(red,p))
    assert [(a,b,x^y) for a,b,x,y in actual]==physical
    hi={v:((degree[v]//2+red[v]+2*N[v])%4)//2 for v in range(len(c)) if not F[v]}
    for v,h in targets.items():
        if v in hi: assert hi[v]==h
        hi[v]=h
    defect=[(a,b) for a,b in genuine if low[a]==low[b]]
    adj=[[] for _ in c]
    for a,b in defect: adj[a].append(b); adj[b].append(a)
    for s in components(len(c),defect):
        fixed=[v for v in s if v in hi]; root=fixed[0] if fixed else min(s)
        val={root:hi.get(root,0)}; todo=[root]
        for a in todo:
            for b in adj[a]:
                if b in val: assert val[b]!=val[a]
                else: val[b]=1-val[a]; todo.append(b)
        if any(hi[v]!=val[v] for v in fixed): return False
        hi.update(val)
    residues=[2*hi[v]+low[v] for v in range(len(c))]
    assert all((residues[v]-degree[v]//2-red[v])%4 in ((1,3) if F[v] else (2*N[v],)) for v in range(len(c)))
    assert all(residues[a]!=residues[b] for a,b in genuine)
    return True

def construction(inst):
    n,edges,c,paths,degree,N,F,physical,genuine=inst
    blank=lambda:[0]*len(c)
    for vs,j,s in paths:
        ell=len(vs)-2
        if j>=0 and (j%2 or (ell-j)%2):
            left=j%2; seg=vs[1:j+1] if left else vs[j+1:-1]
            hub,near=(vs[0],vs[1]) if left else (vs[-1],vs[-2])
            phase=blank()
            for w in seg: phase[w]=1
            assert literal_witness(inst,phase,c[hub],{hub:N[near]} if not F[near] else {})
            return 'odd-passive-segment'
    for vs,j,s in paths:
        if j<0 and (len(vs)-2)%2:
            a,b=vs[0],vs[-1]; phase=blank()
            for w in vs[1:-1]: phase[w]=1
            assert c[a]==c[b]
            tar={v:N[u] for v,u in ((a,vs[1]),(b,vs[-2])) if not F[u]}
            if len(vs)==3 and F[vs[1]]:
                z=min((0,1),key=lambda h:sum(not F[v] and h!=((degree[v]//2+N[v])&1) for v in (a,b)))
                tar={a:z,b:z}
            assert literal_witness(inst,phase,c[a],tar)
            return 'odd-genuine-path'
    active=[(vs[0],vs[-1]) for vs,j,s in paths if j<0]
    nbr=[[] for _ in range(n)]
    for a,b in active: nbr[a].append(b); nbr[b].append(a)
    h=min(map(len,nbr)); assert h>=1
    centers=[v for v in range(n) if len(nbr[v])==h]
    regular4=all(d==4 for d in degree[:n]) and h==4
    if h==4:
        if regular4:
            centers=[v for v in centers if not any(balanced_pair(n,edges,a,b) for a,b in combinations(nbr[v],2))]
        else: centers=[v for v in centers if any(degree[w]>=6 for w in nbr[v])]
        assert centers
    v=centers[0]; B=(degree[v]//2+N[v])&1
    def sector(high):
        phase=blank(); phase[v]=1; tar={v:high}
        for vs,j,s in paths:
            if v not in (vs[0],vs[-1]): continue
            if vs[-1]==v: vs=vs[::-1]; j=-1 if j<0 else len(vs)-2-j
            w=vs[-1]
            if j>=0:
                assert j%2==0 and (len(vs)-2-j)%2==0
                for u in vs[1:j+1]: phase[u]=1
            elif len(vs)==2: tar[w]=1-high
            elif F[vs[1]] or N[vs[1]]==high: pass
            else:
                for u in vs[1:-1]: phase[u]=1
                if not F[vs[-2]]: tar[w]=N[vs[-2]]
        expensive={w for w,a in tar.items() if w!=v and not F[w] and a!=((degree[w]//2+N[w])&1)}
        return phase,tar,expensive
    lanes=[sector(B),sector(1-B)]; ks=[len(z[2]) for z in lanes]
    assert sum(ks)<=h
    if F[v]:
        choice=min(range(2),key=lambda i:ks[i])
        if h==4 and not regular4 and ks==[2,2]: choice=next(i for i in range(2) if any(degree[w]>=6 for w in lanes[i][2]))
    elif h<=3: choice=0 if ks[0]<=1 else 1
    elif h==4 and regular4: choice=0 if ks[0]<=2 else 1
    elif h==4 and ks==[2,2]: choice=next(i for i in range(2) if any(degree[w]>=6 for w in lanes[i][2]))
    else: choice=min(range(2),key=lambda i:ks[i])
    phase,tar,expensive=lanes[choice]
    assert len(expensive)<=h//2 or (not F[v] and h<=3 and choice==0 and len(expensive)<=1)
    assert literal_witness(inst,phase,c[v]^1,tar), (n,h,v,ks,choice,edges,paths,N,F)
    return f'center-h{h}'

def complete(n): return list(combinations(range(n),2))
def bipartite(a,b): return [(i,a+j) for i in range(a) for j in range(b)]
def tree_edges(n,edges):
    seen={0}; ids=set()
    while len(seen)<n:
        for i,(a,b) in enumerate(edges):
            if (a in seen) != (b in seen): seen.update((a,b)); ids.add(i)
    return ids

def general(n,edges):
    c=[RNG.randrange(2) for _ in range(n)]; tree=tree_edges(n,edges); specs=[]
    for i,(a,b) in enumerate(edges):
        if i not in tree and RNG.random()<0.35:
            ell=RNG.randrange(2,5); j=RNG.randrange(1,ell); specs.append((ell,j,RNG.randrange(2)))
        else: specs.append(((1-(c[a]^c[b]))+2*RNG.randrange(2),-1,0))
    if (n+sum(s[0] for s in specs))%2:
        i=next(i for i in range(len(edges)) if i not in tree)
        ell=specs[i][0]; ell=3 if ell%2==0 else 2
        specs[i]=(ell,1,RNG.randrange(2))
    return make(n,edges,c,specs,RNG.random()<0.7)

def residual(n,edges,active,c,rigid=True):
    specs=[]
    for i,(a,b) in enumerate(edges):
        if i in active:
            assert c[a]!=c[b]; specs.append((2*RNG.randrange(3),-1,0))
        else: specs.append((4,2,RNG.randrange(2)))
    return make(n,edges,c,specs,rigid)

def main():
    trials=int(sys.argv[1]) if len(sys.argv)>1 else 160
    counts=Counter()
    K44=bipartite(4,4)
    K66=bipartite(6,6); K6m=[e for e in complete(6) if e not in [(0,1),(2,3),(4,5)]]
    K7m=[e for e in complete(7) if e not in [(0,1),(0,2),(1,2)]]
    for n,E in [(5,complete(5)),(6,K6m),(7,complete(7)),(7,K7m),(8,K44)]:
        for _ in range(trials): counts[construction(general(n,E))]+=1
    for _ in range(trials):
        counts[construction(residual(8,K44,set(range(len(K44))),[0]*4+[1]*4))]+=1
        ids=set(i for i,(a,b) in enumerate(K44) if a!=b-4)
        counts[construction(residual(8,K44,ids,[0]*4+[1]*4))]+=1
        ids=tree_edges(6,K6m); colors=[None]*6; colors[0]=0
        while None in colors:
            for i in ids:
                a,b=K6m[i]
                if colors[a] is not None: colors[b]=1-colors[a]
                elif colors[b] is not None: colors[a]=1-colors[b]
        counts[construction(residual(6,K6m,ids,colors))]+=1
    cycle=[0,2,4,1,3,5]; cyc={tuple(sorted((cycle[i],cycle[(i+1)%6]))) for i in range(6)}
    ids={i for i,e in enumerate(K6m) if e in cyc}
    col=[0]*6
    for i,v in enumerate(cycle): col[v]=i%2
    for _ in range(max(4,trials//4)):
        counts[construction(residual(6,K6m,ids,col))]+=1
    H46=[e for e in K66 if not (e[0] in (0,1) and e[1] in (6,7))]
    for _ in range(max(4,trials//16)):
        counts[construction(residual(12,H46,set(range(len(H46))),[0]*6+[1]*6))]+=1
    for _ in range(max(4,trials//16)):
        for ids in [set(range(len(K66))),set(i for i,(a,b) in enumerate(K66) if a!=b-6)]:
            counts[construction(residual(12,K66,ids,[0]*6+[1]*6))]+=1
    H=[(a,b) for a in range(3) for b in range(3,7)]+[(a,b) for a in range(7,10) for b in range(10,14)]
    H += [(14,b) for b in (3,4,10,11)]+[(15,b) for b in (5,6,12,13)]
    cols=[0]*3+[1]*4+[0]*3+[1]*4+[0]*2
    assert balanced_pair(16,H,14,15)
    for _ in range(max(4,trials//16)): counts[construction(residual(16,H,set(range(len(H))),cols))]+=1
    for _ in range(max(4,trials//16)):
        specs=[(2,-1,0)]*len(K44); specs[0]=(2,0,RNG.randrange(2))
        counts[construction(make(8,K44,[0]*4+[1]*4,specs,True))]+=1
        specs[0]=(0,0,RNG.randrange(2)); counts[construction(make(8,K44,[0]*4+[1]*4,specs,True))]+=1
    for n,E in [(5,complete(5)),(6,K6m),(7,complete(7)),(7,K7m),(8,K44),(12,K66),(12,H46),(16,H)]:
        assert min(sum(((mask>>a)^(mask>>b))&1 for a,b in E) for mask in range(1,1<<(n-1)))>=4
    print('PASS literal witnesses',sum(counts.values()),dict(sorted(counts.items())))

if __name__=='__main__': main()
