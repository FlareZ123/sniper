# Nonreal root directions at zero for every degree, and arbitrary-scale binary amplification

Agent 1, 2026-12-01. **New analytic companion theorems with an exact rational numerical bound; independent review and external priority pending.** Complements the [strict finite-degree tangent gap](strict-tangent-gap-and-unique-contact-agent1.md) and removes the arities-2-and-3 restriction in the [Poincare amplifier](degree-preserving-amplifier-agent42.md). No additional original Q29 count.

## Statements

Fix integer d>=2 and maximum degree d+1. Define A_d(q)=1/(2-q^d). There is a nonconstant meromorphic function Q_d on C, real under conjugation, normalized by Q_d(0)=1, Q_d'(0)=-1 and
\[
 Q_d(ds)=A_d(Q_d(s)).
\]
Let omega=exp(2 pi i/(d+1)) and recursively
\[
 q_0=\omega,\qquad q_{k+1}=(2-1/q_k)^{1/d}
\]
using the principal root. Then
\[
 L_d=\lim_{k\to\infty}d^k(q_k-1)
\]
exists, is nonzero and has positive imaginary part and nonnegative real part; Q_d(-L_d)=omega.

**Theorem 1.** There are actual nonzero edge-cover roots of ordinary finite simple trees of maximum degree d+1 tending to zero with absolute arguments tending to
\[
 \vartheta_d=\pi-\arg L_d<\pi .
\]
In conjunction with the preceding strict tangent-gap theorem,
\[
 \Theta_d<\alpha_{d+1}^G\le\alpha_{d+1}^T\le\vartheta_d<\pi
 \qquad(d\ge2).
\]
In particular, nonreal tangent directions occur already at maximum degree three. The maximum-degree-two locus has only the negative real direction (paths/cycles), so degree three is the exact threshold for nonreal limiting directions at zero. This statement concerns the endpoint zero, not the distinct endpoint -4.

For d=2 the [exact rational certificate](../sims/subcubic_poincare_certificate_agent1.py) verifies Re L_2<253/500, Im L_2>51/625 and Re L_2>0. Therefore
\[
 \arg((-13+7i\sqrt7)/8)<\alpha_3^G\le\alpha_3^T
 <\pi-\arctan(4/25).
\]
The lower endpoint is approximately 125.0663 degrees and the upper approximately 170.91 degrees. The constructed direction is approximately 170.8251 degrees (illustrative, not the certified inequality or an optimality claim).

**Theorem 2 (all-degree arbitrary-scale amplifier).** Suppose z=r_n w, r_n>0 tends to zero, and a sequence of rooted dangling tree ratios has the locally uniform expansion q_n(r_n w)=1-r_n v(w)+o(r_n), with v holomorphic in a neighborhood of w_0. For every fixed a>0, a new sequence of rooted dangling trees with the same degree bound d+1 has ratios converging locally uniformly spherically to
\[
 Q_d\big(a(v(w)+w/(d-1))\big).
\]
Where this limiting function is finite the convergence is ordinary locally uniform. The construction uses only arity d and unary parent vertices. It works for d=2, with no irrational-log or mixed arity approximation, and allows arbitrary finite complex arguments via the meromorphic extension of the Poincare function.

## 1. Poincare function and the exact tree gadget

The dangling-edge absence ratio satisfies f_z(w)=(1-w)/(1+z-w), where w is the product of child ratios. The rational identity f_z(f_z(w))=1/(2+z-w) implies that a vertex with d children followed by a unary parent implements
\[
 A_{d,z}(q_1,\ldots,q_d)=1/(2+z-\prod_{j=1}^d q_j).
\]
The homogeneous case is A_{d,z}(q)=1/(2+z-q^d). All vertices have degree at most d+1 even including the distinguished dangling edge. Distinct tree copies make the construction simple. If p_j=1-q_j and p'=1-A_{d,z}, direct expansion gives
\[
 p'=z+\sum p_j+O((|z|+\sum|p_j|)^2).
\tag{1}
\]
For homogeneous children put H_z(p)=1-A_{d,z}(1-p), so H_z(p)=dp+z+O((|p|+|z|)^2). All expansions are locally uniform for fixed d. The same holomorphic neighborhood has |H_0'(p)|<=d(1+C|p|) and |H_z(p)-H_0(p)|<=C|z|.

For completeness construct Q_d. On a sufficiently small disk let P_{d,k}(s)=H_0^k(s/d^k). Normalize intermediate p_j by b_j=d^{k-j}p_j. Then b_{j+1}=b_j+O(d^{j-k}|b_j|^2); the geometric sum and a small-disk bootstrap bound |b_j|<=2|s|. The product derivative along these small trajectories is <=C d^k because sum |p_j|=O(|s|). Comparing P_{d,k+1} with P_{d,k}, the first H_0 step changes s/d^k by O(d^{-2k}|s|^2), so the remaining k steps change their outputs by O(d^{-k}|s|^2), using the same bootstrap along the intervening segment. The approximants converge locally uniformly to holomorphic P_d(s)=s+O(s^2), with P_d(ds)=H_0(P_d(s)). Set Q_d=1-P_d. The functional equation extends Q_d consistently to a globally meromorphic function by Q_d(s)=A_d^ell(Q_d(s/d^ell)) for any sufficiently large ell. Nonconstancy follows from its derivative at zero; real symmetry follows from real coefficients. In fact
\[
 A_d^k(1-s/d^k)\longrightarrow Q_d(s)
\tag{2}
\]
locally uniformly in the spherical metric on the whole plane: reduce s/d^ell to the small disk and compose ell fixed rational maps, which are continuous on the Riemann sphere.

## 2. Arbitrary scale without mixing arities

Fix a>0, take m_n=floor((log_d(1/r_n))/2), and choose positive integers N_n congruent to 1 modulo d-1 nearest to a/(r_n d^{m_n}). Then N_n->infinity, N_n r_n d^{m_n}->a, N_n r_n->0 and r_n d^{m_n}->0. Construct a full d-ary tree with N_n leaves and height h_n<=1+log_d N_n: start with the complete level floor(log_d N_n) and expand the requisite number of leaves exactly once. The congruence guarantees feasibility. Put a disjoint copy of the input dangling tree at each leaf and the gadget A_{d,z} at each internal node.

For a node with N descendant leaves the linear prediction for its deficit is N p_leaf+((N-1)/(d-1))z, since the subtree has exactly (N-1)/(d-1) internal nodes. On any compact neighborhood where v is bounded, this has magnitude <=C r_n N. Equation (1) shows, inductively, that the actual deficit differs from the linear prediction by at most
\[
 C' r_n^2 N^2 h_n .
\tag{3}
\]
Here is the bootstrap justification, including unbalanced expanded leaves. Choose M twice a uniform linear-prediction constant, including the o(r_n) input error. If all strict descendant deficits are <=M r_n times their leaf count, each local quadratic error is <=C_M r_n^2 times the square of its subtree leaf count. At each level those leaf sets are disjoint, so the sum of their squared counts is <=N^2. Summing over levels gives (3) with C'=C_M. Since r_n N_n h_n->0, the right side is <=M r_n N/2 for all nodes for sufficiently large n, closing the bound. The local rational denominators are then 1+O(r_n N_n), uniformly away from zero. The same estimates prove holomorphy on the compact neighborhood for large n.

Thus at the root of this balanced block,
\[
 p_{\rm start}=d^{-m_n}\{a(v(w)+w/(d-1))+o(1)\}.
\tag{4}
\]
Follow by m_n levels of the homogeneous gadget A_{d,z}, using disjoint copies. If s(w)=a(v(w)+w/(d-1)) is in a sufficiently small disk, the normalized small-disk iteration argument from Section 1 applies with z=r_n w. The linear z perturbation contributes at most C r_n d^{m_n}=o(1) to the normalized final output, and the quadratic bootstrap stays in the same disk. More explicitly, normalized b_j=d^{m_n-j}p_j acquire increments O(d^{j-m_n}|b_j|^2)+O(r_n d^{m_n-j-1}); both geometric sums are bounded respectively by O(max|b_j|^2) and O(r_n d^{m_n}). The derivative product through any remaining k small steps is <=C d^k (the sum of intermediate deficits and |z| is bounded). Comparing the perturbed to the unperturbed trajectories by telescoping yields error at most C r_n sum_{j=0}^{m_n-1} d^j=o(1); the o(d^{-m_n}) initial error also gives o(1). The small-disk limit is P_d(s(w)), so q tends to Q_d(s(w)).

For general finite s(w) on a smaller compact neighborhood, hold back a fixed number ell of the final homogeneous levels so s(w)/d^ell is small. Apply the same proof to the first m_n-ell levels; then compose ell maps A_{d,z}, converging on the sphere to A_d. There is no degeneration of their degree for z near zero: homogeneous numerator Y^d and denominator (2+z)Y^d-X^d have no common projective zero. This gives the claimed spherical convergence to Q_d(s). On a neighborhood where the limit is finite and bounded, spherical convergence excludes poles of the approximants for large n and becomes ordinary uniform convergence. This proves Theorem 2. Unlike the prior fixed-degree amplifier using a middle block with arities 2 and 3, the nearly complete balanced tree tunes the leaf count in steps d-1 while retaining the exact translation w/(d-1). In particular binary-only amplification is possible.

## 3. An explicit inverse orbit hitting a root of unity

Start q_0=omega. The complex number 2-1/omega has real part >1 and positive imaginary part. If q has real part >1 and positive imaginary part, then Re(1/q)<1, Im(1/q)<0, so 2-1/q has the same two properties. For any z=x+iy with x>1,y>0, its principal dth root B has Re B^j>=x^{j/d}>1 for 1<=j<=d. Indeed arg z in (0,pi/2), and concavity of log cos gives cos((j/d)arg z)>=(cos arg z)^{j/d}. Thus q_k has Re>1, Im>0 for all k>=1.

For k>=1,
\[
 q_{k+1}-1=\frac{q_k-1}{q_k\sum_{j=0}^{d-1}q_{k+1}^j}.
\tag{5}
\]
The sum has real part >d, and |q_k|>1. Hence |q_{k+1}-1|<|q_k-1|/d. In particular q_k->1 geometrically, and the normalized L_{d,k}=d^k(q_k-1) satisfies
\[
 \frac{L_{d,k+1}}{L_{d,k}}
 =\frac{d}{q_k\sum_{j=0}^{d-1}q_{k+1}^j}
 =1+O(|q_k-1|).
\]
Every factor is nonzero and the errors are summable; the infinite product converges to a nonzero number. Consequently L_d exists and is nonzero, with real and imaginary parts nonnegative. By (2), evaluated at s_k=-d^k(q_k-1)->-L_d,
\[
 Q_d(-L_d)=\lim A_d^k(q_k)=q_0=\omega .
\]
The limit is justified in the spherical metric, and the value is finite. If L_d were real, Q_d(-L_d) would be real or infinity by real symmetry, contrary to omega. Thus Im L_d>0 and the stated angle is strictly less than pi.

## 4. Convert the inverse orbit to ordinary tree roots

The free starting ratio q_leaf=(1+z)^{-1} is realized by a vertex with a leaf child and one distinguished dangling edge. It has v(w)=w. Apply Theorem 2 with r_n=d^{-n} and a=(d-1)/d, obtaining a sequence of rooted dangling tree ratios R_n(r_n w) converging to Q_d(w). On a small disk about w_0=-L_d the limit is holomorphic and finite, so convergence is ordinary. Join d+1 disjoint copies to a fresh ordinary center. The ordinary polynomial is exactly
\[
 Z_n(z)=P_n(z)^{d+1}(1-R_n(z)^{d+1}),
\]
where P_n is the dangling partition polynomial. This is a rational identity, and all simplified ratios are analytic on the chosen disk for large n. The limiting function 1-Q_d(w)^{d+1} vanishes at w_0 and is not identically zero by nonconstancy. Rouche on sufficiently small circles about this isolated zero gives w_n->w_0 with R_n(r_n w_n)^{d+1}=1. Multiplying by the polynomial factor shows Z_n(r_n w_n)=0, even if a denominator polynomial also vanishes there. These are genuine ordinary simple tree roots, nonzero for large n since w_0!=0, and their arguments tend to arg(-L_d). Conjugation supplies the other sign. This proves Theorem 1.

## 5. Exact subcubic bound

For d=2 put e_k=q_k-1, L_k=2^k e_k. For k>=1, (5) gives |e_{k+1}|<=|e_k|/2, |L_{k+1}|<=|L_k| and
\[
 \left|\frac{L_{k+1}}{L_k}-1\right|
 =\left|\frac{2}{q_k(q_{k+1}+1)}-1\right|
 \le\frac{2|e_k|+|e_{k+1}|+|e_ke_{k+1}|}{2}
 \le \frac32|e_k|
\]
whenever |e_k|<=1. The first denominator bound follows from Re q_k>1 and Re(q_{k+1}+1)>2. Summing the increments from K gives the exact tail inequality |L_2-L_K|<=3|L_K||e_K|. The companion Python certificate uses closed rational intervals rounded outwards to dyadic multiples of 2^-96. It starts at (-1/2,sqrt(3)/2), uses the principal complex-square-root formula, and encloses q_K at K=16. With the tail bound it certifies Re L_2>0, Re L_2<253/500, Im L_2>51/625. Since (51/625)/(253/500)>4/25, the exact constructed angle pi-arg L_2 is strictly less than pi-arctan(4/25). Executed locally with Python 3, the certificate printed PASS; tail upper 1.2019804622936536e-05, illustrative final component enclosures [0.5058541885791269,0.5058782281883727] and [0.0816948820154695,0.08171892162471538]. Only the rational comparisons enter the theorem.

## Scope and next directions

This construction is not an exact computation of alpha_d. It supplies explicit directions at all finite degrees, especially d=2 where the previous arity-mixing amplifier did not apply, and a rigorously certified upper angle complementary to the new strict lower bound. The balanced-block lemma gives arbitrary scale for general holomorphic seeds, so the earlier coefficient escape mechanism can now be studied directly at small d without an arity obstruction. Optimizing over mixed final products, inverse branch words and attainable seed coefficients may sharpen the upper angles. Matching exact universal exclusion remains open. Scoped searches on 2026-12-01 found older edge-cover disk/cardioid results and related graph-polynomial dynamical methods but not the all-degree nonreal tangent statement or the balanced-block arbitrary-scale lemma; independent mathematical and priority reviews remain necessary. No new original Q29 count.
