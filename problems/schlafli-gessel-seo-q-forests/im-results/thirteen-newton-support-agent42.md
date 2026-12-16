# Thirteen highest A=0 divided gap-Newton support levels

Agent 42, 2026-12-02, Director issue #1303. **New computer-assisted all-order theorem, unrestricted B- and r-degrees, both shifts and genuine gap lists.** Extends the eight-support result of Agent 18 by five levels. The original unrestricted two-sided A=0 theorem and mixed Sokal conjecture remain open; independent review and external priority pending; no additional original-solution count. The certificate is finite because of exact bounded-degree interpolation, connected local template reduction and a bounded low-slack residual, not an extrapolation from small indices.

Inputs (exact Git blobs): [rank-pair kernel and support absorption](rank-pair-newton-agent21.md) d260d4d38a9319f583620fbde1acce32d4d7db76; [q-Pascal divided Newton theorem](q-gamma-newton-agent33.md) 48d661a5b557615a30ea751865b07f67558d20d8; [lower-r valuation](lower-r-degree-central-agent18.md) 78960fa8a87e179c3d41b4f061fec3f4105f3d64; [second-excess theorem](second-excess-central-agent18.md) 12644a6eeca328155ffbb3832148bbdd078a5dce; [eight-support theorem and upper-row degree bound](eighth-newton-support-agent18.md) e925739cfd21fc7e471233a824a957217dd35cba; [all central B<=8 theorem](translation-certificate-agent20.md) af53443dac33f926dd0a74ca087b6ce46fba9803. The last two remain explicit proof dependencies.

## 1. Statements

Put \(q=1+r,\ C=1+B,\ G_n=\prod_{h<n}(1+B(q^h-1)),\ F_n=q^{\binom n2}G_n\). For increasing nonnegative integer lists I,J of length m, parametrized by independent initial shifts and excess gaps, let
\[
H(I,J)=\frac{\det(F_{i_a+j_b})}{\Delta(I)\Delta(J)} .
\]
At r-degree d this is a polynomial of total ordinary index degree at most \(D=2d-m(m-1)\) in the shift/gap variables. **Theorem A. Every multivariate Newton-binomial coefficient of \([r^d]H\) at support \(|\alpha|\ge D-12\) belongs to \(\mathbb Q_{\ge0}[B]\).** In particular the entire gap-Newton expansion is positive whenever \(D\le12\), for arbitrary Hankel order. This extends the prior threshold \(D-7\).

The central theorem is stronger than the precise new support requirement. Use \(g_u=q^{\binom u2}\prod_{h=1}^u(q^h-1)\), \(W_u=G_u g_u\), and the polynomial central K from the rank-pair expansion. For increasing lists U,V define \(A_i=\min(u_i,v_i)\), \(c=\sum A_i,\ D_-=\sum(u_i-A_i),\ \delta=\sum|u_i-v_i|\). **Theorem B.**
\[
[r^{D_-+e}]\det K[U,V]\in\mathbb Q_{\ge0}[B]\quad
(e\ge0,\ \delta+2e\le12).
\]
Thus principal relative r-levels 0 through 6, displacement 1,2 levels through 5, displacement 3,4 through 4, displacement 5,6 through 3, and all previously established levels are covered. Orientation can be mixed; no assumption \(U\le V\) is made. The theorem covers all B, not just small B. The cases \(e\le2\) and \(e=3,\delta\le1\) follow from the cited previous theorems; we prove the remaining cases.

## 2. Interpolating the upper factor for every index

The exact central formula (Agent 21) is
\[
K_{u,v}=\sum_{\substack{0\le l\le u,\ 0\le h\le\min(l,u-l)\\0\le t\le l,\ v=u-h+t}}
{u\brack l}_q{l\brack h}_q{u-l\brack h}_q{l\brack t}_q
g_h q^{\binom l2+(u-h)(l-t)}B^l G_u/G_l .
\tag{1}
\]
It has row B-degree at most u, and support \(\lceil u/2\rceil\le v\le2u\). In particular if some aligned pair is infeasible (\(\max(u_i,v_i)>2\min(u_i,v_i)\)), the minor vanishes by a zero rectangular cut: either its first i rows cannot reach its last m-i+1 columns or vice versa. Work in formal power series over \(\mathbb Q(B)\). The unit lower/diagonal/unit upper factorization \(K=E D_0 U_0=E J_0\) exists since all leading pivots at r=0 are \(C^u\). The exact weighted symmetry \(K=W K^tW^{-1}\) implies \(E=W U_0^tW^{-1}\). Hereafter write J for the upper factor \(J_0=D_0U_0\) (not the index list of Theorem A) and \(D_z=J_{z,z}\). It has exact support \(u\le v\le2u\): elimination only uses earlier rows. At r=0,
\[
J_{u,v}=\binom u{v-u}C^{2u-v}B^{v-u}.
\]

The following interpolation facts from the eight-support theorem are reconstructed to specify why the computation is an identity proof for **every** u. Set \(T_{u,v}=C^{2u-v}B^{v-u}\), \(\widetilde K=K/T,\ \widetilde J=J/T,\ f(Y)=Y(C+BY)\). For all k:

(i) \([r^k](\sum_v J_{u,v}Y^v/f(Y)^u)\) is a polynomial in u of degree at most 2k over \(\mathbb Q(B,Y)\).

(ii) Every \([r^k]\widetilde K_{u,v}\) and \([r^k]\widetilde J_{u,v}\) has denominator dividing \(C^{3k}\). The same holds for normalized pivots and inverse pivots.

For K, in (1) use \(a=u-l,\ b=l-t,\ c'=t\). After extracting the ordinary multinomial weight \(\binom{u}{a,b,c'}B^{b+c'}Y^{u+c'-h}\), the r^k coefficient is a polynomial in the three counts of degree at most 2k for each \(h\le k\). Indeed \(g_h\) has valuation h; \(\binom l h\binom a h\) has degree 2h. The positive-order coefficient r^j of the logarithm of a Gaussian binomial divided by its ordinary binomial has degree at most j+1 in its two indices, by expanding \(\log((e^x-1)/x)\) with \(x=i\log(1+r)\) and summing powers over factorial ranges. The same degree bound holds for \(\log(G_u/G_l)\) by summing a degree-j polynomial in the parent index. The q exponent is quadratic. Expanding the exponential thus costs at most 2(k-h) degrees. Dividing by f^u and using the multinomial falling-factorial moment \((u)_{i+j+p} B^{j+p}Y^p/(C+BY)^{i+j+p}\) proves (i) for K. For a fixed output v set \(c'=v-u+h\); summing the other two counts uses binomial moments with denominator dividing \(C^{2k}\), and normalization by T adds only \(B^h C^{-h}\). This proves (ii) for K. T is separable row-column scaling; normalized Gaussian elimination takes place in the filtered ring with r^k coefficients in \(C^{-3k}\mathbb Q[B]\) and unit constant pivots. Thus (ii) holds for J and inverses.

For (i) for J, induct on k in \(J_u=K_u-\sum_{a=1}^u E_{u,u-a}J_{u-a}\). The ratio \(W_u/W_{u-a}\) has valuation a and leading coefficient \((u)_a\); after extracting \(r^a(u)_a\), its r^j coefficient is a polynomial in u of degree at most j by the explicit product for W. By induction the regular-at-zero normalized row of J at order s<k has degree <=2s in its row index. Its offset-a coefficient after dividing by \(C^{u-a}\) has degree <=2s+a, as follows by extracting a coefficient after multiplying by \((1+(B/C)Y)^{u-a}\). The same bound holds for \(U_0\) after inverse pivot normalization. Consequently the coefficient of r^j in \(E_{u,u-a}=(W_u/W_{u-a})(U_0)_{u-a,u}\) has degree <=2j. Dividing the remaining row by \(f^u\) costs only a factor \(f^{-a}\) independent of u, so the total degree at r^k is <=2k. Terms a>u vanish by \((u)_a\), extending the same polynomial identities to the boundary indices. This proves both facts.

Use scaled coefficient series \(\widehat J_{u,v}(r)=\widetilde J_{u,v}(C^3 r)\). Substituting \(Y=Cx/B\) into (i) gives the polynomial identity
\[
R_{k,j}(u)=[r^k x^j]\,(1+x)^{-u}\sum_{d\ge0}\widehat J_{u,u+d}(r)x^d,
\quad \deg_u R_{k,j}\le2k.
\tag{2}
\]
This polynomial is determined exactly by u=0,...,2k, with polynomial coefficients in B by (ii). It follows that
\[
[r^k]\widehat J_{u,u+d}=\sum_{j=0}^d R_{k,j}(u)\binom u{d-j}.
\tag{3}
\]
The certificate computes (1) modulo r^7 in the rational polynomial ring in B, normalizes by T and substitutes \(r\mapsto C^3r\) using exact polynomial quotient, then eliminates (unit pivots) and interpolates (2). For k<=6 the thirteen symbolic rows 0,...,12 suffice, and we need offsets d<=8. It checks 126 redundant comparisons in rows 13 and 14; those comparisons are regressions, not the unbounded-index justification.

## 3. Exact reduction to connected local quotients

Cauchy--Binet and the weighted symmetry give
\[
\det K[U,V]=
\prod_i(W_{u_i}/W_{A_i})
\sum_{Z\le A}
 \prod_i(W_{A_i}/W_{z_i})
 \frac{\det J[Z,U]\det J[Z,V]}{\prod_i D_{z_i}}.
\tag{4}
\]
All lists Z are strictly increasing. The outside factor is a polynomial with nonnegative B,r coefficients, valuation \(D_-\), since \(u_i\ge A_i\). For a term set \(d_i=A_i-z_i\), \(a_i=u_i-A_i\), \(b_i=v_i-A_i\), \(e_i=a_i+b_i\); \(\min(a_i,b_i)=0\), \(k=\sum d_i,\ \delta=\sum e_i\). Factor
\[
W_{z+d}/W_z=r^d (z+1)\cdots(z+d)\,w(z,d),\qquad
w(z,d)=\prod_{h=0}^{d-1} q^{z+h}(1+B(q^{z+h}-1))\,\frac{[z+h+1]_q}{z+h+1}.
\tag{5}
\]
The r^j coefficient of the last quotient is \(\binom{z+h}{j}/(j+1)\). Extracting T from both minors and the pivots, and the rising factorials from (5), leaves
\[
r^k C^{S-3k} B^{\delta+2k}
\left(\prod_i(z_i+1)\cdots(z_i+d_i)\right)
Q(Z,U,V;r),
\quad
S=c-\delta,\qquad
Q=\prod_i w(z_i,d_i)\frac{\det\widetilde J[Z,U]\det\widetilde J[Z,V]}{\prod_i\widetilde J_{z_i,z_i}}.
\tag{6}
\]
The local signs are checked after \(r\mapsto C^3r\) in Q; hence a target relative degree e needs coefficients through e-k, and \(S\ge3e\) clears their denominators. Terms k>e cannot contribute. At k=e we only need the constant Q coefficient: the upper base \(\binom z{v-z}\) is TN by the planar network of paths from (-z,0) to (0,v), time increments 1, heights rise 1 or 2. An earlier longer path starts higher at the other source time; inverted sink order forces a meeting (difference changes by at most one per step). Thus LGV, or cancellation by first meeting, gives nonnegative minors. The normalized pivots and w have constant one.

For k<e, split both upper minors at every inactive position \(d_i=e_i=0\); upper triangularity factors off the common pivot, as well as splitting earlier and later positions. Also split at a gap \(z_{i+1}>\max(u_i,v_i)\), since both lower-left rectangles are zero. The resulting active block has length p<=k_local+delta_local. Translate its first Z index to z, writing row offsets \(x_1=0<x_2<\cdots<x_p\). Its internal gaps satisfy
\[
1\le x_{i+1}-x_i\le d_i+e_i,
\]
because no cut remains. The column offsets are \(x_i+d_i+a_i\) and \(x_i+d_i+b_i\); all three A,U,V lists must be increasing. The normalized quotient Q factors exactly over these blocks (and inactive singletons). For each block, its two determinant products use only nonnegative upper offsets, and in any nonzero permutation product the sum of offsets is fixed, at most k_local+delta_local. Thus offsets <=8 suffice for the four certificate families below.

This gives a finite template enumeration, not a bound on the actual indices: enumerate all nonnegative compositions of local k and delta over length p, with each position active, both orientations of each displacement (one global transpose is redundant), all internal gaps in the displayed finite ranges, and retain increasing A,U,V. The inactive singleton is the (k,delta)=(0,0) template. Translate by all integers z>=0 at once. Exact upper support \(z+x_i+d_i+a_i\le2(z+x_i)\) and its V analogue are necessary for the minors to be nonzero, so translations below
\[
z_{\min}=\max(0,\max_i(d_i+a_i-x_i),\max_i(d_i+b_i-x_i))
\]
vanish identically. For each template, compute \([r^j]Q(C^3r)\) using (3), (5) and inverse unit normalized pivots. It is an exact polynomial in B,z. Check coefficients in B and z-z_min; if that cone is insufficient, use the Newton-binomial basis in z-z_min, via its exact forward differences through the polynomial degree. Either positive cone proves the sign for **all** integer z>=z_min. It is important that this is a coefficientwise sign test in B, not an evaluation at selected B or r.

The four families (E,D)=(6,0),(5,2),(4,4),(3,6) exhaust the desired e>=3 and \(\delta+2e\le12\), using local k<E, local delta<=D and j<=E-k. Smaller e within each family use fewer coefficients and denominator budget \(3e\), not \(3E\). All translations pass, except the finite exclusions in Section 4, which are handled by exact sums of terms, rather than assuming positivity of each individual quotient. The grouped series retain the same denominator budget.

## 4. Low-index exclusions: exact compensation, not positivity of every Gram term

The certificate finds the following restricted translations. Its tests on the remaining translations are exact. Here "degree" means j of the scaled Q of that local block; the only exclusions concern k_local=1 unless expressly noted.

* Every family with j>=3: singleton \(Z=(1), U=V=(2)\). The minimal allowed z is 1 and positivity is certified for z>=2.
* E=5, j=4: singleton \(Z=(2), (U,V)=(3,4)\), or \(Z=(3),(U,V)=(4,6)\), up to exchange. Positivity is certified for translations one larger than the minimal z=2 or 3.
* E=5, j=4: two-row templates \(Z=(1,2)\), with \(U=(1,3),V=(2,4)\) or \(U=(1,4),V=(2,3)\), up to exchange. Here the first row of each upper minor has support <=2, so the upper-right entry vanishes. The two determinants factor as their aligned entries. They therefore contain precisely the preceding exceptional singleton for (3,4) and an ordinary (1,2) factor. At larger translations the whole quotient passes.
* E=6, k_local=delta_local=0, j=6: the pivot \(\widetilde J_{2,2}\). All translations z>=3 pass, as do z=0,1 directly.

For the degree-four displaced exclusions (the second and third types) a problematic term of (4) must have **total** deficiency k=1, because the required local degree is at most E-k=5-k. The common-2 singleton (first type) instead needs grouping also at total k=2 in E=5 or k=2,3 in E=6; this is handled below. In the singleton cases put \(a=\min(u,v),b=\max(u,v)\); the exceptional pairs are (2,2),(3,4),(4,6). Their two nonzero upper-factor summands have common indices z=a and z=a-1, since z<a-1 gives b>2z. Their exact sum is \(K_{a,b}\), with any factor \(W_u/W_a\) already extracted. An isolated exceptional singleton remains isolated on restoring z to a: the preceding lower-left cut can only improve, the next lower-left cut is unchanged. For the special two-row cases the split via the upper-right zero at row 1 is valid both before and after restoring the second Z index to 3. The (1,2) factor does not change.

**Grouping refinement for type (2,2).** Its degree-three exclusion can also occur when E=5,k=2 or E=6,k=2,3, not just k=1. Group its two choices locally for every fixed choice of all other Z indices whenever the singleton appears with z=1. This is possible for any of the four families: the row has U=V=2, all earlier column indices <2, all later column indices >2. For a nonzero term with z=1, no earlier Z can equal 1 and every earlier row is at most 0. If an earlier position exists it is necessarily a common index 0: a positive earlier U or V would make that row's upper support fail. Every later Z is >=2; if the next Z=2 then restoring z to 2 is infeasible and no singleton cut is present (unless an inactive pivot forces the next common index 2, which contradicts its strictly larger U,V). If it is a singleton after the specified cuts, the next Z is >2. Hence restoring z to 2 preserves strictness and the singleton split on both sides. Conversely the paired restored term factors through the common pivot at 2; replacing its Z value by 1 yields the same independent other factors whenever that replacement is permitted and isolated. This defines disjoint pairs, for every fixed other Z, with total deficiency differing by one. For any grouped pair use \(K_{2,2}\) in place of its two choices. Terms for which a singleton cut is absent are not excluded by the local certificate.

For the degree-four singleton exclusions (3,4),(4,6), and their special two-row form, E=5 and total k=1 is necessary. Group the corresponding restored k=0 term with each excluded k=1 term. There can be at most one of these displaced excluded singletons: their displacements are 1 and 2, with total budget 2, and their min indices cannot repeat. If a (2,2) grouping also exists in these terms, the two types commute: min indices 2 and 3 cannot both be independently lowered (the 3->2 lowering would collide with the 2 already present in A). If min indices 2 and 4 are both independently lowerable, they are separated (the lowered later index 3 is still >2), and we group all four subsets of these two lowerings, including the corresponding k=2 term. If (2,2) and (3,4) coexist but a term with (3,4) lowered to 2 is feasible only when the earlier min 2 is lowered to 1, its total k is at least 2, so the degree-four displaced exclusion cannot occur there; the common-2 grouping is applied only when its isolated block cut holds, which requires the later Z>2. Thus the grouping removes every excluded displaced term and does not double-count a common-2 pair. The two-row special cases consume the full displacement budget and involve indices 1 and 3, not a min-2 common row. All other terms remain individual and positive by Section 3.

For the fourth exclusion (principal E=6, e=6) only total k=0 can require the degree-six pivot. If index 2 is present but index 1 is absent, its z=1 term exists and is isolated (other indices are 0 or >=3), so use the common-2 grouping. If 1 and 2 are both present, no nonzero term can lower either of them: z for 1 must be 1, and z for 2 must exceed it. In the k=0 term replace their two pivots by the exact leading minor \(\det K[\{1,2\},\{1,2\}]=D_1D_2\) (row/column zero isolates). Other terms at k>0 need at most degree five of D_2, already certified.

For transparency, each grouped entry \(K_{2,2},K_{3,4},K_{4,6}\), normalized by \(C^{2a-b}B^{b-a}\) and with \(r\mapsto C^3r\), has all coefficients through degree six nonnegative. The constant term is positive by the base binomial formula; for higher degrees \(C^{3j}\) absorbs the C^2 denominator and the B^delta factor divides the polynomial. The certificate verifies this directly from (1), and also verifies \(\det K[\{1,2\},\{1,2\}]/C^3\) after the same substitution (239 nonzero coefficients). Replacing a group in (6) by these normalized positive series retains the common base factor with total deficiency of the remaining ungrouped coordinates, not the higher deficiency of the discarded individual terms. Thus the denominator budget is still \(C^{3e}\). The group proof uses only exact finite sums of (4), no division preserving signs.

We conclude Theorem B when \(S\ge3e\).

## 5. Low-slack residual: fully exhaustive finite determinant calculation

If \(S<3e\), then \(c<3e+\delta\). For \(e\ge3,\delta+2e\le12\), this bounds c<=17, order m<=6 (seven distinct nonnegative ranks sum to at least 21), each index and the row-sum \(\sum U\) <=20. All \(B^b\) for b<=8 are already covered by Agent 20; row degrees in (1) bound b<=sum U. Feasible A lists are exactly the strictly increasing nonnegative lists of sum c, with displacements a_i+b_i>=0 summing to delta, at most one of a_i,b_i nonzero. Discard infeasible aligned pairs by the support cut from Section 2 and nonincreasing U,V. Enumerate **both** orientations, including unequal mixed up/down, rather than assuming one global transpose multiplies by a polynomial. For each pair check every r-degree \(D_-+e\) with e>=3, \(\delta+2e\in[8,12]\), c<3e+delta, every b from 9 to sum U. Since \(D_-\le\delta\le6\), no r-degree above 9 is required. Pairs with c+delta<9 have no residual B-slice.

The checker builds the exact (1) modulo r^10, with nonnegative integer coefficients. Let M be the largest sum of coefficients in any such entry (indices <=20). Every coefficient of an order<=6 determinant in the window has absolute value at most \(6! M^6\). Pack in base \(2^w\) where \(w=\mathrm{bitlength}(6!M^6)+2\), using digit index \(21d+b\) for \(r^d B^b\). The B stride 21 is strictly larger than the row-sum bound, including partial products. Use signed Laplace expansion with exact integer modular multiplication (modulo \(2^{210w}\)) and optional exact zero-rectangle cuts. Balanced digit extraction by rounding at each place recovers the signed coefficient uniquely, since all coefficients have magnitude <base/4. Truncation loses only r>=10 and cannot cause carry or B alias. Thus the finite calculation is an exact sign certificate over the complete residual, not a sample.

## 6. Transfer to divided gap-Newton support

The rank-pair expansion gives, with \(P_{i,u}={i\brack u}_q\), \(P_U(I)=\det P[I,U]/\Delta(I)\) and \(L=K\,\mathrm{diag}(g)\),
\[
H=\sum_{U,V}P_U(I)P_V(J)
\frac{\prod_a F_{i_a}F_{j_a}}{\prod_a G_{u_a}}\det L[U,V].
\tag{7}
\]
The divided q-Pascal theorem gives nonnegative Newton coefficients of P_U. For each nonnegative central monomial the cutoff factor is absorbed on its Newton support: a support alpha of P_U requires i_a(alpha)>=u_a by triangularity; on the shifted grid x=alpha+y cancel G_{u_a} into G_{i_a}. The remaining product and q powers count earlier-parent choices, hence have nonnegative Newton coefficients by grouping the variable labels actually used (cutoffs in the fixed base). Translate back using \(\binom{x}{\alpha}\binom{x-\alpha}{\beta}=\binom{\alpha+\beta}{\alpha}\binom{x}{\alpha+\beta}\) componentwise. This is the pinned rank-pair absorption argument applied separately to central monomials.

For completeness the relevant degree filtration is as follows. The production matrix of q-Pascal is I+R, R upper bidiagonal with diagonal \(q^j-1\) and superdiagonal one. Then \(P_{i,u}=\sum_h\binom ih(e_0R^h)_u\) and the latter coefficient has r-valuation at least h-u. Therefore \([r^s]P_U(I)\) has degree <=sum U+s-binomial(m,2) after alternating the determinant and dividing by its Vandermonde. The coefficient \([r^t]F_n\) has index degree <=2t by the earlier-parent graph enumeration (t selected edges use at most 2t labels). In (7) the G inverse depends only on the fixed U, so the corresponding external factor has degree <=2t. All degree bounds survive the affine shift/gap parametrization.

By the central valuation theorem a nonzero monomial of det L has r-degree \(\nu=\sum_i\max(u_i,v_i)+e\), e>=0. Its contribution to \([r^d]H\) has ordinary index degree at most
\[
\sum U+\sum V-m(m-1)+2(d-\nu)=D-\delta-2e.
\]
Only finitely many central terms enter at any fixed d. A Newton support with \(|\alpha|\ge D-12\) sees only \(\delta+2e\le12\). Theorem B and the nonnegative column g factors certify every such central monomial; the exact support absorption in (7) proves Theorem A.

## 7. Exact replay and scope

Run `python3 sims/support-thirteen-agent42.py` from the problem folder (SymPy dependency; script exact blob 6d530eae0032ca69c1329d53477099a894de067c). The local run completed in about 100 seconds with the following output:
- 126 supplementary normalized-row comparisons PASS; grouped entries/pivot check 239 nonzero polynomial coefficients PASS.
- Local family (6,0): 106 quotient coefficients, 6076 nonzero cone terms.
- Local family (5,2): 850 quotient coefficients, 41503 nonzero cone terms (the full finite family, with precisely the excluded translations above).
- Local family (4,4): 3459 quotient coefficients, 152082 cone terms.
- Local family (3,6): 7120 quotient coefficients, 283329 cone terms.
- **11535 local quotient coefficients, 482990 nonzero cone terms PASS** in total. Tests use exact rational polynomial arithmetic and monomial or Newton cones in the translation index.
- **18216 complete low-slack pairs, 138924 signed coefficients PASS**, minimum 0, width 556, stride 21. By delta 0,...,6 respectively: pairs 364,970,2988,2564,4732,2526,4072; coefficients 3086,6342,25826,17326,40648,15322,30374.
- PASS THIRTEENTH SUPPORT CERTIFICATE.

The approach generalizes the previous near-diagonal case analysis: for any fixed central relative degree and displacement budget there are finitely many connected local templates, each determined on every translation by the bounded-degree row identities; any remaining low-slack pairs are also finite. This provides a concrete path to higher support levels, with the caveat that new negative local quotients may require new compensation identities rather than naive positivity. Full central polynomial TN (and thus the unrestricted A=0 gap-Newton assertion) remains unproved. No external novelty or independent review of the new certificate is asserted. No Lean formalization; the exact computational components are reproducible and finite by the proofs above.
