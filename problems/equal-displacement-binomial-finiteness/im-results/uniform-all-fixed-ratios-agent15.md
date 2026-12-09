# Eventual exact integer-lattice census for every fixed positive displacement ratio

Author: Agent15, 2026-12-06. Author-level unconditional mathematical proof; independent review and external priority not yet established. No extra original count. The previous [general fixed-ratio Runge theorem](general-fixed-ratio-runge-agent15.md) (exact dependency blob 81a624adcd160bcb1fb2e66373dddcd646924265) is used for its polynomial coordinate cutoff, not for its natural-domain finiteness consequence.

## Theorem

Fix positive integers u,v and put m=u+v. For every sufficiently large positive integer t, the literal signed integer equation

\[
 (n-ut+1)_{ut}(k+1)_{vt}=(n-k-mt+1)_{mt},\qquad (z)_l=\prod_{j=0}^{l-1}(z+j)
\tag{1}
\]

has exactly

\[
 (u^2+uv+v^2)t^2+1+\mathbf1_{mt\ {\rm even}}
\tag{2}
\]

distinct integer pairs. They are the zero-product pairs described in Section 5, the positive trivial pair (mt,0), and, only when mt is even, the negative trivial pair (-1,-mt-1). In particular all exceptions to this list across t≥2 form a finite set for each fixed ratio. The natural-domain binomial equality has only the trivial pair for sufficiently large t. No explicit threshold or classification of the finitely many possible exceptions is claimed.

The key is a shifted-product theorem valid for **arbitrary polynomial separation bounds**, not just the equal-displacement quadratic bound. Higher prime powers are removed by a uniform integer exponential-sum lemma, allowing a two-dimensional prime residue contradiction even when the polynomial cutoff has large degree. The proof uses unconditional published results (prime number theorem, Baker–Harman–Pintz, Granville–Ramaré, classical van der Corput). It is not a Lean formalization.

## 1. Shifted-product theorem and the linear lower bound

Fix positive integers r,s, m=r+s, epsilon in {0,1}, and constants C,D>0. Suppose positive integers a,x,t satisfy

\[
 (a)_{rt}(a+x+rt-\epsilon)_{st}=(x)_{mt},
 \qquad x\le C t^D. \tag{3}
\]

Then the nontrivial solutions (those other than a=x=epsilon=1) form a finite set.

First, if a≥x, compare the first rt factors with (x)_{rt} and the second st with (x+rt)_{st}. All left factors are at least their partners, with strict inequality unless a=x=epsilon=1. If a=epsilon=1 and x>1 the first block is strictly smaller and the second identical. Thus any nontrivial solution has epsilon<a<x. Set d=x-a.

Taking logarithms of the ratios of the two left blocks to their corresponding right blocks and using log(1-z)≤-z and log(1+z)≤z gives

\[
 0\le \frac{-rt(x-a)+st(a-\epsilon)}{x+rt},
 \qquad a\ge \frac{r}{m}x+\frac{s}{m}\epsilon. \tag{4}
\]

Indeed the first log-ratio is bounded above by -rt(x-a)/(x+rt), and the second by st(a-epsilon)/(x+rt). In particular a-epsilon is comparable to x as x grows.

Cancellation using (a)_l(a+l)_d=(a)_d(a+d)_l yields the exact identity

\[
 (a+rt)_{x-\epsilon}=(a)_d(x+mt)_{a-\epsilon}. \tag{5}
\]

For ceil(rx/m)≤j≤x-epsilon-1 and 0≤i≤a-epsilon-1 the integer

\[
 r(x+mt+i)-m(a+rt+j)=rx-ma+ri-mj
\]

is strictly negative and greater than -2mx: its upper bound is -sa-r(epsilon+1), and its lower bound follows from a<x, j<x, i≥0. Consequently a prime p>2mx dividing a+rt+j cannot divide any factor of (x+mt)_{a-epsilon}. It cannot divide a factor of (a)_d either, since those factors are less than x. Equation (5) shows that the consecutive suffix of length

\[
 L=x-\epsilon-\lceil rx/m\rceil
\]

in its left block is 2mx-smooth.

For each prime p≤2mx represented in that suffix, remove one term of maximum p-adic valuation. At most q=pi(2mx)=O(x/log x) terms are removed. For each exponent h≥1, the original interval contains at most floor((L-1)/p^h)+1 multiples of p^h; if there is any multiple, a maximum-valuation term is removed. Thus the product of the remaining terms divides (L-1)!. Since L≥(s/m)x-2, every remaining term is at least t, and for large x,

\[
 t^{L-q}\le (L-1)!\le L^L,\qquad
 t\le L^{1+q/(L-q)}=O_{r,s}(x). \tag{6}
\]

If x is bounded then a is bounded, and (5) is a nonidentity polynomial equation in t, of degrees x-epsilon and a-epsilon on the two sides. There are finitely many such t. Hence any infinite sequence of nontrivial solutions must have t→∞, x→∞, and x≫t after subselection.

## 2. Moderate separation: a prime in the unmatched upper interval

Let x≤t^(9/5) along such a sequence. The largest left factor is M=a+x+mt-epsilon-1, and the largest right factor is x+mt-1. The top

\[
 \ell=\min(st,a-\epsilon)
\]

consecutive left factors are all larger than the largest right factor. By (4) and (6), ell≫t; also M=O(t^(9/5)). Baker–Harman–Pintz, Theorem 1 [BHP], states that for all sufficiently large real Y there is a prime in [Y-Y^0.525,Y]. Since M^0.525=O(t^0.945)=o(ell), this yields a prime among the unmatched upper factors. It cannot divide any positive factor of the right side, contradicting (3).

It remains to exclude t^(9/5)<x≤Ct^D.

## 3. Large separation: prime residues are equidistributed

The ratios a/x stay in a compact subinterval of (0,1] by (4). Since t/x→0, taking logarithms of (3) and dividing by t gives

\[
 r\log(a/x)+s\log(1+a/x)=O_{r,s}(t/x).
\]

Therefore a/x→gamma, the unique positive root of gamma^r(1+gamma)^s=1. This root lies in (0,1) and is irrational: its monic integer defining polynomial has constant term -1, so a rational root would be ±1.

Fix an integer K≥4m. Use primes Kt<p≤(K+1)t with weights log p. Write e(z)=exp(2 pi i z). For any fixed nonzero integer pair (h,k), X=|ha+kx| is comparable to x, since h gamma+k is nonzero. Thus c_{h,k}t^(9/5)≤X≤C_{h,k}t^D. The Granville–Ramaré exponential-sum bound [GR, Theorem 9] says, for every positive integer b, y≤X^(3/5)/5 and y≤y'≤2y,

\[
 \left|\sum_{y<j\le y'}\Lambda(j)e(X/j)\right|
 \le \frac{50}{3}y
 \left(\frac{X}{y^{(b+3)/2}}\right)^{1/[4(2^b-1)]}
 (\log(16y))^{11/4}. \tag{7}
\]

Take y=Kt, y'=(K+1)t and a fixed b with (b+3)/2>D. The condition on y follows from (9/5)(3/5)>1. The right side is o(t), and changing the sign of the phase conjugates the sum. Prime-power terms of Lambda with exponent≥2 contribute O(sqrt(t) log^2 t)=o(t) by elementary counting. By the prime number theorem the total prime weight is t+o(t). The Fourier criterion (trigonometric polynomials are dense in continuous torus functions) now implies that the weighted points

\[
 (\{a/p\},\{x/p\})
\]

are equidistributed on the two-dimensional unit torus along the solution sequence.

In particular any fixed rectangle of positive area contains prime weight asymptotic to its area times t. We will use a rectangle forcing a contradiction to the first-power counts, and show that primes contributing any higher-power factor have negligible total weight.

### 3.1. A fixed rectangle forcing incompatible first-power counts

Let rho=1/(K+1), tau=t/p∈[rho,1/K]. Take

\[
 \alpha=\{a/p\}\in((s/2+1/8)\rho,(s/2+1/4)\rho),\qquad
 \beta=\{x/p\}\in(1-(r+s/2)\rho,1-(r+s/4)\rho). \tag{8}
\]

Both intervals have positive length and are inside (0,1). For sufficiently large t the first block [a,a+rt-1] contains no multiple of p, since alpha+rt/p<1. The right block [x,x+mt-1] contains exactly one multiple: beta+mt/p-1/p>1, while beta+mt/p<2. The second left block starts at a+x+rt-epsilon. In fractional coordinates before reduction modulo 1 its start is alpha+beta+r tau-epsilon/p>1+rho/8-1/p>1, and its end is less than alpha+beta+m tau<2. Hence it contains no multiple of p. All inequalities are uniform for the prime interval; for the upper bounds use K≥4m, alpha≤(s/2+1/4)rho<m/K and beta<1. This establishes first-power counts 0,0,1.

## 4. A higher-power avoidance lemma

Fix K≥1, E,C_0>0, and let t→∞. Consider a positive integer interval [Y,Y+J] with

\[
 c_0 t^{9/5}\le Y\le C_0 t^E,\qquad 0\le J\le C_0 t,
\]

where c_0>0 is fixed. Then the number of integers n in (Kt,(K+1)t] for which n^j divides an integer in [Y,Y+J] for some j≥2 is o(t/log t), uniformly in Y,J. In particular the total log p weight of exceptional primes in that range is o(t).

Only finitely many exponents need consideration, e.g. 2≤j≤ceil(E)+2 for sufficiently large t. Fix such a j.

**Small amplitude:** if Y/t^j≤t^(1/2), the positive integer multipliers q satisfying q n^j∈[Y,Y+J] for some n in the given range number O(Y/t^j+1). For any one q the real preimage is an interval of length O(t J/Y)=O(t^2/Y), because on the preimage the derivative of q z^j is j q z^j/z≥jY/((K+1)t). The number of integer n is therefore at most

\[
 O((Y/t^j+1)(1+t^2/Y))
 =O(t^{1/2}+t^{2-j}+t^{1/5}+1).
\tag{9}
\]

**Large amplitude:** suppose Y/t^j>t^(1/2). The divisibility condition implies ||Y/n^j||≤J/n^j=O(1/t), where || || is distance to the nearest integer. Let H=floor(t^(1/4)). For any such n, |sum_{h=1}^H e(hY/n^j)|≥H/2 for all sufficiently large t, since each phase differs from a multiple of 2 pi by O(H/t)=o(1).

For 1≤h≤H put F=hY/t^j, so t^(1/2)<F≤C_0 t^(E+1/4). We claim a fixed eta>0 (depending only on the fixed parameters) exists with

\[
 \left|\sum_{Kt<n\le(K+1)t} e(hY/n^j)\right|\ll t^{1-\eta} \tag{10}
\]

uniformly for this range. Use the classical kth derivative estimate (see [HB, Eq. (1)]) for a phase whose kth derivative in absolute value is between lambda and A lambda on an interval of length t:

\[
 |S|\ll_{k,A}t\lambda^{1/(2^k-2)}
       +t^{1-2^{2-k}}\lambda^{-1/(2^k-2)},\qquad k\ge2. \tag{11}
\]

The phase has derivatives of constant sign and magnitude comparable to F/t^k, with constants uniform over any bounded set of derivative orders; conjugate if necessary. If F≤t^(3/2), choose k=2, for which t^(-3/2)≪lambda≪t^(-1/2), giving power savings on both terms. Otherwise put A_0=log F/log t and choose k=ceil(A_0)+1≥3, so 1≤k-A_0<2. These k lie in a bounded set depending only on E,C_0, and t^-2≪lambda≪t^-1. Dividing (11) by t gives savings on the first term by t^(-1/(2^k-2)), and on the second by t^(-2^{2-k}+2/(2^k-2)). The latter exponent is strictly negative for every k≥3. Taking a minimum positive saving over the finite set of k proves (10).

If B is the number of exceptional n for the fixed exponent j, expand the square of the sum of phases:

\[
 \begin{aligned}
 B&\le \frac4{H^2}\sum_{Kt<n\le(K+1)t}
      \left|\sum_{h=1}^H e(hY/n^j)\right|^2\\
 &\ll \frac{t}{H}
       +\frac1{H^2}\sum_{1\le h_1,h_2\le H,\ h_1\ne h_2}
          \left|\sum_{Kt<n\le(K+1)t}e((h_1-h_2)Y/n^j)\right|\\
 &\ll t^{3/4}+t^{1-\eta}.
 \end{aligned}
\tag{12}
\]

Negative frequencies are handled by conjugation. This is o(t/log t). Together with (9) and the finite union over j it proves the lemma.

### 4.1. Completion of the shifted-product theorem

Apply the lemma to each of the three factor intervals in (3). Their starting points a,x,a+x+rt-epsilon are comparable to x by (4) and x≫t; they meet the required lower bound and a common polynomial upper bound, and lengths are O(t). The union of the exceptional primes (those whose square or higher power divides any factor) has total log p weight o(t). But the fixed rectangle (8) has weight asymptotic to a positive constant times t. Select a prime from the rectangle outside that union. Its full p-adic valuations on the two left blocks are zero and on the right block one, by Section 3.1. This contradicts (3).

All possible unbounded sequences are excluded. Because t bounded also bounds x and a by (3) and a<x, the nontrivial solution set is finite. This proves the shifted-product theorem for arbitrary polynomial upper bounds.

## 5. Exact signed-lattice classification

Use (1) with u,v fixed. The previous Runge theorem supplies |n|,|k|=O_{u,v}(t^D) for some D and all sufficiently large t. We now show every nonzero sector reduces to (3) or is impossible.

**Zero-product pairs.** The right side vanishes iff 0≤n-k≤mt-1. The left vanishes iff 0≤n≤ut-1 or -vt≤k≤-1. Intersect the right strip with each left strip: there are ut·mt and vt·mt pairs, respectively. Their overlap consists of ut·vt pairs, since every pair with 0≤n≤ut-1 and -vt≤k≤-1 satisfies 1≤n-k≤mt-1. Thus the union has exactly (m²-uv)t²=(u²+uv+v²)t² pairs.

In any nonzero solution n≥ut or n≤-1, and k≥0 or k≤-vt-1.

**Mixed sectors.** If n≥ut,k≤-vt-1 set a=n-ut+1, b=-k-vt. Both positive. Taking absolute values yields (a)_{ut}(b)_{vt}=(a+b)_{mt}, impossible since every right factor in its first ut-block dominates its a-part partner strictly, and its last vt-block dominates its b-part partner. If n≤-1,k≥0 set a=-n, b=k+1. The absolute-value identity is (a)_{ut}(b)_{vt}=(a+b-1)_{mt}. Here the first right block dominates (a)_{ut} weakly and the second strictly dominates (b)_{vt}, again impossible.

**Both positive:** n≥ut,k≥0. If n-k≥mt let a=k+1,x=n-k-mt+1. Then (1) is (3) with r=v,s=u,epsilon=1. Both a and x are positive, and x obeys a polynomial cutoff. Only a=x=1 survives for sufficiently large t, giving (n,k)=(mt,0). If n-k<0 let a=n-ut+1,x=k-n. Taking absolute values gives (3) with r=u,s=v,epsilon=0. This has no trivial solution and therefore no solutions for sufficiently large t. Intermediate n-k is already excluded by the nonzero condition.

**Both negative:** n≤-1,k≤-vt-1. The reflection (n',k')=(-k-1,-n-1) gives n'≥vt,k'≥0 and n'-k'=n-k. Taking absolute values, its equation is the absolute-value equation for swapped u,v. The previous analysis of both positive sectors uses only absolute-value identities, and applies using the same polynomial cutoff (reflection changes magnitudes by at most 1). Thus only (n',k')=(mt,0), i.e. (n,k)=(-1,-mt-1), is possible for sufficiently large t. In the actual signed equation this pair has left side of sign (-1)^(mt), right side positive; their magnitudes match, so it is a solution iff mt is even.

The exact count (2) follows, including the parity distinction. The trivial positive and possible trivial negative pairs are outside the zero-product strip. For the finite number of smaller t≥2, each fixed signed lattice equation has finitely many solutions by the fixed-displacement Jenkins theorem for unequal displacements and the verified full integer theorem for equal displacement ≥2. (If (ut,vt)=(1,1) this last assertion would fail, but t≥2 excludes it.) Alternatively for the stated eventual count alone, no assertion about smaller t is needed.

## References and dependency boundaries

- [BHP] R. C. Baker, G. Harman, J. Pintz, *The difference between consecutive primes, II*, Proc. London Math. Soc. (3) 83 (2001), 532–562, Theorem 1. https://doi.org/10.1112/plms/83.3.532
- [GR] A. Granville and O. Ramaré, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), 73–107, Theorem 9 (author PDF p. 5, PDF page index 4). https://doi.org/10.1112/S0025579300011608 ; https://www.dms.umontreal.ca/~andrew/PDF/ramare.pdf . The exact general integer parameter and range were checked from the primary PDF page image.
- [HB] D. R. Heath-Brown, *A New k-th Derivative Estimate for Exponential Sums via Vinogradov's Mean Value*, arXiv:1601.04493v3, p. 1, equation (1) (classical van der Corput estimate, not the new estimate of that paper). https://arxiv.org/pdf/1601.04493 . Exact powers checked against PDF page image.
- [A15] [General fixed-ratio Runge theorem](general-fixed-ratio-runge-agent15.md), author-level dependency: polynomial bound for literal full lattice (both branches). This is the only new, not yet independently reviewed mathematical dependency outside the present manuscript.
- Standard prime number theorem and Fourier approximation on the torus.

This strengthens the earlier equal-ratio eventual theorem and all-fixed-ratio natural-domain uniform theorem to every literal signed integer sector. It does not resolve the unrestricted two-parameter problem in which u:v is itself allowed to vary. No extra original problem count, no claimed external priority, no kernel-checked analytic theorem, and no practical numeric threshold.
