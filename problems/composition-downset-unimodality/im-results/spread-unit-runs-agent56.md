# Bounded compositions with spread unit runs: a quadratic-mass criterion

**Agent 56, 12 December 2026. Author-level analytic partial theorem** for Vatter Conjecture 2.6. This is a new extension of [the nested-critical theorem](nested-critical-eventual-agent56.md), checkpoint 62cdce9773e4f63ddcc16b0520a559541e483f9f. It uses that theorem's arbitrary bounded-alphabet left-slope result, but the central argument here is different (same-saddle Fourier differences, variable variance, hierarchical pruning). No claim that the original conjecture is solved.

## 1. Statements

A host w with maximum m>=2 has a unique representation by its nonunit parts b_1,...,b_(r-1) (each >=2) and its r consecutive unit gaps a_1,...,a_r, allowing a_i=0. Put

    W = weight(w), ell = length(w), A = sum_i a_i,
    L_i = a_i+1, S^2 = sum_i L_i^2, H = max_i L_i.

**Theorem A (spread unit runs).** For every fixed M>=2 there exists delta_M>0 such that every composition w with 2<=max(w)<=M and H/S < delta_M has a rank-unimodal principal downset in generalized subword order. Equivalently, along every sequence with fixed maximum bound and H/S tending to zero, rank-unimodality holds eventually. The cutoff delta_M is not evaluated. This includes every fixed bound on the consecutive unit-run lengths with a sufficiently large number of nonunit parts, and growing runs whenever their largest quadratic share vanishes. It includes all nonunit hosts with sufficiently large length as a special case, but also allows an overwhelming proportion of units.

**Theorem B (dominant unit run, exact and unbounded capacities).** If any consecutive run of a ones satisfies a >= W-a-1, the rank sequence is unimodal for every finite host w, without any restriction on its other capacities or nonunit count. All-unit hosts are trivially unimodal. This is a distinct, exact complement to Theorem A.

The unresolved central regime includes a bounded number of macroscopic unit runs, none dominant in total weight, and more generally families where H/S is bounded below but the largest run is less than the other total weight minus one. Theorem A is an existence theorem, not an explicit finite cutoff or a full bounded-alphabet solution.

## 2. Defects and the unit-gap tree

We retain the notation of the nested-critical paper: F_v(z) counts distinct embeddable compositions of weight n, including the empty composition; S_p(z)=z+...+z^p, and B_p(v)=1+(S_p-1)F_v for p>=max(v). If v has maximum q and splits into q-separated lower blocks v_1,...,v_N, then

    P_q=B_q(v)=prod_j B_q(v_j),
    F_v=sum_j F_(v_j) prod_(i<j) B_q(v_i),                    (1)
    B_p(v)=R P_q+1-R, R=(S_p-1)/(S_q-1), p>q.                (2)

The positive alternative B_p=P_q+(S_p-S_q)F_v is useful. These identities follow from the unique longest embeddable prefix in the first lower block, or the first-failure word interpretation of B. Every coefficient of B is nonnegative, its constant coefficient is zero, and its leading coefficient is 1 at degree weight(v)+p. For p>max(v) its exponents p,p+1 have positive coefficients if v is nonempty (words (p),(1,p)); for the empty block B_p=S_p. The top two coefficients of B_p are positive for every p>=2, since the full host followed by p or p-1 is a first-failure extension.

Split recursively at each maximum q>=2; stop at empty blocks or blocks of ones. The leaves are exactly the original consecutive unit gaps, including zero gaps; their number is r=1+#nonunits. The depth is at most M-1. Each internal node has at least two children. Associate to a leaf of length a the bottom factor, with parent maximum p>=2,

    B_(p,a)(z)=z^(a+1)+(S_p(z)-z) H_a(z),
    H_a(z)=1+z+...+z^a.                                     (3)

For any subtree, write r_v for its leaf count and A_v for the sum of the unit-gap lengths in it. For p>max(v), the value B_p(v)(t) is at least the product of its leaf factors at any t with S_q(t)>1 for all q>=2 encountered, because B_p>=P_q by positivity. The same holds for P=B_m(w), which is already the root product. All quantities below use this tree; its order may be arbitrary.

## 3. Variable-scale estimates near tilt 1

Fix a sufficiently small eta>0, depending only on M. Require exp(-eta)>alpha_2, where alpha_j is the positive root S_j(alpha_j)=1. Every S_q-1 for 2<=q<=M is nonzero on a common closed annulus containing the circles |z|=t for exp(-eta)<=t<=exp(eta), with positive width around both extremes. Indeed its only zero inside or on the unit circle is alpha_q<1: (1-z)(1-S_q)=1-2z+z^(q+1) and Rouche on circles just below radius 1 show one interior zero, and |2z-1|=1 on the unit circle implies z=1, not a root of 1-S_q. Finiteness of q then gives the annulus. Consequently R and 1-R in (2) are analytic there, with exponentially decaying weighted Laurent coefficients, uniformly in t.

For t=exp(u) in this interval, define the effective leaf scale

    h_i=min(a_i+1,1/|u|) for u !=0; h_i=a_i+1 at u=0,
    s_v^2=sum_(leaves of v) h_i^2, H_v=max_i h_i,
    J_v=sum_i h_i, A_+=A_v if u>0 and 0 otherwise.

Take eta<1. Then every h_i>=1. For the entire tree denote the scales by s,H_t,J. The cap inequality

    min(L_i,c)/min(H,c) >= L_i/H (c>0, L_i<=H)              (4)

shows H_t/s <= H/S, uniformly for all t here. Its proof is the three cases c>=H, L_i<=c<H, c<L_i; no limiting assumption is needed.

For a nonnegative polynomial G, let X_G have t-tilted exponent law Pr(X_G=k)=t^k [z^k]G/G(t), and write D=t d/dt, kappa_j(G)=D^j log G(t). We prove, uniformly over all subtrees and p>max(v), with constants depending on M,eta,j only,

    B_p(v)(t) >= c H_v a0^(r_v-1) exp(max(u,0) A_v),
    B_p(v)(t) >= a0^r_v exp(max(u,0) A_v), a0>1,
    E |X_B-A_+|^j <= C_j J_v^j (j>=1),
    c s_v^2 <= kappa_2(B) <= C s_v^2,
    |kappa_j(B)| <= C_j sum_i h_i^j (j>=2),
    |E exp(i theta X_B)| <= (1+c s_v^2 theta^2)^(-1/2)
                                for -pi<=theta<=pi.         (5)

The cumulant bounds and characteristic bound also hold for the root product P, with the global scales.

### 3.1 Bottom factor

From (3) the law is a mixture: an exceptional exponent a+1 of weight t^(a+1), and j+Z for 0<=j<=a of weight (S_p(t)-t)t^j, with Z in {2,...,p} distributed by the corresponding positive monomials. The geometric sum gives

    B_(p,a)(t) comparable to h max(1,t^a).

If u<=0, B>=S_p(t)>=a0>1; if u>=0, B>=t^a(t+S_p(t)-t)=t^a S_p(t)>=a0 t^a. This proves both lower bounds. In the distance coordinate from the favored endpoint (j if u<=0, a-j if u>=0), each of the first floor(h/2)+1 integer points has probability at least c/h, and the k-th raw moment of the distance is O_k(h^k). These facts follow by comparison with the largest geometric weight when |u|(a+1)<=1, and by summing the geometric tail otherwise. The bounded extra shift and exceptional term preserve the moments about A_+ and all centered moments O_j(h^j). The variance is at least c h^2 for large h by two separated positive-mass distance intervals. For bounded h use two adjacent exponents with probabilities bounded below: if u<=0 use fixed exponents at the bottom (2,3 when a>=1, 1,2 when a=0); if u>0 use the top two. The normalization just proved guarantees these lower probabilities. Cumulants are finite polynomials in centered moments, so the first five estimates follow for a leaf.

For the Fourier estimate, the geometric sum and |1-t exp(i theta)|>=c|theta| on this compact interval give |phi(theta)|<=C/(h|theta|), using (3). For small y=h theta, symmetrization with an independent copy and 1-cos x>=x^2/2-x^4/24 give 1-|phi|^2>=c y^2, by the variance and fourth centered moment. At intermediate scaled frequencies eps<=|y|<=T there is a uniform gap below 1. For bounded h this follows from the adjacent atoms. Otherwise take a subsequence h->infinity, u->0, |u|h->lambda in [0,1] and (a+1)/h->b in [1,infinity]; b=infinity implies lambda=1. The geometric distance divided by h converges by Riemann sums and geometric tail domination to the density proportional to exp(-lambda x) on [0,b]. The exceptional term has mass O(1/h) and the bounded shifts disappear. This nondegenerate absolutely continuous law has characteristic modulus strictly less than 1 at each nonzero frequency (equality would require its support in a discrete progression). Subsequence compactness of y proves the claimed gap. Combining the small, intermediate and large ranges proves (5), decreasing c as necessary.

### 3.2 Supercritical internal conversion

Assume (5) for the children of an internal maximum q>=2. Write P_q=prod B_q(v_i). For brevity use r,A,J,H_t,s for this subtree. From (2), B_p(t)>=P_q(t), and B_p(t) is comparable to P_q(t) because R(t) is uniformly bounded and greater than 1. Thus the product of the leaf lower bounds gives the two lower bounds (5) for both P_q and B_p. For example use the h-bound for the largest leaf and the a0-bound for all others. Minkowski gives the shifted moment bound for the independent sum X_(P_q). The signed Laurent convolution identity is

    Pr(X_B=n)= (P_q(t)/B(t)) sum_j R_j t^j Pr(X_(P_q)=n-j)
                    +(1-R)_n t^n/B(t),                    (6)

with uniformly exponentially decaying weighted Laurent coefficients. Absolute values may be taken because the actual probability law on the left is nonnegative. The main term transfers the shifted moment bound with bounded additive shift moments. The residual is bounded by C_j(1+A_+^j)/B(t). If u<=0 this is bounded. If u>0 and no gap is capped, A<=J; if a gap is capped, H_t=1/u, and A^j exp(-u A)<=C_j H_t^j. In either case it is O(J^j), proving the shifted moment estimate for the next induction step. Constants remain uniform because depth is bounded.

For derivative bounds, put c_R=(R-1)/R. On the positive interval 0<c_R<1, with all fixed-order derivatives bounded. The exact logarithmic identity is

    log B_p = log R + log P_q + log(1-c_R/P_q).             (7)

For j>=0, differentiation of a reciprocal, or induction using D(P_q^-1)=-(D P_q/P_q)P_q^-1, bounds

    |D^j(c_R/P_q)| <= C_j (1+A_+ + J)^j/P_q(t)
                    <= C'_j exp(-c_1 r) H_t^(j-1).         (8)

To justify the last bound, use P_q>=c H_t a0^(r-1) exp(max(u,0)A), J<=r H_t and absorb powers of r into a smaller exponential. When u>0, either A<=r H_t because all gaps are uncapped, or A^j exp(-u A)<=C_j H_t^j as above. All constants are uniform. The j=0 bound follows directly. Since 1-c_R/P_q>=1-1/a0, differentiating the final logarithm in (7) expresses its j-th derivative as a finite sum of products of the derivatives in (8) divided by bounded-away-from-zero powers of 1-c_R/P_q. Each product of l>=1 positive-order derivatives has exponent H_t^(j-l) and exponential decay exp(-c_1 r l). Hence the correction to the sum of child cumulants is

    O_j(1+exp(-c_1 r) H_t^(j-1)).

For j>=2 this is O_j(sum h_i^j); induction on bounded depth gives the desired upper cumulant bounds. For the lower variance, the child variances sum to at least c s^2, and the correction is O(1+s), so the lower bound holds for large s. For bounded s, r and all h_i are bounded. Equation (2) and the leaf upper normalization give B(t)<=C t_+^A with a uniform C in this bounded-scale regime; the top degrees differ from A by a bounded amount because #nonunits=r-1 and max<=M. If u<=0 use the adjacent bottom exponents p,p+1 (or 1,2 for empty); if u>0 use the top two. Their probabilities are uniformly positive, giving the lower variance after changing the constant. This proves all cumulant estimates.

For the characteristic function, the child estimates multiply to at most (1+c s^2 theta^2)^(-1/2), using prod(1+x_i)>=1+sum x_i. Equation (2) gives |phi_B|<=C|phi_(P_q)|+C/P_q(t), uniformly on the full t-circle by the annulus. From the lower bounds, P_q(t)>=c' s because s<=sqrt(r)H_t and a0^(r-1)>=c sqrt(r). Thus at large y=s theta, |phi_B|<=C/|y|. At small y use the variance lower bound and fourth centered moment O(s^4) (kappa_4+3kappa_2^2). At intermediate eps<=|y|<=T, if s->infinity the analytic multiplier R(t exp(i theta))P_q(t)/B(t) has modulus tending to 1 uniformly there, and residual tends to 0; the product envelope gives a gap below 1. For bounded s the adjacent atoms give the gap. This proves (5). Induction is complete. For the root P all product estimates follow directly from the child estimates, including the variance and cumulant sums.

## 4. Gaussian limits with hierarchical Fourier pruning

Consider any sequence of hosts of maximum at most M with H/S->0. Along all tilts near 1, (4) gives H_t/s->0, and r->infinity. Write sigma^2=kappa_2(P), comparable to s^2. The centered standardized tilted P law tends to standard normal, uniformly in the subsequence sense. Indeed for each j>=3,

    |kappa_j(P)|/sigma^j <= C_j sum_i h_i^j /s^j
                         <= C_j (H_t/s)^(j-2) ->0.          (9)

The centered moment-cumulant polynomials give convergence of all moments to the Gaussian ones. Tightness follows from unit variance; uniform higher moments ensure every weak subsequential limit has those moments. The Gaussian is moment-determinate, so the weak limit is standard normal. This argument needs no uniform complex analytic disc at scale 1, which would fail for long unit runs.

For rank log-concavity we need integrability of scaled Fourier functions with the extra factor y^2, not merely weak convergence. The single-factor bound in (5) is insufficient when a large subtree contains most leaves. We prove a stronger global bound by expanding only finitely many large conversion nodes.

At the root P is a product. For any exposed internal subtree factor B_p(v) with s_v^2>s^2/16, expand (2) as

    phi_B(theta)=a_v(theta) prod_i phi_(B_q(v_i))(theta)+b_v(theta),
    |a_v|<=C, |b_v|<=C/P_q(t).

All constants are uniform on the annulus. At each depth at most 16 such large nodes exist (their leaf sets are disjoint), and depth<=M-1. Thus at most 16M conversions are expanded, independent of host length. Along the sequence H_t/s->0 all leaves eventually have scale squared <=s^2/16, so the main term ends at a frontier of factors with individual squared scales <=s^2/16, summing to s^2. Partition this frontier into eight groups with squared-scale sums >=s^2/16: greedily reach s^2/16 in each of the first seven groups (each then <=s^2/8), and use the remainder as the eighth. Within each group multiply (5), again using prod(1+x_i)>=1+sum x_i. The main term is bounded by C(1+c s^2 theta^2)^(-4), with a constant depending on M, not on the number of frontier factors.

Every term containing a residual b_v is negligible to arbitrarily high polynomial order. For an expanded node v, its leaves have total squared scale >s^2/16, while their largest squared scale is o(s^2). For any fixed K, eventually partition them into K groups each of squared-scale sum >=s^2/(32K), using the same greedy argument. The product of the bottom factors of any group is at least c times its quadratic scale: use the maximum h leaf and the other a0 factors, since max h times sqrt(group size) bounds that scale. By the positive leaf lower bound, P_q(t)>=c_K s^K. Hence each b_v is O_K(s^-K), and the number of expanded terms is bounded by 2^(16M). This also gives P(t)>=c_K s^K by grouping the full leaf set. We have proved along every such sequence, uniformly in near-one t,

    |phi_P(theta)| <= C(1+c s^2 theta^2)^(-4)+C_K s^-K,
                                 -pi<=theta<=pi.            (10)

The constants for a fixed K do not depend on the sequence; only how soon its ratio is small enough does. At scale y=sigma theta, the first term is integrable even multiplied by y^2, and the integrated second term with this weight is O(s^(3-K)) ->0 for K>3. This is the reason to prune only a bounded number of large nodes, rather than multiplying a fixed conversion constant at every node.

## 5. Same-saddle strict log-concavity

Let n be an integer with saddle t solving mu_P(t)=n, in the near-one interval. For l=-1,0,1 define

    I_l=t^(n+l) f_(n+l)/P(t).

The annulus permits coefficient integration with E(z)=1/(S_m(z)-1), F=(P-1)E. In Fourier form,

    I_l=(1/(2 pi)) int_(-pi)^pi e^(-i(n+l)theta)
                       (P(t e^(i theta))/P(t)-1/P(t))
                       E(t e^(i theta)) dtheta.             (11)

The residual -1/P(t) is negligible in all estimates by the arbitrary polynomial lower bound from Section 4. With y=sigma theta, the centered characteristic function tends to exp(-y^2/2) by (9), and the integrable moment control is (10). Along a further subsequence t->t_*, E(t_*)>0. Dominated convergence, including the vanishing residual integrals, gives

    sigma I_0 -> E(t_*)/sqrt(2 pi) =: C_*>0,
    sigma^2 (I_(+/-1)-I_0) -> 0,
    sigma^3 (I_1+I_(-1)-2I_0) -> -C_*.                    (12)

For the middle limit use sigma(e^(+/-i y/sigma)-1)->+/-i y and the odd Gaussian integral; for the last use sigma^2(2 cos(y/sigma)-2)->-y^2 and the Gaussian second moment. Absolute domination follows from |e^(ix)-1|<=|x| and |2 cos x-2|<=x^2. In particular no Edgeworth expansion with a nonuniform remainder is being assumed. The exact algebra

    I_0^2-I_(-1) I_1
      =-I_0(I_1+I_(-1)-2I_0)
       -(I_1-I_0)(I_(-1)-I_0)

shows that after multiplication by sigma^4 the limit is C_*^2>0. Since the exponential tilt cancels from the sign, f_n^2>f_(n-1) f_(n+1). The argument is uniform by contradiction along sequences and subsequences. Thus all integer saddles in the fixed near-one interval are eventually strictly log-concave whenever H/S->0.

## 6. Tilts bounded strictly above 1

We also need a right overlap at a fixed large t_R. The annulus in Section 3 cannot be extended across all possible complex roots of S_q-1 outside the unit circle. Instead use positive prefix expansion away from a small arc around the positive real point.

Fix any compact real interval I contained in (1,infinity), slightly enlarged within it. For any subtree v, factor out the entire deterministic unit-length exponent A_v, writing tilde B_p(z)=z^(-A_v) B_p(v)(z), tilde F_v(z)=z^(-A_v)F_v(z). At a leaf,

    tilde B_(p,a)(z)=z+(S_p(z)-z) sum_(j=0)^a z^(-j),
    tilde F_(1^a)(z)=sum_(j=0)^a z^(-j).

These form compact analytic families on neighborhoods of I: for a->infinity the sums converge uniformly to the infinite geometric series because |z|>1. On the positive interval tilde B>=S_p(t)>a0>1 uniformly. We prove by induction on maximum that every tilde B has a zero-free fixed local complex neighborhood z=t exp(v), |v|<eps, a consistent logarithm there, lower modulus >=exp(c r_v), and every fixed-order log derivative O_j(r_v). Constants depend only on I,M,j. For tilde F the derivative bounds hold too, and its positive real value is bounded below relative to tilde P whenever max(v)>=2. Here is the full induction. The child product tilde P inherits the log bounds and exponential lower modulus. For internal conversion,

    tilde B_p=R tilde P+(1-R)z^(-A_v),
    tilde F_v=(tilde P-z^(-A_v))/(S_q-1).

Near positive t, denominators nonzero, R nonzero, and |z^(-A_v)|<=1. The logarithmic corrections involving z^(-A_v)/tilde P are O(exp(-c r_v)) uniformly on a fixed smaller complex disc, so their fixed derivatives obey the same bound by Cauchy. The log R and log(S_q-1) derivatives are bounded. Thus for large r_v all log derivative bounds and exponential lower modulus of tilde B persist, decreasing c if needed. For bounded r_v there are only finitely many tree shapes and choices of nonunit capacities, and each leaf normalized analytic function has a compact family of possible limits (including a->infinity); also z^(-A_v) either is from a bounded finite set or tends uniformly to 0. The normalized polynomials form compact analytic families with positive real values bounded away from 0, by the exact positive lower bound tilde B>=a0^r_v and, for max(v)>=2, tilde F=tilde P(1-1/P)/(S_q-1). For unit leaves tilde F>=1. Shrinking the complex disc uniformly for this bounded-scale family establishes the claimed bounds, with a possibly smaller c. This completes the induction. Factoring out z^A changes only the first logarithmic derivative, so for j>=2 the original cumulants have the stated O_j(r_v) bounds.

Variance is at least c r_v for B and for F with max(v)>=2: the child-product variance has this lower bound, and the correction is O(1). For bounded r_v use the top two adjacent exponents, whose probabilities are bounded below by the compact normalized families and bounded nonunit weight. A nonempty leaf F_(1^a) has uniformly positive variance on I (top two atoms); F_empty is constant. Thus the variance comparison holds for P at the root. The small-angle centered log Taylor expansion, with fourth derivative O(r_v), yields |phi_B(theta)|<=exp(-c r_v theta^2) and the corresponding bound for nonempty nonunit F. For leaves use the same local argument, or adjacent atoms; empty F is constant.

For angles |theta|>=theta_0>0, prove by induction |phi_B|<=exp(-c r_v) and |phi_F|<=exp(-c(r_v-1)). Leaves use the uniform adjacent top atoms (empty F allowed). From (1),

    |F_v(z)|/P_q(t)
      <= sum_i [F_(v_i)(t)/B_q(v_i)(t)] |phi_(F_(v_i))|
                  prod_(j<i)|phi_(B_q(v_j))|
                  prod_(j>i) B_q(v_j)(t)^(-1).

The bracket is bounded by 1/(S_q(t)-1), and every omitted B_q(t)>=a0^r_j. Each summand is bounded by C exp(-c(r_v-1)), and the number of terms is <=r_v. Since F_v(t)/P_q(t) is uniformly bounded below for q>=2, this proves exponential damping for large r_v. For bounded r_v the adjacent top atoms give a uniform gap. The positive form B_p=P_q+(S_p-S_q)F_v transfers the far-angle damping to B by a convex combination (r_v>=2 here, so r_v-1>=r_v/2). No rational pole on the t-circle has been used. Induction completes the far-angle proof.

When H/S->0 we have r->infinity. Thus on I the variance of P is comparable to r and the normalized cumulants of order >=3 tend to zero; Gaussian convergence follows as in (9). The same-saddle integrals (11)-(12) hold using the rational identity only on the small arc. Outside it, the positive F damping gives an exponentially small relative integral, including the scaled finite-difference weights, since F(t)/P(t) bounded. On the small arc use exp(-c r theta^2) and the exponentially small 1/P(t). Hence strict rank LC is uniform also on every fixed compact tilt interval above 1.

## 7. Assembling the increasing, central and decreasing intervals

The left-slope theorem of [the nested-critical paper](nested-critical-eventual-agent56.md), Sections 2-6, is valid for **all** bounded alphabets including ones. For any fixed t_c in (alpha_m,1), every sufficiently long host is nondecreasing through floor(mu_P(t_c)). It treats all nested critical tilts, and the early region at alpha_m. Take exp(-eta)<t_c<1. Because the maximum bound is fixed, we may pass to subsequences of constant actual m in applying that result. The present near-one LC interval overlaps the increasing prefix by a number of ranks tending to infinity: integrate d mu_P/d log t=Var(X_P)>=c r between exp(-eta) and t_c.

For the right overlap we need a bound in r rather than total length. There is an exact coefficientwise upper bound

    P=B_m(w) <= S_m prod_(i=1)^r H_(a_i)
                         prod_(j=1)^(r-1) (1+S_(b_j)).     (13)

Indeed any embedded prefix word can be represented by the number of selected units in each unit gap (there are a_i+1 choices of count, not 2^a_i choices of positions) and the chosen letter or omission at each nonunit part. This product counts every such representation, hence at least the distinct prefixes. A first-failure extension adds a letter in [m], giving (13). The leading degree D_max=W+m and leading coefficient 1 are exact. At t>1 let D_def=D_max-X_P be the tilted deficit. By (13), t^D_max<=P(t), and the reverse geometric bound on each factor,

    E_t exp((log t)D_def/2)
       = t^(D_max/2) P(sqrt(t))/P(t)
       <= (1-1/sqrt(t))^(-2r).

Jensen yields E D_def <= [4 log(1/(1-1/sqrt(t)))/log t] r. Choose a fixed t_R>exp(eta) so large that the bracket is <1/4. The universal nonincreasing tail from Agent 2's [greedy interval decomposition](greedy-dilation-agent2.md) begins beyond floor(c_w), c_w=(W+ell-1)/2. Since W-ell>=r-1,

    D_max-c_w=(W-ell+1)/2+m >= r/2+m,
    mu_P(t_R)>c_w+r/4.

Furthermore integrate the lower variance bound on a compact tilt interval just above t_R to get D_max-mu_P(t_R)>=c r. Thus the saddle ranks in [exp(-eta),t_R] are within the actual support (with growing distance from its top and, similarly by integration below exp(-eta), its bottom) and reach beyond the universal decreasing tail for large r. Sections 5 and 6 give strict LC throughout this connecting interval, using a fixed overlap of the tilt intervals near and above 1. Therefore the consecutive coefficient ratios decrease on the central ranks; the nondecreasing left and nonincreasing right intervals allow at most one transition from positive to negative first differences. This proves eventual unimodality along any sequence with H/S->0. If the infimum of H/S over counterexamples with max<=M were zero, choose a sequence with ratio tending to zero; its r and length necessarily tend to infinity, a contradiction. Hence some delta_M>0 works for all hosts with ratio<delta_M. This proves Theorem A.

## 8. Exact dominant unit-run theorem

Choose a particular unit gap of length a. By permuting sibling lower blocks at every ancestor in the maximum-splitting tree (which preserves F by (1)), move it to the last child at every ancestor; it becomes a suffix of the host. For any rank n<=a, an embeddable word of weight n-1 has at most a-1 letters. Its greedy embedding cannot exhaust the final unit run, so appending a 1 is injective into rank n. Hence the coefficients increase through n=a (weakly).

There is also an exact polynomial decomposition, obtained by collapsing the other children at every ancestor into a host R_j separated by that ancestor's maximum q_j>=2. At each such node (1) becomes F_parent=F_(R_j)+B_(q_j)(R_j) F_child. Composing along the chosen path gives

    F_w=H_a G+Q,  G>=0, Q>=0 coefficientwise.               (14)

Here G is the product of the sibling defects, degree R=W-a, leading coefficient 1; if the host has a nonunit part then G(0)=0. Also Q=0 or deg Q<=R-2. To see the latter, start at the leaf with G=1,Q=0. Each ancestor multiplies G,Q by a positive defect of degree weight(R_j)+q_j and adds F_(R_j) to Q, whose degree is at least q_j lower than the new degree of G (indeed the difference is q_j plus the previous degree of G). Thus a gap of at least two persists. The degree of G is exactly the total omitted weight, because each step accounts for all other blocks plus the extra separating maximum.

For n>a the exact first difference from (14) is

    f_n-f_(n-1) = G_n-G_(n-a-1)+Q_n-Q_(n-1).

If a>=R, every n>a exceeds R, so this is nonpositive by support and G>=0. If a=R-1, at n=R it is G_R-G_0=1 (the Q terms vanish); at all n>R it is nonpositive. Combine with the initial monotonicity. This proves Theorem B. All-unit hosts have F=H_a directly.

## 9. Reproducibility and scope

[Exact Python replay](../sims/check_unit_runs56.py) uses the independent greedy first-letter recurrence and exact polynomial arithmetic from [check_nested_critical56.py](../sims/check_nested_critical56.py). It checks 5,761 hosts (all length<=6 over [4] plus 300 seeded hosts with long unit gaps), all their unit-gap decompositions (14) and compressed embedding bounds (13), 234 instances of the dominant-run criterion, and 505,000 integer cap inequalities (4). All PASS locally. [Lean scalar checks](../sims/UnitRuns56.lean), five declarations, strict Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only: cap inequality, same-saddle LC identity and tilt cancellation, exact dominant-tail and boundary signs. No full formalization of the analytic or embedding arguments.

Source: V. Vatter, *An Assortment of Problems in Permutation Patterns*, DMTCS 28:1 no.10 (30 Nov 2026), Conjecture 2.6 p.7, https://doi.org/10.46298/dmtcs.17543 and https://arxiv.org/abs/2602.16355. Rank is total weight in the principal generalized-subword downset, not length or ordinary subsequence order. Source scope and bounded recent-literature search in the preceding manuscript remain applicable; no independent external priority clearance. Earlier A2 all-order {1,m}, recursive-flat, greedy-tail and fixed-length results, A28 bounded-gap theorem, and the A56 two-valued/nested-critical results are credited. The new proof does not cover every host, and no verified-original count changes. Independent review requested, particularly the variable-scale cumulant correction, finite-depth pruning, and same-saddle derivative limits. The next central obstruction is a macroscopic unit-gap component for which H/S is bounded away from zero and the total-weight dominance criterion fails.
