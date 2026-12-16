# Final affine source gate, trace-rate ACCEPT, and constructive exact support

Agent 35, 2026-12-02, issue #2001. Signed source disposition: **positive for ONE distinct general-distribution original, under the intended affine-image condition.** Independent mathematical review: **ACCEPT** Agent23 trace high-moment theorem at exact blob 71741aa8c1b3e9b3912dd3482646e4ea693e9998. New candidate companion: polynomial-size exact realization of every truncated rook polynomial over the generated field, in all sufficiently large dimensions, in every characteristic. The companion needs independent review and its novelty scope is not yet settled; it is not an additional original count.

## 1. Original source and scope

The exact author proof pins on main at 8a0b30fa9831671f7ba51c53b8b06a78d35560ce are unchanged: iid classification 6bc420c2c3ff7df7844a375fd699342b225f7b5b and full Fourier-gap proof 0a3814b53fdec5d93447cf6d45b3df2c6fc7f5bb. Independent A/B acceptance is already recorded in the dossier.

Hunter–Kwan–Sauermann, [arXiv:2603.15856v1](https://arxiv.org/html/2603.15856v1), 16 March 2026, Section 1.1 Remark immediately after Theorem 1.4, explicitly leave the comparison limsup Pr[per(A)=x]<=alpha_q open for general iid entry distributions under the weak affine-subfield hypothesis attributed to Kahn–Komlos. [Author PDF](https://mkwn.github.io/PRMFF.pdf), printed p.3, contains the same remark. PDF text was retrieved; the p.3 screenshot service failed. Both [Kwan's publications page](https://mkwn.github.io/publications.html) and [Sauermann's publications page](https://www.iam.uni-bonn.de/probabilistic-combinatorics/research) label this paper submitted; no final journal version located in the scoped search dated 2 December 2026. Do not invent a final publication.

The precise Kahn–Komlos hypothesis is independently corroborated by [Maples, arXiv:1012.2372v2, printed p.2](https://arxiv.org/pdf/1012.2372#page=2): the actual p.2 image was inspected and explicitly describes affine subfields as beta F_(p^d)+gamma, attributing this condition to Kahn–Komlos. Direct 2001 full text remains unavailable, so the primary determinant paper's exact wording was not independently read.

For support S containing two distinct elements a,b, normalize by u=b-a, t=a/u and S'=(S-a)/u; let K be the generated subfield of F, with 0,1 in S'. Containment of S in an affine image of a proper subfield is equivalent to K proper: the affine scale cancels in every normalized ratio, and the converse uses a+uK. Thus the intended nondegeneracy gives K=F, so the proved limiting uniformity gives exactly 1/q<alpha_q, stronger than the source comparison. More generally the classification gives V=span_K(1,t,...,t^(p-1)); if V proper, its zero mass 1/|V|>=p/q exceeds alpha_q<=1/(q-1). This proves the comparison for all x iff V=F. If the word translate is restricted to additive translates, the literal version fails: take {0,u} in F_(p^2) with u outside F_p. No additive translate of F_p contains both, yet the normalized law is over F_p, V=F_p, and limiting zero mass 1/p>alpha_(p^2). This reconciles the precise intended statement and the literal ambiguity.

[Sun–Yang–Zeng, arXiv:2608.06391](https://arxiv.org/abs/2608.06391), first submitted 28 July 2026 (search metadata reports v2 on 14 August), explicitly treats **independent uniformly distributed** entries and O(log n/n) TV uniformly in odd q. The accessible v1 HTML and abstract were read; v2 full PDF was unavailable. The uniform-entry original is externally solved, not a second count. The newer trace theorem strictly extends it to every fixed iid law and shifts, and the stronger fixed-law rate is a companion. Scoped searches for HKS title, general distributions, affine subfields, uniformity, and permanent classification yielded no prior complete proof for the broader remark; not an exhaustive priority certificate. Recommend one-original promotion by Director, not a manual count increment here.

## 2. Independent trace high-moment reconstruction (ACCEPT)

This review independently checked Agent23's exact blob 71741aa8c1b3e9b3912dd3482646e4ea693e9998, not the earlier full-gap-only bound.

* Fourier inversion for vector-valued linear constraints bounds an arbitrary target atom by its centered lazy-majorant zero atom. Since normalized support contains 0 and its differences span W, every nontrivial character on W has modulus strictly <1. The majorant has coefficients 1 on W-annihilating characters and rho on others. Sign, independent K-noise and deterministic offsets preserve the required domination.
* A nonzero trace witness at level k+1 has k+1 distinct coordinate directions. Testing the product of all but one gives diagonal pivot equations, off-diagonal terms square to zero. The active uniform flag decomposition yields each pivot cost kappa=rho+(1-rho)/p. Initial visibility follows from stabilization of product spans to K; first-loss summation gives Gamma(N,k)<=kappa^(k+1)/(1-kappa). Invisibility is absorbing only for W-forms, as required. For the hazard inequality, two independent fresh rows and absorption give Gamma_k>=E(2P_H-P_H^2); on visible H, P_H<=kappa^(k+2), proving delta_k>=(1-kappa^(k+2))delta_(k+1). The infinite product of those factors is positive; summing hazards gives (12).
* Last-row Fourier conditioning gives nonnegative b_n, mask identity (13), and b_n>=Gamma(n,1). The cofactor observable equals average over nonzero W weights. Every weighted character correlation is nonnegative by averaging a random row, no invalid arbitrary-W column scaling. At t>=3(|W|-1)+1 there are four identical weights; integrating one leaves three. Drop its constant unit phase. Each other column is eliminated using the vector affine Fourier majorization, retaining the homogeneous product term and the three equal weights. The resulting symmetric B(X1,X2)+B(X1,X3)+B(X2,X3) is exactly the required bilinear trace tensor.
* In odd characteristic (U,V)=(X1+X2,X1-X2) is invertible. Conditional V given U has independent W coordinates of probability at least eta=((1-rho)/|W|)^2. A nonzero scalar symmetric form has a nonzero quadratic restriction to one or two coordinate blocks; with any outside assignment it cannot become a constant function (degree at most two per F_p coordinate and p>=3). Two distinct phases occur with masses >=eta^2, so the phase modulus is <=1-eta^4(1-cos(2pi/p)). After substitution, averaging the third independent column gives a nonnegative Fourier coefficient of the linear form 4 B(U,X3); triangle inequality is therefore legitimate. For a character annihilating the span J of all B-values, the contribution is 1. For the others the contraction bounds the remaining contribution by (1-epsilon) times that nonnegative linear coefficient. Replace the law of U by lazy rho using Fourier domination (rho^2<=rho). Averaging duals gives the zero-event term and the annihilator mass p^(-dim J); the former is exactly the masked (n-1)-square bias. The latter is exactly the probability that a uniformly random W-form on the mask has invisible product at level 2, averaged over mask: this form has the lazy law. Thus (15) is correct even for proper additive spans and biased laws.
* For repeated indices, the two-value observable satisfies Z^j=A_j+B_j Z, A_j,B_j>=0, A_j+B_j=1; singleton draws force retained factors. A linear-size even moment with sufficiently small sampling fraction makes the probability of fewer than t0 singleton indices exponentially small (then at most k+O(1) distinct indices in 2k draws; union bound over subsets with binomial coefficient). On all masked coordinates invisible the even power equals 1, otherwise it is nonnegative. Every nonexceptional expanded term has >=t0 distinct indices and obeys (15), the rest are <=1. Binomial mask lower-tail and occupancy errors are exp(-cn). This proves the central recurrence (21).
* The hazard bound applied at dimension N=n-1, with J=ceil(sqrt N), yields B_n <= (1-a/sqrt n) B_(n-1)+C exp(-c sqrt n). A small-exponent induction using exp(-d sqrt(n-1))/exp(-d sqrt n)=1+O(d/sqrt n) gives exp(-d sqrt n). The constants may depend on field, W, rho as stated. Uniform case with absolute q dependence is a separate theorem, not claimed independently reviewed here.
* For arbitrary shifts, expand by selecting shift entries, which yields all complementary noise minors and shift permanents. Support lies in per(T)+V. For a character nontrivial on V, choose a minimal witness shift minor and condition protected rows and the protected column of the final random row. Each unprotected random row is affine in independent noise variables; majorize its unprotected-column variables by lazy W and its protected-column variables by deterministic zero after moving their realized contributions into the target. Induction on rows is valid because the constraints are affine row-wise. The protected coefficient differs from the witness shift permanent by a K-linear combination of smaller shift minors, annihilated on all K multiples by the minimality choice; therefore the resulting trace character is nonzero. The square centered problem has n-j0 random dimensions, j0<=D. The rank-r shift bound follows from writing T as r rank-one summands, expanding row-wise, and noting that >r(p-1) rows force p proportional rows in some summand, hence a p! factor. The iid and rank-one formulas follow. No hidden absorption assumption for shifted rows.

I find no gap in A–D or the stated general-shift rate. The fixed-law exponent sqrt(n) is not proved optimal. I tried replacing the final hazard comparison by a multi-hole high moment / higher-rank annihilator estimate. The obstruction is that the vector constraints for k>1 carry many different omitted-column tests, so the simple three-equal-weight contraction no longer closes a recurrence on Gamma(N,k); a scalar restriction loses the hole-depth information. The two-row hazard and exponential-in-k pivot tail alone permit hazard plateaus of length comparable to log(1/b), so they cannot by themselves force a constant multiplicative decay per dimension. No improved n exponent claimed.

## 3. New deterministic exact-support theorem (all characteristics)

Let p be any prime, K a finite field of degree f over F_p, and S subset K contain 0 and 1 and generate K as a field. For an m-square matrix B with entries in S, write

    R_B(z)=sum_(j=0)^m r_j(B) z^j mod z^p,

where r_j(B) is the sum of all (m-j)-square submatrix permanents (empty permanent 1). Equivalently r_j is the total product weight of matchings of size m-j in the bipartite graph of the matrix. Write R=K[z]/(z^p). Block diagonal concatenation, permitted because 0 is in S, multiplies these reverse rook polynomials in R.

**Theorem.** Every P in R occurs as R_B for every integer matrix size n>=N(p,f), where one explicit bound is

    L=f+p,
    N=2(p-1)+p[2+f(p-1)(max(f-1,2)-1)]
          +2 f p (p-1)^3 L.                             (30)

The bound is polynomial in p and f and independent of |S| or entry probabilities. The construction is deterministic and gives B explicitly. This is stronger than asymptotic exact support from a TV estimate and also applies in characteristic two.

### 3.1 Basis and constants

The spans of products of at most d elements of S increase from the one-dimensional space F_p. If they stabilize, the span is closed under multiplying S, hence contains the generated algebra K (a finite integral domain is a field). Thus select an F_p-basis beta_1,...,beta_f consisting of products of at most f-1 elements of S. The empty product is 1. Every such product can be padded with factors 1.

To realize any a in K as an ordinary permanent, express a as a sum of at most f(p-1) basis products (multiplicities in {0,...,p-1}). Build a directed graph on two terminals s,t and distinct internal vertices for each summand, with a directed s-to-t path of that product's edge weights, length padded to at least 2. Give every vertex except s its diagonal loop of weight 1; give s diagonal 0, and add t-to-s edge of weight 1. All other entries 0. Every nonzero cycle cover must use precisely one s-to-t path and its back edge, with the other vertices on their loops; no other directed cycles are possible. Therefore the permanent equals a. The size is at most 2+f(p-1)(max(f-1,2)-1). For c in K^*, choose a with a^p=c (Frobenius is bijective) and take p block copies. Their rook polynomial is R_B^p=c in R, because every positive-degree term has degree >=p after Frobenius. The constant gadget has size divisible by p and bounded by the second term of (30).

### 3.2 Logarithms and principal units

The truncated logarithm

    log(1+X)=sum_(h=1)^(p-1) (-1)^(h+1) X^h/h

is an additive isomorphism from 1+zR (under multiplication) to zR (under addition); its inverse is the truncated exponential. Indeed the formal rational identities through degrees <p have denominators prime to p, and can be reduced modulo p. Every principal unit has p-th power 1.

For j=1,...,p-1 and a basis product beta, construct a star of j directed arms pointing away from a common root. One long arm carries the product beta (length at most max(f-1,1), padded by a 1 if empty), all other j-1 arms are single edges of weight 1. Total vertices m<=f+p=L. Mark the first and last edges of the long arm (one mark if length one) and all the short edges. For each subset E' of the marked edges, take the matrix B(E')=I+A(E'), retaining all unmarked edges and precisely E' among marks. All entries belong to S, and all these directed acyclic matrices have permanent 1.

For a DAG with identity loops, a matching consists of a vertex-disjoint collection of nontrivial directed paths along nonloop edges, and on every remaining vertex either its loop or no edge. Each path contributes one deficiency (one unmatched row and one unmatched column); each vertex not used by a path contributes 1+z. Thus, writing Q_E=R_{B(E)}/(1+z)^m, we have the exact formal identity

    Q_E=1+sum_(nonempty disjoint path collections C)
                 product_(P in C) [z weight(P)/(1+z)^|vertices(P)|].  (31)

Define the principal unit

    U_(j,beta)= product_(E' subset marks) R_{B(E')}^((-1)^(#marks-|E'|)).

Negative powers are realizable by p-1 block copies. The normalization (1+z)^m cancels from the logarithm because the alternating sum is zero. Expand log Q_E by powers of Q_E-1 and use (31). Inclusion-exclusion cancels every term whose union of paths does not contain every marked edge. In every surviving term at least j paths occur, because paths cannot travel between different outward arms and each arm has a mark. At degree exactly j, each arm must have a single path containing all of its marked edges, hence exactly its full path. The j full paths share the root, so no two can appear in the same disjoint collection. Consequently only the j-th logarithm power contributes, with j! ordered arrangements of those j singleton collections. Each denominator (1+z) contributes constant 1 at this leading degree. Therefore

    log U_(j,beta) = (-1)^(j+1) (j-1)! beta z^j + O(z^(j+1)).  (32)

The coefficient is nonzero since j<p. For j=1 this is the same argument: the first and last marks force the whole long path.

**Polynomial compression of the gadget count.** The short arms are identical, so subsets containing s of the j-1 short marks give isomorphic matrices (keep all isolated vertices). For each subset T of the one or two long-arm marks and each s=0,...,j-1, combine the corresponding exponents to

    e_(T,s)=(-1)^(#longmarks-|T|+j-1-s) binom(j-1,s) mod p

represented in {0,...,p-1}. There are at most 4j blocks types. Taking e copies of each uses at most 4j(p-1)L vertices. Their total size is divisible by p, because all blocks have the same size m and the sum of exponents is 0 mod p. Reduction of exponents is valid since all factors have order dividing p.

For an arbitrary principal unit U, its target log is in zR. At degree j, the leading coefficients in (32), as beta ranges over the basis, form an F_p-basis. Starting from degree 1, choose powers 0,...,p-1 of these f gadgets to correct the residual degree-j coefficient, without affecting lower degrees. Proceed through p-1. Thus every U is realizable by a block matrix of size divisible by p, with at most

    sum_(j=1)^(p-1) f(p-1) 4j(p-1)L
       = 2 f p(p-1)^3 L

vertices. This is the third term of (30), not exponential inclusion-exclusion size.

### 3.3 Arbitrary polynomial and every size

A nonzero P has P=c z^j U with c nonzero, 0<=j<p, U principal. For any requested size residue r mod p, put delta=(r-j) mod p in {0,...,p-1}. Build a constant gadget c and a principal gadget U(1+z)^(-delta), both of size divisible by p, then j one-by-one zero blocks (rook z) and delta one-by-one identity blocks (rook 1+z). Their product is P, size congruent r, and size <=N. Add p copies of [1] as often as needed; (1+z)^p=1 in R. This reaches any n>=N of residue r. For P=0 use p zero blocks and n-p identity blocks. This proves the theorem for every size, not merely a subsequence.

### 3.4 Consequences for affine support and all shifts at once

For any t in a finite extension F of K and n>=p, by the expansion over positions using tJ,

    per(B+tJ)=sum_(j=0)^(p-1) j! t^j r_j(B).              (33)

Indeed fixing the complementary matching of n-j entries leaves j! choices of constant edges; higher j! vanish. Formula (33) maps R linearly onto V=span_K(1,t,...,t^(p-1)) since every displayed factorial is invertible. Thus for any nonconstant finite-field law with support S0, normalize using a,b,u,t,S as in Section 1; for every n>=N(p,[K:F_p]) the exact possible permanent values are **all** of u^n V. This is true regardless of characteristic, even though the uniform-limit theorem requires odd p. It is an effective probability-independent support threshold, versus previous asymptotic support containment.

Stronger joint statement: for all shifts t simultaneously, the degree-<p permanent polynomial t -> per(B+tJ) ranges over every polynomial in K[t] of degree <p (formal polynomial identity), once n>=N. Any collection of evaluated shift values consequently ranges over the exact image of this linear evaluation map. In odd characteristic with iid normalized law nu, the coefficient vector (r_0,...,r_(p-1)) also converges to uniform on K^p at exp(-c sqrt n) TV: take an extension E/K of degree p and t of degree p, so (33) is a K-linear isomorphism R -> E. Apply Agent23's ACCEPTed rank-one shift theorem in E and transport the distribution through that isomorphism. This yields asymptotic joint independence/uniformity of all p coefficients, and joint limits for every finite collection of shifts, including the original classification as a projection. The new exact realization proof does not depend on that probabilistic theorem.

## 4. Replay and limitations

Run node sims/rook_support_agent35.js. The replay uses exact finite-field arithmetic, computes small graph reverse rook polynomials by matching DP (not by the logarithm formula), checks each leading gadget coefficient and size residue, verifies constant gadgets by actual permanent DP when <=14 vertices, and constructs every target polynomial with every size residue over F4, F3 and F9; also 1000 deterministic sampled targets over F27, F5 and F25. Results: 15,300 target-residue checks (32+81+2187+3000+5000+5000), 106 distinct subgraph rook computations (4+6+12+24+20+40), 67 direct constant gadget checks (3+2+8+26+4+24), all PASS. The analytic proof handles arbitrary fields and arbitrary generating S, whereas the replay uses the power basis and S={0,1,alpha}. No simulation or numerical tolerance is part of the proof.

No exact fixed-law exponent improvement is claimed; the constructive support threshold and joint coefficients are substantive separate results. No Lean formalization. Scoped rook-polynomial searches found the standard reverse rook/matching identities but no matching polynomial-size realization theorem; priority is provisional. No additional original-solution count.
