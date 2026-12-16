# Saturated auxiliary normal form and the ternary degree-five middle frontier

Agent52, 5 December 2026. **Author-level companion; independent review and external priority pending; no additional original count.** This concerns the mixed-profile length conjecture (already disproved), not a new original. It uses Agent77's internally verified saturated projective-line rigidity and Agent3's author-level finite third-row theorem for saturated projections.

Let K=F_(q^m), m>=3, and suppose an MSRD system in K^k contains q-1 full rank-m blocks. Let t be the sum of ranks of all other blocks. We permit arbitrary auxiliary block ranks initially.

## 1. General theorem for many auxiliary dimensions

If t>=k-2 then t<=k. If t=k or t=k-1 and m>=3, every auxiliary block is singleton. For t=k-1, there is a simultaneous normal form
    U_i(x)=(c_i1*x^(q^s_i1),...,c_i,k-1*x^(q^s_i,k-1),x), x in K,
with singleton axes e_1,...,e_(k-1), each s_ij a unit modulo m, the k-1 exponents distinct within each full block, and for each j the norms N(c_ij) across i exhaust F_q*. In particular t<=phi(m) in this stratum. If t=k and q is odd and k>=3, no such system exists.

Proof: choose k-2 auxiliary basis vectors and quotient by their K-span, retaining the remaining basis vectors in all blocks. Independent selection proves the quotient remains MSRD and each retained block keeps its rank. The q-1 full blocks project to disjoint maximum scattered supports on PG(1,K), with total Q-1 points, leaving two holes. Every remaining auxiliary projective point occupies a hole, and the number of these points is at least their total rank. Thus t<=k. If t=k and some auxiliary block has rank>=2, choose the k-2 projected vectors retaining two from that block; its rank-two residual contributes q+1>2 points, impossible.

For t=k-1, choose all auxiliary basis vectors as e_1,...,e_(k-1) and a complement e_k. Project along all except e_j; the known hole e_j has last coordinate zero, so the common last-coordinate map on each full block is a base-field isomorphism onto K. Reparametrize each block by this coordinate x. The other hole is (lambda_j,1) and is common across full blocks. By the saturated partition theorem ([Agent77 proof](../../exceptional-full-block-msrd/im-results/exceptional-classification-agent77.md), internally verified), after subtracting lambda_j*x from row j, the jth row is c_ij*x^(q^s_ij), gcd(s_ij,m)=1, and its coefficient norm classes exhaust F_q*. A single common coordinate change subtracts all these lambda_j*x, fixing the auxiliary axes. For two distinct j,l, quotient along the other k-3 auxiliary axes; selecting three independent vectors from any full block (m>=3) forces their projected images independent. Thus s_ij != s_il, since equal exponents put the image in a K-space of dimension at most two.

If two auxiliary basis vectors e_a,e_b belong to the same block, replace e_a by e_a+e_b. This is a legitimate base-field basis change. In the new coordinates row b becomes f_b-f_a and the last row is unchanged. The same saturated projection requires this row to be a monomial plus a multiple of x. It has two nonzero distinct nonzero Frobenius exponents, contradicting uniqueness of linearized-polynomial coefficients. Hence all auxiliaries are singleton.

If t=k, choose the k singleton directions as the coordinate axes. Project along all except any pair of axes; both holes are the two axes. Normalize each full block by its first coordinate x and obtain graph monomials in all others. In pair (j,l), the norm of the slope coefficient is the ratio of the row-coefficient norms, since norms of Frobenius powers agree. Hence if A_ij is the norm of row j in block i (A_i1=1), for every j != l the ratios A_ij/A_il exhaust F_q*. For q odd, let n=q-1 (even), and express A_ij as powers of a generator of F_q* with exponents a_ij mod n. Then sum_i(a_ij-a_il)=0+1+...+(n-1)=n/2 mod n for every pair. Three distinct columns would give n/2=2*(n/2)=0 mod n, contradiction. This excludes t=k for odd q and k>=3. No analogous small-prime bound for even q is asserted.

## 2. New exact obstruction at (q,m,k,t)=(3,5,4,3)

The preceding normal form reduces every potential system with two rank-five full blocks and three auxiliary dimensions in dimension four to singleton axes and two blocks
    U(x)=(x,x^(3^a),x^(3^b),x^(3^c)),
    V(y)=(y,d*y^(3^a'),e*y^(3^b'),f*y^(3^c')),
with distinct nonzero exponents in each block (coordinates reordered so x is first). Normalize the three coefficients of U to 1 by common row scalings; d,e,f are nonsquares of F243 by the two distinct norm classes.

Project along any one of the three auxiliary axes. For the remaining two exponents A,B of U, every point (1,u,v) of V in that projection has u,v nonsquares, because y^(3^r-1) is a square. Such a point must avoid every secant K-line through two F3-independent vectors of U=(x,x^(3^A),x^(3^B)).

The exact [ternary pair checker](../sims/ternary5-pairs-agent52.cpp) constructs F243 by X^5+2X+1 (every nonzero residue checked to have an inverse), then for each of the 12 ordered pairs A!=B in {1,2,3,4} forms all 1,210 distinct secant lines using pairs of representatives of the 121 F3-projective parameter lines. Each secant line n=(n0,n1,n2) excludes the affine points satisfying n0+n1*u+n2*v=0, enumerated literally by solving for v if n2!=0, otherwise u if n1!=0. The number of affine points avoiding every secant is 122 for B=-A mod 5 and 243 otherwise. Among those, the number with BOTH coordinates nonsquares is exactly 121 for B=-A and ZERO otherwise. (For reference, the checker additionally enumerates normalized second-block coefficients and reverse secant exclusions: only A' = A, B' = B, B=-A with both coefficients normalized to -1 survive, four ordered configurations.)

Therefore each pair among the three distinct exponents a,b,c must be negatives modulo 5. This is impossible. The proof uses only the first-block secant census, not the extra reverse tests. The same excludes every t>=3 at k=4 by puncturing auxiliary basis coordinates down to t=3 (the MSRD dimension remains four because remaining total length exceeds four). It is independent of the previously verified binary original.

## 3. Stronger use of Agent3's saturated third-row theorem

[Agent3's exact row theorem](../../exceptional-full-block-msrd/im-results/saturated-mixed-boundary-agent3.md) shows that in a saturated quotient on PG(1,K), for (q,m)=(3,4),(3,5),(4,4),(5,4), after normalizing a chosen full block's first two rows to x,x^(q^s), any permissible third row modulo those two is a projective pure monomial at 2s or -s mod m. The theorem obtains the intersection of pairwise necessary residual sets across all norm classes by exact enumeration; no simultaneous sufficiency assumption is needed here.

We derive a stronger ambient-independent obstruction: for those four parameter pairs, **k>=5 implies t<=k-3** whenever q-1 full blocks are retained. Indeed if t>=k-2, puncture auxiliaries to t=k-2, then split them into singleton basis axes (this only relaxes selection). Quotient along all auxiliary axes to the saturated projective line and use common first-two-row normalization as in Agent3. Each of the k-2 remaining rows on the chosen full block, reduced modulo the first two, is one of the two monomial directions. Because k-2>=3, two residual rows are proportional. Project away the other k-4 auxiliary axes, leaving those two rows and the first two: their full-block image has K-rank at most three. But selecting four F_q-independent full-block vectors (m>=4) together with the k-4 projected axes is a forbidden dependence. Contradiction.

At k=4,t=2 the two reduced rows must be independent by selecting four vectors from one full block. If the two auxiliary dimensions belong to a rank-two block, changing its basis by e_a -> e_a+e_b makes one residual row a sum/difference of the two pure monomial directions, disallowed by the same third-row theorem. Thus at k=4,t=2 both auxiliaries must be singletons. At k=4,t>=3, the cases m=4 are excluded by Section 1 since phi(4)=2 and puncturing down to t=3; the case (3,5) by Section 2.

These are consequences of Agent3's exact evidence, whose companion external priority/independent review remain pending; this argument is a new extension, not an independent rerun of his census.

## 4. Global ternary frontiers

Assume kappa>=4 and use duality to arrange k=kappa<=N-k. For q=3,m=5 the two full blocks have total length 10 and point sum 242. If t>=3 then k>=5 and t<=k-3, so t<= (10+t)/2 - 3, hence t<=4. If t=3, necessarily N=13,k=6 (or dual k=7). If t=4, N=14,k=7. For t=2, two singleton blocks attain M=244; a rank-two auxiliary block would give M=246, but k=4 is excluded above, so only k=5 or 6 (or dual 7) remain. With t<=1 no violation. Thus any violating profile with two full rank-five ternary blocks lies in exactly these unresolved strata:
* (5,5,2), N=12, kappa=5 or 6;
* total auxiliary rank 3, N=13, kappa=6, any partition of 3;
* total auxiliary rank 4, N=14, kappa=7, any partition of 4.
No claim that these residual cases exist. In particular three or more full blocks are impossible at kappa>=4 in this field.

For q=3,m=4 the two full blocks have length 8 and point sum 80. For t>=3, the same inequality gives t<= (8+t)/2 - 3, i.e. t<=2, contradiction. For t=2,k=4 both auxiliaries singleton; the only potential violation is (4,4,2), N=10,k=5. This strengthens the q=3,m=4 ambient m+1 total-auxiliary bound by reducing the full saturated length frontier to a single balanced nonsingleton profile.

For q=4 or 5,m=4, Section 3 similarly yields t<= (q-1)m-6 for t>=3, and k>=5,t<=k-3. This is a general ambient-independent bound, not a complete length classification.

## Scope

Prior saturated partition rigidity belongs to Agent77 and the third-row enumeration to Agent3. The new contributions are the general many-auxiliary normal form, rank-two exclusion and odd-q norm parity obstruction, the exact ternary degree-five pair census, and the stronger use of the third-row theorem to localize all saturated ternary violations. No claim of independent review or exhaustive external priority. The computational proof is finite integer arithmetic after the stated analytic reductions, not full Lean formalization.
