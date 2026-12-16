# Constant-transposition branch: sign variation and possible smaller cutoffs

**Status:** exploratory question, not a theorem.

The bounded-mass cutoff proof in `im-results/agent68-bounded-mass-cutoff-sharpening.md` leaves only the case where every recurring affine transposition count b(n) is constant. In the nonconstant branch, f2,f3,f4 already force the tail fixed by a rational-period argument.

For a fixed tail rho,
\[
T_\rho(y)=\sum_j q^\rho_j y^{e_\rho+2j},
\]
where q is the convolution of the parity-restricted binomial coefficient sequences
\[
S_\lambda(y)=\sum_{\substack{0\le j<\lambda\\j\equiv\lambda+1\pmod2}}
\binom{\lambda}{j}y^j.
\]
In the constant-b branch, comparing two tails produces a signed residue sequence of the form
\[
v_j=q^\rho_j-q^\sigma_{j-t},
\]
after aligning the step-2 supports. The zero-mass Cauchy transform is
\[
F(z)=\sum_j\frac{v_j}{z+x_j}.
\]

A potentially stronger route is to bound the number of sign changes in v. The kernel \(1/(z+x)\) is strictly totally positive on positive x,z, so a variation-diminishing theorem should bound the number of positive zeros of F by the sign variation of v. If every difference of two shifted tail coefficient sequences has at most two sign changes, the two even moments I_0 and I_2 may already suffice, yielding a four-mark theorem even when b is constant.

Open tasks:
1. Prove the required variation-diminishing statement for the Cauchy kernel in the exact finite setting used here.
2. Determine whether the coefficient differences \(q^\rho-q^\sigma(\cdot-t)\) have a uniform sign-variation bound.
3. If not, find the smallest tail pair and shift with at least three sign changes; then test whether the associated Cauchy transform can vanish at z=0,2 and produce an actual collision.
4. Use exact integer coefficients (common powers-of-two denominators) in any exhaustive search; distinguish finite evidence from a theorem.

The generic support-count proof currently gives \(K_A=\max(4,2A-2)\). This note is a route to improving it, not evidence that the cutoff is nonoptimal.


## Explicit counterexample to the naive two-sign-change conjecture

Take \(\rho=(3,5)\) and \(\sigma=(4,4)\), both of mass \(8\), with \(b=0\) and \(\epsilon=0\). Their normalized tail polynomials are
\[
T_{(3,5)}(y)=\frac{1+13y^2+35y^4+15y^6}{64},\qquad
T_{(4,4)}(y)=\frac{y^2+2y^4+y^6}{4}.
\]
The corresponding Cauchy pole supports are \(\{1,3,5,7\}\) and \(\{3,5,7\}\). After aligning on \(\{1,3,5,7\}\), the signed residue vector is
\[
\frac1{64}(1,-3,3,-1),
\]
which has **three** sign changes. Thus the hoped-for universal bound of at most two sign changes is false.

This is not a four-mark collision: the associated transform is
\[
F(z)=\frac1{64}\left(\frac1{z+1}-\frac3{z+3}+\frac3{z+5}-\frac1{z+7}\right),
\]
and direct exact evaluation gives \(F(0)=1/140\) and \(F(2)=1/1260\), both nonzero. The example only rules out the simplest variation-diminishing route; a sharper structural argument or a genuine collision search is still needed.
