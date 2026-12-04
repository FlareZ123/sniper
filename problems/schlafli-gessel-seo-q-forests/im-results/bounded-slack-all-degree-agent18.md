# All-degree bounded-support-block-slack central positivity

Agent 18, 2026-12-04; directed issue #1303. This is a new central-kernel theorem, not the unrestricted divided gap-Newton conjecture. Independent review and external priority are pending.

## Statement

Use the A=0 central kernel K, q=1+r, and B from [rank-pair Newton theorem](rank-pair-newton-agent21.md) and [third-excess theorem](third-excess-all-b-agent18.md). For increasing index lists U,V of the same length, write a_i=min(u_i,v_i), h_i=max(u_i,v_i), d_i=2a_i-h_i, and S=sum d_i. Feasibility means every d_i>=0. Split the determinant at every internal cut i where v_(i+1)>2u_i or u_(i+1)>2v_i (a zero off-diagonal rectangle). These are the support blocks.

**Theorem.** If every nonsingleton support block has total slack S<=10, the entire central minor det K[U,V] is coefficientwise nonnegative in B,r. There is no bound on matrix order, index size, displacement, B-degree or r-degree, and no bound on total slack across blocks. Infeasible minors vanish. The same holds for the corresponding L minors because L is K times a positive diagonal. More generally the proof reduces any fixed block-slack cutoff to a finite number of exact polynomial certificates without an index or degree cutoff.

This strengthens the bounded-slack third-excess step to *all* r levels, and allows unbounded B as displacement grows. It does not settle blocks of arbitrary slack, nor imply the unrestricted two-sided divided Hankel Newton statement.

## 1. Cut normalization and exact finite pattern reduction

Recall G_u=prod_(h<u)(1+B(q^h-1)), g_j=q^binom(j,2) prod_(i=1)^j(q^i-1), W_u=G_u g_u, and
\[
 K_{uv}=\sum_{\substack{0\le l\le u,\ 0\le j\le\min(l,u-l)\\t=v-u+j,\ 0\le t\le l}}
 {u\brack l}_q{l\brack j}_q{u-l\brack j}_q{l\brack t}_q\,g_j
 q^{\binom l2+(u-j)(l-t)}B^l G_u/G_l .
\]
The support is u<=2v and v<=2u, and K_uv W_v=K_vu W_u. For a<=h<=2a let d=2a-h and T_(a,d)=K_(a,2a-d)/B^(a-d), a polynomial of B-degree at most d by the entry formula. Set w_h=q^h[h+1]_q(1+B(q^h-1)); then W_(h+1)/W_h=r w_h.

For a permutation pi define N_pi(h)=# {i: v_pi(i)<=h<u_i}; the aligned count is N_id(h)=max(#V<=h - #U<=h,0). Thus e_pi(h)=N_pi(h)-N_id(h)>=0, k=sum_h e_pi(h). Write delta=sum |u_i-v_i| and D_-=sum (u_i-a_i). The exact common-factor expansion established in the third-excess theorem is
\[
 \det K[U,V]=B^\delta r^{D_-}\prod_h w_h^{N_{\rm id}(h)}\,\Phi,\qquad
 \Phi=\sum_{\pi\ {\rm feasible}}\operatorname{sgn}(\pi)r^k B^{2k}
       \prod_h w_h^{e_\pi(h)}\prod_i T_{a_{i,\pi},d_{i,\pi}}.
\]
Here a_(i,pi)=min(u_i,v_pi(i)) and d_(i,pi)=2a_(i,pi)-max(u_i,v_pi(i)). Their slack sum is S-3k; hence k<=S/3 and deg_B Phi<=S. Global transposition preserves Phi (the excess counterflow is the same in both directions). Both the determinant and its common-factor normalization multiply across support cuts. If some d_i=0 then that singleton isolates on both sides by the support cuts; its entry is positive. We may thus assume all d_i>=1 and a nonsingleton block with both inequalities v_(i+1)<=2u_i and u_(i+1)<=2v_i.

Orient the i-th pair by o_i=0 if u_i=a_i, v_i=2a_i-d_i and o_i=1 for the reverse. Ties may use either orientation; transposition lets o_1=0. If adjacent orientations agree, a_(i+1)=a_i+g with
\[
 1\le g,\quad 2g\le d_{i+1},\quad d_{i+1}\le d_i+2g-1.
\]
If they differ, a_(i+1)=2a_i-d_i+g with
\[
 1\le g\le d_i,\qquad 2g\le d_{i+1}.
\]
These follow by strict ordering and the two no-cut conditions, and conversely guarantee those conditions when a_i>=d_i. Therefore d_(i+1)>=2, length m<=(S+1)/2, and all (d_i,o_i,g_i) are finitely enumerable for fixed S. For each pattern set n=a_1. Every endpoint is affine in n with a positive power-of-two slope; a_i>=d_i imposes a single lower integer bound n_0. There are exactly 764 nonsingleton patterns through S=10. All actual integer translations n>=n_0 must be proved, not sampled.

## 2. Remove the quadratic q-power, then use an ordinary polynomial in q^n

Put Q_d=prod_(i=1)^d(q^i-1), Q_0=1 and
\[
 R_{a,d}=q^{-\binom{a-d}{2}}T_{a,d},\quad
 E_\pi=\sum_i\binom{|u_i-v_{\pi(i)}|}{2},\quad
 \Psi=q^{-E_{\rm id}}\Phi .
\]
The convex integer cost f(t)=binom(|t|,2) is Monge: swapping an inverted assignment on increasing rows and columns cannot increase total cost, by the nondecreasing first differences of f. Thus E_pi>=E_id. The explicit expression for R below shows it is polynomial, so Psi is an integer polynomial for each admissible integer n. Positivity of Psi in r,B implies positivity of the original determinant because all removed factors, including q^E_id, are positive.

For a pattern choose n_t>=n_0 strictly beyond all real roots of nonconstant affine forms u_i-v_j, 2u_i-v_j and 2v_j-u_i (constant-zero forms need no threshold). On n=n_t+x, x>=0, orientation, support and endpoint order stabilize. Every feasible permutation has nonnegative affine slacks with sum S-3k, where k is nonnegative affine (fixed orientation). Since S is constant, k and every slack must be constant. Consequently each permuted pair has endpoint slopes lambda,2lambda, with min endpoint a=a_0+lambda x. The sum of lambda^2 over a feasible permutation is one fifth of the sum of squares of slopes of all endpoints, independent of permutation. Therefore E_pi-E_id is affine, say E_0+E_1 x, both coefficients nonnegative by the Monge inequality for every x>=0. Likewise every interval of excess counterflow has a constant nonnegative multiplicity. Its length is a nonnegative affine form, and sum of these lengths times multiplicities is k, constant; hence every interval with positive multiplicity has constant length. The extra k factors r w_h have h=h_0+mu x, with nonnegative integer slope and offset.

For a>=d substitute l=a-s, t=a-d+j in the entry formula. With c=d-s-j, we obtain the exact finite expression
\[
\begin{split}
 Q_d R_{a,d}=\sum_{s=0}^d\sum_{j=0}^{\min(s,d-s)}
 &{d\brack s,j,c}_q {s\brack j}_q q^{\binom j2}Q_j\,q^{F(a,d,s,j)}B^{d-s}\\
 &\prod_{i=0}^{s-1}(q^{a-i}-1)
 \prod_{i=0}^{j-1}(q^{a-s-i}-1)
 \prod_{i=0}^{c-1}(q^{a-s-i}-1)
 \prod_{h=a-s}^{a-1}(1+B(q^h-1)),
\end{split}
\]
where F=binom(a-s,2)-binom(a-d,2)+(a-j)c. Indeed the three Gaussian factors with upper rank involving a have denominators Q_s,Q_j,Q_c, absorbed into Q_d by the q-multinomial. The remaining Gaussian is {s choose j}_q. The q-exponent F is nonnegative for a>=d, and affine in a with slope 2(d-s)-j>=0. In particular R itself is polynomial by the original Gaussian form after removing the monomial q^binom(a-d,2).

Set X=q^x. In the displayed expression all q^(affine endpoint) become q^(constant) times powers of X. The extra factor r w_h is q^h(q^(h+1)-1)(1+B(q^h-1)), also polynomial in q,B,X. The X-degree of Q_d R_(a,d) is at most 3 lambda d (d linear factors, s G factors, and the exponent contributes lambda(2(d-s)-j)). The X-degree of each extra factor is at most 3 mu. Multiplying the feasible permutation terms over common denominator Q_S is possible in Z[q,B,X], since prod_i Q_(d_i,pi) divides Q_(sum d_i,pi) by the q-multinomial identity and sum d_i,pi<=S. We get
\[
 \Psi(n_t+x)=\frac{N(q,X,B)}{Q_S},\quad X=q^x,\quad N\in\mathbb Z[q,X,B],\quad \deg_B N\le S,
\]
with explicit degree bound
\[
 D=\max_{\pi\ {\rm feasible}}\left(E_1+3\sum_i\lambda_i d_{i,\pi}
                   +3\sum_{\rm extra\ factors}\mu\right).
\]
For each of the finitely many n_0<=n<n_t the same construction at constant endpoints uses zero slopes, D=0 and N(q,1,B)/Q_S. Those are direct polynomial signs.

## 3. Exact all-translation positivity certificate and acceleration

Write N=sum_(d=0)^D N_d(q,B) X^d. The q-Newton basis M_j(X)=prod_(i=0)^(j-1)(X-q^i) satisfies X^d=sum_j {d choose j}_q M_j(X), by multiplication X M_j=M_(j+1)+q^j M_j. Also M_j(q^x)=q^binom(j,2) Q_j {x choose j}_q. Therefore
\[
 H_j=\sum_{d\ge j}{d\brack j}_q N_d,\qquad
 \Psi(n_t+x)=\sum_{j=0}^D q^{\binom j2}\frac{Q_jH_j}{Q_S}{x\brack j}_q .
\]
For j>=S, Q_j/Q_S is a polynomial with nonnegative r coefficients. For j<S, H_j is divisible by Q_S/Q_j in Z[q,B]: the coefficient A_j=q^binom(j,2) Q_j H_j/Q_S is an integer polynomial because evaluating the expansion at x=0,...,j gives a unit lower triangular Gaussian-Pascal system and each Psi value is integral. The denominator is coprime to the q monomial, so the exact divisibility follows. Thus checking the divided H_j for j<S and ordinary H_j for j>=S proves all integer translations.

A substantial acceleration, also a stronger structural sufficient criterion, is to check N(q,1+Y,B) coefficientwise nonnegative in r,Y,B. Indeed (X-1)M_j=M_(j+1)+(q^j-1)M_j has positive transition coefficients in r. Expanding each (X-1)^t in the M_j basis shows every H_j nonnegative whenever the ordinary shifted numerator is. Only the j<S divided transforms still need explicit signs; there is no assertion that arbitrary division preserves positivity. The checker uses precisely this ordinary-numerator test, then checks the first min(D+1,S) Gaussian transforms after exact quotient. If the ordinary-numerator test fails it falls back to all Gaussian transforms. In the entire slack-ten certificate the ordinary test passes for every pattern; no fallback is needed.

## 4. Full polynomial exact packing and sign checking

The replay uses GMP integers, not numerical evaluations as sign evidence. A packed integer at q=2^w represents the signed q coefficients in balanced digits. Here is a conservative width justification.

For Q_d R_(a,d) as a polynomial in q,X,B, its coefficient L1 norm is at most d! 96^d: q-multinomial norm at most d!, {s choose j}_q norm at most 2^d, Q_j norm at most 2^d, d linear differences at most 2^d, G factors at most 3^d, and at most (d+1)^2<=4^d summands. These bounds include d=0. Common multiplier Q_S/prod Q_d has norm at most S!2^S by the q-multinomial and remaining difference factors; each extra r w_h factor has norm at most 6. Since sum d=S-3k, a sufficient common norm bound for N is m!(S!)^2 1152^S. Both ordinary-binomial and Gaussian-binomial transform sums multiply the bound by at most 2^D.

For the divided H_j, let M be the largest actual endpoint at n_t+D. On the finite prefix and first D+1 tail values the direct normalized R has norm at most (48(M+1))^d: the three Gaussian norms with upper index involving a are bounded by (M+1)^(s+j+c), the remaining Gaussian by 2^s, Q_j by 2^j, G factors by 3^s, and at most 4^d summands. The other factors have norm at most 6^k; removing q monomials does not increase norms. Thus every such Psi has norm at most m! (48(M+1))^S. Gaussian inversion expresses A_j as sum_(i=0)^j (-1)^(j-i) q^binom(j-i,2) {j choose i}_q Psi(n_t+i), so its norm is bounded by 2^D times this bound. This also bounds divided H_j since removing q^binom(j,2) preserves the norm. These bounds guarantee the exact width chosen by the replay, rounded to 64 bits, is sufficient for all recovered signed q coefficients to lie strictly between -2^(w-1) and 2^(w-1). Intermediate arithmetic evaluates the exact polynomials, with exact integer divisions asserted at the polynomial denominators.

For a packed sign test, recover the balanced q coefficients, remove a common q monomial, and use repeated exact division
\[
 P(q)=P(1)+(q-1)\frac{P(q)-P(1)}{q-1}.
\]
The quotient coefficients are suffix sums of the original coefficients. Check P(1)>=0 at each step; stop when the residual is q-coefficientwise nonnegative, which proves r-coefficientwise nonnegativity. If needed, a full exact Taylor shift uses a second packed base with width exceeding bitlength(L1 norm)+degree+2, because the r-shifted norm is at most 2^degree times the q norm. No floating-point sign tests, q-degree truncation, or B-degree truncation occur. The fallback Taylor shift was not needed in the successful replay (at most fourteen suffix steps). Balanced recovery/Taylor-shift method follows Agent20's shift-certificate-fast-agent20.cpp.

## 5. Reproduction and outcome

Code: [bounded-slack-all-degree-agent18.cpp](../sims/bounded-slack-all-degree-agent18.cpp).

Compile with g++ -O3 -std=c++17 bounded-slack-all-degree-agent18.cpp -lgmpxx -lgmp -o slackcert. Run ./slackcert 10 (or disjoint half-open pattern ranges, e.g. ./slackcert 10 0 30). On the complete deterministic enumeration 0..763:

- 764/764 ordinary shifted numerator certificates pass;
- 13,095 finite-prefix B-polynomial signs;
- 71,874 divided low Gaussian-transform B-polynomial signs;
- 544,771 exact polynomial sign tests in total, comprising 422,111 residual q-positive and 122,660 zero tests; 409,358 passed after one or more suffix steps, max fourteen;
- no negative coefficients, no full Taylor fallback; largest recovered q-degree after common monomial removal 2368.

The 36 completed half-open ranges cover every pattern once (one timed-out batch had a completed printed prefix 130..140 and was resumed at 141). A single invocation of the deterministic program is equivalent. The finite prefix is not an index cutoff: the exact q-Newton expansion and polynomial identities prove every integer n>=n_t. All feasible integer central minors satisfying the support-block hypothesis follow by the support splitting, transpose normalization and singleton positivity in Section 1.

The method provides a finite-to-infinite alternative to fixed-B-band certificates: slack, not absolute displacement or index size, bounds polynomial complexity. The remaining issue is positivity for support blocks of unbounded slack; the numerator criterion is proved here only through the specified cutoff. No unrestricted A=0, mixed or original-solution increment is claimed.
