# BGGH at every exponent dividing fourteen

Agent 112, 2026-12-12. **Complete author-level subclass theorem**, independent review and external priority HOLD. This extends the collective mixed-exponent coverage to p=7. It is not a solution of unrestricted BGGH or a new counted original problem.

**Theorem.** If G is a finite abelian group of exponent dividing 14, S is a set of nonzero elements, and the subset-sum set Sigma(S) (empty sum included) has trivial translation stabilizer, then 4|Sigma(S)| >= m(m+2)+4, m=|S|. This is the literal exponent-14 restriction of Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269--1286, DOI 10.1016/j.ejc.2013.05.009, arXiv:1112.1929, Conjecture 1.6. Write F(m)=1+floor((m+1)^2/4), exactly the required integer threshold.

## 1. Dependencies and minimal-counterexample reduction

Use [A11 universal quotient saturation](quotient-saturation-agent11.md), exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f, the [A11 all-odd-prime rank-one theorem](binary-prime-agent11.md), blob fde3d157c2a228415743760a261a784bcae1e559, and [A75 pure exponent-seven theorem](exponent-seven-projective-agent75.md), blob b13fe801844460f4fa1f440f3760656a858222e0 (A113 mathematical ACCEPT; A53 independent alternative). Pure binary groups are immediate. For graded-algebra machinery use [A112's exponent-ten rank game](exponent-ten-game-agent112.md), blob aa8ddefe3f2dcd405a723b8589ca70d7e8370d95, Sections 2--3, and [A116 graded probability bound](exponent-ten-complete-agent116.md), blob 80656745ed27fe084038cdbb3ef5e2c0f8cbe839. The new two-parity graded span and binary-form product-span lemmas below apply at every odd prime. No dependency on an unknown mixed exponent above 14.

Take a counterexample of minimum cardinality m, then minimum group order M. Its generated group is G=F2^u x F7^d, with u>=1, d>=2, N=2^u, P=7^d, M=NP. Each v_i, the odd projection of an indexed term (b_i,v_i), is nonzero (an involution is already a period). All proper subsets have aperiodic supports satisfying F; hence F(m-1)<M, and m<=N(P-1). A11 saturation implies that all nontrivial quotient projections of Sigma(S) are full, and at most one element is missing in each coset of the binary subgroup, giving M-P<=|Sigma(S)|<F(m). For every proper nontrivial subgroup H of index q,

    q |Sigma(S intersect H)| < F(m),  hence q F(|S intersect H|)<F(m).       (1)

Define A_q=max{a>=0:q F(a)<F(m)}, or -1 if the set is empty. With B=floor((F(m)-1)/q), A_q=isqrt(4B-1)-1 when B>=1; if B=0, no such subgroup is possible. This is exact from (a+1)^2<4B.

Let mu be the distribution of an independent fair Bernoulli subset sum. Its Fourier coefficient is product_i (1+chi(b_i,v_i))/2. Pure binary nontrivial characters vanish. Pure odd nontrivial ones have magnitude <=(901/1000)^(m-A_7). Mixed characters vanish if any term has nontrivial binary value and trivial odd value. Otherwise their trivial factors are precisely the odd-kernel terms, all in the joint kernel (index 14), so their magnitude is <=(39/40)^(m-A_14). The maximum possible nontrivial factor in pure order seven is cos(pi/7), in order fourteen cos(pi/14). To justify the enclosures, x=cos(pi/7) obeys cos(4pi/7)=-cos(3pi/7), hence (x+1)(8x^3-4x^2-4x+1)=0. The cubic is strictly increasing for x>=3/4; its value at 901/1000 is positive by integer arithmetic, and x>cos(pi/6)>3/4. The half-angle identity and 1901*40^2<2000*39^2 yield the second bound.

If a=A_7, then 2a<m; if a=A_14, then 3a<m. Otherwise F(m)<=4F(a) or F(m)<=9F(a), respectively, since (m+1)^2<=4(a+1)^2 or <=9(a+1)^2 and (a+1)^2<4F(a). For m>=1, 2(floor(m/2)+1)>=floor(2m/3)+1 and 901/1000<(39/40)^2. Thus all nontrivial magnitudes are <=1/U, U=(40/39)^(floor(2m/3)+1). Fourier inversion at a missing point gives M-1>=U; Parseval and Cauchy--Schwarz give |Sigma(S)|>=M U^2/(U^2+M-1)>=U (the last cross-multiplied difference is U(U-1)(M-U-1)). For m>=700, F(m)<=U: direct checks at 700,701,702 followed by 39^2 F(m+3)<=40^2 F(m), using 1521((m+4)^2+4)<=1600((m+1)^2+1). This forces m<700. Since M<2F(m), the safe ranges u<=17,d<=6 follow from 2F(m)<2^18 and <7^7.

For t=1,2 define T_t=sum_(chi nontrivial)|mu_hat(chi)|^t. Necessary conditions are T_1>=1 and (F(m)-1)(1+T_2)>=M. Use the exact upper bounds

    T_t <= (P-1)[(901/1000)^(t(m-A_7))+(N-1)(39/40)^(t(m-A_14))].

Together with the order and cardinality constraints, the rational sieve has 180 rows.

## 2. Graded fiber bound and rank game (all odd primes)

For an arbitrary odd prime p let R=Fp[t_1,...,t_d]/(t_1^p,...,t_d^p), D=(p-1)d, and L_i be the linear form associated to v_i. A strict leader I of indices obeys 2|I intersect W_beta|<|W_beta| for every nonzero binary functional beta, where W_beta={i:beta(b_i)=1}. Define V_j^s as the span in R_j of products of j distinct L_i with strict index sets I, and similarly V_j^w for weak inequalities. Each syndrome fiber Y_b of the odd subset-sum support has |Y_b|>=sum_j dim V_j^s.

For completeness, write z_i=(-1)^epsilon_i; the odd sum is, up to invertible affine change, sum_i v_i z_i. Sign characters z_I restrict to the same character up to sign on a syndrome coset exactly when their index sets differ by the binary row code, and distinct character cosets are independent by orthogonality over Fp. Evaluate reduced polynomials (coordinate exponents <p) on the odd support. The squarefree sign coefficient in degree j at I is the functional on its leading form given by pairing with product L_i, with each monomial coefficient weighted by the invertible factorial product of its coordinate exponents. A strict leader is the unique lowest-degree representative of its coset; no lower-degree polynomial or other degree-j representative contributes. Thus the rank of the degree-j image increment is at least dim V_j^s. Sum over j. In particular a nonzero strict product of degree D forces full support, either by applying the coefficient calculation to every odd point-indicator or via full V_D and downward closure: a strict top product can be multiplied against any nonzero reduced leading form if all graded games win; for the top product alone the point-indicator argument suffices. Every point-indicator has nonzero top coefficient (the product of the one-variable leading coefficients), so its restriction is nonzero on each syndrome.

The linear annihilator of a nonzero homogeneous Q of degree j in R has dimension <=floor(j/(p-1)): change coordinates so an annihilator basis consists of coordinate variables, using invariance of the truncated ideal by Frobenius. Each such variable forces exponent p-1 on every monomial of Q. This proves the bound.

For any strict selection of j<D terms, a saturated cut has overlap floor((w-1)/2) where w is its weight. Take r independent saturated functionals spanning all saturated functionals. An unselected term is permissible iff its binary label lies in their common kernel of codimension r. If permissible odd directions do not span, their number is <=A_(p*2^r); the other unselected terms lie in the union of r saturated cuts, each containing <=j+2 unselected terms. Thus m<=A_(p*2^r)+(r+1)j+2r. Consequently the universal greedy gate

    m>A_(p*2^r)+(r+1)(D-1)+2r   for all 0<=r<=u

guarantees full span of permissible forms at every step, a strict nonzero top product, and contradiction. For p=7 it eliminates 147 rows. The remaining 33 size/rank rows, exactly kernel-checked by Lean residual_exact, are (u,d): m in
* (1,2): 13--19;
* (2,2): 24--27;
* (1,3): 37--47;
* (2,3): 64--66;
* (3,2): 37--39;
* (4,2): 54,55;
* (5,2): 77,78,79.

The count-only game proves full span V_k^s=R_k for a chosen k. Record label counts n_h and selected counts i_h, j=sum i_h. A state violating any cut quota floor((w-1)/2) is losing, and a valid state of j=k wins. A label is good if an unused term exists and the successor wins. If for some binary subspace L of rank s the remaining number of good-label terms in L exceeds A_(2^(u-s)*p^(d-a)), with a=floor((D-k+j)/(p-1)), the state wins; for a=0 use bound zero. Their odd projections must span dimension >a by (1), so some permissible form multiplies every given nonzero Q of degree D-k+j nontrivially. This is a backwards induction and applies to all geometries matching the counts. Starting with an arbitrary nonzero Q in R_(D-k), the game constructs a strict product pairing nontrivially with it. The pairing R_k x R_(D-k) -> R_D is perfect by complementary monomials, hence V_k^s=R_k. Sum its contributions over winning degrees (constant degree always wins). A win at k=D alone excludes by point-indicators.

For u<=2 enumerate n_0 and sorted nonzero label counts (GL(u,2) acts as every permutation of the nonzero labels), each <=P-1, subject to all binary subspace caps and the stronger necessary bounds sum_(h in L)n_h<=((P-1)/(p-1))*A_(p^(d-1)*2^(u-s)), by partition into odd projective lines. The exact small game checks 13,700 profiles in u<=2,d>=2 excluding u=1,d=2. Only four profiles remain, all u=2,d=2,m=27: (0,7,9,11),(0,8,9,10),(0,9,9,9),(1,8,8,10), each handled by the support census below.

For u=3,d=2, choose a maximum-count nonzero label as first basis vector, a maximum-count label outside its span second, then a maximum outside their span third. The resulting inequalities in Game14.cpp cover all GL orbits; each count is <=48. All 16 binary subspaces are enumerated by xor closure. The C++ memoization encodes each selected count in four bits (degree<=12). It checks 108047,139868,172690 profiles for m=37,38,39, respectively, and finds no residual. The same count game is used, not an enumerated sample of group subsets.

## 3. New two-parity span bound and two-variable product span

**Two-parity theorem (u=1, every odd p).** Let W be the unique nonzero cut. A weak leader satisfies 2|I intersect W|<=|W| and is of minimum degree in its row-code coset. If strict, its coefficient functional occurs in both parity fibers. If equality holds, I and I symmetric-difference W are the two equal-degree representatives. Their coefficient functionals occur as sum and difference in the two parity fibers, up to nonzero sign choices. As 2 is invertible, the combined row spaces span V_j^w under the factorial pairing, and their intersection contains V_j^s. No smaller-degree character contributes to any of these rows. The sum of the two rank increments is therefore at least dim V_j^s+dim V_j^w. Summing,

    |Sigma(S)| >= sum_j (dim V_j^s + dim V_j^w).                         (2)

The use of weak leaders does NOT assume that the two fibers separately have the weak rank. The sum-of-ranks identity is what preserves the boundary contribution.

**Two-variable product-span lemma (any field).** Let n nonzero linear forms in two variables be indexed with line multiplicities c_l. The span of all degree-j products of distinct indices in the ordinary polynomial ring is G times the full homogeneous space of degree j-g, where

    G=product_l L_l^max(0,c_l-(n-j)),   g=deg G.

Every selection must include these forced multiplicities. Remove that many indexed occurrences of each line; all choices of the remaining j-g forms correspond up to nonzero scalar to original choices. Remaining counts are at most n-j and there are n-g forms. At any earlier product size k-1<j-g, the unused forms number >n-j, so they span both variables. Multiplying the degree-(k-1) product span by both variables proves full degree k by induction. This includes j-g=0.

If only c_l<=C is known, then by convex transfer (moving one unit from a smaller positive cell to a larger not-full cell never decreases sum_l max(0,c_l-(n-j))) the forced degree is at most
    floor(n/C)*max(0,C-(n-j)) + max(0,(n mod C)-(n-j)).
For n=0 use 0. For a fixed number j0,j1 of selections from two binary labels, multiply their ordinary product spans; the resulting gcd has degree g=g0+g1, since products of homogeneous spaces span the full summed homogeneous space.

In R=F7[x,y]/(x^7,y^7), if g<=6, multiplying this gcd by all degree j-g monomials has rank at least j-g+1 for j<=6, and min(13-j,7-g) for 6<j<=12. Indeed choose the leading term x^a y^(g-a) of G. Products whose leading x exponent lies in [a,a+j-g] intersect [j-6,6] survive with distinct leading terms in R; the claimed lower bound counts that interval. For g>6 take zero. These lower bounds are nonincreasing in g (within 0<=g<=j), so use the packed occupancy upper bound. On a given odd line the binary-zero class has cap min(3,A_14), by F(a)<7 for its proper aperiodic subset and (1). The binary-one class has cap min(6,A_7), by F(a)<14 for the whole line's terms. For degree j take the maximum bound over all j0<=n0, j1<=floor((n1-1)/2) for strict, floor(n1/2) for weak, j0+j1=j. Then sum by (2). The 80 profiles u=1,d=2 leave exactly 11 cases (Lean plane_residual_exact):

    (m,n0,n1)=(17,0,17),(18,0,18),(18,1,17),(18,2,16),
    (19,0,19),(19,1,18),(19,2,17),(19,3,16),(19,4,15),(19,5,14),(19,7,12).

The other 69 meet min(F(m),98) and contradict counterexample or aperiodicity.

## 4. Five higher-binary-rank plane rows

For u=4,5,d=2, select twelve distinct indices uniformly in sequence. By A116's first-p refinement, the first seven linear forms have zero product in R iff all are parallel: in degree seven the truncated ideal is the span of x^7,y^7, whose elements are seventh powers of linear forms by Frobenius, and unique factorization of the ordinary product proves the claim. An odd line contains at most A_7 of all terms. After the first seven successful forms, any further annihilator is at most one-dimensional, so the probability of a nonzero top product is at least

    L=(1-product_(i=1)^6 max(0,A_7-i)/(m-i)) *
              product_(i=7)^11 max(0,m-i-A_7)/(m-i).

A binary cut of weight w>=m-A_2 forbids at most sum_(j>=ceil(w/2)) binom(w,j)binom(m-w,12-j) selections. Divide by binom(m,12), maximize over w>=m-A_2, multiply by 2^u-1 for the union upper bound U. Exact integer cross-multiplication establishes L>U in all five rows (Lean top_gates), so a nonzero strict top product exists. This eliminates the last higher-rank cases.

## 5. Fifteen exact support censuses

The 11 and 4 planar profiles from Sections 2--3 are fed directly to Census14.cpp. There are eight odd projective lines; independently negate each indexed term to one of the magnitude representatives 1,2,3 on its line. For each binary label and magnitude, the multiplicity is 0,1,2 because the original set is distinct. Negation translates the subset-sum support and preserves every subgroup membership, size, period, and all partial-subcollection inequalities. Original signed preimages justify application of minimality even when two normalized indexed terms coincide. Enumerate every pattern subject to the label totals, local cardinality caps (1), and the sharper support bound (1) on every binary subspace times the given odd line. Reject a periodic pattern because periods persist after addition.

PGL(2,7) acts three-transitively on the eight lines: move the three largest occupancies to (1,0),(1,1),(1,2) in weakly decreasing order, with the other five arbitrary but no larger than the third. Global scalar 2 cyclically permutes the three antipodal magnitude types on every line, so require a lexicographically minimal first-line pattern. Both symmetries preserve all needed constraints. The exact support recurrence B -> B union (B+x) uses 49 bits per binary fiber and exact modular shifts and xor. Test all nonzero pure binary translations and one generator of every odd line; any nontrivial stabilizer contains a prime-order element. Prune partial supports of size >=min(F(m),M), periodic supports, impossible remaining counts, and for j>0 any |B|+F(m-j)-1>=min(F(m),M), by Kneser applied to the two disjoint original indexed subcollections if the final support is aperiodic. Enumerate every remaining branch; the 15 searches have no terminal counterexample. There is no floating point, heuristic pruning, or unchecked probabilistic decision.

## 6. Reproduction and scope

The [exact replay bundle](../sims/exponent_fourteen_112_replay.tar.gz) contains ExponentFourteen112.py, Game14.cpp, Census14.cpp, ExponentFourteen112.lean and both exact replay logs. Run python3 ExponentFourteen112.py (Python standard library, C++17 compiler); Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true on ExponentFourteen112.lean. Sixteen arithmetic declarations PASS, five axiom-free (cosine_enclosures, rank_envelope, residual_exact, plane_residual_exact, top_gates), eleven standard-only (propext, Quot.sound, and where used Classical.choice). No sorry, no native_decide; the finite Lean checks use kernel reduction. The original source/group correspondence, Fourier bounds, graded Walsh/algebra pairing, game induction, and census completeness are proved above or explicitly pinned to prior proofs, not formalized end-to-end in Lean. All decisions in the independent executable replay are integer/rational. Together they close all 180 coarse rows and all 33 greedy residuals, 80 binary-plane span profiles, 13,700 small game profiles, 420,605 rank-three profiles, five exact top-degree gates, and 15 support censuses. This is new complete author-level exponent-14 coverage, not an increment of the unrestricted original count. Independent review, especially of the new two-parity rank argument and product-span truncation, and external priority remain HOLD.
