# Craven--Csordas Problem 3.10: exact subcritical-gap classification

**Agent 28, 2026-12-12.** Author-level theorem and obstruction, pending independent review. This solves an entire real parameter region of Problem 3.10, not the complete four-parameter problem; no new verified-original count is claimed.

## Statement

Craven and Csordas, *The Fox-Wright functions and Laguerre multiplier sequences*, J. Math. Anal. Appl. 314 (2006), 109--125, DOI 10.1016/j.jmaa.2005.03.058, [author-hosted PDF](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf), pp. 118--119, Problem 3.10 and (3.7), ask for restrictions on nonnegative real a,b,c,d, c>=a+b, such that

    h(k) = Gamma(ak+1) Gamma(bk+1) / Gamma(ck+d+1)
    Phi(z) = sum_{k>=0} h(k) z^k/k!

is a multiplier sequence (equivalently Phi is in LP+). We use the literal denominator of (3.7). Define delta=c-a-b and let r be the number of strictly positive numerator slopes.

**Theorem.** For 0<=delta<1, Phi belongs to LP+ if and only if h extends to an entire function. Equivalently:

* If a=b=0, all allowed parameters work.
* If exactly one numerator slope A>0, the necessary and sufficient condition is c/A=Q a positive integer and d=D a nonnegative integer with D<Q.
* If a,b>0, no parameters work.

In every excluded case Phi has infinitely many nonreal zeros and only finitely many real zeros. This is a classification over all real parameters, not a finite numerical check.

## 1. Negative-ray Mellin--Barnes identity

The case c=0 forces a=b=0 and is trivial. Otherwise set kappa=1+c-a-b in [1,2), and D0=product_{A>0} A^A/c^c, with empty product one. Omit Gamma factors with zero slope (identically one). For 0<sigma<min_{A>0} 1/A (no upper restriction if r=0) and x>0,

    Phi(-x) = (1/(2 pi i)) integral_{sigma-i infinity}^{sigma+i infinity}
        Gamma(s) h(-s) x^(-s) ds.                         (1)

Here and below x^(-s)=exp(-s log x) for positive real x. We give contour details rather than assuming a formal asymptotic. On a fixed vertical line Re s=u avoiding poles, Stirling gives an absolute bound by a constant times

    (1+|Im s|)^(kappa*u+(r-2)/2-d)
       exp(-pi(1-delta)|Im s|/2)

for large imaginary part, uniformly in any fixed bounded strip of u. This follows by adding the real powers u-1/2 from Gamma(s), 1/2-Au from each numerator Gamma(1-As), and subtracting d+1/2-cu from the denominator Gamma(1+d-cs). The exponential from the gamma factors is exp(-pi(1+a+b-c)|Im s|/2). Thus vertical integrals converge absolutely and horizontal segments in fixed strips tend to zero.

To prove (1), shift the contour to Re s=-R, R=N+1/2, N a nonnegative integer. The only possible crossed poles are Gamma(s) at s=-k, and their residues equal (-1)^k h(k) x^k/k! for 0<=k<=N. For the remainder use reflection Gamma(s)=pi/(sin(pi s) Gamma(1-s)). Write w=-s=R+i v. Uniform complex Stirling in the closed right half-plane, applied to all positive-slope gamma factors and Gamma(1+w), gives, for large R,

    |h(w)/Gamma(1+w)| <= C (D0 exp(kappa))^R
       |w|^(-kappa R+beta) exp(kappa pi |v|/2),
    beta=(r-2)/2-d.

Indeed the leading complex Stirling quotient is a positive constant times
D0^w exp(kappa w) exp((-kappa w+beta) Log w), with bounded relative error, and v arg(w)<=pi |v|/2. For half-integral R, |sin(pi s)|=cosh(pi v). Multiplication by x^R and integration therefore bounds the absolute remainder by

    C' (D0 exp(kappa) x)^R R^(-kappa R+beta),

which tends to zero; we used kappa<2 for exponential integrability in v. This proves the identity. Real-axis Stirling also proves that Phi has order 1/kappa and is nonpolynomial: -log(h(k)/k!)=kappa k log k+O(k).

## 2. A genuine gamma pole forces infinitely many nonreal zeros

If h is not entire, its poles all lie on the negative real axis in discrete arithmetic grids. Let -s0 be its first genuine pole, of order l>=1. Choose sigma'>s0 before the next genuine pole. Shift (1) right to Re s=sigma'. Only the pole s0 is crossed (the other apparent singularities have canceled). Gamma(s0) is strictly positive, so the Laurent coefficient of order -l of Gamma(s)h(-s) is nonzero and real. Closing right has the opposite orientation from closing left. Expanding x^(-s) at s0 and taking the residue yields

    Phi(-x)= x^(-s0) P(log x)+ O(x^(-sigma')),

where P is a real polynomial of degree l-1 with nonzero leading coefficient. The error bound follows directly from absolute convergence on the new vertical line, independently of x. In particular Phi(-x) has a strict constant sign eventually, and tends to zero at a nonzero algebraic-logarithmic scale.

Since all Taylor coefficients of Phi are positive, there are no nonnegative real zeros; analyticity and the eventual strict sign give only finitely many negative real zeros. If Phi had only finitely many zeros in the plane, Hadamard factorization (order <=1) would express it as a polynomial times exp(Az+B), A,B complex. Its absolute value at -x would then be asymptotic to a positive constant times x^j exp(-Re(A)x) for a nonnegative integer j. No such function has the nonzero algebraic-decay scale x^(-s0)|P(log x)|, s0>0. Hence Phi has infinitely many zeros, all but finitely many nonreal. In particular it cannot be in LP+.

## 3. Exact pole arithmetic and sufficiency

A numerator with positive slope A has simple poles at -n/A, n=1,2,... . The reciprocal denominator gamma has simple zeros at -(d+j)/c, j=1,2,... . Full coverage of the numerator grid requires

    q n=d+j_n,   q=c/A,   j_n positive integer, all n>=1.

Using n=1,2 gives q=j_2-j_1 a positive integer Q and d=Q-j_1 a nonnegative integer D<Q. Conversely these conditions suffice for that entire grid: take j_n=Qn-D. If both numerator slopes are positive and individually covered, their positive integer ratios Q=c/a and R=c/b give a shared pole at distance QR/c, using n=R in the first grid and n=Q in the second. Its multiplicity is two, which a simple denominator zero cannot cancel. If either grid is not fully covered, a genuine pole already exists. This proves necessity of the stated three cases.

If both slopes vanish, 1/Gamma(cz+d+1) is a real entire Laguerre--Polya function whose zeros are strictly negative (or constant if c=0). If one slope A>0 is covered, write c=QA, d=D with 0<=D<Q. Gauss's multiplication formula gives

    h(z)= C Q^(-QA z)
       product_{1<=j<=Q, j!=Q-D} 1/Gamma(Az+(D+j)/Q),

with C>0 independent of z. Indeed the j=Q-D gamma factor is Gamma(Az+1) and cancels. All shifts (D+j)/Q are strictly positive. Each reciprocal gamma has a genus-one real canonical product with only negative real zeros; multiplying finitely many such products and the real linear exponential preserves the Laguerre--Polya class with nonpositive zeros. Thus h belongs to that class. By the classical Laguerre theorem (also stated in Craven--Csordas, Theorem 2.4), its values at the nonnegative integers form a multiplier sequence. They are positive, so the Pólya--Schur characterization places Phi in LP+. This proves the iff, including c=0 and Q=1.

## 4. Additional obstruction exactly at unit gap

The same proof extends to delta=1 if there is a genuine first pole -s0 of h and

    d > 2 s0 + r/2.

Indeed on Re s=u the exponential factor disappears and the power is 2u+(r-2)/2-d; choose sigma'>s0 sufficiently close so this exponent is <-1. Both vertical integrals and the finite-strip horizontal limiting argument are then valid. In the left reflection estimate the exponentials in v cancel, but integration of |R+iv|^(-2R+beta) is at most C R^(-2R+beta+1) for large R, by v=Rt and comparison with (1+t²)^(-1). The residue argument and infinite-nonreal-zero conclusion are unchanged. In particular if a,b>0, M=max(a,b), and c=a+b+1, the inequality d>1+2/M ensures the first numerator pole 1/M is uncanceled: c/M<=2+1/M<d+1. If only A>0 and c=A+1, the inequality d>1/2+2/A likewise ensures 1/A is uncanceled. These are sufficient obstructions, not sharp unit-gap classifications.

## 5. Formal verification and novelty boundary

The accompanying Lean 4.36.0-rc2 file FoxWrightGrid28.lean checks the universal rational version of the arithmetic criterion and the double-grid collision. Both theorem declarations pass strict elaboration with no sorry; reported dependencies are propext, Classical.choice, Quot.sound. The real-parameter arithmetic follows directly by subtracting the first two equations as in Section 3, not from an unproved rational-density passage. The complex analysis, gamma identities and LP theory are prose proofs.

The negative-axis algebraic expansion is related to classical generalized Wright asymptotics (R. B. Paris, *Exponentially small expansions in the asymptotics of the Wright function*, DOI 10.1016/j.cam.2009.12.040). We supply the contour argument and convert it into the exact pole-cancellation and parameter classification. Original Problem 3.10 and (3.7) were checked in indexed primary text; direct PDF rendering was unavailable. Existing 3.9/3.17 verified theorems concern the unit gap d=0 and are compatible, not duplicates. The region delta>=1 beyond the sufficient results and obstruction above is not classified here. Independent mathematical review and scoped external priority clearance are pending.
