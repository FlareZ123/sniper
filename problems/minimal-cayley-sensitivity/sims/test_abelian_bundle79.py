#!/usr/bin/env python3
# CI replay after registering this workflow on the default branch.
"""Finite regression for two reductions toward non-bipartite minimal Cayley graphs.

1. In a finite abelian group with an inclusion-minimal generating tuple, a
   non-bipartite undirected Cayley graph has an essential generator whose
   deletion quotient is cyclic of odd order.
2. The single-center complement-surplus construction extends from Cartesian
   products to cyclic graph bundles whose cross-fiber perfect matchings are
   graph automorphisms. This test exhausts all independent sets in small
   bundles and checks the constructed witness.
3. An odd twisted cycle bundle over a connected regular bipartite fiber with
   bipartition-preserving monodromy has a half-size induced matching witness.
4. A six-generator example with two disjoint odd circuits has only nonbipartite
   one-step deletion kernels, despite all deletion quotients being C3.
"""
from itertools import product, permutations

GROUPS = [(2,), (3,), (4,), (5,), (6,), (8,), (9,), (10,), (12,), (16,),
          (2,2), (2,4), (2,6), (3,3), (2,8), (4,4), (2,2,2), (2,2,2,2)]

def elems(mods): return list(product(*(range(n) for n in mods)))
def add(x,y,mods): return tuple((a+b)%n for a,b,n in zip(x,y,mods))
def neg(x,mods): return tuple((-a)%n for a,n in zip(x,mods))

def generated(gens,mods):
    z=tuple(0 for _ in mods); seen={z}; todo=[z]
    steps={g for x in gens for g in (x,neg(x,mods))}
    while todo:
        x=todo.pop()
        for g in steps:
            y=add(x,g,mods)
            if y not in seen: seen.add(y); todo.append(y)
    return seen

def minimal_tuples(mods):
    E=elems(mods); full=set(E)
    for d in range(1,min(4,len(mods)+1)+1):
        for gs in product(E,repeat=d):
            if len(set(gs))!=d or generated(gs,mods)!=full: continue
            if all(generated(gs[:i]+gs[i+1:],mods)!=full for i in range(d)):
                yield gs

def cayley_adj(gs,mods,E):
    ix={x:i for i,x in enumerate(E)}; adj=[set() for _ in E]
    steps={s for g in gs for s in (g,neg(g,mods))}
    for i,x in enumerate(E):
        for s in steps:
            y=ix[add(x,s,mods)]
            if y!=i: adj[i].add(y)
    return adj

def bipartite(adj):
    c=[-1]*len(adj)
    for r in range(len(adj)):
        if c[r]>=0: continue
        c[r]=0; st=[r]
        while st:
            v=st.pop()
            for w in adj[v]:
                if c[w]<0: c[w]=1-c[v];st.append(w)
                elif c[w]==c[v]: return False
    return True

def check_odd_quotient_lemma():
    groups=tuples=nonbip=0
    all_even_implies_bipartite=0
    for mods in GROUPS:
        E=elems(mods); full=set(E); groups+=1
        for gs in minimal_tuples(mods):
            tuples+=1; adj=cayley_adj(gs,mods,E)
            is_bip=bipartite(adj)
            quotients=[]
            for j in range(len(gs)):
                H=generated(gs[:j]+gs[j+1:],mods)
                quotients.append(len(full)//len(H))
            if all(m%2==0 for m in quotients):
                if not is_bip:
                    raise AssertionError((mods,gs,quotients,"all-even but nonbipartite"))
                all_even_implies_bipartite+=1
            if is_bip: continue
            nonbip+=1
            if not any(m%2 for m in quotients):
                raise AssertionError((mods,gs,quotients,"no odd deletion quotient"))
    # The converse fails: a bipartite graph can have an odd private quotient.
    mods=(2,2,3,5,7)
    gs=((1,0,1,0,0),(0,1,0,1,0),(1,0,0,0,1))
    E=elems(mods); full=set(E)
    if len(generated(gs,mods))!=len(E) or not all(
        len(generated(gs[:i]+gs[i+1:],mods))<len(E) for i in range(3)):
        raise AssertionError("counterexample tuple is not minimal")
    if not bipartite(cayley_adj(gs,mods,E)):
        raise AssertionError("counterexample graph should be bipartite")
    if len(full)//len(generated(gs[:2],mods))!=7:
        raise AssertionError("counterexample odd quotient should have order 7")
    return groups,tuples,nonbip,all_even_implies_bipartite

def independent(mask,adj):
    for v in range(len(adj)):
        if mask>>v&1:
            for w in adj[v]:
                if mask>>w&1:return False
    return True

def p_witness(A,adj,k,t):
    n=len(adj); need=A.bit_count()+t
    avail=[v for v in range(n) if not(A>>v&1)]
    if len(avail)<need:return None
    from itertools import combinations
    for C in combinations(avail,need):
        B=sum(1<<v for v in C)
        if all(sum(1 for w in adj[v] if B>>w&1)<=k for v in C): return B
    return None

def bundle_adj(H,theta):
    # theta[i][v] maps fiber i to fiber i+1 mod m.
    m=len(theta); n=len(H); N=m*n; adj=[set() for _ in range(N)]
    for i in range(m):
        for v in range(n):
            x=i*n+v
            for w in H[v]: adj[x].add(i*n+w)
            y=((i+1)%m)*n+theta[i][v]
            adj[x].add(y);adj[y].add(x)
    return adj

def bundle_witness(A,H,theta,k,t):
    m=len(theta); n=len(H); fibers=[]
    for i in range(m):
        fibers.append(sum(1<<v for v in range(n) if A>>(i*n+v)&1))
    center=max(range(m),key=lambda i:fibers[i].bit_count())
    W=p_witness(fibers[center],H,k,t)
    if W is None:return None
    B=0
    def forward(i,mask):
        return sum(1<<theta[i][v] for v in range(n) if mask>>v&1)
    def backward(i,mask):
        inv=[0]*n
        for v,w in enumerate(theta[i]):inv[w]=v
        return sum(1<<inv[v] for v in range(n) if mask>>v&1)
    for i in range(m):
        if i==center: Bi=W
        elif i==(center+1)%m: Bi=forward(center,fibers[center])
        elif i==(center-1)%m: Bi=backward(i,fibers[center])
        else: Bi=backward(i,fibers[(i+1)%m])
        for v in range(n):
            if Bi>>v&1:B|=1<<(i*n+v)
    return B

def automorphisms(adj):
    n=len(adj); out=[]
    for p in permutations(range(n)):
        if all({p[w] for w in adj[v]}==adj[p[v]] for v in range(n)):
            out.append(p)
    return out

def check_bundle_lemma():
    H=[{1,2},{0,2},{0,1}]  # K3, which has P(1,1).
    checked=0
    autos=automorphisms(H)
    for m in (3,5):
        patterns=product(autos,repeat=m) if m==3 else [
            tuple(autos[(i+j)%len(autos)] for i in range(m))
            for j in range(len(autos))]
        for theta in patterns:
            adj=bundle_adj(H,theta); N=len(adj)
            for A in range(1<<N):
                if not independent(A,adj):continue
                B=bundle_witness(A,H,theta,1,1)
                if B is None or B&A or B.bit_count()<A.bit_count()+1:
                    raise AssertionError((m,theta,A,"bad witness size/disjointness"))
                if any(sum(1 for w in adj[v] if B>>w&1)>1
                         for v in range(N) if B>>v&1):
                    raise AssertionError((m,theta,A,"degree bound failed"))
                checked+=1
    return checked

def check_bipartite_kernel_sigma_one():
    # Check K2 and C4 fibers. Enumerate every automorphism matching tuple
    # whose total monodromy preserves the fiber bipartition.
    cases=[([{1},{0}],{0},(3,5)),
           ([{1,3},{0,2},{1,3},{0,2}],{0,2},(3,))]
    checked=0
    for H,left,cycle_lengths in cases:
        n=len(H); right=set(range(n))-left; autos=automorphisms(H)
        for m in cycle_lengths:
            for theta in product(autos,repeat=m):
                swaps=sum(1 for p in theta if {p[v] for v in left}==right)%2
                if swaps: continue
                sides=[set(left)]
                for i in range(m-1):
                    image={theta[i][v] for v in sides[-1]}
                    sides.append(set(range(n))-image)
                seam={theta[m-1][v] for v in sides[-1]}
                if seam!=sides[0]:
                    raise AssertionError((m,theta,sides,"monodromy seam mismatch"))
                adj=bundle_adj(H,theta); N=len(adj)
                B=sum(1<<(i*n+v) for i in range(m) for v in sides[i])
                if B.bit_count()!=N//2 or any(
                    sum(1 for w in adj[v] if B>>w&1)>1
                    for v in range(N) if B>>v&1):
                    raise AssertionError((m,theta,"bad one-seam induced matching"))
                if bipartite(adj):
                    raise AssertionError((m,theta,"preserving monodromy should be nonbipartite"))
                alpha=0
                for A in range(1<<N):
                    if A.bit_count()>alpha and independent(A,adj): alpha=A.bit_count()
                if alpha>=N//2:
                    raise AssertionError((m,theta,alpha,"nonbipartite regular graph must have alpha<n/2"))
                checked+=1
    return checked

def check_nested_nonbipartite_example():
    # G = C2^4 x C3^6, with a private C3 coordinate for each generator.
    # The 2-primary columns form two disjoint odd circuits (123) and (456).
    v=[1,2,3,4,8,12]
    def span(xs):
        out={0}
        for x in xs: out |= {y^x for y in list(out)}
        return out
    if span(v)!={x for x in range(16)}:
        raise AssertionError("2-primary columns do not span")
    for i in range(6):
        if span(v[:i]+v[i+1:])!={x for x in range(16)}:
            raise AssertionError((i,"deletion quotient has nontrivial 2-part"))
        triple=(3,4,5) if i<3 else (0,1,2)
        if v[triple[0]]^v[triple[1]]^v[triple[2]]!=0:
            raise AssertionError((i,"missing odd relation in kernel"))
    q_min=min(sum(1 for x in v if (mask & x).bit_count()%2==0)
              for mask in range(1,16))
    if q_min!=2:
        raise AssertionError((q_min,"unexpected minimum character defect"))
    return 2**4*3**6, 2*len(v), 3, q_min

if __name__=="__main__":
    g,t,nb,ae=check_odd_quotient_lemma()
    b=check_bundle_lemma()
    c=check_bipartite_kernel_sigma_one()
    residual=check_nested_nonbipartite_example()
    print(f"odd-quotient: groups={g} minimal_tuples={t} nonbipartite={nb} "
          f"all-even-bipartite={ae}; converse-counterexample=verified")
    print(f"twisted-cycle bundle: independent-set instances={b}")
    print(f"bipartite-kernel one-seam witnesses: instances={c}")
    print(f"nested nonbipartite-kernel example: order={residual[0]} degree={residual[1]} deletion_quotient=C{residual[2]} q_min={residual[3]} sigma_bound<={2*residual[3]}; verified")
    print("PASS")
