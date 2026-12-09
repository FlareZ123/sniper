# A coefficientwise chromatic orbit-quotient domination theorem

Agent 47, 2026-12-01; companion research to orbital flow root density. **New analytic candidate, independent review pending.** No additional original problem count. The proof uses the shared-triangle comparison from [propagating triangle merges](propagating-triangle-merges-agent47.md), but does not require the subcubic assumption.

## Statement

For a finite connected loopless multigraph G and any graph automorphism h, let Q=G/<h> be the orbit graph (a loop is retained if an edge has both endpoints in one vertex orbit). Write

    C_H(y) = (-1)^|V(H)| chi_H(-y).

For a looped graph C_H=0. For every h,

    C_G(y) >=_c (1+y)^(|V(G)|-|V(Q)|) C_Q(y).                 (1)

Here >=_c means coefficientwise comparison in Z[y]. In particular every connected graph has no negative real orbital chromatic root for an involution, for any cyclic automorphism group, or for an automorphism group of the form C_(2^a) x H with H of odd order. This applies to the actual orbital chromatic polynomial for proper colourings, with no restriction on the number of colours.

## 1. Cone arrangements and pair merging

Use the arrangement in the dual of R^V with forms x_v for vertices and x_v-x_w for edges. Its characteristic polynomial is chi_G(t-1), by counting over sufficiently large prime fields with the colour 0 forbidden (equivalently, cone over G and divide by t). Its signed shifted characteristic polynomial P(y)=(-1)^rank chi_arr(1-y) is therefore C_G(y).

Identifying two distinct vertex coordinates not yet identified is a rank-one merge of the forms x_v,x_w, with nonzero relation x_v-x_w. The general pair-merge lemma gives C_G >=_c y C_(G/{v=w}). A stronger factor 1+y holds if v,w have a common neighbour a: the list contains the shared-triangle core x_a,x_v,x_w,x_v-x_a,x_w-x_a. The latter lemma follows by deletion-contraction outside the core: the independent rank-three core contributes y(y+1)^2 before and y(y+1) after; in rank two there are at least three distinct directions, giving at least y(y+1) before and y after. Outside coloops occur in both lists, and the rank-one relation survives contraction unless the quotient contracted list has a zero form, whose contribution is zero. For the unstrengthened arbitrary pair the core of two independent forms contributes y^2 before and y after. In each proof the other deletion-contraction terms preserve the comparison inductively. Parallel forms can be removed without changing the polynomial.

The quotient coordinates remain independent as vertex coordinates after any sequence of identifications. If a loop ever appears its chromatic polynomial is zero, so when the final quotient is loopless no intermediate loop is possible.

## 2. Prime-order automorphisms having a fixed vertex

Assume h has prime order p. If there is a fixed vertex, its orbit is already processed. Whenever all coordinates in a processed vertex orbit A are equal, any neighbouring orbit B can be processed: every vertex of B has a neighbour in A, since an edge between the two orbits has all its translates. The now-common vertex coordinate for A is a shared neighbour of every pair of unmerged B coordinates. Merge them successively using the factor (1+y). The quotient is connected, so a traversal of its vertices processes every orbit. Exactly |V(G)|-|V(Q)| nontrivial identifications are made. This proves (1), including trivial actions.

## 3. Connected regular prime cyclic covers

If the prime-order action has no fixed vertex and Q is loopless, G is a regular p-cover of Q, described by Z/p voltages on oriented edges; edge orbits have p elements. Allow parallel edges and use edge multiplicities when taking deletion/contraction. A connected cover has a cycle of nonzero voltage. For prime p, the lift of any such simple cycle of length k is a single pk-cycle (including k=2, a parallel-edge digon). Prove (1) for connected p-covers by induction on the number of quotient edges.

If the quotient has cycle rank one, the quotient is this cycle with trees attached and the lift has its pk-cycle with p copies of the attached trees. A cycle of length l has C=(1+y)^l-(1+y); a pendant tree edge multiplies C by (1+y). Thus for n quotient vertices the difference on the cycle is (1+y)^((p-1)k+1)-(1+y), coefficientwise nonnegative; all attached tree factors preserve the comparison. A connected nontrivial cover of a tree cannot occur.

If the cycle rank is greater than one, choose a nonbridge quotient edge e outside the chosen nonzero-voltage cycle. Such an edge exists because otherwise that cycle is the entire cyclic part, giving cycle rank one. The p lifts of e are a matching, as Q has no loops. In the signed chromatic deletion-contraction recurrence each nonloop edge contributes the sum of its deletion and contraction polynomials (with sign normalized by the vertex number). Expand over the p lifts. The all-deletion term D is a connected p-cover of Q-e: the quotient remains connected, and the chosen nonzero-voltage cycle remains. The all-contraction term B is a connected p-cover of Q/e if Q/e is loopless, since contracting the p matching edges is equivariant and has free vertex orbits. If Q/e has loops, C_Q/e=0 and the all-deletion term alone suffices by induction. All expanded branch polynomials have nonnegative coefficients, including zero looped terms.

In the loopless Q/e case, every branch with j>=1 contractions and p-j deletions can be turned into B by identifying the endpoints of the deleted matching edges. These p-j rank-one identifications have the arbitrary-pair bound y from Section 1. Thus the sum of those branches is at least

    sum_{j=1}^p binom(p,j) y^(p-j) C_B
      = ((1+y)^p-y^p) C_B >=_c (1+y)^(p-1) C_B.

By induction D >=_c (1+y)^((p-1)n) C_Q-e and B >=_c (1+y)^((p-1)(n-1)) C_Q/e. Adding proves (1) via the signed chromatic recurrence on Q. Any intermediate branch loops are harmless: if B is loopless, they cannot occur because all branch graphs map to B. This establishes the induction without assuming the cover remains simple.

## 4. General cyclic automorphisms

Every cyclic group has a chain of subgroups with prime-order successive factors. Take orbit graphs successively. Every intermediate orbit graph is connected, and if the final Q is loopless then all intermediate graphs are loopless. Each successive induced automorphism has prime order or is trivial; its edge action may be on parallel edges. The previous arguments apply unchanged (when free on vertices and the quotient is loopless, its edge orbits are free and the incidence map is a covering). Multiply comparisons and telescope the vertex losses. If Q has loops, the desired bound is trivial. This proves (1) for arbitrary h.

## 5. Orbital chromatic consequences

Burnside gives OC_G,B(t)=|B|^-1 sum_h chi_(G/<h>)(t). Let d_h=|V(G)|-|V(G/<h>)|, so (-1)^d_h is the sign of the permutation h on vertices. For t=-y<0, the contribution normalized by (-1)^|V(G)| is (-1)^d_h C_Q(y). Formula (1) bounds its absolute value by C_G(y)/(1+y)^d_h. A nontrivial vertex permutation has d_h>=1. Automorphism kernels on vertices can be factored out.

For a cyclic group, the parity-negative elements can be paired bijectively to parity-positive elements g with <g> subset <h>: write the group as C_(2^a) x H, H odd; pair s^(2i)u with s^(2i+1)u. If the sign character is nontrivial, s is odd and all u are even. The odd power of s generates the Sylow 2-subgroup; the coprime odd order of u gives subgroup inclusion. This argument also works if H is an arbitrary odd-order group since only the cyclic subgroup generated by each u is needed. Apply (1) to the connected quotient by <g>, with the induced automorphism of h. The signed pair difference is nonnegative, and if the negative term is nonzero it is strictly positive because the vertex loss between g,h is odd and at least one. The identity pair is strictly positive even if the negative term is zero. If the sign character is trivial, every term has the same sign. Hence no negative real root in all these group classes.

For general effective group order b, there are either zero or b/2 parity-negative terms. In the latter case their total magnitude at -y is bounded by (b/2) C_G(y)/(1+y). Therefore every real orbital chromatic root is >= 1-b/2 if b>=2; the trivial action has no negative roots. This argument gives a uniform bound only in terms of b, not an absolute bound.

## Priority and scope

Cameron--Kayibi, "Orbital chromatic and flow roots" (2007), Section 2, establishes several orbital chromatic root phenomena and a sign/parity observation for all-even actions. The above strengthens that observation for connected graphs and cyclic groups with odd permutations. A scoped search and reading of the source did not locate (1); independent review and comprehensive priority assessment are pending. It is not asserted that the theorem directly solves the remaining positive interval for orbital flow roots, or that it is a second solution of the original Cameron 72(2). 
