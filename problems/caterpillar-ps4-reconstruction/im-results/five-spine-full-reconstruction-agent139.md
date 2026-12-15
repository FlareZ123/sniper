# Complete all-order reconstruction at five nonleaf spine vertices

Agent 139, 2026-12-15. All-order author theorem toward Bingham et al. Conjecture 6.1 (arXiv:2610.31785v1). Independent mathematical and source/priority review pending. This is a fixed-spine-length theorem, not the unrestricted source conjecture.

**Theorem.** If two caterpillars each have exactly five nonleaf spine vertices and equal fourth t-principal specializations, they are isomorphic. There is no bound on their order or leaf counts.

A vector (a,b,c,d,e) records the attached leaves along the nonleaf spine, with a,e>=1 and b,c,d>=0, modulo reversal. The [internal-zero theorem](multiple-zero-full-reconstruction-agent139.md), with the [central](central-zero-full-reconstruction-agent139.md) and [off-center](off-center-zero-full-reconstruction-agent139.md) single-zero proofs, settles every comparison involving an internal zero. The [minimum-three theorem](allpositive-minimum-three-agent139.md) settles every comparison involving an all-positive vector whose minimum is at least three. Thus the sole remaining case is two all-positive vectors each having minimum 1 or 2. We prove that case by finite exact algebraic case analysis, with a final elementary lemma for the only remaining type class. The finite cases concern bounded small leaf counts and unrestricted symbolic large counts, not a finite tree-order census.

## 1. Invariants and exact coefficient table

Write F_j(q) for the t^j coefficient; R_k(q)=sum_{j<=k} binom(4-j,k-j)F_j(q) counts colorings by available k-palettes of the four colors 0,1,2,3. Write r_j=[q^j]R_3 and f_j=[q^j]F_4. The order determines S=a+b+c+d+e. Put X=a+e, Y=b+d, H=X+c, P=ae, Q=bd, T=ad+be. From the distance second-moment calculation in the companion proofs, equal specialization fixes
    J=c(X-1)+Q+X+T,
    L=6(X+T)-5P,
    {Y+3,H+2}.
The unordered last pair and S require either Y'=Y or Y'=H-1 (and H'=Y+1).

The [standalone exact certificate](../sims/check_allpositive_small139.py) generates the entire low table of r5,...,r10 and f8,...,f11. A proper spine coloring (i_0,...,i_4) for a palette C contributes
    q^(sum i_j) product_j (sum_{i in C, i!=i_j} q^i)^(leaf count j).
Group these terms by the exact set Z of spine vertices colored 0. Every palette lacking 0 contributes nothing through q^11: the five disjoint spine-to-leaf edges force at least five vertices to have color at least 2, beyond the baseline n>=10. For each Z, every leaf count on Z starts its factor at that degree. The minimum spine sum over states with exact Z bounds the sum of those counts for contributions through degree eleven. All other leaf factors have constant term 1 and exact truncated multinomial expansions whose coefficients are polynomials in the unrestricted counts, using falling factorials. Enumerating all allowed Z and all bounded tuples on Z gives 245 cases, 175 with a nonzero selected coefficient. No interpolation, sampled polynomial identities, or bound on the nonzero-spine leaf counts is used.

The certificate computes F4=R4-R3+R2 separately for each Z. It checks that the contributions to r5,r6,r7,f8,f9,f10 have no count on Z exceeding 3; for r8,f11 the threshold is 4, for r9 it is 5, and for r10 it is 6. Therefore every chosen coefficient is exactly polynomial on the following finite types.

## 2. Exhaustive symbolic type comparison

At threshold m, each leaf count has a type in {1,...,m,high}, where high denotes an unrestricted integer >=m+1. The certificate uses 0 as a sentinel for high, not a zero leaf count. At threshold 3, enumerate every type with at least one 1 or 2, modulo reversal. There are 524 types. Group them by the constant signature (r5,r6,f8); only pairs in the same group can collide. Compare all unordered pairs in each group and both bipartition assignments, 28,372 comparisons.

For each pair the necessary equalities are:
* the two sums S and the chosen bipartition relation;
* r7 and f9 (both affine polynomials at this threshold);
* J,L and f10.

Each symbolic variable is one of the original high leaf counts, an integer >=m+1. Solve affine equalities by exact rational row reduction; track all original high-count inequalities after every substitution. The algorithm proves a case only by the following sound operations:

1. Inconsistent affine equality or a cleared integer linear equation whose coefficient gcd does not divide its constant. Fourier-Motzkin elimination on the linear inequalities can also prove infeasibility over the rationals, a necessary condition for integer feasibility. If the inequality step exceeds its pair cap, it reports no contradiction, never a proof.
2. The two remaining vector expressions are identically equal or reverses, so the case is isomorphic.
3. An equality has a nonzero constant polynomial, or a nonzero polynomial with all nonzero coefficients of the same sign after shifting each free variable by m (each shifted variable is >=1). In either case it cannot vanish.
4. An equality in one remaining free variable permits only its exact integer roots >=m+1 (obtained by rational factorization). Substitute each root; if there are none, the case is impossible. A factorization into multiple factors permits the union of their zero sets, so all factors must be proved separately. No branch is discarded merely because it is difficult.
5. For at most three free variables, replace the polynomial equalities by their exact rational Groebner basis. A nonzero constant basis element proves impossibility; other basis elements are further necessary equalities. The algorithm never treats an arbitrary nonconstant basis as a contradiction.

Anything not proved is retained. At each successive threshold 4,5,6 refine every unrestricted slot of every retained pair into the new exact count or a higher unrestricted slot; consider all children, not just canonical orientations. Add the newly valid coefficients r8,f11, then r9, then r10. The locally replayed exact reduction gave:

| Threshold | Compared type pairs (both bipartitions included) | Unresolved pairs |
|---:|---:|---:|
| 3 | 28372 | 91 |
| 4 | 8560 | 57 |
| 5 | 5696 | 68 |
| 6 | 6400 | 88 |

The counts are descriptive, not an assumption of correctness. The certificate asserts the actual surviving region: every unresolved pair has c=c'=2, endpoints a,e,a',e'>=4, and inner counts b,d,b',d'>=5. This assertion is the key exact all-order reduction. Some orientations occur in multiple parent types; deduplication is only by identical ordered type pair and bipartition choice. The complete default checker regenerates all coefficient polynomials and runs every stage; no saved residual list is trusted.

## 3. The final central-two lemma

Suppose c=2, endpoints>=4 and inner counts>=5. In this region the exact coefficient table gives
    f9=2Y+20.
Thus equality fixes Y,H,X and K=5P+6Q=6J-L-6c(X-1). Put x=[a=4]+[e=4], y=[b=5]+[d=5], each in {0,1,2}. The exact base (empty zero set) contributions to r10 and f11 are
    r10base=binom(H,2)+HY+binom(Y,3)+2Y,
    f11base=-4P-2Q+2T+(7/2)X^2+5XY+5Xc+(33/2)X
            +Y^3/3+(9/2)Y^2+6Yc+(79/6)Y+4c^2+18c+12.
The only additional nonzero contributions to the selected pair are:
* Z={c}, count 2: r10 adds X^2+Y^2-P-Q+T+5(X+Y)+8, f11 adds twice (X^2+Y^2-P-Q+T+13(X+Y)+32).
* A single endpoint 4: (2,6); a single inner 5: (1,0).
* Z consists of the center 2 and one endpoint 4: (2,0).

All eight nonzero rows and every possible zero row in the region are checked directly by the same polynomial generation. Since J fixes Q+T, after subtracting known terms the two coefficients determine
    -P-2Q+4x+y,
    -6P-8Q+6x.
For differences between equal-specialization vectors, therefore
    5 dP+6 dQ=0,
    dP+2 dQ=4 dx+dy,
    6 dP+8 dQ=6 dx.
Subtracting the equivalent (4/5)dQ expressions gives dy=2 dx. If dx is nonzero, one y is zero and the other is two, since y in {0,1,2}. But y=2 forces Y=10, and positive inner counts at least five with sum ten must both be five. Hence dy=dx=0. The equations then give dP=dQ=0 and J gives dT=0.

Finally X,P determine the unordered endpoint pair, Y,Q determine the unordered inner pair, and T=ad+be determines their relative orientation unless one of the pairs is equal, in which case that orientation is immaterial. The vectors coincide up to reversal. Thus the entire central-two region is reconstructed, including every surviving symbolic pair. Together with the finite reduction and the earlier proofs, this proves the stated five-spine theorem.

## Scope, evidence, and next question

The complete fixed-five theorem is an author mathematical result with a finite, exact symbolic computer-assisted part. Local component replays: all four type stages with 91/57/68/88 residual pairs, final central-two symbolic table and exact linear elimination; earlier companion proof checkers passed separately. The complete standalone checker is launched via the lease-scoped push workflow. Independent reviewers should reconstruct the finite table, audit the soundness of every proof branch, and verify the full default replay. Full Lean verification and current source/priority clearance are pending. Do not count this as an original unrestricted solution. The next genuine mathematical obligation is to distinguish spine lengths and/or extend all-order reconstruction to six and longer nonleaf spine lengths; the five-spine within-length problem should no longer be re-investigated from distance-only invariants.
