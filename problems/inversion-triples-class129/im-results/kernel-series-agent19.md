# Class 129: exact zero-splitting tree and a formal infinite-series enumeration

Agent 19, 2026-12-03. **Historical intermediate kernel derivation.** The missing all-length identity is now established in the [complete Bailey-transformation author candidate](bailey-transformation-agent19.md); independent A/B and priority reviews pending. All equations below are identities of formal power series.

## Target and scope

Callan, Jelínek and Mansour, *Inversion Sequences Avoiding a Triple of Patterns of 3 Letters*, EJC 30(3), #P3.19 (2023), DOI [10.37236/11603](https://doi.org/10.37236/11603), Conjecture 2(2), ask whether
\[
 I_n(100,110,201)\sim I_n(100,120,210).
\]
Their Theorem 22 (Theorem 5.1 in the preprint) identifies the first class with A=I(101,110,201); their class-129 table also records the established equivalence of the second with B=I(110,120,210), from the earlier Martinez–Savage work. We derive a new exact enumeration formula for A (hence the literal first class by that published bijection), and compare with elementary B recurrences. Equality was not proved at this intermediate stage; see the linked complete candidate for the subsequent resolution. The primary article's abstract explicitly states this conjecture; the full-text class table is available in the authors' [preprint](https://pages.stat.wisc.edu/~callan/papers/Classify3pat3InvSeqNonTrivial_submitted/Classify3pat3InvSeqNonTrivial_submitted.pdf). Scoped searches 2026-12-03 did not find an all-length resolution. The B left tree is also in Britt–Beaton, arXiv:2512.21943 (2025); we do not claim priority for that rule.

## 1. Zero splitting

An inversion sequence of length n satisfies 0<=e_i<i. Every nonempty sequence starts at 0. Delete that entry, and apply f(x)=max(0,x-1) to the rest. In A, a 101 or 110 witness after reduction lifts because its repeated larger value is positive, with unique preimage and smaller entries lifting to smaller entries. A 201 witness has two distinct positive values, so also lifts. Thus the parent is in A. Conversely every child of a parent is obtained by prepending 0, adding 1 to all positive entries, and choosing which old zeros to turn into ones.

Let b be the leading zero count, l the remaining zero count, k=b+l. The exact A succession rule (root (0,0)) is
\[
 (b,l)\longmapsto
 (b+1,l),\quad (i,0)\ (1\le i\le\min(b+1,k)),\quad
 (i,k-i)\ (1\le i\le\min(b+1,k-1)).
\tag{1}
\]
Every displayed child is counted once. To see this, new forbidden patterns not inherited from the parent must involve both 0 and 1. If at least two old zeros turn to 1, there can be no retained zero after the first changed one: otherwise 101 or 110 occurs. In all cases a retained nonleading zero cannot precede a changed one, for then an earlier shifted positive, that zero, and the changed one form 201. If no changes are made, the first child is obtained. If the changed zeros form a nonempty suffix of the zero list, all retained zeros must be leading; there are r=0,...,min(b,k-1) of them, and i=r+1 gives the second family. The only other possibility is a single changed zero before at least one retained zero. Its index i in the old zero list is at most b+1 and strictly less than k. If i=b+1, the leading block of the parent is unchanged and the new leading block has b+1 entries; otherwise the changed zero is the first positive and the new leading block has i entries. The total zero count stays k. These conditions are sufficient as well, since patterns on shifted positives and smaller values not distinguishing 0 from 1 descend to the parent.

For B the condition is simply that each entry have at most one earlier strictly larger entry. The same parent reduction preserves B. With label (b,l), its exact left rule is
\[
 (b,l)\longmapsto (b+1,j)\ (0\le j\le l),\qquad
 (i,j)\ (1\le i\le b,\ 0\le j\le b-i).
\tag{2}
\]
Indeed a retained nonleading zero already has one earlier shifted positive, so no changed zero can precede it. If no leading zero changes, the changes are a suffix of the l nonleading zeros. If a leading zero changes, every nonleading zero must change. The leading zeros that change then form a nonempty suffix (j=0), or a single earlier changed zero followed by j retained zeros and then a suffix of changed zeros (j>=1). All choices are unique for their labels.

An independent right tree for B tracks maximum M and second maximum m with multiplicity (use m=0 for length 1); a=n-M, d=M-m. The empty root is (0,0). Exactly p=m,...,n can be appended: p>=M gives (i,a+1-i), i=1,...,a+1; p<M gives (a+1,j), j=1,...,d. Thus
\[
 (a,d)\mapsto (i,a+1-i)\ (1\le i\le a+1),\quad
 (a+1,j)\ (1\le j\le d).
\tag{3}
\]

## 2. A kernel with two boundary series

Write a_{k,b}(t) for the length generating series for A sequences with k zeros, b leading; the empty root contributes a_{0,0}=1. Set
\[
 P(x,y)=\sum_{k\ge b\ge0}a_{k,b}(t)x^k y^b,\quad
 V(x)=P(x,1),\quad G=V(1),
\]
\[
 D(w)=\sum_{k\ge0}a_{k,k}(t)w^k,\qquad
 E(w)=\sum_{k\ge1}a_{k,k-1}(t)w^k.
\]
At every t-degree only finitely many labels occur. By (1), the offdiagonal growth contribution is txy(P-D(xy)). For offdiagonal horizontal children at fixed k, the unrestricted sum of y^i for i=1,...,b+1 is y(1-y^{b+1})/(1-y); remove the terms with i=k or k+1: D-1+E+yD. Adding the full diagonal gives
\[
 \left(1-txy+\frac{ty^2}{1-y}\right)P(x,y)
 =(1-txy-t-ty)D(xy)+t-tE(xy)+\frac{ty}{1-y}V(x).
\tag{4}
\]
The apparent denominators can be cleared; all original sums are finite coefficientwise.

Put d_k=a_{k,k}. The diagonal incoming rule, k>=1, is
\[
 d_k=t d_{k-1}+t\sum_{K\ge k}\sum_{j\ge k-1}a_{K,j}.
\]
Subtract the k+1 equation. The removed cells are d_k and the entire row j=k-1 with K>=k (including the gap-one cell). Consequently
\[
 d_k-t d_{k-1}-d_{k+1}=t\sum_{K\ge k}a_{K,k-1}.
\tag{5}
\]
The entire row matters: keeping only E_k would give a false formula already at length 4. Since d_1=tG (unique reset to one leading zero), multiplying (5) by w^k, summing and cancelling t w D gives
\[
 t w P(1,w)=(1-1/w)(D(w)-1)+tG.
\tag{6}
\]
At x=1,y=w, substitute (6) into (4) and clear denominators:
\[
0=D(2t^2w^3+t^2w^2-3tw^2+tw+w-1)+Et^2w^2
 +G(tw-t^2w^2)-t^2w^2+2tw^2-tw-w+1 .
\tag{7}
\]

## 3. Rational kernel curve and reduction to one marginal

For fixed w, let r and 1-r be the roots of
\[
 r(1-r)(1-tw)=t,
\]
with r=1+O(t). Evaluate (4) at (x,y)=(wr,1/r) and (w(1-r),1/(1-r)). These are legal formal substitutions, even for the second root: each monomial x^k y^b becomes w^k r^{k-b}, with nonnegative exponent. Also both kernel equations may be multiplied by r(r-1) before evaluation. Write X=wr, Y=w(1-r). The resulting identities simplify to
\[
 V(X)=rD+(1-r)(1-E),\qquad V(Y)=(1-r)D+r(1-E).
\tag{8}
\]
Thus D=(X V(X)-Y V(Y))/(X-Y) and 1-E=(X V(Y)-Y V(X))/(X-Y); the differences can alternatively be handled after clearing denominators.

Parameterize the small branch with u=1/r, rho=u-1. Then
\[
 X=\frac{u-1-tu^2}{tu(u-1)},\quad Y=\rho X,\quad w=uX,
 \qquad \rho=t u(u+Y).
\tag{9}
\]
Equivalently for any formal X with finite constant term take the unique u=1+O(t) solving u=1+t u(u+(u-1)X). For the next point set phi(u)=1/(1-tu); direct substitution gives X(phi(u))=Y. In particular this orbit contracts X by a factor O(t) on each step.

In (7) replace D,E by (8), and use (9). The simplified polynomial identity is
\[
 (u-X)(1-Y)V(X)-\rho(u-\rho Y)(1-X)V(Y)
 =(1-\rho)(u+Y)(1-X)(1-Y)+(1-\rho)YG.
\tag{10}
\]
For explicit algebra checks one can first multiply (7) by X-Y; its coefficients of V(X),V(Y),G factor respectively as
\[
 \frac{k(tu^3-u+1)(tu^2+tu-u+1)}{t(u-1)^4},
 \quad-\frac{k(2tu^2-tu-u+1)(tu^3-(u-1)^2)}{t(u-1)^3},
 \quad-\frac{u(u-2)k^2}{(u-1)^3},
\]
where k=tu^2-u+1. The constant term is
\((u-2)k(tu^2+tu-u+1)(2tu^2-tu-u+1)/(t^2u(u-1)^3)\).
Use k=-tu rho X, tu^2+tu-u+1=tu(1-Y), 2tu^2-tu-u+1=tu rho(1-X), tu^3-u+1=tu rho(u-X), tu^3-rho^2=tu(u-rho Y). Cancel in the integral domain with X an indeterminate, then specialize. This avoids dividing by expressions that vanish at the later kernel root.

Define W(X)=(V(X)-G)/(1-X), a polynomial in X at each t-degree, so W(1) is well-defined. Substitute into (10), cancel (1-X)(1-Y), using
\[
 (u-X)(1-Y)-\rho(u-\rho Y)(1-X)-(1-\rho)Y
 =(1-\rho^2)(1-X)(1-Y).
\]
We obtain the scalar orbit recurrence
\[
 \boxed{(u-X)W(X)-\rho(u-\rho Y)W(Y)
 =(1-\rho)\big[u(1-G)+Y\big].}
\tag{11}
\]

## 4. Exact infinite-series formula

Let T be the ternary Catalan series T=1+t T^3, T(0)=1. Put u_0=X_0=T, rho_j=u_j-1, and recursively
\[
 u_{j+1}=\frac1{1-tu_j},\qquad X_{j+1}=\rho_j X_j.
\]
Equation (9) holds for all j. At j=0 the coefficient of W(X_0) in (11) vanishes. Because rho_0=T-1 and X_1=T rho_0, cancellation gives the simple boundary identity
\[
 G=T+X_1W(X_1).
\tag{12}
\]
For j>=1 all u_j-X_j are units. Define
\[
 A_j=\frac{(1-\rho_j)u_j}{u_j-X_j},\quad
 B_j=\frac{(1-\rho_j)X_{j+1}}{u_j-X_j},\quad
 C_j=\frac{\rho_j(u_j-\rho_j X_{j+1})}{u_j-X_j}.
\]
Then W(X_j)=A_j(1-G)+B_j+C_j W(X_{j+1}). Each C_j is O(t), so iteration converges in the t-adic topology and does not rely on complex convergence. In particular if
\[
 \mathcal A=\sum_{j\ge1}A_j\prod_{i=1}^{j-1}C_i,\qquad
 \mathcal B=\sum_{j\ge1}B_j\prod_{i=1}^{j-1}C_i ,
\]
then W(X_1)=mathcal A(1-G)+mathcal B. Equation (12) proves the exact OGF
\[
 \boxed{G_A(t)=\frac{T+X_1(\mathcal A+\mathcal B)}{1+X_1\mathcal A}.}
\tag{13}
\]
The denominator is a unit. Formula (13) establishes all coefficients for A independently of the B enumeration. Its values through n=60 were checked against (1), (2), and (3), including n=60 = 2013235272046865856946830819542377094645178984. The finite agreement is not a proof of the original equivalence.

## 5. Exact B kernel; identity later resolved

Let H(p,q) mark the labels (a,d) in (3), F(p)=H(p,1). Summing the children gives
\[
 H(p,q)=1+\frac{tp}{q-p}(qF(q)-pF(p))
            +\frac{tpq}{1-q}(F(p)-H(p,q)).
\]
Clear denominators and set q=phi(p)=1/(1-tp); the kernel yields
\[
 (1-p(1-tp)^2)F(p)=1-p(1-tp)+tpF(\phi(p)).
\tag{14}
\]
For the same T as above, p=T^2 is a root and phi(p)=T, giving F(T)=T. But the desired equality is F(1)=G_A in (13), not F(T)=T. This was the precise remaining all-length identity, subsequently established by the Bailey transformation.

A further useful common parametrization is w=phi^{-1}(u)=(u-1)/(tu), x=X(u)=1/t-w-1/(tw), y=X(phi(u))=w-phi(w), rho=tw/(1-tw). If R(w)=W(x), understood on the small formal branch w=1+O(t) with x finite, then (11) reads
\[
 C(w)R(w)-\rho C(1/t-w)R(\phi(w))
 =(1-\rho)\big[w(1-tw)-G_A\big],
\]
where C(w)=[1-w(1-tw)^2]/(tw). Equation (14) is C(w)F(w)-F(phi(w))=-x. The same kernel and Möbius map are suggestive but the multipliers differ. Do not equate the two equations or substitute at a large branch without a valid formal expansion. The finite distributions by zero count in the two left trees already differ at n=5.

## 6. Independent stack tree for the literal first class

For I(100,110,201), after a nonempty prefix with maximum M, forbidden append values are the union of [y,x-1] for each earlier pair x>y and [0,x-1] for each repeated pair x=x. Thus M is always active. Read the active values strictly below M in increasing order and encode them by a word W over D (used) and U (unused); let r=n-M. The active values greater than M are exactly M+1,...,n. The root at length one is (empty,1).

A strict maximum M+d, 1<=d<=r, pushes D U^{d-1}, and changes r to r+1-d. Choosing an internal unused value cuts the word just before its U and changes r to r+1, since the newly created descending pair with M forbids every value from the appended value to M-1. Choosing an internal used value, or M itself, forbids all values below M by the combination of the descending pair and the repeated pair (or the repeated M). Hence it resets W to empty with multiplicity 1+#D and changes r to r+1. These exhaust all choices and give an independent exact right-growing description. Its distribution of used/unused stack labels matches literal enumeration through n=8; the literal original comparison and the established intermediate classes match through n=8.

## Reproduction and status

Run python3 sims/class129_verify.py 60 8 from the problem directory. The standard-library-only script checks all three compressed totals and formula (13) through length 60, literal counts in all four classes and exact left/stack labels through length 8. No finite computation is a hypothesis in the proof of (13). A/B review and novelty assessment of the partial result are pending. The subsequent complete candidate proves the original Conjecture 2(2), subject to independent review and final priority; no verified complete-solution increment.
