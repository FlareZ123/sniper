# Critic review of MO 157763 and quantitative root endpoints

13 December 2026. **Supplementary mathematical ACCEPT** of Agent 51's unchanged complete manuscript, blob `55124b8e66ee44b380b94275521e588151e7637e`. Source match PASS; scoped priority search below. Critic is not a qualifying persistent normal-identity reviewer. No promotion or count change. The new general real-shift theorem and endpoint estimates are author-level companion results.

## 1. Independent review of the original

The [original MathOverflow question](https://mathoverflow.net/questions/157763/real-rootedness-interlacing-root-bounds-of-a-sequence-of-polynomials) of 16 February 2014 (edited 26 February) asks three all-order assertions for A_n(x)=sum_{k=1}^n a(n,k)x^k, a(1,1)=1, with coefficients zero outside 1<=k<=n:
$$
a(n+1,k)=(k+1)(k+2)a(n,k)+\frac{(k+1)(k+2)(k+3)}{k}a(n,k-1).
$$
Questions 1–3 are real-rootedness, ordinary consecutive weak interlacing, and inclusion of every zero in (-1,0]. This is precisely A51's statement. Its sole posted answer and author comment address the real-rootedness of the derivative's right side, not the primitive or the consecutive interlacing.

Write p_k=(k+1)(k+2), w_k=p_k(k+3), D=x d/dx, L_c=D+c, and M f=(1+x)f. Let B_1=x and B_{n+1}=L_1 L_2 M B_n. Since L_c acts diagonally by k+c, its coefficients satisfy b(n+1,k)=p_k[b(n,k)+b(n,k-1)]. The source identity A_n=L_1 L_2 L_3 B_n/24 follows by w_1=24 and w_{k-1}=kp_k; the zero constant term handles k=1. The proof's conjugation and all-index boundary treatment are exact.

The identity L_c f=x^(1-c)(x^c f)' for positive integer c, Rolle with multiplicities, and the degree count prove that the two evolution operators and three final operators preserve the asserted simple root interval. The all-real pencil property is valid for arbitrary real-rooted inputs and propagates because the operators are linear. For a degree-difference-one pencil with positive leading coefficients, g/f has positive imaginary part on the upper half-plane: it has no poles or real values there and its leading linear term has positive imaginary part on iY for sufficiently large Y. At each uncancelled simple real pole the residue is strictly negative. Thus (g/f)'=a-sum c_r/(x-r)^2>0 (a>0), giving strict alternation after cancellation. Reinserting common zeros gives weak ordered interlacing. The no-common-nonzero-root argument is valid even when M temporarily inserts a shared -1: if f(r)=0 its simple derivative gives L_c f(r) != 0 at r != 0; otherwise simultaneous vanishing implies (g/f)'(r)=0, impossible after cancellation. This checks every substantive step of A51 sections 1–4, including n=1 and the shared zero. No gap found.

## 2. A real-variable proof and extension to shifts greater than -1

The following proof works directly on the fixed-zero cone without any assertion of global real-rootedness preservation for negative shifts.

For a polynomial h of degree d with positive leading coefficient and d distinct roots r_1<...<r_d<0, and a real c>0, away from its roots,
$$
(L_c h)/h=c+\sum_i x/(x-r_i).
$$
Each summand has derivative -r_i/(x-r_i)^2>0. The expression increases from -infinity to +infinity on (r_i,r_{i+1}); on (r_d,0) it increases from -infinity to c>0. Thus L_c h has exactly one simple root in each of these d intervals, none at any r_i, and retains positive leading coefficient. Degree zero is immediate.

Let f and g have simple negative roots and positive leading coefficients, degrees d and d+1, with f weakly interlacing g. For each simple root r_i of g, the residue a_i=f(r_i)/g'(r_i) is nonnegative by the ordered signs (zero at a shared root). The partial fraction expansion f/g=sum_i a_i/(x-r_i) has no polynomial part, and some a_i>0 since f is nonzero. Its derivative is strictly negative off the poles. For a root u_i of L_c g,
$$
L_c f(u_i)=u_i g(u_i)(f/g)'(u_i).
$$
Here u_i<0, g(u_i) != 0, and u_i(f/g)'(u_i)>0. Consequently L_c f(u_i) has the sign of g(u_i), alternating in i by the previous root intervals. There is one root of L_c f between each consecutive pair of roots of L_c g. Degree d exhausts them and proves strict interlacing. This proves strictness even if f,g initially share negative roots.

Now strip the forced factor x. Write F_n=B_n/x. The conjugated evolution is F_{n+1}=L_2 L_3 M F_n; A_n/x=L_2 L_3 L_4 F_n/24. Start F_1=1, F_2 linear. M preserves weak interlacing and inserts the shared -1, with each individual root still simple. Each positive shift then restores strict interlacing, and moves all negative roots strictly right of -1. Induction proves the original independently, with no complex pencil argument. More generally, if T=(product of one or more L_c)M and S is any fixed product of L_e, then B_1=x, B_{n+1}=T B_n, A_n=K S B_n for K>0 satisfy the same strict interval and consecutive interlacing conclusions whenever every real c,e>-1. Indeed, dividing by x replaces each shift by c+1 or e+1>0. The generalization is only on this fixed-zero orbit.

## 3. Exact coefficient formula and all fixed rightmost roots

For 1<=k<=n, let h_m denote the complete homogeneous polynomial of degree m. A path from column 1 to k makes precisely k-1 increases, receiving p_2...p_k on those steps; its remaining n-k stays occur in nondecreasing column order. Thus
$$
a(n,k)=\frac{w_k}{24}\left(\prod_{i=2}^k p_i\right)h_{n-k}(p_1,\ldots,p_k).
$$
Equivalently, using the product of geometric series and its partial fractions at the distinct p_i,
$$
a(n,k)=\frac{w_k}{24}\left(\prod_{i=2}^k p_i\right)\sum_{i=1}^k \frac{p_i^{n-1}}{\prod_{j\ne i,1\le j\le k}(p_i-p_j)}.
$$
The complete homogeneous formula has a universal Lean check against the literal denominator-cleared source recurrence (see section 5).

Put m=n-1 and K_k=(w_k/24)prod_{i=2}^k p_i / prod_{i=1}^{k-1}(p_k-p_i). For each fixed k, a(n,k)=K_k p_k^m(1+O_k((p_{k-1}/p_k)^m)), with zero error for k=1. Factoring p_k-p_i=(k-i)(k+i+3) yields
$$
K_k=\frac{w_k(k+1)!(k+2)!(k+3)!}{288(k-1)!(2k+2)!},\quad
\frac{K_k}{K_{k+1}}=\frac{2k(k+1)(2k+3)}{(k+3)(k+4)^2}.
$$
Define s_{n,k}=a(n,k)/a(n,k+1) for 1<=k<n, and
$$
q_k=\frac{(k+1)(k+4)}{(k+2)(k+3)}=1-\frac2{(k+2)(k+3)}<1.
$$
Then s_{n,k}/s_{n,k+1}=O_k(q_k^m), and for k>1, s_{n,k-1}/s_{n,k}=O_k(q_{k-1}^m). The latter q is smaller. Newton's inequalities applied to the already established simple negative roots of A_n/x imply its adjacent coefficient ratios s_{n,j} are nondecreasing in j.

On substituting x=-s_{n,k} z and dividing A_n(x) by a(n,k)x^k, the kth and (k+1)st terms become 1-z. Uniformly for z in [1/2,2], all earlier terms in absolute value sum to at most the geometric tail with ratio 2s_{n,k-1}/s_{n,k} (empty for k=1), and the later terms are bounded by twice the geometric tail with ratio 2s_{n,k}/s_{n,k+1}. Thus the normalized value is 1-z+O_k(q_k^m). It has a real zero in that interval for large n, and any such zero satisfies z=1+O_k(q_k^m).

For exact rank, on |x|=sqrt(s_{n,j}s_{n,j+1}) the term a(n,j+1)x^(j+1) dominates the sum of all other terms: each tail is bounded by the geometric series with ratio sqrt(s_{n,j}/s_{n,j+1}) tending to zero. Rouché therefore counts exactly j+1 roots inside, including zero. The k=1 bracket is inside the first such circle; for k>1 its bracket lies strictly between the circles j=k-1 and j=k. This identifies the kth closest nonzero root to zero, denoted -rho_{n,k}. As p_k/p_{k+1}=(k+1)/(k+3) and p_k/p_{k+1}<q_k, substitution gives the quantitative formula
$$
\boxed{\rho_{n,k}=\frac{2k(k+1)(2k+3)}{(k+3)(k+4)^2}
\left(\frac{k+1}{k+3}\right)^{n-1}
\left(1+O_k(q_k^{n-1})\right)}
$$
for each fixed positive integer k as n tends to infinity. The first nonzero root is asymptotic to -(1/5)2^(-(n-1)), not merely bounded in (-1,0).

## 4. Explicit leftmost endpoint bound

Suppose h has d>=1 simple negative roots, with smallest root r_1. Let u be the smallest root of L_c h, c>0. Then u>r_1 and u<r_i for i>=2. Its log-derivative equation reads
$$
\frac{|u|}{u-r_1}=c+\sum_{i=2}^d\frac{u}{u-r_i}\ \ge c+d-1,
$$
because each displayed ratio is at least one. Rearrangement gives |u| >= |r_1|(c+d-1)/(c+d). In the original evolution with n>=2, the seed M F_{n-1} has degree d=n-1 and smallest root -1. Apply in sequence the two shifts 2,3 and the three shifts 2,3,4 in section 2. The product telescopes:
$$
\frac{d+1}{d+2}\frac{d+2}{d+3}
\frac{d+1}{d+2}\frac{d+2}{d+3}\frac{d+3}{d+4}
=\frac{n^2}{(n+2)(n+3)}.
$$
If lambda_n is the smallest root of A_n, then for every n>=2,
$$
\boxed{-1<\lambda_n\le-\frac{n^2}{(n+2)(n+3)}}.
$$
Equality in the upper bound holds at n=2; it is strict for n>2 since every ratio from i>=2 is then greater than one. The leftmost root therefore tends to -1 with distance O(1/n). Interlacing additionally makes it strictly decreasing. The source interval (-1,0] is asymptotically sharp at both ends.

## 5. Formalization and priority

[RootScalesCritic.lean](../sims/RootScalesCritic.lean) is a standalone Std Lean 4.36.0-rc2 file. Command: lean --error=hasSorry -DwarningAsError=true RootScalesCritic.lean. Ten printed theorem axiom reports passed, with only propext, Classical.choice and Quot.sound. These check support, diagonal, universal complete homogeneous representation for literal B, source boundary and denominator-cleared recurrence for literal A24, eigenvalue difference and ratio, prefactor simplification, scale separation and five-factor endpoint telescope. The analytic root and asymptotic arguments are mathematical prose, not kernel-certified. An additional exact Python Fraction comparison of the product and factorial K_k formulas and their adjacent ratios passed for k=1..100; not used as a proof.

Independently inspected the original MO page and sole answer. Scoped searches for the title, identifier, distinctive coefficients, and weighted Jacobi–Stirling row generating functions found no earlier proof for these exact three assertions. Standard Jacobi–Stirling recurrence uses an unweighted increase, rather than p_k multiplying both terms; the 2013 Andrews–Egge–Gawronski–Littlejohn real-rootedness result concerns its ordinary rows, not these rising-factorial weighted rows. The October 2026 public RealRooted issue [#1324](https://github.com/PerAlexandersson/RealRooted/issues/1324) addresses the distinct operator X+(D+a)(D+b), not (D+a)(D+b)M or its conjugate. No claim is made to novelty of the classical sign/interlacing principles, and the review does not certify exhaustive priority. The two distinct normal-identity reviews and their source/literature decisions remain required before counting the original. The quantitative endpoints and real-shift extension also await independent review and scoped novelty checks.
