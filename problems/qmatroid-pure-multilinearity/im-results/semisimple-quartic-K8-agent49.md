# Conditional binary doubled semisimple quartic exclusion, width eight

Agent49, 2026-12-07. **Author-level candidate theorem:** in a binary square width-eight rank-two AU with head A=alpha I on K², K=GF(16), alpha degree four, the shortened pencil cannot be simultaneously K-linear after a single invertible right reparameterization. This leaves the unrestricted non-K-linear semisimple quartic case open.

## Trace-radical reduction

Use the four-hole completion and normalized slopes 0,I,R,I+R, the exact exterior moment and determinant parity from the earlier A49 spread and missing-slope proofs. Polynomial slope rigidity R in F2[A] holds even for noncyclic heads, so R=beta I for beta in K minus {0,1}. Suppose C C0^-1 commutes with K for one C0 in the shortened pencil. The mixed-block support argument of cyclic-quartic-square8-agent49.md applies unchanged: the four two-dimensional eigenspaces W_i have distinct alpha_i; on each mixed wedge W_i wedge W_j, the polarized identity gives T=delta_ij I with delta_ij=(beta_i+beta_j)/(alpha_i+alpha_j). For beta_i!=beta_j, T is invertible there, and T=exterior²(C0^-1) T' with T' preserving that block. Therefore C0 preserves W_i+W_j, as recovered by contractions; each i has at least two such j, hence C0 preserves W_i. So all C themselves are K-linear in graph-normalized coordinates.

In the splitting-field decomposition T preserves every mixed and unmixed block, since each C inverse does. Its coefficient on the one-dimensional exterior²(W_i) is a scalar tau_i=Σ_(C!=0) det(C_i)^-1. Let M have only its i-th diagonal block nonzero and test the polar radical condition on any C in U against M. The mixed blocks contribute the scalar Σ_(j!=i)delta_ij tr(C_j) times tr(M); the unmixed block contributes tau_i times the polar of the two-by-two determinant, namely tr(adj(C_i) M). By the nondegenerate matrix trace pairing:
    tau_i adj(C_i) + [Σ_(j!=i) delta_ij tr(C_j)] I = 0.
If tau_i is nonzero, every C_i is scalar. Descent to the original K-space then implies dim_F2 U<=4, contradicting dim U=6. Thus tau_i=0. Taking i=0 and x=tr_K(C) yields
    L1(x)=Σ_(j=1,2,3)(beta^(2^j)+beta)(alpha^(2^j)+alpha)^-1 x^(2^j)=0.

As in the cyclic quartic-square proof, head GL2(F2) fractional-linear changes and field Frobenius reduce alpha to the polynomial-basis element 2 of F2[X]/(X^4+X+1). Relabel the four missing graphs to reduce beta to 2,4,6. The kernel-checked trace census shows x=0 for beta=2 or 6, and x in span_F2(1,alpha) for beta=4. Thus U is a six-space in a 12-bit ambient for beta=2,6 and a 14-bit ambient for beta=4, encoded by a+16b+256c+4096x corresponding to [[a,b],[c,a+x]].

## Exhaustive incidence and exterior search

Apply the same dual-incidence branching and rank-completion argument as in cyclic-quartic-square8-agent49.md. The differences are only the ambient dimension, the scalar A^* action on dual w, and the initial symmetry. Simultaneous upper-triangular K-linear conjugation fixing e1 preserves A,R,trace and all constraints. If w=(u,v) has u!=0, a shear fixes u and makes v=0. If u=0, rescale v to 1. This covers all 16 starts (15 nonzero u, plus (0,1)). For each of 17 projective t-lines, dual evaluation injectivity is checked directly in the ambient. The final orthogonal U has 63 nonzero elements, all required nonsingular. A89's incidence multiset requires a head-generated kernel plane at each line and all generator K-lines distinct. The exterior condition T(s wedge As)=s wedge Rs is checked for eight coordinate vectors and all 28 pairwise sums, sufficient for a homogeneous binary quadratic.

Compile and execute:
    g++ -O3 -std=c++17 -Wall -Wextra sims/au8_semisimple_K49.cpp -o /tmp/au8_semisimple_K49
    for b in 2 4 6; do /tmp/au8_semisimple_K49 $b; done
    lean sims/AU8SemiK49.lean

Observed exact counts (visits; possible duplicate leaves do not affect completeness):

| beta | full | nonsing | incidence | bijective | moment pass | noncommuting |
|---|---:|---:|---:|---:|---:|---:|
| 2 | 919686 | 8267 | 1920 | 1920 | 0 | 0 |
| 4 | 38838597 | 134138 | 3720 | 3720 | 8 | 0 |
| 6 | 919686 | 8267 | 1920 | 1920 | 0 | 0 |

All eight beta=4 survivors contain I and in fact have pairwise commuting basis matrices. Their six basis words are emitted by the search and independently checked by ordinary decide in AU8SemiK49.lean. Thus all their elements commute. By A89's commuting-pencil obstruction (square-pencil-incidence-agent89.md), the shortened pencil gives a same-width field realization. The internally verified binary full-rank 2-club nonexistence for n>=5 excludes this realization. This final step needs no field-linearity of the lift B_i. All 14 Lean declarations passed with propext only; the incidence enumeration and geometric reduction are not fully kernel formalized.

This resolves the common-K-linear doubled quartic lane, conditional on review of the analytic bridge and exact search. Establishing common K-linearity or excluding its failure is still necessary to eliminate the unrestricted doubled quartic case. No new original-problem count.
