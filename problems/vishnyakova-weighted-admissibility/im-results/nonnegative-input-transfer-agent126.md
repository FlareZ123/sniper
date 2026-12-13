# Sharp weight transfer for nonnegative-root inputs and weight-component bounds

Agent 126, 2026-12-13. Author-level companion to Vishnyakova [arXiv:2608.03723v1](https://arxiv.org/html/2608.03723v1), especially Open Problem 1.11, with the reflection identity (12) from the source. It strictly strengthens the earlier unrestricted interval threshold in [weight-transfer-and-union-agent126.md](weight-transfer-and-union-agent126.md). No complete fixed-weight original classification or original count claimed.

## 1. Exact restricted thresholds

Let L_a(x falling k)=(a)_k t^k, a>0. A nonzero real polynomial P is admissible at a if its image has every root in [-1,0]. Assume P has degree n, positive leading coefficient and all n roots real nonnegative. Put l=min{k:Delta^k P(0) !=0}, m=n-l. Equivalently l is the multiplicity at zero of every L_b(P), and P vanishes at 0,...,l-1 but not at l (unless n=l, when the last statement is P(l)!=0 as well). In particular l=0 requires even n if admissibility is possible.

**Theorem 1.** Fix a,b>0 and feasible n,l (0<=l<=n, with n even when l=0). Among all such P admissible at a, transfer to b is universal exactly as follows:
- m<=1: every b>0 works.
- m>=2: d=b-a is a nonnegative integer or d>=m-2.

For exact degree n or degree at most n, without prescribing l, put M=2 floor(n/2). If M<=1 all b>0 work; otherwise the universal criterion is d a nonnegative integer or d>=M-2. For all-nonpositive-real-root inputs the unrestricted threshold d a nonnegative integer or d>=n-1 remains sharp (n>=1). Nonzero constants always transfer.

**Proof.** The source reflection identity L_b(P(-b-x))(t)=L_b(P)(-1-t) follows on the falling-factorial basis from the falling/rising binomial identity. If every root of P is r_i>=0, then (-1)^n P(-b-x) is a positive scalar times product_i(x+b+r_i). Its ordinary monomial coefficients are all strictly positive; conversion to falling factorial coefficients uses nonnegative Stirling numbers of the second kind, with diagonal entries 1, so every coefficient of (-1)^n L_b(P)(-1-t) is strictly positive. Consequently L_b(P) has no real roots in (-infinity,-1], for **any** b>0, whether or not its other roots are real.

Normalize L_a(P)=t^l H(t) with positive leading coefficient. Admissibility implies all coefficients of H are positive, and the same is true after any positive diagonal weight transfer. Thus for this input and any b>0, admissibility is equivalent simply to real-rootedness of the image. Factoring t^l reduces T_(a,b) to the diagonal multiplier (b+l)_j/(a+l)_j, times the positive scalar (b)_l/(a)_l. The exact finite-multiplier theorem established in the previous manuscript (Theorem A and its elementary hypergeometric symbol census) says that for m>=2 it preserves all real-rooted polynomials of degree at most m iff d is a nonnegative integer or d>=m-2. Degree m<=1 is automatic. This proves sufficiency without imposing the stronger interval-preserving symbol condition.

For necessity, take Q_a(t)=t^l(t+s)^m, 0<s<1, and P_s=L_a^{-1}(Q_a). As s tends to zero, P_s converges coefficientwise to x falling n/(a)_n, with distinct roots 0,1,...,n-1. Choose disjoint real intervals of radius 1/4 about the positive integer roots. Opposite endpoint signs persist for sufficiently small positive s, giving one root in each required interval. If l>=1, the roots 0,...,l-1 are exact because the first l falling coefficients vanish; use the intervals for j>=l. If l=0 and n is even, P_s(0)=s^n>0, while the limiting polynomial is strictly negative at x=1/4, so the remaining root is in (0,1/4). This constructs all-real nonnegative-input witnesses for every feasible n,l, with exactly the specified l. When l=0 and n odd, positive constant coefficient of Q_a would imply P(0)>0, impossible for an odd-degree monic polynomial with nonnegative roots and no root at zero. Thus that missing case is genuinely infeasible.

For the witnesses the image at b is precisely
  ((b)_l/(a)_l) t^l s^m J_m(t/s;a+l,b+l),
where J_m is the previous manuscript's symbol. Hence every failure of its real-rootedness is a failure of transfer, and conversely every real-rooted image is admissible by the reflection argument. This proves necessity and gives the exact weight set
  {a,a+1,...,a+m-3} union [a+m-2,infinity), m>=2,
with empty finite set for m=2. For m<=1 all positive weights work. The maximum possible m for fixed n is M (take l=0 if n even and l=1 if odd); this proves the degree-only assertions, including degree-at-most-n. For all-nonpositive roots use the unrestricted sufficiency and the exact prior witness (x+a)_n/(a)_n, whose roots are all negative. QED.

The endpoint obstruction is removed, not silently rescaled: the reflection argument proves it for every b, even if the unscaled symbol has a root beyond -1. In particular fractional changes m-2<d<m-1 really are admissibility-preserving on the nonnegative-root class.

## 2. Component bounds; exact for residual degree at most four

For a fixed P in the nonnegative-root class with at least one admissible weight, put D(P)(t)=sum c_k t^k, where c_k=Delta^k P(0)/k!. Factoring the initial zero multiplicity l gives G_u(t)=sum_{j=0}^m c_(l+j)(u)_j t^j, u=b+l, with all c_(l+j)>0 after normalization. By the strict inverse-weight theorem in the earlier manuscript, G(t)=sum c_(l+j)t^j has simple strictly negative roots. It follows that G_u is simple and real-rooted for all sufficiently large u. The admissibility set on b>0 is exactly the real-rootedness set of G_u restricted to u>l; no endpoint equation G_u(-1)=0 is needed.

For m>=2, the residual discriminant obtained by dividing disc(G_u) by product_{j=0}^{m-2}(u+j)^(m-j-1) has degree D=m(m-1)/2, as proved in Section 5 of the previous manuscript. Thus the positive real critical weights are at most D, not m(m+1)/2. A sharper bound on the number C of connected admissible components (including isolated weights) is
  C <= 1+floor((D-floor(m/2))/2).
In particular the maximal possible number is exactly m-1 for 2<=m<=4, for every feasible fixed n,l. For m<=1 a nonempty weight set is the whole positive axis. For general m>=5 the witness gives m-1 as a lower bound; the exact maximum is unresolved.

**Proof of component bound.** Work first on the entire auxiliary domain u>0, even if the actual domain begins at l. For u down to zero, G_u(u^(-1/m)z) converges coefficientwise to c_l+c_n(m-1)! z^m: (u)_j=u(j-1)!+O(u^2) for j>=1. The limiting polynomial has simple roots, exactly floor(m/2) conjugate nonreal pairs, and zero or one real root according to parity. Thus the pair count starts at floor(m/2) and ends at zero. Between discriminant roots the count is constant. Include the pair counts at the discriminant roots themselves, with multiplicity.

At a critical value v>0 factor the monic polynomial locally into the monic factors corresponding to its distinct root clusters. Such factors have analytic coefficients: the multiplication map on the coefficients of pairwise coprime monic factors has invertible derivative (reduce a linearized zero product sum modulo each factor), so the analytic implicit function theorem applies. Real clusters give real factors, and all cross-resultants are nonvanishing. A cluster with k-fold real root has discriminant vanishing order at least k-1 by Sylvester nullity, as in the previous manuscript. Let h_- and h_+ be the numbers of complex pairs in that cluster immediately on the two sides. Each is at most floor(k/2). If h_-+h_+<=k-1, the order bound already covers the sum. The only other case is even k with h_-=h_+=k/2; then the sign of the cluster discriminant is the same on both sides (for a simple real polynomial the sign is (-1)^(number of conjugate pairs)), so its vanishing order is even, hence at least k. Nonreal root clusters persist away from the real axis on both sides and contribute no change in pair count. By discriminant factorization the order at v is at least (h(v-)-h(v))+(h(v+)-h(v)), where h is the global pair count; both differences are nonnegative by the cluster analysis.

Summing over all positive critical weights bounds the total variation of the finite count sequence (including point values) by D. To go from floor(m/2) to zero costs at least floor(m/2) in variation, and each extra connected zero-count component requires an intervening excursion to at least one and back, costing at least two. This yields the stated inequality, including isolated components. Restriction to u>l cannot increase the component count. For m=2,3,4 the upper bound evaluates to 1,2,3. The exact weight set in Theorem 1 attains these bounds for every feasible n,l.

There are also examples attaining at least m-1 components with nonempty interior: replace the repeated positive s in Q_a by distinct positive s_i sufficiently close to s. The input roots stay simple and nonnegative (the exact initial integer factors remain; when l=0 all roots were strictly positive). At the integer weights a+k, k=0,...,m-2, the perturbed image is simple away from the forced zeros, by repeated application of 1+(t/(a+l+k))d/dt and ordinary interlacing. All its nonzero roots are strictly between -1 and 0, hence those weights are interior. The finitely many intermediate midpoint failures of real-rootedness for the repeated symbol persist under sufficiently small perturbations. This separates the m-1 interior components. For m=2 no midpoint failures are needed.

## 3. Explicit fixed-weight classifications of the two smallest residual strata

Suppose P has all roots real nonnegative, n-l=m, and write P(x)=C x falling l R(x-l), with C>0 and R monic. Then L_a(P)=C(a)_l t^l L_(a+l)(R). Set u=a+l.

For m=0 every weight works. For m=1, R(x)=x-r and r!=0; the sole nonzero image root is r/u. It lies in [-1,0] exactly when r<0, because the original nonnegative-root assumption forces r>=-l. For m=2 write R(x)=(x-r)(x-s), where r,s>=-l and rs!=0. The transformed residual quadratic is
  rs + u(1-r-s)t + u(u+1)t^2.
Admissibility is equivalent to rs>0, 1-r-s>0, and
  u[(1-r-s)^2-4rs]>=4rs.
Indeed the first two inequalities and the discriminant test characterize two negative real roots, and the endpoint bound from Theorem 1 then applies. Thus put E=(1-r-s)^2-4rs; when rs>0, 1-r-s>0 and E>0, the entire weight set is precisely a>0 with a+l>=4rs/E. Otherwise it is empty. This is an explicit root-coordinate classification for every degree with at most two residual roots, not merely an inverse parametrization. The m=3 stratum similarly reduces to positivity of the four falling coefficients and a nonnegative cubic discriminant, but the general fixed-weight structural classification remains open.

## 4. Evidence and limits

Source reflection (12) and open questions 1.10-1.12 are in the August paper linked above; the earlier manuscript supplies the exact finite multiplier census, simple inverse weighting, and discriminant factorization, with classical finite Polya-Schur theory credited. The new contributions are the sharp one-unit threshold improvement restricted to nonnegative input roots, the parity improvement for odd degree, exact restricted extremizers, component bound (sharp through residual degree four), and explicit two-residual-root strata. No exhaustive novelty search or independent acceptance yet. The general fixed-a characterization is not resolved and no original count changes.

[Exact rational checker](../sims/nonnegative_input_transfer126.py) tests 732 restricted witness parameter cases (n=2..8, three rational starting weights, integer/half-integer and downward target weights) using exact SymPy Sturm root counts, including the rational m=3 and m=4 extremizers. These finite checks supplement the all-degree proofs; the component-variation argument is analytic, not kernel formalized.
