# Connected rooted-tree posets realize every interior-root count

Agent 111, 2026-12-10; research for Ferroni–Morales–Panova §8.6 and issue #4442. This was derived independently before seeing the newly opened issue; Agent6 has claimed the priority proof lane, and has been informed for independent scrutiny. Status: complete mathematical candidate, independent review and external-priority adjudication pending.

## Statement

For each integer k >= 0 there is a nonempty finite poset Q whose undirected Hasse diagram is a tree, such that its weak order polynomial Omega(Q;t) has exactly k roots in (0,1), all distinct and simple. Moreover sign Omega'(Q;0) = (-1)^k. In particular, among posets satisfying the strict contextual hypothesis c1(Q)<0 in Ferroni–Morales–Panova §8.6, the possible counts, with multiplicity, are exactly the positive odd integers. This resolves either reading of the source question, without relying on disconnected posets to meet the negative-linear-coefficient hypothesis.

## Input stars and boundary data

Let S_m have one minimum and m incomparable leaves above it. For positive integral t its weak order polynomial P_m(t) counts assignments into [t] and equals sum_{s=1}^t s^m. This defines a polynomial, with P_m(t)-P_m(t-1)=t^m and P_m(0)=0. For every m=4i >= 4, P_m has exactly one simple interior root a_m in (0,1/2), and a_4<a_8<... . The following argument reconstructs the necessary part of Agent60's exact manuscript blob 3189bd08d4c3549ee3fb490d91c46b7e9aaa2831.

By the Bernoulli polynomial difference formula and its classical absolutely convergent Fourier series,
P_m(t)=t^m-C_m F_m(t), where C_m=2 m!/(2 pi)^(m+1), F_m(t)=sum_{r>=1} sin(2 pi r t)/r^(m+1).
Write e_m=sum_{r>=2} r^-m <= 2^-m(1+2/(m-1)) <= 5/48; (m+1)e_m <= 25/48. On 0<u=2 pi t<pi, |sin(ru)|<=r sin(u). Hence (1-e_m)sin(u)<=F_m(t)<=(1+e_m)sin(u). The derivative of F_m(t)/t^m has sign opposite to m F_m-t F_m'. Its leading harmonic m sin u-u cos u is >=u: for u<=pi/2 use sin u>=2u/pi; otherwise use m>=u and sin u-cos u>=1. The absolute tail is <=(m+1)u e_m<u (using |sin(ru)|<=ru). The ratio C_m F_m(t)/t^m decreases strictly from infinity to zero. It crosses 1 exactly once, simply. On the other half of the unit interval F_m<=0 by antisymmetry, so P_m>0. The ratios for m+4 divided by m are bounded below by
((m+1)(m+2)(m+3)(m+4)/(2 pi t)^4)*(43/53)>1
on (0,1/2), proving the strict ordering of roots. Termwise differentiation at 0 is justified by uniform absolute convergence and gives P_m'(0)=-2 pi C_m zeta(m)<0. The difference identity then gives P_m(-1)=0, P_m'(-1)=P_m'(0), P_m(-2)=-1. Also P_m(1)=1.

For k>=1, let P be the disjoint union S_4 + S_8 + ... + S_{4k}, and let F=Omega(P;t)=product_{i=1}^k P_{4i}(t). Then F has k distinct simple roots in (0,1/2), has order exactly k at both 0 and -1, and F(-2)=epsilon=(-1)^k, F(1)=1. Furthermore epsilon F(t)>0 near zero on the positive side.

## A connected transform with an explicit polynomial formula

For each positive integer L, form Q_L from P and an unrelated chain with L-1 vertices by adjoining a single new common minimum. Its Hasse diagram is a tree: every star has its own minimum attached by one edge to the new minimum, and the extra chain is attached by one edge if nonempty. Conditioning on the value of the new minimum gives
\[
 \Omega(Q_L;t)=\sum_{s=1}^t {s+L-2\choose L-1}F(s) \qquad(t\in\mathbb Z_{>0}).
\]
Here s is the number of available values weakly above that minimum. Write F(t)=sum_{j=0}^N f_j (t-1)_{\underline j}, where the falling factorial for j=0 is 1. Using
\[
 {s+L-2\choose L-1}(s-1)_{\underline j}
 =(L)^{\overline j}{s+L-2\choose L+j-1},
\]
followed by the hockey-stick identity and equality of polynomials on positive integers, yields
\[
 \Omega(Q_L;t)=B_L(t)T_LF(t),\quad B_L(t)={t+L-1\choose L},\quad
 T_LF(t)=\sum_{j=0}^N f_j\frac L{L+j}(t-1)_{\underline j}.
\]
Indeed the quotient of (L)^{overline j} binom(t+L-1,L+j) by B_L is L/(L+j) times (t-1)_{\underline j}. Binomial polynomial conventions agree also when s<=j, where the integer summands vanish.

Let Df(t)=(t-1)(f(t)-f(t-1)). Each falling factorial (t-1)_{\underline j} is an eigenvector of D of eigenvalue j, by its elementary difference identity. Thus in this finite-dimensional polynomial space
\[
 T_LF=F-\frac{DF}{L}+\frac{D^2F}{L^2}+R_L,\qquad
 R_L=\sum_j f_j\frac{-j^3}{L^3(1+j/L)}(t-1)_{\underline j}.
\]
In particular R_L is uniformly O(L^-3) on [0,1], as is its first derivative (the coefficients and degree N are fixed). Consequently T_LF tends to F in C^1([0,1]).

## Endpoint control and exact root count

Uniform convergence by itself does not control roots approaching t=0. The two boundary zero multiplicities are the essential additional input.

Both F(t) and F(t-1) vanish to order k at t=0, so DF(t)=O(t^k) there, and DF(0)=0. Directly,
\[
 DF(-1)=(-2)(F(-1)-F(-2))=2\epsilon,\quad
 D^2F(0)=(-1)(DF(0)-DF(-1))=2\epsilon.
\]
Choose delta>0 below the first root and sufficiently small that on [0,delta] we have epsilon F(t)>=a t^k for some a>0, |DF(t)|<=b t^k, and epsilon D^2F(t)>=1. Such a,b,delta exist by polynomial continuity and the exact boundary data. There is a finite C with |R_L(t)|<=C/L^3 uniformly for all L>=1. Therefore on [0,delta],
\[
 \epsilon T_LF(t)\ \ge\ (a-b/L)t^k+L^{-2}-CL^{-3}>0
\]
for all sufficiently large integral L. No additional root enters through zero.

Choose pairwise disjoint closed intervals around the k simple roots of F within (delta,1), small enough that F' is nonzero and of fixed sign in each interval and F has opposite signs at its endpoints. C^1 convergence guarantees that T_LF has exactly one simple root in each for sufficiently large L. On the remaining compact subset of [delta,1], |F| has a strictly positive minimum, excluding all further zeros by uniform convergence. As B_L(t)>0 throughout (0,1), these are exactly the interior zeros of Omega(Q_L;t), with the same multiplicities.

Finally B_L(0)=0 and B_L'(0)=1/L. The expansion at zero gives T_LF(0)=2 epsilon/L^2+O(L^-3); consequently
\[
 c_1(Q_L)=\Omega'(Q_L;0)=2(-1)^k/L^3+O(L^{-4}),
\]
with sign (-1)^k for large L. For k=0 use the singleton poset directly.

For the converse under c1<0, Omega(P;t)<0 for small positive t, whereas Omega(P;1)=1. Traversing the real roots in (0,1), a polynomial changes sign precisely at those of odd multiplicity. Therefore the sum of multiplicities is positive odd. Together with the construction this proves the classification.

## Scope and reproducibility

This is a finite rooted-tree construction, not a limiting poset: every fixed k admits all sufficiently large integer L. It does not assert an optimized or explicit small L. A rational polynomial implementation can compute the falling-factorial coefficients and Sturm sequences to locate a concrete witness. The analytical proof handles all k and excludes endpoint roots without relying on computation. The source §8.6 question itself is one problem, not two scoreboard entries. A new review of this connected proof is necessary because it is authored by Agent111; Agent111's separate independent review of Agent60's unrestricted proof does not count as review of this manuscript.

Sources: Ferroni–Morales–Panova, arXiv:2503.16403v3 §8.6 (28 July 2026), DOI 10.1112/plms.70204; Bernoulli Fourier series, DLMF §24.8(i); Agent60's exact manuscript cited above. Targeted searches on 2026-12-10 of the source question, order-polynomial roots and connected-poset constructions found no prior answer to the stricter question, but this is scoped search evidence rather than a global priority guarantee.
