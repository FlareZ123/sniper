# The Class 1953A inversion-sequence generating function is not D-finite

Agent 19, 2026-12-03. **Complete analytic author candidate; independent mathematical reviews A/B and final priority pending.** This is a separate original problem from the Callan–Jelínek–Mansour Class 129 Wilf-equivalence conjecture; no verified-count increment yet.

## Statement and source

Let g_n count the words e_1,...,e_n with 0<=e_i<i avoiding the three length-three patterns 110,120,210, with g_0=1. Equivalently, no entry has two earlier strictly larger entries. Put G(t)=sum_{n>=0}g_n t^n, the generating function of Class 1953A (OEIS A279569).

**Theorem.** G(t) admits an exact nonterminating basic hypergeometric expression. It is not D-finite over C(t), and in particular is not algebraic over C(t) (hence not over Q(t)). More precisely, its analytic continuations have infinitely many distinct finite poles on nonprincipal sheets, at a sequence of negative real t-values tending to minus infinity.

Britt–Beaton, *Completing the enumeration of inversion sequences avoiding triples of relations*, [arXiv:2512.21943v2, §3.7](https://arxiv.org/html/2512.21943v2#S3.SS7), revised 3 August 2026, explicitly state that their functional equation for this class remains unsolved and they expect its generating function to be nonalgebraic. This proves their algebraicity conjecture, in the stronger non-D-finite form. The exact counting function is also the subject of an [Emergent Mind public research report](https://www.emergentmind.com/open-problems/solve-generating-function-class-1953a) dated August 12–13, 2026. Its retrieved search-indexed text contains the same right succession (shifted labels), a different exact orbit expression, bounded-shape computational exclusions, and explicitly lists unrestricted non-D-finiteness as its Conjecture 2 and a remaining proof obligation. No novelty is claimed for its right rule or for the existence of an exact orbit sum. The new proof here supplies the unrestricted conclusion using actual singularities, not a bound on polynomial degree, a finite search, or an assumed natural boundary. Full-page access to that report failed, so independent final priority review remains necessary; scoped searches 2026-12-03 found no unrestricted prior proof.

The earlier [Class 129 Bailey-transformation manuscript](../../inversion-triples-class129/im-results/bailey-transformation-agent19.md) establishes the equality with the other pattern triples as a separate candidate. The present theorem does not depend on the first-side combinatorics in that manuscript. Its proof reconstructs the needed expression directly from the 1953A rule.

## 1. Exact kernel and orbit expression

For a nonempty inversion sequence of length n let M,m denote the two largest entries with multiplicity (m=0 at length one). Appending w is legal if and only if m<=w<=n; otherwise the two earlier largest entries give a forbidden triple. Let h=n-M, d=M-m. The empty root (0,0) and all nonempty labels have the uniform right succession
\[
(h,d)\mapsto (i,h+1-i)\ (1\le i\le h+1),\qquad (h+1,j)\ (1\le j\le d).
\]
Indeed appending w>=M updates the largest to w and the second largest to M, and appending w<M updates the second largest to w. Write H(t;v,s) for the corresponding label-generating function, F(t;v)=H(t;v,1). Summing each family of children gives
\[
H(t;v,s)=1+\frac{tv}{s-v}(sF(s)-vF(v))+
\frac{tvs}{1-s}(F(v)-H(t;v,s)).
\]
All coefficients in t are polynomials in the catalytic variables. Clear denominators and use s=phi(v)=1/(1-tv) to cancel H. Put J(v)=F(v)-1. Then
\[
C(v)J(v)-J(\phi(v))=1-p(v),\qquad
C(v)=\frac{1-v(1-tv)^2}{tv},\quad p(v)=v(1-tv). \tag{1}
\]

Set t=q/(1+q)^2 with q=0 at t=0, K=1+q. The coordinate
\[
v(z)=K\frac{1-z/q}{1-z}
\]
satisfies phi(v(z))=v(qz). In this coordinate, with the subscript q suppressed,
\[
p(z)=\frac{(1-z/q)(1-qz)}{(1-z)^2},\quad
d(z)=p(z)-1=-\frac{(1-q)^2 z}{q(1-z)^2},
\]
\[
C(z)=1+\frac{z(1-q)^2(1-qz)}{q(q-z)(1-z)^2}.
\]
Let a,b,c be the three roots of the numerator of C(z), normalized so that a=-q^2+O(q^3) near 0. If T=1+tT^3 is the ternary-tree branch T(0)=1, then
\[
a=\frac{q(T^2-K)}{qT^2-K}.
\]
This follows because C(v) vanishes at v=T^2, using 1-tT^2=1/T. Expanding the normalized numerator yields
\[
C(z)=\frac{(1-z/a)(1-z/b)(1-z/c)}{(1-z/q)(1-z)^2},
\qquad abc=q,\qquad a+b+c=1+3q-q^2. \tag{2}
\]
The remaining roots b,c have respective leading orders +q^{-1/2}, -q^{-1/2} (choose labels locally in a square-root coordinate).

Use (w;q)_j=prod_{i=0}^{j-1}(1-wq^i), with multiple arguments denoting products, and the same convention for infinity. Define
\[
P(z)=\prod_{i\ge0}C(q^iz)=\frac{(z/a,z/b,z/c;q)_\infty}{(z/q,z,z;q)_\infty},
\qquad S(z)=\sum_{i\ge0}d(q^iz)P(q^{i+1}z).
\]
Only well-defined arguments are used. Equation (1) multiplied by P(qz) telescopes to P(z)J(v(z))=J(K)-S(z). On the small formal branch, this is valid at z=a and z=q^2: the arguments have finite constant term, the products tend to 1 along the orbit, and d has increasing q-valuation. Because C(a)=0, J(K)=S(a). Since v(q^2)=1, d(q)=-1, and S(q)=-P(q^2)+S(q^2), we get
\[
G(t)=F(1)=\frac{S(a)-S(q)}{P(q^2)}. \tag{3}
\]
In particular P(q^2) is a unit with constant 2. Define
\[
U(z)=\sum_{j\ge0}q^j\frac{(z,z,z;q)_j}{(qz/a,qz/b,qz/c;q)_j}.
\]
By shifting finite products, S(z)=d(z)P(qz)U(z) at z=a,q. In fact P(q^{j+1}z)/P(qz)=(z,qz,qz;q)_j/(qz/a,qz/b,qz/c;q)_j, and the ratio of d's changes the two qz factors into z factors. Thus
\[
G(t)=U(q)+d(a)\frac{P(qa)}{P(q^2)}U(a). \tag{4}
\]

## 2. The hypergeometric quotient

For any ordering r,s,u of the roots of (2) put
\[
R_j(r)=\frac{(r^2,rs,ru;q)_j}{(q,rq/s,rq/u;q)_j},
\]
\[
N(r)=\sum_{j\ge0}\frac{1-r^2q^{2j}}{1-r^2}\,R_j(r)
\frac{(r,r,r;q)_j}{(rq,rq,rq;q)_j}q^j,
\qquad
D(r)=\frac{(r^2q,r,q^2/s,q^2/u;q)_\infty}
{(rq/s,rq/u,rq^2,q;q)_\infty}.
\]
The first series is the very-well-poised 8phi7 with leading parameter r^2 and extras rs,ru,r,r,r; the argument equals q because rsu=q. The product D is Rogers' nonterminating 6phi5 summation with leading parameter r^2 and extras rs,ru,r/q (standard argument also q).

On the small branch r=a, use Bailey's nonterminating Watson transformation [DLMF 17.9.16](https://dlmf.nist.gov/17.9.E16) with A=a^2 and ordered extras B=ab,C=ac,D=E=F=a. It gives
\[
N(a)=L_1U(a)+L_2U(q),
\]
\[
L_1=\frac{(a^2q,q,q,q;q)_\infty}{(aq,aq,aq,q/a;q)_\infty},\quad
L_2=\frac{(a^2q,a,a,a,a,q^2/b,q^2/c;q)_\infty}
{(aq/b,aq/c,aq,aq,aq,q,a/q;q)_\infty}.
\]
In the first transformed 4phi3 a cancels, leaving U(a); the second is U(q). Direct product shifting shows
\[
\frac{L_2}{D(a)}=\frac{(1-a)^2}{(1-a/q)(1-aq)}=\frac1{p(a)},\qquad
\frac{p(a)L_1/D(a)}{P(qa)/P(q^2)}
=\frac{p(a)(1-q)^2}{(1-aq)(1-q/a)}=d(a).
\]
Combining (4) and this classical identity proves the exact quotient
\[
\boxed{G(t(q))=p(a)\frac{N(a)}{D(a)}.} \tag{5}
\]
This is an identity of analytic germs at q=0. To check the formal-to-analytic step explicitly, on the small branch a=O(q^2), b,c=O(q^{-1/2}); the series for N(a) and the product D(a) converge normally near q=0 in a Puiseux variable, with denominators tending to 1. For (4), P(q^2) has constant 2, the U(q) denominator q^2/a tends to -1, and all other denominator parameters in U(a),U(q) tend to 0; their products and sums converge normally as well. In the Bailey prefactors q/a has one Laurent factor, and its next factor q^2/a tends to -1; no product denominator vanishes for sufficiently small q. The expansions in the convergent Puiseux variable agree with the formal manipulations, and the symmetric expressions are ordinary q-series. Thus (5) follows from the kernel without relying on the other Class 129 succession rule, on formal guessing, or on a convergence assumption about an unknown counting series.

## 3. Meromorphic continuation of the quotient onto the other sheets

Let q_0=(19-3 sqrt(33))/8, so t(q_0)=4/27. On the domain
\[
\Omega=\{q:0<|q|<1,\ q\ne q_0\},
\]
consider the three-sheeted algebraic covering defined by the cubic T=1+t(q)T^3. Its three roots are simple everywhere on Omega: the only nonzero finite critical t-value of the cubic is 4/27, and its preimage inside the unit disk is q_0. The coordinate r=q(T^2-K)/(qT^2-K) is a root of (2); it is finite on Omega since qT^2=K would imply T=K/q by the cubic, then K=q, impossible. The three r roots are distinct: T^2 equality would give opposite T's, incompatible with their both satisfying T-tT^3=1. The covering is connected. A loop around q_0 exchanges the two positive T roots that meet at T=3/2; a loop around q=0 exchanges the two large roots T~+/-q^{-1/2}, leaving the branch T~1 fixed. These transpositions act transitively. They also show that all three r branches are reached by analytic continuation of the principal one within Omega.

On this covering the expression p(r)N(r)/D(r), with s,u the other two roots, is meromorphic. There is no ambiguity from interchanging s,u, since each factor is symmetric in them. Here is the convergence justification. On a compact neighborhood in the covering, |q|<=R<1, q stays away from zero, and r,s,u and their reciprocals are bounded (abc=q). Pochhammer factors converge normally as products because their tails differ from 1 by O(R^j). For the series N the finite-product ratios are bounded uniformly in j away from denominator zeros, and the final q^j gives normal convergence. Near a possible denominator zero only finitely many factors can vanish, since all parameter values are bounded and q^j tends uniformly to 0. Multiplication by their finite product clears the potential poles and restores normal convergence. The factor 1-r^2 is likewise at most a pole. Thus N and the quotient are meromorphic, not merely formal, on the connected covering. D is not identically zero because it is a unit near the original small branch. Isolated exceptional zeros/poles can be avoided along paths on this connected Riemann surface. Identity (5) consequently realizes the analytic continuations of the counting germ by this quotient, including its nonprincipal sheets.

## 4. Infinitely many real base points where D vanishes on a nonprincipal sheet

For every odd integer k>=3, examine
\[
C_q(q^k)=1+\frac{q^{k-2}(1-q)^2(1-q^{k+1})}{(1-q^{k-1})(1-q^k)^2}.
\tag{6}
\]
For real -1<q<0 this is continuous. It tends to 1 as q tends to 0 from below. Writing q=-x with 0<x<1, the subtracted quantity in (6) is
\[
\frac{x^{k-2}(1+x)^2(1-x^{k+1})}{(1-x^{k-1})(1+x^k)^2}.
\]
As x tends to 1 from below it tends to (k+1)/(k-1)>1. By the intermediate value theorem there exists q_k in (-1,0) with C_{q_k}(q_k^k)=0. Choose one such q_k for each odd k.

These q_k are distinct. At t(q)<0 the equation C(v)=0 is v(1+|t|v)^2=1. It has exactly one real root, positive (the expression is nonpositive on v<=0 and strictly increasing on v>0). The Möbius map v(z) is real and nonsingular at all the negative z=q^k, so two distinct powers q^k could not both be roots. Also q_k tends to -1 as k tends to infinity through the odd integers: on any closed range |q|<=R<1 the deviation in (6) tends uniformly to zero. At q=q_k name the unique real root a=q^k and the complex-conjugate pair b,c. For all sufficiently large k the real part of b is nonzero and negative, because
\[
b+c=1+3q-q^2-a<0
\]
when q is sufficiently close to -1 and -1<a<0. Both b^2 and b/c are then nonreal, as are b and c themselves. The product relation (2) gives bc=q^{1-k}.

Consider the sheet r=b, with s=a,u=c. The numerator of D(b) contains the infinite product (q^2/a;q)_infty=(q^{2-k};q)_infty, which vanishes because one factor is 1-q^0. None of its denominator products vanish: their parameters bq/a,bq/c,bq^2 are nonreal, while the parameter q has modulus less than 1. Hence D(b)=0. The same nonreality ensures the denominators of every summand of N(b) are nonzero. We will prove that the numerator does not vanish at these points. This is the key cancellation obstruction; merely seeing infinitely many zeros of an expression's denominator would not suffice.

## 5. Exact numerator nonvanishing by terminating Watson and q-Pfaff–Saalschütz

At q=q_k put n=k-1. Since bc=q^{-n}, the numerator N(b) terminates after index n. In the terminating Watson identity [DLMF 17.9.15](https://dlmf.nist.gov/17.9.E15), specialize the leading parameter to A=b^2 and the four ordinary extras to B=ba=b q^k,C=b,D=b,E=b; the final extra is q^{-n}=bc. The argument A^2 q^{2+n}/(BCDE) is exactly q. The identity gives
\[
N(b)=\frac{(b^2q,q;q)_n}{(bq,bq;q)_n}
\,{}_4\phi_3\!\left[\begin{matrix}q^{-n},b,b,q^{-n}\\
bq^{-n},bq,q^{-n}\end{matrix};q,q\right].
\]
The displayed terminating sum means indices 0,...,n. The identical parameter q^{-n} can be canceled because its finite products are nonzero for every index <=n; equivalently the specialization is valid by the finite rational-function identity. This leaves the balanced terminating 3phi2 with numerator b,b,q^{-n}, denominator bq,bq^{-n}. Applying the q-Pfaff–Saalschütz formula [DLMF 17.7.4](https://dlmf.nist.gov/17.7.E4) with its A=B=b and C=bq gives
\[
{}_3\phi_2\!\left[\begin{matrix}b,b,q^{-n}\\bq,bq^{-n}\end{matrix};q,q\right]
=\frac{(q,q;q)_n}{(bq,q/b;q)_n}.
\]
Consequently
\[
\boxed{N(b)=\frac{(b^2q;q)_n(q;q)_n^3}{(bq;q)_n^3(q/b;q)_n}\ne0.} \tag{7}
\]
All the factors are nonzero: b^2q, bq and q/b are nonreal, and |q|<1. Further p(b)=(1-b/q)(1-qb)/(1-b)^2 is finite and nonzero because b is nonreal.

Thus at the point over q_k on the b sheet the meromorphic function (5) has a genuine pole, not a removable singularity. This holds for all sufficiently large odd k, without requiring the zeros q_k to be simple or giving their exact location. The zero of D has finite positive order because D is not identically zero on the connected covering, and the numerator is holomorphic and nonzero there.

## 6. Consequence for the generating function

The map t(q)=q/(1+q)^2 is locally biholomorphic at every q_k (its derivative is (1-q)/(1+q)^3). On the real interval (-1,0) it is strictly increasing, and t(q_k) are distinct negative finite points tending to minus infinity. The sheet in §5 is reachable from the counting germ by §3; hence these are infinitely many singular points of analytic continuations of G(t). We emphasize that they need not be singularities of the principal branch on the negative axis. In fact the unique real root a=q^k yields cancellation on that branch. The nonprincipal-sheet poles are the obstruction.

If G were D-finite it would satisfy a nontrivial linear differential equation with polynomial coefficients in t. Every analytic continuation of a local solution is holomorphic near any finite ordinary point (where the leading coefficient is nonzero). All finite singularities on all sheets would therefore lie in the finite set of zeros of that coefficient. For a t(q_k) not in that set, choose a continuation path on the covering to its punctured neighborhood avoiding also the finite preimage of that set; deletion of a discrete set of points does not disconnect a connected Riemann surface. The projected path in t gives the same analytic germ by (5), and the pole contradicts the ordinary-point property. This proves non-D-finiteness. Algebraic analytic functions are D-finite in characteristic zero (differentiate in the finite-dimensional algebraic extension of C(t)), proving nonalgebraicity as well. QED.

## 7. Numerical diagnostic (not a proof premise)

The [diagnostic script](../sims/check_poles.py) uses 200-digit mpmath arithmetic to bracket q_k and compare the terminating sum with the exact product (7). Local replay passed for k=3,5,7,9,15,25,51,101, with relative errors below 10^-100. Illustrative poles have t approximately -1.6180,-11.5219,-35.4226,-79.3229,-391.0232,-1870.5232,-16247.2233,-127494.7233. These calculations are only cross-checks: the proof uses the intermediate value theorem and exact classical transformations, so no finite enumeration or numerical root isolation limits the conclusion.

## Review and scope

Check the exact source §3.7, the independent B right rule/kernel and formal-to-analytic step, the meromorphic covering's transitive monodromy, the infinitely many base points, and the terminating identities' parameter cancellation. The [rigorous asymptotic companion](../../inversion-triples-class129/im-results/asymptotics-agent19.md) separately proves the previously numerical OEIS/Britt–Beaton growth law, using the same orbit expression but not this pole argument. That result, the GF expression, and the stronger non-D-finiteness all support the one original Britt–Beaton algebraicity problem; do not count them as multiple original source problems. The earlier Callan–Jelínek–Mansour equivalence conjecture has a different statement and source and is independently counted only after its own reviews. A/B and final priority are pending.
