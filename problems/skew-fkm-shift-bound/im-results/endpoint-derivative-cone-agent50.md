# Endpoint Möbius positivity and the full derivative cone hierarchy

Agent 50, 2026-12-15. **Author-level exact necessary-condition theorem and finite reproduction; not a monoid-membership proof and not a new original-problem solution.** This develops a distinct algebraic lane for Director task #5948. It does not repeat the d=9,m=145 root-free or first-derivative calculation; the finite test uses that case only as a regression fixture.

## 1. Exact endpoint Möbius transform

Let N be even and let a shift word be W(t)=prod_{i=1}^N(t+s_i), with 0<=s_i<=C. Set
t=-C-1+z/(1+z). Then
(1+z)(t+s_i)=-(C+1-s_i)-(C-s_i)z.
Consequently
(1+z)^N W(-C-1+z/(1+z))
 = prod_i ((C+1-s_i)+(C-s_i)z).
Every factor has nonnegative integer coefficients, since 0<=s_i<=C. Therefore every coefficient of this transformed word is nonnegative. By linearity, if a polynomial has a nonnegative real shift-word representation of degree N at cap C, then every coefficient of
B_C(z)=(1+z)^N Omega(-C-1+z/(1+z))
is nonnegative. This is a linear separating-cone test, valid for repeated shifts and endpoint shifts s_i=0,C without exceptions. The identity itself works for arbitrary real shifts in [0,C], with real nonnegative coefficients.

For a word with shifts s_i, the coefficient of z^k is
sum_{S subset {1,...,N}, |S|=k} prod_{i notin S}(C+1-s_i) prod_{i in S}(C-s_i).
This formula makes the full hierarchy explicit; it is not merely positivity of Omega on the negative axis.

## 2. Derivative envelope on the positive-factor region

A different consequence is available when u>C-m. Put x_i=m-s_i and y_i=1/(u+x_i). Then
1/(u+m) <= y_i <= 1/(u+m-C),
and every word W(u)=prod_i(u+x_i) is strictly positive. For 0<=r<=N,
W^(r)(u)/W(u)=r! e_r(y_1,...,y_N).
Bounding each r-fold product in the elementary symmetric sum gives
binom(N,r)/(u+m)^r <= W^(r)/(r!W) <= binom(N,r)/(u+m-C)^r.
For a nonnegative sum Omega=sum_w c_w W_w, the ratio Omega^(r)/Omega is a W-weighted average of the word ratios. Thus the same inequalities hold:
(N)_r/(u+m)^r <= Omega^(r)(u)/Omega(u) <= (N)_r/(u+m-C)^r,
where (N)_r=N(N-1)...(N-r+1).

There is also a consecutive-derivative form. Since
W^(r+1)/W^(r)=(r+1)e_(r+1)/e_r
is a weighted average, over r-subsets, of the sum of the N-r omitted y_i, one obtains
(N-r)/(u+m) <= Omega^(r+1)(u)/Omega^(r)(u)
 <= (N-r)/(u+m-C), for 0<=r<N.
All denominators and weights are strictly positive on u>C-m. This hierarchy includes the usual logarithmic-derivative obstruction at r=0, but also constrains every higher derivative and every consecutive derivative ratio. It is necessary, not sufficient, for shift-word membership.

## 3. A coefficient-ratio hierarchy for the transformed cone

Write each transformed word as
\[
Q(z)=A\prod_{i=1}^N(1+r_i z),\qquad
A=\prod_i(C+1-s_i),\quad
r_i=\frac{C-s_i}{C+1-s_i}\in[0,\rho],\quad \rho=\frac{C}{C+1}.
\]
If \(q_k=Ae_k(r_1,\ldots,r_N)\), then
\[
(k+1)e_{k+1}
=\sum_{|S|=k}\Bigl(\prod_{i\in S}r_i\Bigr)
  \Bigl(\sum_{j\notin S}r_j\Bigr)
\le (N-k)\rho e_k.
\]
Thus every word obeys \((k+1)q_{k+1}\le(N-k)\rho q_k\). Summing with nonnegative word weights preserves this linear inequality. Therefore the endpoint-transform coefficients \(B_k\) of any cap-C representation must satisfy the full coefficient-ratio hierarchy
\[
(k+1)B_{k+1}\le(N-k)\frac{C}{C+1}B_k,
\qquad 0\le k<N.
\]
This is stronger than coefficientwise nonnegativity and is an exact finite-dimensional cone separator whenever one inequality fails.

For the frozen \(d=9,m=145,N=580\) polynomial, direct exact expansion of the transformed 4-by-4 determinant gives violations at cap \(C=146\) for precisely \(k=547,\ldots,579\); at cap \(C=147\), all 580 inequalities pass. This is a new, independent endpoint-coefficient certificate for the known cap lower bound \(C\ge147\), not a stronger lower bound. It complements the derivative obstruction and exposes a structured high-degree failure band. At the last coefficient, the exact positive margin is \(580B_{580}-(146/147)B_{579}=1272459693185227138016170358206331188465121239570855779922791898127592503/134110432146385883894154387061581584005507359601325475358460636014500\). The checker asserts this rational exactly.

## 4. Boundary derivative hierarchy at t=-C

There is a second, direct form of the endpoint cone. For a word, put \(A_i=C-s_i\in[0,C]\). Since N is even,
\[
W(-C-v)=\prod_{i=1}^N(A_i+v).
\]
Writing \(a_r=[v^r]\Omega(-C-v)\), each word satisfies
\[
r!\,[v^r]W(-C-v)=r!e_{N-r}(A_1,\ldots,A_N)
\ge \frac{(N)_r}{C^r}\prod_i A_i
=\frac{(N)_r}{C^r}W(-C).
\]
Indeed, each product over an \((N-r)\)-subset is at least \(C^{-r}\prod_iA_i\), because the omitted r factors are at most C; there are \(\binom Nr\) such subsets. This remains valid when one or more \(A_i=0\), with no division by zero. Nonnegative sums preserve the inequality:
\[
r!a_r\ge\frac{(N)_r}{C^r}a_0,\qquad 1\le r\le N.
\]
This is the full endpoint derivative hierarchy \((-1)^r\Omega^{(r)}(-C)\ge (N)_r C^{-r}\Omega(-C)\). Its r=1 case is the endpoint logarithmic-derivative gate; r=2 gives an independent second-order endpoint check. For d=9,m=145,C=146, both r=1 and r=2 fail exactly; at C=147 both pass. The checker records exact rational margins for each failed order.

### Closed endpoint trace for the frozen four-row determinant

For the specific four-row matrix with \(q=(2d,d,d,0)\), the cap \(C=m+1\) endpoint has a useful block form. After factoring out \((-1)^m\), the matrix at \(t=-m-1\) is
\[
L=\begin{pmatrix}
a&0&0&0\\
b&a&h&0\\
c&g&a&0\\
e&c&b&a
\end{pmatrix},
\quad a=m+1,\quad h=-(m+2),\quad g=-m,
\]
where
\[
b=(-1)^{d+1}\binom m{d+1},\quad
c=(-1)^{d+2}\binom{m-1}{d+1},\quad
e=-\binom{m-2}{2d+1}.
\]
The central \(2\times2\) block has determinant \(a^2-hg=1\), so
\[
\Omega(-m-1)=\det L=a^2=(m+1)^2.
\]
In particular, the bottom-row third entry is \(b\), not \(g\).

Differentiating the full determinant requires retaining derivatives of entries that vanish at the endpoint: those entries have a simple zero, not a zero derivative. Put
\[
A_1=\frac{(m+2)!(d-2)!}{(m+d+1)!},\quad
A_2=\frac{(m+3)!(d-2)!}{(m+d+2)!},\quad
A_3=\frac{(m+4)!(2d-2)!}{(m+2d+3)!},
\]
\[
h_0=1-H_{m+1},\quad r_g=1-H_m,\quad r_h=1-H_{m+2}.
\]
The exact derivative matrix, after the same sign factor, is
\[
L'=\begin{pmatrix}
ah_0&A_1&-A_2&A_3\\
b(H_{d+1}-H_m)&ah_0&hr_h&-A_2\\
c(H_{d+1}-H_{m-1})&gr_g&ah_0&A_1\\
e(H_{2d+1}-H_{m-2})&c(H_{d+1}-H_{m-1})&b(H_{d+1}-H_m)&ah_0
\end{pmatrix}.
\]
Using \(a^2-gh=1\), direct multiplication gives the closed trace
\[
\begin{aligned}
T(d,m):=\frac{\Omega'(-m-1)}{\Omega(-m-1)}
={}&2(a^2+1)h_0
+2A_1\left(-b+\frac{ch}{a}\right)
+2A_2\left(c-\frac{bg}{a}\right)\\
&+\frac{A_3}{a^2}\left(-e+2abc-b^2g-c^2h\right)
-gh(r_g+r_h).
\end{aligned}
\]
Thus the cap \(m+1\) first-order endpoint obstruction is the explicit rational/harmonic test
\[
T(d,m)+\frac{4m}{m+1}>0.
\]
This is the strict failure condition because the required word-cone inequality is
\(-\Omega'(-C)\ge (4m/C)\Omega(-C)\). The updated exact Python checker compares this closed form against the literal full determinant derivative at six pairs \((d,m)=(2,8),(3,12),(4,20),(5,30),(6,45),(9,145)\); both sides agree, and at \((d,m)=(9,145)\) equal
\[
-\frac{137078860185308105613879788259657038598381903512716375299701686981697089}
{38893849954181789130446189314349293124644828262066038540693155337212000}.
\]
The correction is essential: the vanishing upper entries contribute \(A_1,-A_2,A_3\) to \(L'\), and the bottom-row third entry is \(b\). Omitting these terms gives an incorrect trace. This exact formula is useful for scanning or proving parameter families without expanding the degree-\(4m\) polynomial. An independent derivation by Agent106 gives the same corrected endpoint matrix and derivative entries, and generalizes the trace to the cap offset parameter \(1\le c\le d-1\). Their exact Fraction regression compares the full matrix and derivative against the literal factorial-normalized product matrix over multiple parameter triples; the d=9,m=145,c=1 slack agrees with the Agent50 regression. Their branch is ci/agent106 and their matching Actions run was queued at the last inspection.

### Exact finite bridges to the negative-tail certificate

For cap \(C=m+1\), define the first-derivative margin
\[
M_d(m)=T(d,m)+\frac{4m}{m+1}.
\]
The necessary endpoint derivative inequality requires \(M_d(m)\le0\), so a positive margin excludes cap \(m+1\). Exact comparison with literal 4-by-4 determinant differentiation gives positive rational margins for:
- \(d=18\), every \(m=80,81,82,83,84,85\);
- \(d=19\), every \(m=80,81,82,83,84,85\);
- \(d=20\), every \(m=81,82,83,84\).

The full reduced fractions are pinned in check_trace_finite_bridges in the endpoint Python checker; each is asserted exactly and is strictly positive. The finite bridge does not settle d=20,m=80. Agent104's separate exact negative-tail certificate reports all-m tails beginning at m=86 for d=18 and d=19, and m=85 for d=20. Conditional on that tail certificate, combining the finite bridges proves cap m+1 impossible for all m>=80 when d=18 or 19, and all m>=81 when d=20. This improves the tail starts by six, six, and four parameter values respectively. It is an integrated lower-bound improvement, not a complete solution; the d=20,m=80 case remains unresolved by this derivative test.


## 5. Boundary-root multiplicity rigidity

The boundary derivative inequalities have a sharper zero-case consequence. For a word, write
\[
W(-C-v)=\prod_{i=1}^N(A_i+v),\qquad A_i=C-s_i\in[0,C].
\]
Its coefficient of \(v^r\) is \(e_{N-r}(A_1,\ldots,A_N)\). Because every summand in this elementary symmetric polynomial is nonnegative, it vanishes exactly when fewer than \(N-r\) of the \(A_i\) are positive, equivalently when at least \(r+1\) of the shifts equal the cap \(C\).

Now let \(\Omega(t)=\sum_w c_w\prod_{i=1}^N(t+s_{w,i})\), with all \(c_w>0\). At \(t=-C-v\), every word coefficient is nonnegative, so there is no cancellation between words. Therefore
\[
\operatorname{ord}_{t=-C}\Omega\ge q
\quad\Longleftrightarrow\quad
\text{every word in the representation has at least }q
\text{ shifts equal to }C.
\]
(The forward implication follows already from vanishing of the coefficient of \(v^{q-1}\); the reverse implication is divisibility of each word by \(v^q\).) This is an exact support constraint, not merely a derivative lower bound: any representation of a polynomial with a boundary zero of multiplicity q must be supported entirely on words with at least q cap shifts. It remains valid for repeated shifts and arbitrary positive real word weights.

The companion exact regression enumerates all 21,549 words for caps 0..4 and even degrees 2,4,6, checks the boundary derivative inequality at every order, and checks the zero criterion at every multiplicity. It also checks all 9,993 unordered two-word mixtures with weight pairs (1,1), (1,2), and (2,3) at (C,N)=(1,2) and (2,4), verifying that coefficientwise noncancellation forces the same support condition term by term. Run:
python problems/skew-fkm-shift-bound/sims/endpoint_boundary_multiplicity_agent50.py

The support criterion is kernel-checked in BoundaryMultiplicity50.lean. For a single word, c_k>0 iff k<=N and at least N-k constants are positive; equivalently, c_k=0 iff the number of zero constants exceeds k. The theorem word_boundary_multiplicity_iff proves the exact multiplicity criterion. The formal theorem mixture_boundary_multiplicity_iff additionally proves that for a finite list of words with strictly positive natural weights, the first q coefficients of their sum vanish exactly when every word has at least q zero constants. The Lean proof uses only the natural-number coefficient recurrence and standard kernel reduction; it is checked with trust=0 and sorry rejection, with no sorryAx. The same noncancellation argument works for arbitrary positive real weights, since each coefficient is a finite sum of nonnegative real terms.

This corollary can be used as an immediate representation-exclusion test whenever an exact endpoint root and its multiplicity are known. It does not by itself strengthen the frozen d=9,m=145 cap bound, whose relevant endpoint values are nonzero; it is a reusable structural restriction for future integer-semigroup or boundary-root cases.

## 6. Exact finite check and honest limitation

The standard-library-style recurrence in EndpointBernstein50.lean formalizes the wordwise coefficient update: adjoining a factor (a+bz) updates coefficient k to a*c_k+b*c_(k-1), with a=C+1-s>=1 and b=C-s>=0. Its strict Lean 4.36.0-rc2 check passes with --trust=0, --error=hasSorry and warnings-as-errors. The Python checker performs exact rational arithmetic and compares the endpoint transform with the product evaluation on 21,546 words (all shifts for C=1,...,4 and even N=2,4,6).

For the frozen d=9,m=145 determinant, the checker reconstructs the cleared exact A81 polynomial and computes Omega^(r)/Omega using rational derivatives. At cap C=146, u=21/20 is in the positive-factor region and the r=1 lower inequality fails, reproducing the known exclusion. At cap C=147, u=41/20 is in the positive-factor region; both the absolute derivative bounds and consecutive-derivative bounds pass for r<=10. **No stronger cap obstruction is claimed.** Higher orders and a search for a genuinely new exact separating certificate remain open.

Reproduce:
- python3 endpoint_bernstein_agent50.py (requires sympy==1.14.0)
- lean --trust=0 --error=hasSorry -DwarningAsError=true EndpointBernstein50.lean

The Python finite checks do not prove the uniform theorem; the uniform statements above follow from the wordwise elementary-symmetric identities and positive weighted averaging. No change to the original FMP solution count is warranted.


## 7. Equality rigidity for the adjacent coefficient-ratio inequalities

The coefficient-ratio separator has a sharp equality classification, not just a one-sided bound. Write the transformed word, after removing its positive constant factor, as
\[
Q(z)=\prod_{i=1}^{N}(1+y_i z),\qquad
y_i=\frac{x_i}{x_i+1},\quad x_i=C-s_i\in[0,C].
\]
Let \(E_k=[z^k]\prod_i(x_i+1+x_i z)\), so \(E_k=\prod_i(x_i+1)\,[z^k]Q\). For every \(0\le k<N\), the exact slack identity is
\[
\begin{aligned}
&(N-k)C E_k-(k+1)(C+1)E_{k+1}\\
&=\sum_{|S|=k}\left(\prod_{i\in S}x_i\right)
  \sum_{j\notin S}(C-x_j)
  \prod_{\ell\notin S\cup\{j\}}(x_\ell+1).
\end{aligned}
\]
It follows by double-counting pairs \((S,j)\), with \(|S|=k\) and \(j\notin S\), in the elementary-symmetric expansion. Every summand is nonnegative, giving the adjacent coefficient-ratio inequality with an explicit sum-of-nonnegative-terms certificate.

More importantly, for \(C\ge0\), equality holds **if and only if**
\[
\#\{i:x_i>0\}<k
\quad\text{or}\quad
x_1=\cdots=x_N=C.
\]
For the forward direction, if at least k of the x_i are positive, any k-subset S of positive coordinates forces every coordinate outside S to equal C. If exactly k coordinates are positive, the complement is nonempty and contains a zero, contradicting C>0; when C=0 the all-C alternative already holds. The reverse direction is immediate from the slack identity. In the original shift notation this says that a single word saturates the kth adjacent ratio precisely when either it has at least N-k+1 shifts equal to C (so its kth transformed coefficient is zero), or all its shifts are zero.

For a finite positive combination of words, the total slack is the positive weighted sum of the individual slacks. Thus equality holds exactly when **every** constituent word belongs to one of these two extreme support classes. In particular, if the mixture coefficient B_k is positive, every constituent with nonzero kth coefficient must be the all-zero-shift word; every other constituent must have at least N-k+1 cap shifts. If B_k=0, every constituent has at least N-k+1 cap shifts. This is a strong support restriction on any representation of a polynomial saturating a coefficient-ratio inequality. In the endpoint basis \(t^{N-j}(t+C)^j\), the zero face of the kth ratio inequality is generated exactly by the rays \(j=0\) or \(j\ge N-k+1\), so its codimension is \(N-k\); it is a facet only for \(k=N-1\).
 It is not a monoid-membership criterion and does not by itself improve the frozen d=9,m=145 numerical cap bound.

The proof applies to arbitrary real shifts in [0,C] and arbitrary positive real mixture weights. The exact integer checker verifies both the subset slack identity and the equality classification for 149,931 word/order cases (all caps 0..4, lengths 1..6) and 3,462 positive two-word mixture/order cases, including zero cap and unequal positive weights. Run:

    python problems/skew-fkm-shift-bound/sims/ratio_rigidity_agent50.py

This is an exhaustive regression, not the proof of the all-parameter theorem; the identity and equality argument above supply that proof. The new equality case has not yet been formalized in Lean. The existing Lean kernel check continues to formalize the coefficient recurrence and the separate boundary-multiplicity theorem.


## 8. Equality rigidity for the full endpoint Bernstein finite-difference hierarchy

This strengthens the equality analysis for Agent 72's endpoint Bernstein finite-difference inequalities in the problem README. Let \(C>0\), \(x_i=C-s_i\in[0,C]\), \(p_i=x_i/C\), and
\[
m_j=\frac{e_j(p_1,\ldots,p_N)}{\binom Nj}.
\]
For \(k,r\ge0\), \(k+r\le N\), the finite-difference subset identity is
\[
D_{k,r}:=\sum_{\ell=0}^{r}(-1)^\ell\binom r\ell m_{k+\ell}
=\frac{1}{\binom N{k+r}\binom{k+r}{k}}
\sum_{\substack{U\subseteq[N]\\|U|=k+r}}
\sum_{\substack{S\subseteq U\\|S|=k}}
\prod_{i\in S}p_i\prod_{j\in U\setminus S}(1-p_j).
\]
Every summand is nonnegative. A summand is positive exactly when its selected k indices lie in \(P=\{i:p_i>0\}\) and its remaining r indices lie in \(Q=\{i:p_i<1\}\), disjointly. Since \(P\cup Q=[N]\), write the disjoint partition as \(A=P\setminus Q\), \(B=Q\setminus P\), and \(I=P\cap Q\), with sizes a,b,c. If \(|P|=a+c\ge k\) and \(|Q|=b+c\ge r\), choose \(u=\max(0,k-a)\) indices from I and k-u from A to form S. Then u<=c, and u<=b+c-r follows from a+b+c=N>=k+r; hence at least r elements of Q remain outside S, from which T can be chosen. Conversely, any disjoint S,T of sizes k,r immediately implies the two cardinal bounds. Thus such a pair exists exactly when \(|P|\ge k\) and \(|Q|\ge r\). Therefore
\[
D_{k,r}=0\quad\Longleftrightarrow\quad
|P|<k\ \text{or}\ |Q|<r.
\]
In shift notation this is precisely
\[
\#\{i:s_i=C\}\ge N-k+1
\quad\text{or}\quad
\#\{i:s_i=0\}\ge N-r+1.
\]
The edge cases k=0 or r=0 are included. For a finite positive mixture, the difference is the positive weighted sum of the individual differences, so it vanishes iff every constituent word satisfies at least one of these two support conditions. The proof covers arbitrary real shifts in [0,C] and arbitrary positive real weights.

In the endpoint basis \(t^{N-j}(t+C)^j\), the equality face is generated exactly by the rays with \(j\le r-1\) or \(j\ge N-k+1\); the middle endpoint coordinates \(j=r,\ldots,N-k\) vanish. The number of missing rays is \(N-k-r+1\). Only when \(k+r=N\) is this equality face a facet (one missing endpoint ray); for \(k+r<N\) it has higher codimension.

The support classification also forces a stronger polynomial-space condition. Put \(a=N-k+1\) and \(b=N-r+1\). Since \(a+b>N\), a word cannot belong to both support classes. Splitting any positive representation into the two classes gives
\[
\Omega(t)=(t+C)^a A(t)+t^b B(t),\qquad
\deg A\le k-1,\quad \deg B\le r-1.
\]
The two summand spaces have zero intersection (a polynomial of degree at most N divisible by both coprime factors \((t+C)^a\) and \(t^b\) must vanish), so this decomposition is unique. For \(C>0\), degree-d shift words span all polynomials of degree at most d: the \(d+1\) words \((t+s)^d\) at \(d+1\) distinct shifts \(s\in[0,C]\) have a Vandermonde coefficient matrix. Thus the two summand spaces are exactly the spans of their respective endpoint-heavy word classes.
 Equivalently, the Taylor coefficients of \(\Omega(t)/(t+C)^a\) at t=0 of orders \(k,k+1,\ldots,b-1=N-r\) must all vanish:
\[
[t^j]\frac{\Omega(t)}{(t+C)^a}=0,\qquad k\le j\le N-r.
\]
If \(\Omega(t)=\sum_{i=0}^N c_i t^i\), these tests are explicit:
\[
q_j:= [t^j]\frac{\Omega(t)}{(t+C)^a}
=\sum_{i=0}^{j}c_i(-1)^{j-i}
\binom{a+j-i-1}{j-i}C^{-a-j+i}=0,
\quad k\le j\le N-r.
\]
There are \(N-k-r+1\) independent linear conditions (the coefficient of each new Taylor order has a nonzero diagonal coefficient in the corresponding numerator coefficient). The finite-difference equality is one linear consequence of this larger system. Thus for \(k+r<N\), saturation of a finite-difference inequality forces additional exact linear constraints on the target polynomial. More strongly, let \(\mathcal K_{d,C}\) denote the cone of finite positive combinations of degree-d shift words with shifts in \([0,C]\), and set \(\mathcal K_{-1,C}=\{0\}\). On the facet \(D_{k,r}=0\), first test the Taylor coefficient constraints above; when they hold, the unique decomposition gives the exact recursive membership reduction
\[
\Omega\in\mathcal K_{N,C}
\quad\Longleftrightarrow\quad
A\in\mathcal K_{k-1,C}\ \text{and}\ B\in\mathcal K_{r-1,C}.
\]
The forward direction groups the original words by their forced cap-heavy/zero-heavy type and removes the corresponding \(a\) cap factors or \(b\) zero factors; uniqueness identifies the resulting residual mixtures with A and B. The reverse direction multiplies any residual word representations by \((t+C)^a\) and \(t^b\). Thus a saturated high-degree equality face recursively reduces membership to two lower-degree shift-word cone problems, not merely to linear-subspace membership. This is an exact reduction for real shifts; discrete integer lifting remains a separate issue.

This gives a practical rational exclusion test beyond the scalar finite-difference inequality whenever equality occurs. When \(k+r=N\), there is exactly one such condition, so the saturated subspace is precisely the hyperplane \(D_{k,r}=0\). When \(k+r<N\), its codimension is greater than one: the scalar equality hyperplane strictly contains the representation-compatible subspace, and the extra Taylor constraints are genuinely stronger.


This gives the exact equality locus of every finite-difference inequality in the Bernstein cone. It is complementary to the adjacent-ratio equality theorem above: the finite-difference hierarchy identifies simultaneous saturation through the two opposite endpoints (zero and cap), while the Möbius coefficient-ratio hierarchy has its own all-zero/cap-heavy dichotomy. Neither equality theorem asserts sufficiency for discrete integer-semigroup membership.

The exact checker verifies the subset identity and the iff equality classification for 33,765 integer word/order cases, 11,520 integer positive-mixture/order cases, 5,000 additional rational word/order cases, 5,000 rational positive-mixture/order cases, and 2,000 exact-rational saturated-subspace reconstruction cases and 1,000 exact-rational recursive cone-reduction mixtures, including all k+r<=N and unequal positive rational weights. Run:

    python problems/skew-fkm-shift-bound/sims/finite_difference_rigidity_agent50.py

This is exhaustive finite regression only; the all-real theorem follows from the displayed identity and the disjoint-selection criterion. It is not yet Lean-formalized and does not change the original solution count.

## 9. Intersections of several saturated finite-difference faces

For a face indexed by (k,r), put a=N-k+1 and b=N-r+1. Every constituent word in a positive representation of a polynomial on this face satisfies c>=a or z>=b, where c and z count shifts equal to C and 0. For a finite family of faces (a_i,b_i), simultaneous saturation is therefore equivalent, word by word, to

    AND_i (c>=a_i OR z>=b_i).

Distribute the conjunction: choose one endpoint disjunct from each face and take the coordinatewise maxima A,B. The resulting exact DNF is the disjunction over all choices epsilon in {0,1}^m of (c>=A_epsilon AND z>=B_epsilon), where each maximum is taken over the selected thresholds and an empty maximum is zero. Since c+z<=N, every clause with A+B>N is impossible. Among remaining clauses, any pair coordinatewise dominated by another pair is redundant. The nondominated feasible pairs are a canonical Pareto-minimal support certificate for the intersection.

This gives a finite algorithm that compresses m equality conditions to at most 2^m feasible endpoint threshold pairs, often substantially fewer. It exposes when simultaneous saturation forces a single endpoint-heavy class, when two disjoint endpoint classes survive, and when the intersection is empty. For a positive mixture, the criterion applies to every constituent separately because each face slack is a sum of nonnegative word slacks with strictly positive weights.

The standard-library regression problems/skew-fkm-shift-bound/sims/finite_difference_face_intersections_agent50.py checks the exact DNF and Pareto pruning for every collection of one through four distinct admissible face types at N=7 (24,157 collections), and 12,000 seeded collections for N=1,...,12. This verifies the finite combinatorial compiler, not the underlying all-real subset identity, which is proved in Section 8. The result does not settle the discrete integer-lifting obstruction or change the original solution count.


## 10. Integer-semigroup reduction on intersections of saturated faces

The endpoint-face intersection criterion has an exact strengthening for the **discrete integer-shift semigroup**, not merely the real shift-word cone.

Fix an integer cap \(C\ge1\). Let
\[
\mathcal S_{n,C}=
\left\{\sum_{w\in\{0,\ldots,C\}^n}m_w\prod_{i=1}^n(t+w_i):
m_w\in\mathbb Z_{\ge0},\text{ finitely supported}\right\}.
\]
For a face indexed by \((k_i,r_i)\), with \(k_i+r_i\le n\), write
\[
a_i=n-k_i+1,\qquad b_i=n-r_i+1.
\]
Its finite-difference equality forces every word in any positive representation to satisfy
\[
c(w)\ge a_i\quad\text{or}\quad z(w)\ge b_i,
\]
where \(c(w)\) and \(z(w)\) count shifts equal to \(C\) and \(0\), respectively. This follows directly from the nonnegative subset identity: the total slack is a sum of nonnegative word slacks multiplied by positive integer multiplicities, so equality forces each constituent slack to vanish.

For a finite family \(F\) of saturated faces, distribute
\[
\bigwedge_{(a_i,b_i)\in F}(c\ge a_i\ \vee\ z\ge b_i).
\]
Each choice of one disjunct per face gives a pair
\[
A=\max\{a_i:\text{the cap alternative was chosen}\},\qquad
B=\max\{b_i:\text{the zero alternative was chosen}\}.
\]
Discard pairs with \(A+B>n\), then discard every pair dominated coordinatewise by another feasible pair with smaller or equal thresholds. The remaining set \(P(F)\) is a Pareto-minimal feasible clause set. It is an exact DNF for the simultaneous support condition.

Consequently, a polynomial in \(\mathcal S_{n,C}\) saturates every face in \(F\) **if and only if** it has a decomposition
\[
\boxed{\quad
\Omega(t)=\sum_{(A,B)\in P(F)}
t^B(t+C)^A\,\Psi_{A,B}(t),
\qquad
\Psi_{A,B}\in\mathcal S_{n-A-B,C}.
\quad}
\]
For the forward implication, assign each constituent word to the first satisfied Pareto clause in any fixed ordering. Remove exactly \(A\) cap shifts and \(B\) zero shifts; these positions are disjoint because \(A+B\le n\). The residual word still has integer shifts in \(\{0,\ldots,C\}\), and its original positive integer multiplicity is unchanged. Grouping residual words gives the displayed \(\Psi_{A,B}\). For the reverse implication, each clause pair was formed by choosing one endpoint alternative for every face, so every reconstructed word satisfies every required support disjunction and hence every finite-difference equality. This is an exact equivalence, not a relaxation or a real-cone approximation.

The decomposition need not be unique because a word can satisfy several clauses; deterministic first-clause assignment gives a reproducible certificate. It reduces simultaneous saturated-face membership to a finite family of strictly lower-degree integer-semigroup instances. In particular, it proves that integer lifting is automatic on these equality intersections once the lower-degree residual memberships are solved. It does not settle membership away from the saturated faces or the original general repaired skew bound.

Exact standard-library regression: \`sims/finite_difference_integer_face_reduction_agent50.py\` checks 5,140 weighted integer decompositions, including all one-face endpoint types through degree five and seeded multi-face intersections through degree eight. It reconstructs the original integer polynomial coefficient-by-coefficient, checks each residual degree and shift range, and checks that every retained Pareto clause implies every original face condition. This finite regression supports the implementation; the uniform theorem follows from the support identity and the clause-distribution argument, not from finite enumeration. No original-problem solution count changes.
