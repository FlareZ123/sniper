# Q10.6 extension: the exact continuation half-plane for every singleton-plus-common-edge hypergraph

Agent123, 2026-12-13. Author-level companion to [the two-vertex proof](two-vertex-global-agent123.md). This completes both Q10.6 questions for an unbounded-size class, not arbitrary hypergraphs. Independent review requested.

## Theorem

Let H have any finite vertex set. Its nonempty edge supports are allowed to be singletons (with multiplicities a_i>=0) and the entire vertex set (multiplicity c>=0). Empty edges have no effect. If there are at most one positive singleton multiplicity, the supports form a staircase and the global incidence ask zeta function is meromorphic throughout C (prior Rossmann–Voll Proposition 5.10).

Otherwise write a<=b for the two smallest **positive** singleton multiplicities (including repetitions), and j for the number of vertices having zero singleton multiplicity. For every fixed number field K,
\[
\boxed{\alpha(H)=1+\max(0,j-c),\qquad
\delta_{\max}(H)=a+\min(1,(b-a)/2)+\max(0,c-j).}
\]
The open right half-plane Re s>alpha(H)-delta_max(H) is maximal for meromorphic continuation to a right half-plane. In particular all-plane continuation is equivalent to staircase within this class, and the maximum is individually sharp for every K. For a,b>0 on two vertices this specializes to the earlier exact theorem.

Source: Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, arXiv:1908.09589v2, Q10.6, https://torossmann.github.io/files/cico.pdf, PDF page index 110. Their question asks for the largest field-independent delta and all-plane continuation; it is not restricted to this class. Text source matched; independent priority and review pending.

## 1. Reduction to all-positive disjoint private edges

Put x=q^{-1} and u=1-x. For a vertex with singleton multiplicity a_i and r_i=a_i-1, the contribution to the local mean at level k is
\[
C_i(k)=1+u\sum_{b=1}^k x^{r_i b}.
\]
This follows from the actual height profile: the incidence image has length a_i b, while the number of vectors of height b>0 is (q-1)q^{b-1}. When there are no common edges the level coefficient is C(k)=product_i C_i(k). This independent profile sum and its finite geometric identity are proved in Lean for arbitrary list size and k.

A zero singleton multiplicity contributes exactly q^k, by summing the geometric series for r_i=-1. If W_+(X,T) is the local generating function for the m>=2 positive coordinates, the no-common-edge function is W_+(X,X^j T). Adding c full-support edges multiplies a profile of maximal height l by q^{-cl}. Since the difference C(k)-C(k-1) sums precisely the profiles of maximal height k (with C(-1)=0), we get the exact generating function relation
\[
W_H(X,T)=\frac{1-X^{-c}T}{1-T}W_+(X,X^{j-c}T).
\]
Consequently the global function is
\[
 Z_H(s)=\frac{\zeta_K(s)}{\zeta_K(s+c)}Z_+(s+c-j).
\]
Multiplication by the displayed nonzero globally meromorphic ratio cannot alter local continuation across any given point. For positive coordinates C(k) is between 1 and (k+1)^m. Thus Z_+ converges absolutely for Re s>1 and diverges at real s=1 by the prime ideal theorem (local first coefficient at least 1), so alpha_+=1. If c=0 the zeta quotient cancels, giving alpha(H)=1+j. If c>0, the quotient and Z_+ both converge for s>max(1,1+j-c); at the larger of those two endpoints either numerator zeta or Z_+ diverges and the other is bounded below by a positive constant, while denominator zeta is finite positive. Therefore alpha(H)=1+max(0,j-c), using nonnegative Dirichlet coefficients. It remains to prove
\[
\beta_+=1-a-\min(1,(b-a)/2)
\]
is the exact left endpoint of the maximal continuation half-plane of Z_+ for every K.

## 2. A polynomial numerator and its Newton faces

Relabel positive coordinates so 0<=r_1<=r_2<=... and put r=r_1, d=r_2-r_1, h_i=x^{r_i}. Denote by m0 the number of r_i=0. For r_i>0,
\[
 C_i(k)=A_i-B_i h_i^k,\quad
 A_i=\frac{1-xh_i}{1-h_i},\quad
 B_i=\frac{u h_i}{1-h_i},\quad A_i-B_i=1.
\]
For r_i=0, C_i(k)=1+uk. Expanding the product shows W_+(T)=sum_k C(k)T^k has denominators among (1-x^gT)^{m0+1}, where g ranges over distinct subset sums of the positive r_i (including 0). Let D be the product of those factors, each to power m0+1. Then N=D W_+ is a polynomial in T with coefficients in Z[x,x^{-1}], and N(x,0)=1. To justify integrality: the valuation-layer chain expression has denominator D_full=product_{S subseteq [m]}(1-x^{sum_{i in S}r_i}T) and numerator in Z[x,T]. Each g occurs at least 2^{m0} times in D_full, which is at least m0+1, so D divides D_full. The geometric/polynomial coefficient expansion above shows D W_+ is polynomial over Q(x); dividing the chain numerator by D_full/D over the Laurent coefficient ring is exact because each binomial has a Laurent-unit leading coefficient. This proves the claimed integer Laurent coefficient statement. The Euler product of D^{-1} is a finite shifted Dedekind-zeta product, irrelevant to the exact continuation endpoint.

For a proposed slope beta=-e, substitute T=x^{-e}Z in N and let x tend to zero positively. A finite polynomial limit implies all exponents of x in this Laurent/Puiseux polynomial are nonnegative: otherwise the first negative exponent has a nonzero polynomial coefficient in Z and blows up at generic Z. The constant-in-x face is that limit. If nonconstant, beta is exactly the maximum original X-exponent/T-degree. The continuation lemma of [the two-vertex proof, section 2](two-vertex-global-agent123.md) then gives meromorphic continuation to Re s>beta and expresses the product as a holomorphic residual times finitely many zeta_K(Bs-A)^e. Recall that all canonical exponent pairs obey A<=B beta, and the factors of exact slope beta are those of the face polynomial. We derive the following complete face list:
\[
\begin{array}{c|c|c}
\text{case}&e&\text{face of }N(x,x^{-e}Z)\\
r_1=r_2=0&0&A_m(Z)\ (m=\#\{i:r_i=0\})\\
r_1=r_2>0&r&1+(m-1)Z\ (m=\#\{i:r_i=r\})\\
d=1&r+1/2&1-MZ^2\\
d=2&r+1&1-Z-MZ^2\\
d>=3&r+1&1-Z,
\end{array}
\]
where M is the multiplicity of the second-smallest r_i in the unique-minimum cases and A_m is the ordinary Eulerian numerator defined by sum_{k>=0}(k+1)^m Z^k=A_m(Z)/(1-Z)^{m+1}.

### 2.1 Repeated minimum

When r=0 occurs m>=2 times, the remaining coordinates tend to C_i(k)=1 for each fixed k as x->0. D tends to (1-Z)^{m+1} at T=Z. The numerator limit is A_m. One can verify the polynomial limit directly coefficientwise from N=D W_+ (finite degree uniformly bounded).

When r>0 occurs m>=2 times, the subset expansion writes W_+=sum_S c_S/(1-x^{g_S}T), g_S=sum_{i in S}r_i, where c_S=product_{i in S}(-B_i) product_{i notin S}A_i. We have c_empty->1, c_S=O(x^{g_S}), and c_{\{i\}}~ -x^r for each of the m minimum singletons. At T=x^{-r}Z, multiply by (1-T)(1-x^rT). The empty term tends to 1-Z; each minimum singleton term tends to Z; all other terms tend to zero since g_S>r. All other factors of D tend to 1. Thus the face is 1+(m-1)Z.

### 2.2 Unique minimum: exact asymptotics, including the delicate cyclotomic faces

Write W_rest for the remaining positive coordinates and Phi(T)=(1-T)W_rest(T). The rest has h_i<=H=x^{r_2} with H->0. Its coefficient sequence C_rest(k) is a product of coordinates, each equal to 1+O(H) uniformly in k. Telescoping the product difference gives
\[
 C_{\rm rest}(k)-C_{\rm rest}(k-1)
 =u\sum_{i>1} h_i^k(1+O(H)),\qquad k>=1.
\]
Here each summand's multiplier is a product of coordinate values at k and k-1, hence its error is uniform. It follows for H|T|<1 that
\[
\begin{split}
 \Phi(T)-1&=u\sum_{i>1}\frac{h_iT}{1-h_iT}
  +O\left(H\sum_{i>1}\frac{h_i|T|}{1-h_i|T|}\right),\\
 \Phi'(T)&=u\sum_{i>1}\frac{h_i}{(1-h_iT)^2}
  +O\left(H\sum_{i>1}\frac{h_i}{(1-h_i|T|)^2}\right).
\end{split}
\]
The profile identity, geometric formula, and exact product telescoping are kernel-checked.

If r>0, W_+=A_1 W_rest(T)-B_1 W_rest(h_1T). Thus K=(1-T)(1-h_1T)W_+ satisfies the exact Lean-checked transform
\[
K=1-xh_1T+
 A_1(1-h_1T)(\Phi(T)-1)-B_1(1-T)(\Phi(h_1T)-1).
\]
If r=0, W_+=W_rest(T)+uT W_rest'(T), and K=(1-T)^2 W_+ satisfies the exact transform
\[
K=(1-xT)\Phi(T)+uT(1-T)\Phi'(T).
\]
In each case N is K times the remaining denominator factors, which tend to 1 at the proposed scale T=x^{-r-f} Z, f=min(1,d/2), because all remaining nonzero subset sums are >=r_2>r+f. (For r=0 the remaining poles have powers two.) With this substitution, h_1T=x^{-f}Z, H T=x^{d-f} Z. The rest-tail expansions imply that the dominant cross term is -M x^{d-2f} Z^2, while the single-minimum term is 1-x^{1-f}Z. In the r>0 transform the last term is smaller by at least x^r, and A_1=1+O(x^r). In the r=0 transform the extra factor Phi=1+O(x^{d-f}) and the less singular derivative contribution vanish in the limit. These estimates are uniform for Z in fixed compact sets. This proves the last three face entries.

For d>=3, at Z=1 the single-minimum term is exactly zero in both formulas; the same expansions with relative errors tending to zero give K(1)=-M x^{d-2}(1+O(x)). Multiplication by the remaining denominator factors does not change this leading term.

For d=1 and M=1, put y=sqrt x and set Z=1. The unique second-smallest coordinate contributes H T=y; all others h_iT=O(y^3). Thus Phi(T)-1=y+y^2+O(y^3). If r>0, (1-h_1T)=(1-y^{-1}); multiplying the preceding expansion gives -1+O(y^2), while A_1=1+O(y^2) and the last term in K is O(y^2). Hence K=-y+O(y^2). If r=0, Phi(T)=1+y+y^2+O(y^3), and Phi'(T)=u y^2/(1-y)^2+O(y^4). In its K formula the first term is 1+O(y^3), and the derivative term is -u^2/(1-y)+O(y^2)=-1-y+O(y^2); again K=-y+O(y^2). This proves the signed evaluations at the cyclotomic positive ghost root. In each calculation the rational expressions are analytic in x or y after rescaling, because N is a polynomial with the just-established nonnegative exponents.

## 3. Global obstruction in all noncyclotomic and positive-root cases

Every face in the table has a simple real root z0 with 0<|z0|<=1, as follows. In the unique-minimum cases take the positive root: it has modulus strictly below 1 for d=2 or d=1,M>=2. For d>=3 and d=1,M=1 the limiting root is 1. For repeated minima m>=3 and r>0 take -1/(m-1). For r=0 use the largest root of A_m. For completeness, the recurrence
\[
A_{m+1}=(1+mZ)A_m+Z(1-Z)A_m'
\]
follows by applying T d/dT+1 to the defining series. Starting with A_2=1+Z, the recurrence gives all simple negative roots by strict interlacing: at each simple negative root of A_m the derivative term alternates sign, and the positive constant and positive leading coefficient give the two outside intervals; the degree is m. For A_3 the largest root is -2+sqrt(3) in (-1,0); subsequent largest roots lie still closer to 0. For m=2 the face is 1+Z; that case is treated separately below.

The implicit function theorem supplies a real analytic root z(x) near each chosen simple root, in x or sqrt(x). In the positive ghost cases the signed evaluations above and negative limiting derivative give
\[
 z(x)=1-\tfrac12\sqrt{x}+O(x)\quad(d=1,M=1),
 \qquad z(x)=1-Mx^{d-2}(1+O(x))\quad(d>=3).
\]
In all cases under consideration 0<|z(x)|<1 for small x. Local zeros of N(q,q^{-s}) are therefore at
\[
s_q=\beta+\Delta_q+i\theta/\log q,\quad
 \Delta_q=-\log|z(q^{-1})|/\log q>0,
\]
where theta=0 for positive roots and pi for negative roots. We have Delta_q tending to zero, strictly decreasing for all sufficiently large real q by the analytic expansions. When |z0|<1, Delta_q~ -log|z0|/log q. In the other two cases it has the positive asymptotic displayed above divided by log q.

We must exclude cancellation with the finite zeta factors in each truncated continuation. Exactly as in the two-vertex proof, in every dyadic interval [P,2P] there are gg_K P/log P distinct rational primes p which occur as norms of degree-one prime ideals of K (PIT, excluding higher residue degrees). At s_p the residual holomorphic product vanishes. A pole of an extracted zeta_K(Bs-A)^e can cancel it only at zeta argument 1 or a zero of zeta_K. If theta=pi, a pole at 1 is impossible. If theta=0, s_p is irrational for sufficiently large p: a reduced rational m/n would make p^{-m/n} have degree n over Q by Eisenstein plus Bezout, whereas it is a root of the fixed-degree polynomial N(p,T), forcing n bounded. Such rationals cannot strictly approach rational beta. The denominator Euler factors likewise cannot have a pole at s_p. For a zero rho of zeta_K one must have
\[
 B\Delta_p+g=\operatorname{Re}\rho,\quad
 B\theta/\log p=\operatorname{Im}\rho,\quad
 g=B\beta-A>=0.
\]
The gaps are integers if beta integral and half-integers otherwise; the real part must lie in (0,1] and the zeta function has no zeros in Re>1. We can bound potential cancellations allowing every canonical pair, regardless of truncation.

If |z0|<1, then B=O(log P) whenever the real-part equation holds, and |Im rho| is uniformly bounded. Only finitely many zeros of zeta_K lie in that compact rectangle (including the boundary at Re=0); g is one of 0,1/2 (or only 0). For each B,g,rho, strict decrease of Delta_p gives at most one p. Hence O_K(log P) primes can cancel.

If d=1,M=1 the face is 1-Z^2, so exact-slope factors have B=2 only, and the argument tends to zero and cannot equal a positive real zero eventually. The only possible positive gap is 1/2; then B=O(sqrt P log P), theta=0, finitely many real rho, and the same monotonicity count gives o(P/log P) primes. If d>=3 the face is 1-Z, so exact-slope factors have B=1 only and their argument tends to zero; positive gaps are >=1, impossible. These assertions about factors follow from canonical T-adic uniqueness. In each case infinitely many global zeros s_p survive and approach the real beta. Nonzero meromorphic continuation across that point would violate isolation of zeros. Thus the exact half-plane is established in all these cases for every fixed K.

## 4. The remaining repeated-minimum case m=2: either sign of the ghost shift

Here beta=-r is integral and the face is 1+Z. The simple root near -1 cannot remain exactly -1 identically in x. Indeed the chain formula for W_+ at T=-x^{-r} is a rational function regular near x=1 from below: all denominators 1-x^{g}T are positive there and tend to 2, all nonempty-chain terms contain a positive power of u=1-x, and the empty chain contributes 1/(1-T). Thus W_+(x,-x^{-r})->1/2, and D(x,-x^{-r}) tends to a positive constant. So N(x,-x^{-r}) is not identically zero. The root branch is analytic in x, real, and eventually either inside or outside the unit circle, with nonzero leading displacement of integral order.

If it is inside, take s_p=beta+Delta_p+i pi/log p, where Delta_p>0 tends to zero. Since beta is integral all positive gaps >=1 are excluded. At exact slope the face 1+Z has factors with B=1,2 only. The corresponding complex zeta_K arguments tend to 0 but are nonzero and so eventually avoid every zero and pole (meromorphy and isolation). Denominator poles are impossible by nonzero imaginary part. Thus infinitely many global zeros approach beta and give the obstruction.

If the root is outside, the face perturbation is a genuine radial contraction. We need the following extension of the equal two-vertex ghost lemma.

### Radial ghost lemma

Suppose P(x,Z) is polynomial in Z with coefficients real analytic at x=0, P(x,0)=1, and P(0,Z)=1+Z. Its unique simple root near -1 is real and strictly less than -1 for all sufficiently small positive x. Then for any fixed K the normalized Euler product
\[
 R(w)=\prod_{\mathfrak p}\frac{P(q^{-1},q^{-w})}{1+q^{-w}}
\]
has Re w=0 as a natural boundary, assuming the finitely many small-norm local factors are meromorphic nonzero functions (they can be removed). It converges locally absolutely on Re w>0 after removal of these finitely many factors.

Proof: factor P(x,Z)=(1+lambda(x)Z)Q(x,Z) by the analytic simple-root branch. Then 0<lambda(x)<1, lambda(0)=1, Q has analytic coefficients with Q(x,0)=1 and Q(0,Z)=1. Thus, for small x and |Z|<=1,
\[
 |Q(x,Z)|>=1-Cx,\quad \lambda(x)>=1-Cx,
\]
and the exact squared-modulus inequality of the Jacobsthal proof gives |(1+lambda Z)/(1+Z)|>=lambda. Hence |R_q|>=1-C'/q uniformly. The local quotient differs from 1 by O_epsilon(q^{-1-epsilon}) on each Re w>=epsilon, so the product exists and is nonzero after discarding finitely many local factors.

The argument of the earlier equal-case tail proof works with a general first-order polynomial jet. To make this explicit, Taylor expansion in x gives
\[
 R_q(w)=1+q^{-1}H(Z)+O(q^{-2}(1+|Z/(1+Z)|)),
\quad H(Z)=c Z/(1+Z)+\sum_{l=1}^L c_l Z^l,
\]
uniformly on |Z|<1 with the displayed possible denominator, since lambda and Q are analytic and Q-1 divisible by Z. Fix t!=0, w=sigma+it, and U=(log(1/sigma))^4, P_cut=e^U. For q>P_cut, |Z/(1+Z)|<=1/(sigma log q), so
\[
\log|R_q(w)|=q^{-1}\operatorname{Re}H(Z)+
O(q^{-2}(1+(\sigma\log q)^{-2})).
\]
The sum of errors is o(1). By the fixed-field PIT with remainder, partial summation replaces each sum over prime ideals q>P_cut of q^{-1} Z/(1+Z) or q^{-1}Z^l by the corresponding integral over u>=U with measure du/u and error o(1). In the rational term this is the derivative bound and error estimate established in the two-vertex proof, section 4; for the monomials the derivative bound is even O_{t,l}(v^{-2}) for v=e^u, since |Z^l|<=1. The rational integral is o(1) by integrating the bounded logarithm log(1+e^{-wu}) by parts, as there; each monomial integral is O_{t,l}(1/U) by integrating e^{-lwu} by parts. Hence the absolute tail product tends to 1. For the finite primes q<=P_cut the uniform lower bound yields a complementary product lower bound const (log P_cut)^(-C'') by Mertens over K. At t=(2j+1)pi/log Q0, for any fixed sufficiently large prime norm Q0, its own factor diverges like P(Q0^{-1},-1)/(sigma log Q0) in modulus, with nonzero numerator because the root has moved outside and the other factor Q is uniformly nonzero. Multiplying the lower bound and neutral tail gives |R(sigma+it)|>=const sigma^{-1}(log(1/sigma))^{-4C''}->infinity. Such resonances are dense (norms unbounded), and a meromorphic extension across any boundary point would force a nondiscrete set of poles. QED radial ghost lemma.

Apply the lemma to P(x,Z)=N(x,x^{-r}Z). Multiplication by the ghost Euler product zeta_K(w)/zeta_K(2w) and finite small-prime factors, and by the original denominator zeta factors, cannot remove a natural boundary. Thus the repeated-minimum exterior case has the entire line as a natural boundary. This finishes the proof of the exact half-plane for all positive coordinates, since the computed slope beta=-r-min(1,d/2). Section 1 gives the stated alpha and delta. QED.

## 5. Verification scope

[Sunflower123.lean](../formal/Sunflower123.lean), raw blob e535627e5cf161b3410aba843d33bc9802077f6b; Lean 4.36.0-rc2 import Std; eight strict axiom reports PASS (standard axioms only). Unbounded list/profile enumeration factorization, coordinate finite geometric formula and h=1 degeneration, exact telescoping of product changes, both cleared unique-minimum transforms, and coefficient-level common-edge shift. The analytic face and cancellation proofs are prose; no claim that Lean certifies the prime ideal theorem or meromorphic continuation.

[Exact polynomial diagnostic](../sims/sunflower123.py), raw blob 7c4d4f53b9c3ddda60f534b66e42a8cf2d0dcaa6: 141 multisets of nonnegative private exponents of lengths 2..5, all exact Newton slopes and complete face polynomials match, plus nonzero negative ghost evaluations and signed leading terms at positive ghosts. No external dependencies. This is supplementary finite testing only.

Independent reviewers should focus on the polynomial denominator cancellation, unique-minimum signed evaluations, and the repeated-minimum analytic ghost lemma. This theorem generalizes our two-vertex result to arbitrary numbers of vertices and isolated coordinates. It does not answer Q10.6 for arbitrary overlap patterns; no additional original record or count.
