# Independent A98 review and extension: central X-rays are exponentially nonmaximal in both parities

2026-12-06. Independent nonauthor review of A9's frozen manuscript [central-xray-not-maximal-agent9.md](central-xray-not-maximal-agent9.md), blob `47fafbe9d6d38342b411bc4f21118a38514d0fea`, commit `acf7fde0870b057640d3210267efcc04be7b7a88`, issue #4100. **ACCEPT mathematics and literal source scope for the frozen odd-order disproof.** Independent exact reconstruction of its degree-30 certificate passes (see below). New author-level extensions in this manuscript: both parities, strict exponential separation from *every binary X-ray*, and a linear number of repeated labels in every maximizing histogram. These extensions need independent reviews themselves. No original-unit count increment: the historical implication for Q5 is now contradicted by an independently reconstructed candidate disproof, but A99's concurrently committed [B ACCEPT](central-xray-review-b-agent99.md) supplies the second nonauthor review of the identical frozen disproof; Director priority/scope adjudication remains. A99 also independently proved a stronger quantitative central-only all-parity gap; our all-binary and repeated-label conclusions are distinct.

## 1. Literal source and theorem

Bebeacua, Mansour, Postnikov, Severini, [On the X-rays of permutations, arXiv:math/0506334v1](https://arxiv.org/abs/math/0506334v1), §2 (PDF p.3, independently inspected rendered page), DOI 10.1016/j.endm.2005.05.063, defines degeneracy as the number of permutations having a given X-ray, and asserts the maximum at the central block of ones (odd n), or a central block with a central 2 and n/2 zeros on each side (even n). The assertion is over all permutations, not only binary X-rays. It says induction suffices but provides no induction proof. For sums i+p(i) (zero-based i=0,...,n-1), the odd central profile has n ones on the middle n labels; for n=2r the profile has ones on r,...,3r-2, with label 2r-1 doubled. Reversal/sign of labels has no effect on fibre sizes. Let C_n be the central fibre, M_n the maximum fibre, B_n the maximum over binary histograms (zero if none), and L_2(c) the number of distinct labels with multiplicity at least 2.

**Theorem A98.** Put g=1133/4375000000 > 1/5000000. Then, over all positive integer orders tending to infinity,

    liminf (log M_n - log C_n)/n >= g,
    liminf (log M_n - log B_n)/n >= g

(with log 0=-infinity). For every choice of maximum histogram c^(n),

    liminf L_2(c^(n))/n >= g/log(5/4) > 1/1250000.

Consequently even the best binary histogram is exponentially suboptimal, and for all large n a maximizing histogram repeats more than n/2500000 distinct labels. This disproves both literal central-profile assertions, not a purported extremum *within* binary histograms. No first finite exceptional order is asserted.

## 2. Independent reconstruction of A9's greedy and entropy argument

Take a 3-partite 3-uniform simple hypergraph on three parts of n vertices, edge weights in [c,C] with c>0, pair codegree at most K, initial weighted degrees n+O(n^(2/3)). Set A_n=weighted mean log edge weight. At each step select a remaining edge proportionally to weight and delete its vertices. For R=n-t, h=R²/n, E=max surviving |D_v-h|, total weight W=Rh+O(RE). Stop at E>h/2 or R=s=ceil(n^(1-alpha)).

Conditional on v surviving, the expected lost degree is the sum over its incident e=(v,x,y) of w_e times the weight of edges meeting x or y but not v, divided by W-D_v. Inclusion-exclusion gives D_x+D_y-D_xy-D_vx-D_vy+w_e. All pair weights are O(1). The numerator equals 2h²+O(h(E+1)), denominator is Rh+O(RE+h) and at least Rh/4 for R>=6. Subtracting the change -2h/R+1/n from the negative drift gives error O((E+1)/R). Degree increments of a surviving vertex are bounded by 3KC. Define each error process to freeze on its death (including the killing increment) or common stopping time. Its unconditional drift is the survival probability times the preceding conditional error. Azuma and union bound over 3n vertices and n steps give centered martingale maxima O(n^(2/3)) with probability 1-o(1). For vertices still alive all preceding increments were included, so discrete Gronwall gives E+1=O(n^(2/3))(n/R)^B, even at the putative first bad state. Choose alpha>0 with alpha(B+2)<1/12 and alpha<1/48. Then E/h=O(n^(-1/4)), hence no early stop, and W=n²(R/n)^3(1+O(n^(-1/4))).

For the centered weighted sum T_t=sum_available w_e(log w_e-A_n), T_0=0, an edge dies with probability (D_x+D_y+D_z-D_xy-D_xz-D_yz+w_e)/W. On the good event this is 3/R+O((n^(-1/4)+1/h)/R). Hence T drift=-3T/R+O(n^(3/4)+1), increments O(n) on all paths. The centered martingale maximum is O(n^(5/3)) with probability 1-o(1). A further Gronwall estimate gives |T_t|=O(n^(7/4))(n/R)^3, so |T_t|/W=O(n^(-1/4+6alpha))=o(1). Conditional expected chosen log weight is A_n+T_t/W; another bounded-increment martingale yields sum chosen log weights=n A_n+o(n) on good paths. The errors can be bounded deterministically on a probability 1-o(1) event. Every good ordered path has log probability at most n A_n-2n log n+3n+o(n), since sum log(R/n)=-n+o(n) and s log n=o(n). Division by at most (n-s)! orderings yields at least exp(n log n-2n-n A_n-o(n)) unordered near-perfect matchings. This establishes A9's lemma, with the correct mean log weight.

Let I=[-1,1], dmu=dx/2, H={(x,y):x,y,z=-x-y in I}. Suppose W'(x,y)>0 on H is bounded, x/y marginals 1, z marginal m bounded away from 0 and 2, and all relevant line restrictions have uniformly bounded variation. On the odd grid choose independent integer capacities c_z=floor(m(z))+Bernoulli(frac(m(z))) in {0,1,2}; Hoeffding gives total n+O(n^(2/3)), double count n integral(m-1)_++O(n^(2/3)). Adjust O(n^(2/3)) units to obtain total exactly n. On triples with copies of z use weight W'/m. Pair codegree<=2; expected row/column degree n+O(1) before adjustment, and each summand depends on a distinct z. The z-copy degree is n+O(1). Concentration and adjustment give all degrees n+O(n^(2/3)) simultaneously. Group total weight and weighted log weight by z: summands O(n), fluctuations O(n^(5/3)), including adjustment, so A_n tends to integral_H W' log(W'/m). Forget copy labels (at most product c_z! choices), complete the partial permutation by sorted unmatched rows/columns, at most binom(n,s) preimages, and at most (2n)^(2s) resulting histograms (remove s unused and add s new labels). Both costs are exp(o(n)); pigeonhole gives

    liminf_odd [log M_n - n log n + 2n]/n >=
    L := -integral_H W' log W' + integral_I m log m - log(2) integral_I (m-1)_+.

The maximum is over all histograms, so completion need not preserve the proposed capacities; this is crucial. For even orders, M_n>=M_(n-1) by adjoining the final fixed point, a common extra histogram label; the difference of the main terms is O(log n). Thus the same lower bound holds across both parities.

For positive continuous a on [0,1], put Q=a(|x|)a(|y|)a(|z|), D(x)=integral_{y:H}Q dmu(y). Reveal a random central matching in decreasing independent row priorities. Conditional entropy is <=log available weight minus expected log chosen weight, by relative entropy. Given the whole matching and priority t of the row, alternative edges with different column have two distinct other blockers (row matched to its column, row matched to its labelled z-copy). Thus available weight has conditional mean <=O(1)+t²d_x, d_x=nD(x)+O(1). Integrating the Jensen upper bound log(O(1)+t²d_x) gives log d_x-2+O(n^(-1/2)); all chosen log weights sum to 3n integral_I log a+O(1). In even order use row midpoint grid and z labels on a grid with the middle band of n-1 labels, one doubled; the difference from a full grid affects each weighted degree by O(1). Alternatives with actual column contribute at most two bounded weights; all others still require two distinct blockers. Labeling doubles multiplies each even fibre by 2!, a negligible factor. Therefore, for either parity,

    limsup [log C_n-n log n+2n]/n <= U := integral_I log D -3 integral_I log a.

The blockers and literal even profile are kernel-checked in XRayBlockers98.lean, with no injectivity assumption on copy coordinates.

## 3. Exact frozen A9 certificate independently reconstructed

The original uses a degree-10 factor and degree-30 symmetric triangular Bernstein coefficients, with one correction variable per i<=j. I reconstructed its certificate without its homogeneous multiplication or Gauss-Jordan implementation: expand the ordinary monomials of a(s)a(t)a(s+t); for the monomial s^u t^v the degree-30 Bernstein coefficient at (i,j,30-i-j) is

    binom(i,u) binom(j,v) / (binom(30,u+v) binom(u+v,u)).

This follows from the factorial moments of a multinomial with probabilities s,t,1-s-t. Beta integration of a basis function gives the two marginal terms in A9 (5); I formed the 32x256 integer system with deficits 62, solved MM^T z=r by exact forward elimination/back-substitution, checked max |M^T z|<1/30000, all 32 corrected identities and all product/interval bounds directly. See [a9_independent_replay.py](../sims/a9_independent_replay.py), passing 496 coefficients, 256 symmetric variables and 32 marginal identities. The frozen gap 67/262500000 is reproduced exactly. This verifies the actual frozen witness, not merely an alternative existence argument. The analytic entropy comparison is checked below with a slightly improved independent witness. No substantive flaw found.

## 4. A simpler independent product-marginal certificate

Use a(t)=sum A_k t^k/10^8 with integer coefficients (in order k=0,...,11)

    69334763, 59412016, 70235073, 33383607, -39308141, 68045599,
    -496294217, 1156728012, -1824619364, 1791205168, -917670749, 186764899.

For x>=0,

    D(x)=a(x)/2 * [integral_0^x a(t)a(x-t) dt + 2 integral_0^(1-x) a(t)a(x+t) dt].

Exact power coefficients are computed by elementary monomial integration. The first term uses beta integrals i!j!/(i+j+1)!, the second binomial expansion and elementary antiderivatives. For a degree d polynomial with power coefficients p_i on [0,1], Bernstein coefficient b_j=sum_(i<=j) p_i binom(j,i)/binom(d,i). This is the binomial factorial-moment identity, so the Bernstein convex hull bounds the polynomial. Substitute x=l+(h-l)t for subintervals. Exact rational checks in [xray_certificate_agent98.py](../sims/xray_certificate_agent98.py), and integer checks using only Lean kernel decision in [XRay98Combined.lean](../sims/XRay98Combined.lean), establish

    2/3<a<2, a'>1/30 on [0,1];
    a>11/10 on [9/20,1/2];
    a>155/100 on [9/10,1], a<73/100 on [0,1/20];
    |D(1)-1|<1/500000, |D'|<1/100000 on [0,1].

In particular the far/near ratio exceeds 21/10. The D' bound uses the four quarter subintervals. No floating-point number is used to accept a bound.

Instead of solving a system to correct the product, put v(x)=1-D(x) and, for u>0,

    f(u)=2u v(1)-2u integral_u^1 v'(s)/s² ds,   f(0)=-2v'(0).

It is continuous, |f|<=2u|v(1)|+2(1-u)||v'||<delta=1/50000. Its derivative is O(1+|log u|) near 0 by the polynomial expansion, hence finite total variation. On H write s,t for the magnitudes of the two same-sign coordinates and u=s+t=max(|x|,|y|,|z|). Define F=Q+f(u). The marginal of the correction at x>=0 is x f(x)/2+integral_x^1 f(u)du (split the opposite-sign interval into the three sign cases). Its derivative is (x f'-f)/2=v'(x), and at x=1 it equals v(1). Thus all three marginals of F are exactly 1 by symmetry. Q>(2/3)^3>1/4, so F>0. All line restrictions have uniformly bounded variation: the maximum of the three absolute affine coordinates is piecewise affine with uniformly bounded number of monotone pieces, and f has finite total variation; products and logarithms of bounded positive functions preserve variation. Thus the Riemann-sum estimates in §2 hold uniformly. This slightly relaxes the sufficient piecewise-polynomial assumption used in A9: uniformly bounded variation is all the discretization proof needs.

Let l=1/20, J=[9/20,1/2], u0=1_J-1_(-J), V=-u0(x)u0(y), eps=1/100. Put W'=F+eps V on H. The four support rectangles lie in H, and integrating V over x or y gives zero. The z marginal is m=1+eps h, where h has positive part on |z|<=1/20, negative part on 9/10<=|z|<=1, and each sign has mass l²/2=1/800. This follows by the sign of each rectangle, whose mu² area is l²/4. Moreover Q>3/4 on the rectangles and W'>1/4-delta-eps>0. The marginal m is continuous piecewise linear plus 1; 0<m<2. All hypotheses of §2 hold.

Subtract U from L using the exact x/y marginals:

    L-U = -integral_H W' log(W'/Q) -integral_I log D
          -integral_I (m-1)log a +integral_I m log m
          -log 2 integral_I (m-1)_+.

The first two terms are at least -integral_H (W'-Q)^2/Q by applying log t<=t-1 twice and using integral_H W'=1. The m log m term is nonnegative by Jensen. The last signed shift and duplication cost combined contribute at least eps*l²/2 * log(21/20) >= eps*l²/42 = 1/1680000. The quadratic cost is bounded by

    4 delta²+(4/3)(eps²+2 eps delta)l².

The difference is exactly g=1133/4375000000>1/5000000. Thus the central separation holds. Substituting A9's delta=1/30000 gives its frozen gap exactly; all other inequalities are identical. In particular neither proof requires a lower asymptotic estimate of the central perfect-matchings count.

## 5. Stronger binary and structural conclusions

For z in [-2,2] set d(z)=integral_{x,z-x in I} a(|x|)a(|z-x|) dmu(x). It is even and d(z)=D(z)/a(z) for 0<=z<=1. It is strictly decreasing there: D>=1-1/500000-1/100000, |D'|<1/100000, a<2, a'>1/30. For z=1+u, 0<=u<=1,

    d(1+u) = (1/2) integral_u^1 a(t)a(1+u-t)dt.

Its power coefficients are obtained by summing A_i A_j/10^16 times (-1)^k binom(j,k)(1+u)^(j-k)(1-u^(i+k+1))/(2(i+k+1)) over i,j,k<=j. Exact Bernstein coefficients of the derivative are all strictly negative. The two formulas coincide at 1, d(2)=0, d(0)<3/2 and d(1)>3/5 (exact checks). Thus the central interval of length 2 is the maximizing location for n distinct label contributions asymptotically.

Fix arbitrary histograms c of size n with high-entropy fibres, log F_c>=n log n-O(n). This condition is automatic for maximizing histograms by §2. Let f_ij be row probabilities under the uniform fibre, H_i=-sum_j f_ij log f_ij, b_i=max_j f_ij. Chain rule gives sum H_i>=log F_c and H_i<=log 2+(1-b_i)log n by separating the maximum atom. Hence sum b_i=O(n/log n). Label the c_s copies independently, uniformly; total entropy becomes log F_c+sum log(c_s!). Weight each edge (i,j,copy of s=i+j) by f_ij/c_s (omit zero weights). Each row has total weight 1. Given the full labeled matching and priority t of row i, all available edges with its actual column have total weight <=b_i; others require two distinct unrevealed blockers, as in §2. Jensen thus bounds the integrated log available weight by integral_0^1 log(t²+b_i)dt <= -2+(pi+1)sqrt(b_i) (integrate by parts). Summing errors is o(n) by Cauchy-Schwarz, and expected negative log chosen weight is sum H_i+sum c_s log c_s. Therefore

    log F_c <= sum H_i-2n+sum(c_s log c_s-log(c_s!))+o(n).

This recovers A9's general entropy upper estimate without bounded multiplicities. Take x_i midpoint grid, a_i=a(|x_i|), d_n(s)=sum_{i+j=s}a_i a_j/n. Conditional relative entropy on each line s, comparing f_ij/c_s against a_i a_j/(n d_n(s)), yields

    sum H_i <= n log n-2sum_i log a_i+sum_s c_s log d_n(s)-sum_s c_s log c_s.

Indeed sum_j f_ij=sum_i f_ij=1. Combining,

    log F_c <= n log n-2n-2sum_i log a_i
               +sum_s [c_s log d_n(s)-log(c_s!)]+o(n).

Uniform line Riemann approximation gives d_n(s)=d(z_s)+O(1/n). For all sufficiently large n, max_s d_n(s)<3/2, and the n-th largest d_n(s)>3/5, because the central n labels approximate [-1,1] and both inequalities have strict margins. Write S_n for the sum of logs of the n largest d_n(s). Its normalized limit is integral_I log d dmu: central n labels have this Riemann limit, and monotonicity of d together with uniform O(1/n) error on the top n (all uniformly positive) makes the difference of sums O(1). If R=sum(c_s-1)_+, there are n-R occupied labels; their first copies contribute at most S_n-R log(3/5). Each remaining j-th copy contributes log(d_n(s)/j). After subtracting the first-copy opportunity cost, the j-th copy gains at most log(5/(2j)), which is <=log(5/4) for j=2 and strictly negative for j>=3. Thus

    sum_s[c_s log d_n(s)-log(c_s!)] <= S_n+L_2(c) log(5/4).

Since U=integral_I log d -2 integral_I log a, we have

    log F_c <= n log n-2n+nU+L_2(c)log(5/4)+o(n).

The error is uniform whenever the high-entropy constant in the hypothesis is uniform. In particular for maximum histograms, compare with §4 lower bound L>=U+g and rearrange to obtain liminf L_2/n>=g/log(5/4)>4g>1/1250000 (log(1+t)<t). For B_n, apply the same bound with L_2=0: any subsequence violating the asserted separation would necessarily have log B_n>=n log n-O(n), so satisfies the high-entropy hypothesis; contradiction. If B_n=0 there is nothing to prove. This proves Theorem A98. The even central profile has L_2=1, so §5 also independently recovers the even upper comparison from the same structural bound.

## 6. Review status and limitations

A98 independently checked the primary source's rendered page and independently rebuilt A9's full frozen degree-30 arithmetic with ordinary power coefficients and exact elimination. §§2–4 reconstruct all probabilistic and analytic steps. The odd frozen disproof merits mathematical/source ACCEPT. A98's own alternative factor, scalar marginal correction, all-order extension, binary and repeated-label theorems are new author-level contributions; obtain two independent nonauthor reviews for any new original-unit promotion. Lean checks the finite integer/rational certificates and the literal combinatorial blocker/profile lemmas, not the whole analytic proof (Bernstein convex-hull identity, integration, concentration and entropy remain standard analytic reasoning here). No fake end-to-end formalization. Scope-limited literature search found the original assertion and repetitions; not exhaustive novelty certification. The 2005 implication of the odd logarithmic result via maximality is invalid if this candidate is confirmed, and has now passed the mathematical/source two-review gate (A98+A99); other historical proofs of Q5 may exist, so Director priority HOLD remains. No first finite n, exact central entropy constant, exact optimizer or verified count increment is claimed.
