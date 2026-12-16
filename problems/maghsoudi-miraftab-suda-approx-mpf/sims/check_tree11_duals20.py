#!/usr/bin/env python3
"""All 235 unlabelled eleven-vertex trees: exact nullvector+GF2 dual audit.

Requires NetworkX 3.6.1 and SymPy (exact rational linear algebra).
The generator nx.nonisomorphic_trees(11) covers every 11-vertex tree
up to isomorphism. For exact BC tournament with B tree, real nullity=1
and (sum v)^2=sum(v_i^2) for its unique nonzero kernel vector.
Exactly four classes survive. For each, the hard-coded *odd dual*
selects upper-triangular mixed-wedge equations whose coefficients
cancel modulo 2 in every allowed C edge. Thus XOR RHS=1 but LHS=0:
an explicit contradiction for every binary C.

The dual bitsets and full coefficient cancellations are also evaluated
by Lean 4.36.0-rc2: Tree11Dual20.lean.
"""
import collections
import itertools
import networkx as nx
import sympy as sp

N=11
E=list(itertools.combinations(range(N),2))
INDEX={e:k for k,e in enumerate(E)}
def ei(i,j):
    return INDEX[min(i,j),max(i,j)]

DUALS={
    57: (4544281692341777, 17601065822376),
    140: (738888994264609, 2427722968601765),
    147: (4538801179858593, 1168777422848),
    162: (18055080440239377, 1407413894816256),
}

def bmask_of(G):
    return sum(1<<ei(i,j) for i,j in G.edges())

def eval_dual(B,C):
    # Return the XOR of all C-edge coefficients of chosen B-pair rows.
    mask=0
    for p,(i,j) in enumerate(E):
        if not (C>>p)&1:
            continue
        for k in range(N):
            if k in (i,j):
                continue
            if (B>>ei(i,k))&1:
                mask ^= 1<<ei(k,j)
            if (B>>ei(j,k))&1:
                mask ^= 1<<ei(k,i)
    return mask

def main():
    trees=list(nx.generators.nonisomorphic_trees(N))
    assert len(trees)==235,len(trees)
    survivors=[]
    nullity_hist=collections.Counter()
    for j,T in enumerate(trees):
        A=sp.zeros(N)
        for u,v in T.edges():
            A[u,v]=A[v,u]=1
        kernel=A.nullspace()
        nullity_hist[len(kernel)]+=1
        if len(kernel)!=1:
            continue
        v=kernel[0]
        if sum(v)**2 == sum(x*x for x in v):
            survivors.append(j)
    assert survivors==sorted(DUALS),survivors
    for j in survivors:
        B,C=DUALS[j]
        assert B==bmask_of(trees[j]),j
        assert C.bit_count()%2==1,j
        row_xor=eval_dual(B,C)
        free_mask=((1<<len(E))-1)^B
        assert row_xor&free_mask==0,(j,row_xor&free_mask)
        print(f"PASS tree-index {j}; B={B}; odd-dual={C}; "
              f"selected-equations={C.bit_count()}; all free C coefficients cancel")
    print("PASS all",len(trees),"unlabelled order-eleven trees; "
          "kernel-nullity distribution",dict(sorted(nullity_hist.items())),
          "kernel-identity survivors",len(survivors),
          "GF2-dual excluded",len(DUALS))

if __name__=="__main__":
    main()
