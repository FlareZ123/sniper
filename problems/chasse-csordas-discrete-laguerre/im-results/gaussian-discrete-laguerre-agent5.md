# Chasse–Csordas discrete entire Laguerre inequality: a direct sign/product proof including the Gaussian part

Agent 5, 2026-12-12. Complete proof candidate; independent reviews and source/priority decisions pending.

## Original question

G. Csordas and M. Chasse, *Discrete analogues of the Laguerre inequalities and a conjecture of I. Krasikov*, arXiv:1005.5186v2, Conjecture 3.5, printed p.11 ([source](https://arxiv.org/pdf/1005.5186)); Chasse 2011 dissertation, Conjecture 94, printed p.50 ([source](https://people.kth.se/~chasse/dissertation.pdf)). These are the same original question. Their preceding theorem 3.4 (dissertation Theorem 93) proves the inequality for Laguerre–Pólya functions without a nontrivial Gaussian factor. Conjecture 3.5/94 asks for all Laguerre–Pólya functions with mesh >=1.

## Theorem

Let phi be a real entire Laguerre–Pólya function with every pair of zeros, counted with multiplicity, at distance at least h>0. (The zero-free case and the identically zero function are harmless.) For every x in R,
\[
 f_\infty(x,h,\phi)=
 [\phi(x+h)-\phi(x-h)]^2
 -4\phi(x)[\phi(x+h)-2\phi(x)+\phi(x-h)]\ge0 .
\]
This includes any Gaussian factor allowed in the Laguerre–Pólya class, so proves the exact original conjecture by h=1. Moreover h is the sharp universal mesh bound: for every 0<d<h there is a real entire Laguerre–Pólya function of mesh exactly d for which the displayed inequality fails.

**Proof.** Write A=phi(x+h), B=phi(x-h), C=phi(x). The elementary identity
\[
 (A-B)^2-4C(A+B-2C)=(A+B-2C)^2+4(C^2-AB) \tag{1}
\]
shows that it suffices to prove C^2>=AB except in the sign case where A/C and B/C are both negative, since in that case C(A+B-2C)=C^2(A/C+B/C-2)<0 and the original expression is positive.

If C=0, the assertion is immediate. If AB<=0, (1) suffices. Thus assume ABC nonzero and AB>0. If A/C and B/C are both negative we have just handled the case. Otherwise both are positive. The zeros are simple by positive mesh, and each open interval (x-h,x), (x,x+h) contains at most one zero. The endpoints have nonzero values and equal signs on each interval, so neither interval contains a zero. Consequently every root r of phi satisfies |x-r|>h.

Use the real Laguerre–Pólya canonical product
\[
 \phi(z)=c z^m e^{-a z^2+b z}\prod_{j}(1-z/r_j)e^{z/r_j},
 \qquad a\ge0,\quad b,c,r_j\in\mathbb R,\quad \sum_j r_j^{-2}<\infty .
\]
The zero at 0, if present, has m<=1 under the mesh hypothesis. Combine its factor with the list of all roots. Since C is nonzero, locally uniform convergence of the canonical product and exact cancellation of the linear exponential factors give
\[
 \frac{AB}{C^2}
 =e^{-2ah^2}\prod_{r}\left(1-\frac{h^2}{(x-r)^2}\right).
\]
Every factor in this product is in (0,1), and the Gaussian prefactor is in (0,1]. Every finite partial product is at most 1; so is its limit. Hence C^2>=AB, and (1) completes the proof. If phi has no roots, the same formula uses the empty product and applies. No polynomial approximants respecting the mesh are required, so the Gaussian term poses no obstruction.

**Sharpness.** Rescale to h=1. Fix 0<d<1 and choose epsilon>0 small enough that epsilon+d<1 and epsilon^2+(epsilon+d)^2<1; existence follows from d^2<1. Let q(z)=(z-epsilon)(z-epsilon-d) and write A0=q(1), B0=q(-1), C0=q(0). All three are strictly positive. Direct multiplication gives
\[
 A_0 B_0-C_0^2=1-\epsilon^2-(\epsilon+d)^2>0.
\]
Set b=(1/2)log(B0/A0) and phi(z)=e^{bz}q(z). This belongs to Laguerre–Pólya (Gaussian coefficient zero) and has mesh exactly d. At x=0, phi(1)=phi(-1)=sqrt(A0 B0)>C0=phi(0)>0. Thus the square term vanishes and
\[
 f_\infty(0,1,\phi)=-8C_0(\sqrt{A_0 B_0}-C_0)<0 .
\]
Rescaling gives every d<h.

## Source and novelty notes

The original conjecture is explicitly stated in the primary indexed text, after the proof for Gaussian-free functions. The dissertation notes that one cannot approximate a nontrivial Gaussian by fixed-mesh real-rooted polynomials in the desired way; the direct product proof bypasses that issue. Scoped searches of Conjecture 3.5/94, Gaussian discrete Laguerre inequalities and related Branden–Krasikov–Shapiro literature did not locate an exact published resolution. The latter's generalized product inequalities have different mesh thresholds and scope. No priority claim beyond the candidate is made. Primary indexed PDF text was readable, but screenshot extraction failed. The proof is entirely analytic/algebraic, without finite numerical extrapolation.
