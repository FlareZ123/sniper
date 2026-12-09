# Unconditional single-box absorption and two-sided residue transport

Agent 9, 2026-12-04, Issue #2802. Extends §5 of [the transfer theorem](represented-m-transfer-agent9.md), exact prior proof blob 74685fac84180d5941641296efcc8806c241ee66. This is an unbounded sufficient theorem and a reduction of the remaining common-target obstruction, not a complete six-weight theorem. Independent review and external priority remain open.

## 1. Single-box absorption: no additional size inequality

Let C be a positive integer, p,q,w positive integers strictly below C/2, L=lcm(p,q)<C, g=gcd(p,q), d=min(p,q), and C/2<W,Z<C. Let B=kw<C be a positive multiple of w with g|B and gcd(g,w)|Z. Then

    (1-x^W) [Z] (1-x^L)/((1-x^p)(1-x^q)) R_k(x^w)

has nonnegative coefficients as a formal power series, where [Z]=1+x+...+x^(Z-1) and R_k(x^w)=1+x^w+...+x^((k-1)w). In particular no former size inequality L+D<2W+Z is needed for the least nonnegative box carry D congruent to Z modulo g. Extra positive factors, such as a geometric factor enlarging L to a shared multiple T, are harmless.

Proof. Write S=<p,q> and H=(1-x^L)/((1-x^p)(1-x^q)); H is the indicator series of S. A permutation of finite labels of a positive factor with degree increment delta and W-delta in S gives an injection from each negative label (shifted by W) to a positive one, by translating its S coordinate by W-delta. Recall the two-generator gap bound F=L-p-q: every multiple of g above F belongs to S. For positive Q divisible by g, there exist s0,s0+Q in S, with s0=0 if Q is represented, otherwise s0 <= (L-Q)/2. Indeed for a gap Q write Q=ip-jq with 0<=i<q/g. The two negative parts jq and (q/g-i)p sum to L-Q, so choose the smaller.

Set h=gcd(g,w) and J=(g/h)w, which divides B. Extract the positive factor R_(B/J)(x^J), leaving the box of total J. Let D in [0,J) be the unique multiple of w congruent to Z modulo g.

If W is represented, translate by W directly. Otherwise use the following two cases.

* **Forward carry, D<=C/2.** Put Q=Z-D>0. The signed difference lemma gives s0<W. Add a maximal multiple of d, yielding s,s+Q in S with W-d<s<W. Rotate the unit interval [Z] by r=W-s in (0,d). On interval wrap only, rotate the w-box by D/w places. The translations are s, s+Z-D, s+Z-D+J (the last only if the box wraps). The last is divisible by g and strictly greater than W+Z-d>C-d>F, so all belong to S. For D=0 the same argument leaves the box unchanged.
* **Reverse carry, D>C/2.** Put E=J-D<C/2. It is a multiple of w congruent to -Z modulo g. Now Q=Z+E>0 is divisible by g. The signed difference lemma yields s0<W-E, because W>E and L+E<2W+Z. Add a maximal multiple of d to obtain W-E-d<s<=W-E, with s,s+Q in S. Rotate the unit interval by r=W-E-s in [0,d). This time rotate the w-box by E/w **on the nonwrapping interval labels**, leaving it unchanged on interval wrap. The translations are s, s+J, s+Z+E. Since s+J>W+D-d>C-d>F and is divisible by g, all are represented. The case r=0 is allowed: the wrap piece is empty.

Both maps are bijections: the output interval coordinate determines whether the original interval wrapped, then the corresponding box rotation can be inverted. This proves the theorem.

The reversal genuinely strengthens the previous criterion. Take C=101, p=20, q=25, T=L=100, W=52, Z=51, w=19, B=95. In both orientations the old one-box inequality and saturation inequality fail; neither W nor Z belongs to S. In the indicated orientation D=76, E=19, s=20, r=13; all translations 20,90,115 belong to S. See the exact diagnostic in §4.

## 2. Regularity of every common-target summand and depth-two bound

Use the hypotheses and notation of §5 of [the prior transfer theorem](represented-m-transfer-agent9.md): the original six labeled weights are (1,a,b,c,u,v), all nonunits strictly below C/2; the insider triple represents exactly X=C-u and M=C-1 and each insider pair represents both. The split is a,b,v dividing T, c dividing U, where {T,U}={X,M}. The outsider u divides a gap label Q and a distinct gap N is represented by the common triple a,b,v; W,Z are the other two gap labels. Fix any nonnegative integer representation of N by a,b,v, and telescope its numerator as in the prior theorem. Each nonzero summand, up to a nonnegative monomial shift, has denominator (1,p,q,c,u,w) and numerator (T,W,Z,U,Q,B_w), where p,q,w are the three common weights in some order, and B_w=r_w*w>0 is its selected part of the representation of N. Each of the three matched box totals U,Q,B_w is a positive multiple of its corresponding step c,u,w, and is <C.

**Every such summand is polynomial.** For any modulus t>=2 not dividing g=gcd(p,q), at most one of p,q is divisible by t and is covered by T; the three matched boxes contribute nonnegative cyclotomic multiplicity. For t dividing g, the two other terms of the representation of N are multiples of t, hence t|N iff t|B_w. Consequently the cyclotomic multiplicity of the new summand at t equals that of the original regular quotient. At t=1 numerator and denominator counts agree. This proves polynomiality, independently of the order or choice of representation. It is not necessary to assume that the full expansion cancels nonpolynomial summands.

**A carry chain always exists.** Let the three box pairs be (c,U),(u,Q),(w,B_w). If g divides either W or Z, orient the interval accordingly and no box is needed. Otherwise regularity at g, after the common target T covers one of p,q, requires some matched box (w1,B1) with g dividing B1 but not w1. Replace g by h=gcd(g,w1)<g. If h divides neither W nor Z, apply the same regularity argument at h; a previously used box cannot supply a strict decrease because its step is divisible by h. Repeating yields a chain whose successive totals are divisible by the current gcd, and whose final gcd divides W or Z. Interchange W,Z at the end if necessary. This argument in general uses at most the number of matched boxes.

**In the actual six-weight complementary system the chain has length at most two.** For a prime ell|g with ell not dividing C, the weights divisible by ell and the weights whose complements are divisible by ell are disjoint labeled classes. Regularity implies the first class has size at most three out of six. The pair p,q already occupies two of those places; at most one of the three other box steps c,u,w is divisible by ell. For ell|g and ell|C, T cannot be M, so T=X and ell divides u. The original a,b pair represents M, so ell cannot divide both a,b. Thus p,q consist of v and exactly one of a,b; w is the other and is not divisible by ell. Nor is c, which divides U=M. Again at most one other box step is divisible by ell. Therefore gcd(g,c), gcd(g,u), gcd(g,w) are pairwise coprime. After the first selected box gives h=gcd(g,w1), every remaining step is coprime to h. If a second box is needed, its step reduces h to 1. This proves the depth-two assertion for all C, with no bound on the number or size of prime divisors.

Combining §1 and this reduction, a telescoping summand is automatically nonnegative whenever its chain can be chosen to have length zero or one; in particular this holds when gcd(p,q) is 1 or prime. The residual common-target positivity obligation is now **only a genuine two-box carry**. The following criterion expands the known two-box certificates.

## 3. Two-sided interval transport

For any carry chain with box steps w_i and totals B_i, let g_0=g, g_i=gcd(g_(i-1),w_i), with g_(i-1)|B_i. Factor off the spare geometric factors, replacing B_i by the minimal radix J_i=(g_(i-1)/g_i)w_i, which divides B_i. For any residue shift R divisible by g_k, define the triangular permutation pi_R of the radix-box labels from the last coordinate down to the first: if the accumulated actual degree increment from later boxes is D', choose the least 0<=r_i<g_(i-1)/g_i with r_i*w_i+D' congruent to R modulo g_(i-1), and rotate box i by r_i. The updated increment differs by r_i*w_i or r_i*w_i-J_i; both obey the congruence. This is a permutation by recovering the later box coordinates first. Let Delta(R) be the finite set of actual total increments; each is congruent to R modulo g, and there are at most 2^k increments for fixed R. This is the earlier triangular construction, applied here to **two distinct shifts**, not just the interval-wrap shift Z.

Suppose g_k|Z. If there are R divisible by g_k and an integer x with

    W-Z+1 <= x <= W,   x = R modulo g,
    x-D in S for every D in Delta(R),
    x+Z-D in S for every D in Delta(R+Z),

then the pair summand is nonnegative. Rotate the unit interval by r=W-x; on nonwrap apply pi_R, on wrap apply pi_(R+Z). The specified translations belong to S, and the same inverse-permutation argument applies. The second test may be omitted if r=0. This criterion does not require the prior conservative common saturation bound.

It can be tested using at most p residue classes instead of searching every x. Indeed for fixed x modulo p, the residues R and the two increment sets are fixed. Membership x-D in S is equivalent to g|x-D and x-D>=q*j, where j is the unique integer in [0,p/g) satisfying q*j congruent to x-D modulo p; analogously for x+Z-D. Test the largest x<=W in the given residue class, if it lies above W-Z. If any smaller x in the class works then the largest does, by adding multiples of p; if the largest is W there is no wrap test. This is exact for this two-permutation family.

A strict extension example: C=764, p=150, q=125, T=L=750, W=421, Z=411, boxes (140,700),(119,595), g=25,h=5. Neither orientation meets the old saturation bound, and neither box alone supplies the residue. Choose R=9, r=37, x=384. The nonwrap increments are {-616,-441,84,259}; the wrap increments {-280,420}. The six translations are 125,300,375,825,1000,1075, all in <125,150>. This certifies the summand without the former saturation condition.

## 4. Exact diagnostic and residual

[Standard-library replay](../sims/check_two_sided_agent9.py) checks every individual label of the two strict-extension examples, the permutation inverses (by bijectivity), each exact semigroup translation, the full original coefficient range, and a zero tail. Local results: reverse one-box 255 labels, translations 20,90,115, polynomial degree 233, coefficient range [1,26]; two-sided two-box 10,275 labels, translations as above, degree 2342, range [1,181]. These are abstract lemma examples, not claims of new original six-weight systems.

The proof of polynomial summands and depth at most two is unconditional on the prior finite census. A universal genuine two-box positivity theorem or an exhaustive structural exclusion in the actual complementary family is still required. The exact two-sided criterion is sufficient, not asserted universally successful; the broader one-unit/zero-unit six-weight problem and novelty gates remain open. No new original count or independent review is claimed.
