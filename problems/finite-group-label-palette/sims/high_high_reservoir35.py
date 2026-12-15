#!/usr/bin/env python3
"""Exact scalar regressions and constructive signed separator tests (A35).
No external packages. The all-order claims are analytic, not inferred from sampling.
"""
from itertools import product, combinations_with_replacement
from collections import Counter
import random

R = tuple(product(range(4), repeat=2))
def parity(z): return (z[0]+z[1])%2
COS = tuple(frozenset(z for z in R if parity(z)==g) for g in range(2))
def interval(d): return {((d//2)+i)%4 for i in range(d+1)}
def baseline(d,e,g):
    return frozenset((x,y) for x in interval(d) for y in interval(e)
                     if (x+y)%2==g)
def add(a,b):
    return frozenset(((x+u)%4,(y+v)%4) for x,y in a for u,v in b)
def sumsets(seq):
    z=frozenset({(0,0)})
    for a in seq: z=add(z,a)
    return z

def scalar():
    types=list(product((2,3),(2,3),(0,1)))
    bsets=[baseline(*q) for q in types]
    pair=triple=0
    for i,j in product(range(len(types)),repeat=2):
        a,b=types[i],types[j]
        actual=add(bsets[i],bsets[j]); wanted=COS[a[2]^b[2]]
        if a==b==(2,2,1): wanted=wanted-{(2,2)}
        assert actual==wanted,(a,b,actual,wanted)
        pair+=1
    for i,j,k in product(range(len(types)),repeat=3):
        q=[types[t] for t in (i,j,k)]
        assert sumsets([bsets[t] for t in (i,j,k)])==COS[q[0][2]^q[1][2]^q[2][2]]
        triple+=1
    # Inclusion-minimal rows with their baseline and optionally a single opposite
    # parity column. Arbitrarily larger rows can be obtained by union of these.
    minimal={B for B in bsets}
    for B,q in zip(bsets,types):
        for z in COS[1-q[2]]: minimal.add(B|{z})
    partial={frozenset({(0,0)})}
    counts=[]
    for n in range(1,5):
        partial={add(A,B) for A in partial for B in minimal}
        counts.append(len(partial))
        if n>=3:
            for A in partial:
                for p in (0,1):
                    a=len(A & COS[p])
                    assert a==0 or a>=7
                    if n>=4: assert a in (0,8)
    full={A for g in (0,1) for A in [COS[g],*(COS[g]|{z} for z in COS[1-g])]}
    for A,B in product(full,repeat=2):
        Z=add(A,B)
        for g in (0,1): assert len(Z&COS[g]) in (0,8)
    # Exhaust all parity-compatible abstract targets of separator repair.
    # A path toggle changes parity in both coordinates, and preserves sum parity.
    repair=0
    for g,d,e in product((0,1),(2,3),(2,3)):
        for a,b in product(COS[g],repeat=2):
            if a[0]%2==b[0]%2: continue
            if (d,e)!=(2,2):
                assert a in baseline(d,e,g) or b in baseline(d,e,g)
            for D,E,h in types:
                A=add(baseline(d,e,g),baseline(D,E,h))
                # translate candidates to the correct coset if h=1
                aa=((a[0]+h)%4,a[1]); bb=((b[0]+h)%4,b[1])
                assert aa in A or bb in A
            for dt in (1,2,3):
                assert any((z[0],(z[1]+delta)%4) in baseline(d,dt,g)
                           for z,delta in product((a,b),(0,2)))
            repair+=1
    print("scalar pairs",pair,"triples",triple,"minimal rows",len(minimal),
          "distinct sums by arity",counts,"repair pairs",repair)

# Edge (u,v,sign,is_genuine) has variable x at u and x xor sign at v.
def incid(e,x,v):
    u,w,sg,_=e
    assert v in (u,w)
    return x if v==u else x^sg
def residue(n,edges,bits,loops,pi):
    deg=[0]*n; R=list(loops)
    for (u,v,sg,_),z in zip(edges,bits):
        deg[u]+=1; deg[v]+=1
        R[u]+=z; R[v]+=z^sg
    assert all(d%2==pi for d in deg)
    return [((d-pi)//2+x)%4 for d,x in zip(deg,R)]
def proper(edges,R):
    return all(R[u]!=R[v] for u,v,_,g in edges if g)
def fixture():
    # 0=s,1=t,2=v,3=w,4=u,5=z,6..11=a..f.
    paths=[(0,2,1),(0,3,1),(0,6,4),(0,7,4),(4,8,5),
           (4,9,5),(5,10,1),(5,11,1)]
    E=[(a,b,0,1) for a,b,c in paths]+[(b,c,0,1) for a,b,c in paths]
    colors=[0,0,1,1,0,0]+[1]*6
    L=[2,2,0,0,0,0,3,0,0,0,0,0]
    witness=[int(0<=i%8<2) for i in range(16)]
    W=residue(12,E,witness,L,0)
    assert W==[2,2,3,3,2,2,0,1,1,1,1,1] and proper(E,W)
    valid=0
    for shift in (1,3):
        L[6]=shift
        for bits in product((0,1),repeat=16):
            W=residue(12,E,bits,L,0)
            if not proper(E,W): continue
            valid+=1
            for h in (0,1):
                flips={i for i in range(12) if (W[i]%2)!=(colors[i]^h)}
                assert flips not in ({2},{3})
    assert valid>0
    print("literal 12-vertex fixture: proper assignments",valid,
          "restricted v/w-single-flip assignments 0; explicit witness accepted")

def comp_edges(C,E):
    C=set(C)
    internal=[]; cut=[[],[]]
    for i,(u,v,_,_) in enumerate(E):
        if u in C and v in C: internal.append(i)
        elif (u in C)!=(v in C):
            t=v if u in C else u
            assert t in (0,1)
            cut[t].append(i)
    return internal,cut

def contribution(C,E,bits):
    _,cut=comp_edges(C,E)
    return tuple((len(cut[t])//2+sum(incid(E[i],bits[i],t) for i in cut[t]))%4
                 for t in (0,1))
def charge(C,E,col,L,pi,h):
    internal,cut=comp_edges(C,E)
    p,q=(len(x)%2 for x in cut)
    k=len(C)
    assert (p+q+pi*k)%2==0
    inds=internal+cut[0]+cut[1]
    b=(len(inds)+sum(col[v]+L[v] for v in C)+sum(E[i][2] for i in inds))%2
    return (b+h*k-(p+q+pi*k)//2)%2
def assign_boundary(C,E,bits,target=None,rng=None):
    _,cut=comp_edges(C,E)
    for t in (0,1):
        ids=cut[t]; d=len(ids)
        if target is None:
            zs=[rng.randrange(2) for _ in ids]
        else:
            j=next(j for j in range(d+1) if (d//2+j)%4==target[t])
            zs=[1]*j+[0]*(d-j)
        for i,z in zip(ids,zs):
            bits[i]=z if E[i][0]==t else z^E[i][2]
def complete(C,n,E,bits,L,pi,low,rng,target=None):
    # Independent parity completion by tree elimination.
    C=set(C); internal,cut=comp_edges(C,E)
    assign_boundary(C,E,bits,target,rng)
    for i in internal: bits[i]=rng.randrange(2)
    adj={v:[] for v in C}
    for i in internal:
        a,b,*_=E[i]; adj[a].append((b,i)); adj[b].append((a,i))
    root=min(C); order=[root]; parent={root:None}
    for v in order:
        for w,i in adj[v]:
            if w not in parent:
                parent[w]=(v,i); order.append(w)
    assert len(order)==len(C)
    R0=residue(n,E,bits,L,pi)
    if sum((R0[v]%2)^low[v] for v in C)%2:
        if target is not None: raise AssertionError("inconsistent requested baseline")
        i=(cut[0]+cut[1])[0]; bits[i]^=1
    for v in reversed(order[1:]):
        if residue(n,E,bits,L,pi)[v]%2!=low[v]: bits[parent[v][1]]^=1
    assert all(residue(n,E,bits,L,pi)[v]%2==low[v] for v in C)
    if target is not None: assert contribution(C,E,bits)==target

def matching_for_pi(n,G,components,pi,rng):
    deg=[0]*n
    for u,v,_,_ in G: deg[u]+=1; deg[v]+=1
    bad={v for v in range(n) if deg[v]%2!=pi}
    poles=[v for v in (0,1) if v in bad]
    rng.shuffle(poles); M=[]
    for C in components:
        arr=sorted(bad.intersection(C)); rng.shuffle(arr)
        if len(arr)%2:
            if not poles: return None
            M.append((poles.pop(),arr.pop(),rng.randrange(2),0))
        M.extend((arr[i],arr[i+1],rng.randrange(2),0) for i in range(0,len(arr),2))
    if len(poles)==1: return None
    if len(poles)==2: M.append((*poles,rng.randrange(2),0))
    return M

def make_instance(mode,pi,rng):
    # C0 singleton with two genuine ends; mode 3 has only the left
    # genuine end, and a passive matching edge to right.
    for _ in range(1000):
        G=[(0,2,0,1)]
        if mode!=3: G.append((1,2,0,1))
        C0=[2]; col=[0,0,1]; comps=[C0]
        sizes=([5] if mode in (1,3) else [4,5])
        for k in sizes:
            start=len(col); C=list(range(start,start+k)); comps.append(C)
            col.extend([0]+[1]*(k-1))
            for w in C[1:]: G.append((C[0],w,0,1))
            ds=rng.randint(3 if mode==1 else 2,k-1)
            dt=rng.randint(1 if mode==3 else 2,k-1)
            for t,d in [(0,ds),(1,dt)]:
                G.extend((t,w,0,1) for w in rng.sample(C[1:],d))
        n=len(col); assert n%2==0
        M=matching_for_pi(n,G,comps,pi,rng)
        if M is None: continue
        E=G+M
        if mode==3 and not any(set(e[:2])=={1,2} for e in M): continue
        # The matching may add an incidence to a pole, never remove it.
        N=[rng.randrange(2) for _ in range(n)]
        N[0]^=(sum(N)+sum(e[2] for e in M)+sum(col))%2
        F=[rng.randrange(2) if not N[v] else 0 for v in range(n)]
        F[0]^=(len(E)-pi*n//2+sum(N)+sum(F)+1)%2
        L=[(2*N[v]+F[v]*rng.choice((1,3)))%4 for v in range(n)]
        return n,E,col,L,comps
    raise AssertionError("failed to generate instance")

def path_inside(C,E):
    C=set(C); allow=C|{0,1}; adj={v:[] for v in allow}
    for i,(u,v,_,_) in enumerate(E):
        if u in allow and v in allow and (u in C or v in C):
            adj[u].append((v,i)); adj[v].append((u,i))
    order=[0]; parent={0:None}
    for v in order:
        for w,i in adj[v]:
            if w not in parent: parent[w]=(v,i); order.append(w)
    assert 1 in parent
    path=[]; v=1
    while v:
        v,i=parent[v]; path.append(i)
    return path

def repair_instance(mode,pi,rng):
    n,E,col,L,comps=make_instance(mode,pi,rng)
    C0=comps[0]; reservoirs=comps[1:]
    h=rng.randrange(2); low=[c^h for c in col]; low[2]^=1
    bits=[rng.randrange(2) for _ in E]
    for C in comps: complete(C,n,E,bits,L,pi,low,rng)
    R0=residue(n,E,bits,L,pi)
    assert sum(R0)%2==(sum(col)+1)%2
    path=path_inside(C0,E)
    B=[]
    for C in reservoirs:
        _,cut=comp_edges(C,E)
        B.append(baseline(len(cut[0]),len(cut[1]),charge(C,E,col,L,pi,h)))
        assert contribution(C,E,bits) in B[-1]
    for switch in (0,1):
        if switch:
            for i in path: bits[i]^=1
        R0=residue(n,E,bits,L,pi)
        assert all(R0[v]%2==low[v] for v in range(2,n))
        s=(R0[2]+2)%4
        ts=((R0[2]+2)%4,) if mode!=3 else (low[1],low[1]+2)
        assert s%2==low[0]
        for t in ts:
            assert t%2==low[1]
            old=[contribution(C,E,bits) for C in reservoirs]
            want=((sum(z[0] for z in old)+s-R0[0])%4,
                  (sum(z[1] for z in old)+t-R0[1])%4)
            for values in product(*B):
                if tuple(sum(z[i] for z in values)%4 for i in (0,1))!=want: continue
                for C,z in zip(reservoirs,values):
                    complete(C,n,E,bits,L,pi,low,rng,z)
                final=residue(n,E,bits,L,pi)
                assert final[:2]==[s,t] and proper(E,final)
                return switch
    raise AssertionError(("repair failed",mode,pi,E,L,B))

def random_repair():
    rng=random.Random(3505768)
    counts=Counter()
    for mode,pi in [(1,0),(1,1),(2,0),(2,1),(3,0)]:
        for _ in range(100):
            switch=repair_instance(mode,pi,rng); counts[mode,pi,switch]+=1
    print("constructive signed instances",sum(counts.values()),"path-state counts",sorted(counts.items()))

if __name__=="__main__":
    scalar()
    fixture()
    random_repair()
    print("A35 RESERVOIR REGRESSION PASS")
