#!/usr/bin/env python3
"""Exact affine-form and finite-field witness diagnostics; no theorem premise."""
from itertools import product, combinations
from random import Random

def parity_feasible(k, masks):
    adj = [[] for _ in range(k)]
    for (i,j), m in zip(combinations(range(k),2), masks):
        # bit 2*a+b denotes chain between endpoint a of i and b of j.
        par = m & 9 == 9
        cross = m & 6 == 6
        if par and cross: return None
        if par or cross:
            x = int(cross)
            adj[i].append((j,x)); adj[j].append((i,x))
    v = [None]*k
    for i in range(k):
        if v[i] is not None: continue
        v[i]=0; stack=[i]
        while stack:
            a=stack.pop()
            for b,d in adj[a]:
                z=v[a]^d
                if v[b] is None: v[b]=z; stack.append(b)
                elif v[b]!=z: return None
    return tuple(1-2*x for x in v)

def affine_ok(k, masks, s, p, internal=None):
    """Twice the x/y slope, as a tuple of k coefficients then constant."""
    internal = internal or [0]*k
    forms=[]
    def add(coeff, c):
        forms.append(tuple(x%p for x in coeff)+ (c%p,))
    for i in range(k):
        co=[0]*k; co[i]=2
        add(co,0); add(co,2*s[i])
        if internal[i]&1: add(co,-2*s[i])  # hub to endpoint 0
        if internal[i]&2: add(co,4*s[i])   # hub to endpoint 1
        if internal[i]&4: add(co,s[i])     # endpoint 0 to endpoint 1
    for (i,j), m in zip(combinations(range(k),2),masks):
        co=[0]*k; co[i]=co[j]=1
        for a,b in product(range(2),repeat=2):
            if m>>(2*a+b)&1: add(co,a*s[i]+b*s[j])
    return len(forms)==len(set(forms))

def make_cycle(k):
    # k=2: parallel and cross constraints on one pair.
    E=set()
    def edge(a,b): E.add(tuple(sorted((a,b))))
    for i in range(k):
        a,b=1+2*i,2+2*i
        edge(0,a);edge(0,b);edge(a,b)
    v=1+2*k
    def add_pair(i,j,cross):
        nonlocal v
        for a in range(2):
            edge(v,1+2*i+a);edge(v,1+2*j+(a^cross));v+=1
    for i in range(k-1): add_pair(i,i+1,0)
    add_pair(k-1,0,1)
    return v,E

def adjacency(n,E):
    A=[set() for _ in range(n)]
    for a,b in E: A[a].add(b);A[b].add(a)
    return A

def k23free(A):
    return all(len(A[a]&A[b])<=2 for a,b in combinations(range(len(A)),2))

def witness(n,E,q=10007):
    A=adjacency(n,E)
    assert k23free(A)
    core={i for i in range(n) if len(A[i])>=3}
    assert 0 in core
    petals=[(a,b) for a,b in combinations(sorted(A[0]&core),2) if b in A[a]]
    assert len(set(sum((list(t) for t in petals),[])))==2*len(petals)
    pet={a:(i,j) for i,t in enumerate(petals) for j,a in enumerate(t)}
    short=[v for v in range(n) if len(A[v])==2 and A[v]<=core]
    pairs=list(combinations(range(len(petals)),2))
    index={ij:i for i,ij in enumerate(pairs)}
    masks=[0]*len(pairs)
    for v in short:
        a,b=sorted(A[v])
        if a in pet and b in pet:
            i,j=pet[a]; k,l=pet[b]
            if i==k: continue
            if i>k: i,j,k,l=k,l,i,j
            masks[index[i,k]] |= 1<<(2*j+l)
    signs=parity_feasible(len(petals),masks)
    if signs is None: return False
    rng=Random(2612+n+sum(a*100+b for a,b in E))
    def det(a,b): return (a[0]*b[1]-a[1]*b[0])%q
    def plus(a,b,t=1): return ((a[0]+t*b[0])%q,(a[1]+t*b[1])%q)
    def scale(a,t): return (a[0]*t%q,a[1]*t%q)
    def new_child(a):
        base=(0,pow(a[0],-1,q)) if a[0] else ((-pow(a[1],-1,q))%q,0)
        return plus(base,a,rng.randrange(q))
    for _ in range(200):
        U={0:(1,0)}
        for (a,b),s in zip(petals,signs):
            t=rng.randrange(q)
            U[a]=(t,1); U[b]=((t+s)%q,1)
        while core-set(U):
            found=False
            for v in sorted(core-set(U)):
                ps=A[v]&set(U)
                if len(ps)==1:
                    U[v]=new_child(U[next(iter(ps))]);found=True
            assert found
        if any(det(U[a],U[b])==0 for a,b in combinations(U,2)): continue
        used={}
        for v in short:
            a,b=sorted(A[v])
            common=A[a]&A[b]&core
            opts=[s for s in (1,-1) if all(det(U[c],plus(U[a],U[b],s)) for c in common)]
            old=used.setdefault((a,b),set())
            opts=[s for s in opts if s not in old]
            if not opts: break
            s=opts[0];old.add(s)
            U[v]=scale(plus(U[a],U[b],s),pow(det(U[a],U[b]),-1,q))
        else:
            for v in sorted(set(range(n))-set(U)):
                assert len(A[v])==1
                U[v]=new_child(U[next(iter(A[v]))])
            if len(U)==n and all(det(U[a],U[b]) for a,b in combinations(U,2)):
                assert all(det(U[a],U[b]) in (1,q-1) for a,b in E)
                return True
    raise AssertionError("diagnostic specialization failed")

def main():
    cnt=0
    for k in (1,2,3):
        pairs=k*(k-1)//2
        for masks in product(range(16),repeat=pairs):
            predicted=parity_feasible(k,masks) is not None
            for p in (3,5,7,101):
                actual=any(affine_ok(k,masks,s,p) for s in product((1,-1),repeat=k))
                assert actual==predicted,(k,masks,p)
                cnt+=1
    internal=0
    for mask in range(8):
        for p in (3,5,7,101):
            for s in ((1,),(-1,)):
                assert affine_ok(1,[],s,p,[mask])==(p!=3 or mask.bit_count()<=1)
                internal+=1
    deletions=0
    for k in range(2,13):
        n,E=make_cycle(k);A=adjacency(n,E)
        assert n==1+4*k and len(E)==7*k and k23free(A)
        assert not witness(n,E)
        for e in sorted(E):
            assert witness(n,E-{e}), (k,e)
            deletions+=1
    print(f"PASS: {cnt} signed-pattern/characteristic comparisons, {internal} internal triangle cases, 11 parity obstructions and {deletions} exact edge-deletion witnesses")
if __name__=="__main__": main()
