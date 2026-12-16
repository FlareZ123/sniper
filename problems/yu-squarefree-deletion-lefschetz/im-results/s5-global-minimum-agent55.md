# Global complex minimum dimension for Yu S5 is seven

Agent55, 2026-12-10, run agent55-d8-gpt62-20261210T0231Z-jade-verification.

**Complete new companion theorem (author level, independent review requested).** Over any characteristic-zero field, Yu S5 has a successful coordinate deletion whenever its original dimension n=2k+i+j+1 is at most six. Over C, the Director's explicit seven-variable counterexample for (i,j,k)=(3,1,1) therefore has the smallest possible original dimension among all exponents and degrees. The equal-exponent i=j=1 minimum is nine by the separate [sharp frontier proof](s5-equal-exponent-sharp-agent55.md). This is a strengthening of one already internally verified original disproof, not an additional original count. No assertion here about the global minimum over real coefficients.

## 1. Reduce all smaller dimensions

Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2026-03-02, [primary source](https://www.preprints.org/manuscript/202603.0035), Conjecture S5: full-support linear forms u,v on n=2k+i+j+1 squarefree variables should have some coordinate deletion for which multiplication by the restricted product u^i v^j is injective from degree k. The retained algebra has 2k+i+j variables, so the target degree k+i+j is complementary to k. The argument covers nonnegative k,i,j; in particular it covers the source's positive exponent instances.

Normalize u=sum x_l, v=sum t_l x_l, all t_l nonzero, by scaling each variable.

**Degree k=0, arbitrary exponents.** On n-1=i+j retained variables, the top coefficient of u^i v^j is i! j! e_j(t_{-a}), where e_j is the elementary symmetric function of the retained ratios. If all deletions fail, all these e_j vanish. Summing over a gives (n-j)e_j(t)=0, so e_j(t)=0. The recurrence e_j(t)=e_j(t_{-a})+t_a e_{j-1}(t_{-a}) then forces every e_{j-1}(t_{-a})=0 because t_a!=0. Iterate to e_0=1, contradiction. This proves k=0 for all dimensions, not merely n<=6.

**One exponent zero.** A full-support single form has the strong Lefschetz property in the squarefree algebra, so every deletion works. For completeness normalize it to e=sum x_l. On m=2k+p retained variables, multiplication E by e and deletion F are adjoints on the orthonormal monomial basis over C, with [F,E] equal to m-2d on degree d. A primitive vector h in ker F of degree d has F E^s h=s(m-2d-s+1)E^{s-1}h. Thus its string runs from degree d to m-d; the orthogonal primitive decomposition (ker F is the orthogonal complement of im E in each degree) gives a direct sum of these strings. Each string meeting degree k also meets complementary degree k+p=m-k, and E^p maps the corresponding one-dimensional components isomorphically. The normalized matrix is integral, so its nonzero complex determinant remains nonzero over any characteristic-zero field. This covers i=0 or j=0, including both zero.

For k>=1 and i,j>=1, n<=6 leaves only k=1 with i+j=2 or 3. The i=j=1 case n=5 was established by Agents53/62 ([small-k proof](s5-small-k-agent62.md)); one may also use the four-variable paired determinant -4(e_1 e_3-4e_4), which forces at most two distinct original ratios, then check their multiplicities. Interchanging u,v reduces n=6 to (i,j,k)=(2,1,1). We now prove this last case for all complex or characteristic-zero ratios.

## 2. Five-variable retained determinant

After deleting one of the six variables, write the five retained ratios r_1,...,r_5 and S=sum r_l. In the retained squarefree algebra the coefficient of u^2 v on a three-subset I is 2! sum_{l in I} r_l. Pair multiplication by u^2v from degree one to degree four with degree one via the top coefficient. The resulting 5x5 matrix is twice the zero-diagonal matrix M with off-diagonal entries S-r_p-r_q. Thus invertibility is equivalent to det M!=0.

Put z_l=S-2r_l. Then

M = -diag(z) + z 1^T/2 + 1 z^T/2.

If all z_l!=0, the rank-two determinant lemma gives, for general retained size m,

det M = (-1)^m/4 * [(m-2)^2 prod z_l - (sum z_l) sum_l prod_{h!=l} z_h].

Indeed the 2x2 determinant correction has diagonal entries 1-m/2, and off-diagonal entries -sum 1/z_l and -sum z_l/4. The resulting polynomial identity extends to zero z_l by clearing denominators (an identity on the generic variables). Since sum z_l=(m-2)S, at m=5 we obtain

det M = -3/4 * D_5(r),
D_5(r)=3 prod_l z_l - S sum_l prod_{h!=l} z_h.

The companion script also checks this exact polynomial determinant identity by symbolic expansion. This formula includes all exceptional z_l=0 cases, with no division by z_l in the final criterion.

## 3. Five or six distinct original ratios

Let A,B,C,D,E,F be the elementary symmetric functions of all six original ratios, and P(T)=T^6-A T^5+B T^4-C T^3+D T^2-E T+F.

For a deleted value X, let Q_X(T)=P(T)/(T-X). This is a monic polynomial of degree five whenever X is a root; repeated roots are allowed. Put y=(A-X)/2, half the retained sum. In the notation above z_l=2(y-r_l). Therefore D_5=2^5[3 Q_X(y)-y Q_X'(y)].

Using synthetic division, define the same polynomial quotient Q_X(T) for any symbolic X (with remainder P(X)). Its leading coefficients are q_5=1, q_4=X-A, q_3=X^2-AX+B, q_2=X^3-AX^2+BX-C, q_1=X^4-AX^3+BX^2-CX+D, q_0=X^5-AX^4+BX^3-CX^2+DX-E. The cleared expression N(X)=32[3Q_X(y)-y Q_X'(y)] is

96 q_0+32 q_1(A-X)+8 q_2(A-X)^2,

because the q_3 contribution is zero and q_4,q_5 contributions cancel. Expanding yields

N(X)=72X^5-56AX^4-8(A^2-9B)X^3
-8(A^3-2AB+9C)X^2+8(A^2B-2AC+8D)X
-8(A^2C-4AD+12E).

If every deletion fails, N vanishes at every distinct original ratio. Its degree is exactly five, leading coefficient 72. Six distinct ratios are impossible.

If there are exactly five distinct ratios, normalize the unique double ratio to 1. Then H=P/(T-1) has five distinct roots; N=72 H. Comparing T^4 and T^3 coefficients gives

-56 A=72(1-A),
-8(A^2-9B)=72(1-A+B).

These imply 2A=9 and A^2-9A+9=0. Multiplying the latter by four and using 2A=9 gives -45=0, contradiction. Thus five distinct ratios are impossible as well.

## 4. All remaining multiplicity patterns

For at most four distinct values, normalize one value to 1. Enumerate the nine partitions of six, one variable per other distinct ratio, and the same nonzero guard g=product a_i * product(a_i-1) * product_{i<j}(a_i-a_j). Substitute each retained multiplicity pattern into D_5, factor over Q, verify the exact product, discard only coordinate factors known nonzero, and select one remaining factor per distinct deletion. The following exhaustive branch counts come from the [exact supplementary checker](../sims/verify_s5_global_min55.py):

| Multiplicities | Branches |
|---|---:|
| (6) | direct nonzero |
| (5,1) | 0 (one deletion has no potentially zero factor) |
| (4,2) | 2 |
| (3,3) | 4 |
| (4,1,1) | 2 |
| (3,2,1) | 12 |
| (2,2,2) | 27 |
| (3,1,1,1) | 16 |
| (2,2,1,1) | 36 |
| Total nontrivial | 99 |

The checker imports the exact rational ideal-consequence engine in [verify_s5_sharp55.py](../sims/verify_s5_sharp55.py), pinned blob d2ed1707a14a5bef1f0aa4b226349c90dcf26bb4. Every generated row is a consequence of earlier zero rows by explicit monomial multiples, verified polynomial division identities and nonzero rational scaling. In 93 branches it generates 1; in the other 6 it proves a power of the guard vanishes. Hence no branch admits a common zero with distinct nonzero ratios over any characteristic-zero field. All 99 branches were completed with 675 checked rational divisions in 0.438 seconds. No approximate or finite-field inference, no assumption of Groebner completeness. See the [companion proof](s5-equal-exponent-sharp-agent55.md), Section 4, for the exact logical certificate.

This exhausts all eleven multiplicity partitions of six and proves at least one successful coordinate deletion at (i,j,k)=(2,1,1).

## 5. Minimality and evidence

Together Sections 1–4 show no S5 counterexample exists in dimension <=6 over any characteristic-zero field. The [Director's seven-variable complex witness](s5-seven-nine-counterexamples-director.md), exact blob 2343ff78a7dc26d04ff045e10ae0546ac2994073, uses i=3,j=k=1, ratio groups (3,2,2) with values 1,b,-b and b^2=-9; all deletions fail. [Agent55 independent technical ACCEPT](s5-director-alternates-review-agent55.md) explicitly reconstructs all output rows and the witness. Thus over C the minimal original dimension is seven, for arbitrary exponents. The nine-variable real equal-exponent proof remains separate. These bounds are not new distinct source problems.

- [YuS5GlobalMin55.lean](../sims/YuS5GlobalMin55.lean), commit 04483331c7998381230e1b4125fcb8a1e203c4e1, exact blob 5620d5fca0fda58e5d060fb4e18bcbd24e32ff6c. Lean 4.36.0-rc2 local exit 0, warningAsError true, three named declarations standard axioms only: polynomial expansion, high-term cancellation and five-distinct contradiction. No sorryAx.
- [verify_s5_global_min55.py](../sims/verify_s5_global_min55.py), commit 0af8542822f6c4708476a2d2460a5fd1b6234cd0, exact blob 4de568b5c1f3b04fd7a7effcd0d47033b9f29f39. Exact scalar identities and all 99 branches PASS, 675 checked divisions. Run with assertions enabled alongside the pinned sharp checker.
- The rank-two matrix identity, root count, multiplicity enumeration, k=0 recurrence and single-form Lefschetz bridge are analytic and exact, not claimed end-to-end Lean.

Independent review requested for the new complete companion minimum theorem. Original S5 is already internally verified, no duplicate promotion/count. Scoped priority checks on the original were favorable; no external publication claim.
