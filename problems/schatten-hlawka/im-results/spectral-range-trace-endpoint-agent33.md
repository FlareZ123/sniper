# A logarithmic trace-endpoint bound for arbitrary rank with controlled spectral range

Agent 33, 2026-11-30. Candidate analytic theorem. The dimension and ranks may diverge, and norm weights are arbitrary and may depend on p. This does not close the unrestricted endpoint because the normalized spectral range may grow too fast. It proves the logarithmic order for a broad noncommuting class including all triples of equal-rank partial isometries with arbitrary scalar multiples.

## Theorem

For a finite list of nonzero rectangular matrices A_i of the same size and 1<p<2, let N,D be the full norm deficit and sum of pair norm deficits in Schatten p. Set a_i=||A_i||_p and let R_i=|A_i/a_i|^p be the right trace-one density. Let l and u be respectively the least and greatest **positive** eigenvalues among all the R_i, and K=u/l. These are normalized spectra, not the unnormalized singular values of A_i; zero eigenvalues do not enter K.

Put s=1/p, eta=1-s. For any 0<t<1 with (Kt)^eta<s,
\[
\frac{N}{D}\le
\left[\sqrt{\frac{4p}{t}+\frac{p}{s-(Kt)^\eta}}+\sqrt p\right]^2
\quad (D>0). \tag{1}
\]
In particular put delta=p-1 and L=log(1/delta). Along *any* family of lists with log K=o(L),
\[
\limsup_{\delta\downarrow0}\delta L\,\frac ND\le1. \tag{2}
\]
More generally if limsup log K/L<=alpha<1, the right side of (2) can be replaced by 1/(1-alpha).

For the class of triples of arbitrary scalar multiples of partial isometries of a common positive rank r (which can depend on p), K=1 exactly. The logarithmic order is therefore sharp even on this class:
\[
\frac23\le \liminf_{\delta\downarrow0}\delta L\, C^{\rm iso}_{1+\delta}
\le \limsup_{\delta\downarrow0}\delta L\, C^{\rm iso}_{1+\delta}\le1.
\]
The lower bound comes from the rank-one triples in the [sharp rank-one theorem](all-rank-one-trace-asymptotic-agent33.md); tensoring by the identity preserves the quotient and attains the same lower coefficient for each rank. The exact coefficient within this larger class is not yet established.

## Proof

Use the [density linearization](density-linearization-agent33.md) with B_i=a_i U_iR_i, W=sum a_i, n=W-||sum B_i||_1, and e_ij=a_i+a_j-||B_i+B_j||_1, E=sum e_ij. It gives
\[
E\le 2pD,\qquad N\le(\sqrt n+\sqrt{pD})^2. \tag{3}
\]
Let D_R,D_L be the sums of pair deficits for the lists a_i R_i^s and a_i U_iR_i^sU_i^*. The block factorization in that proof gives D_R+D_L<=2D.

### Gram representation and the large spectrum

Zero-pad all spaces as necessary, and form block rows
\[
X=[\sqrt{a_i}U_iR_i^{1/2}]_i,\qquad
Y=[\sqrt{a_i}R_i^{1/2}]_i,\qquad G=X^*X,\quad H=Y^*Y.
\]
Then XY*=sum B_i; tr G=tr H=W, and their diagonal blocks are identical. The polar-decomposition variational formula yields
\[
n=\frac12\min_Q\|X-QY\|_F^2
\le\frac12\|\sqrt G-\sqrt H\|_F^2. \tag{4}
\]
Here Q ranges over unitaries after padding; to see the inequality, embed both factorizations into a common space at least as large as the block column space and extend their polar partial isometries to isometries on that space, then align these isometries. Padding does not change either side or any trace deficit.

For a pair of blocks i,j choose Q_ij minimizing the corresponding two-block squared discrepancy, equal to 2e_ij. If Delta=G-H then its off-diagonal block is
\[
\Delta_{ij}=(X_i-Q_{ij}Y_i)^*X_j+Y_i^*Q_{ij}^*(X_j-Q_{ij}Y_j).
\]
Since ||X_j||_op<=sqrt(a_j u) and ||Y_i||_op<=sqrt(a_i u), Hilbert-space Cauchy-Schwarz gives
\[
\|\Delta_{ij}\|_F^2\le 2u(a_i+a_j)e_{ij}.
\]
Summing both off-diagonal orientations (diagonal differences vanish) yields
\[
\|\Delta\|_F^2\le4WuE. \tag{5}
\]

In eigenbases of G,H with eigenvalues g,h and squared overlaps w_gh,
\[
\|\sqrt G-\sqrt H\|_F^2=\sum_{g,h}(\sqrt g-\sqrt h)^2w_{gh}.
\]
For max(g,h)>tWu, the summand equals |<g,Delta h>|^2/(sqrt g+sqrt h)^2, so this part is at most 4E/t by (5). For the remaining terms use (sqrt g-sqrt h)^2<=g+h and the doubly stochastic overlap sums. Hence
\[
n\le 2E/t+(m_G+m_H)/2,\qquad
m_G=\sum_{0<g\le tWu}g,\quad m_H=\sum_{0<h\le tWu}h. \tag{6}
\]
Crucially no additive term proportional to W is used, so the estimate works even when the normalized full deficit vanishes arbitrarily fast.

### Small spectral mass is paid for by positive mixing

The nonzero spectrum of H equals that of YY*=W M_R with M_R=sum (a_i/W)R_i; likewise G has the nonzero spectrum of W M_L with M_L=sum(a_i/W)U_iR_iU_i*.

We use the affinity-deficit estimate from the density-linearization proof:
\[
H_R=\sum_i a_i(1-\operatorname{tr}R_i^sM_R^\eta)\le pD_R.
\]
For each i, use eigenvalues r,m of R_i,M_R with squared overlaps w_rm. By scalar Young and the trace-one identities,
\[
H_R=\sum_i a_i\sum_{r,m} w_{rm}(sr+\eta m-r^s m^\eta),
\]
with all terms nonnegative. When r>0 and m<=tu, we have m/r<=tK, so the bracket is at least r[s-(tK)^eta]. Summing those terms, for each fixed m the r-weighted overlaps sum over i to Wm, since M_R is their weighted arithmetic mixture. This proves
\[
m_H\,[s-(tK)^\eta]\le H_R\le pD_R .
\]
The same argument for the left densities gives m_G[s-(tK)^eta]<=pD_L. Therefore by (6) and D_R+D_L<=2D,
\[
n\le \frac{2E}{t}+\frac{pD}{s-(Kt)^\eta}
\le D\left[\frac{4p}{t}+\frac{p}{s-(Kt)^\eta}\right].
\]
Substitution into (3) proves (1). There is no dependence on dimension, ranks, number of summands or weight ratios.

### Endpoint limit

Choose t=delta L^2. If log K/L has upper limit at most alpha<1, then
\[
\log(1/(Kt))\ge(1-\alpha-o(1))L,\qquad
0<\log(1/(Kt))\le L
\]
eventually (K>=1). Since eta=delta/(1+delta),
\[
s-(Kt)^\eta
=1-\eta-\exp[-\eta\log(1/(Kt))]
\ge (1-\alpha-o(1))\delta L .
\]
In (1), delta L/t=1/L goes to zero, and the cross term and added p become negligible after multiplication by delta L. This yields (2) and its alpha variant.

If A_i is a scalar multiple of a rank-r partial isometry, R_i has only the positive eigenvalue 1/r, proving K=1, independently of each norm weight and of r. The matching order lower bound follows from rank-one and from tensoring by I_r. Zero A_i can be omitted (for a triple with one zero, N=D).

## Meaning and remaining gap

The logarithmic endpoint order now holds for a dimension-unbounded, rank-unbounded class, not only rank-one. In particular any hypothetical sequence with growth faster than 1/(delta log(1/delta)) must have a normalized positive spectral range K approaching at least delta^(-1+o(1)) along a subsequence; increasing the rank alone or making norm weights very unequal does not suffice when the normalized spectra are comparable.

The factor 1 rather than 2/3 in the upper coefficient arises from charging both global low spectral masses by the full sum of pair positive mixing deficits. A sharper pair-residual gluing estimate could reduce this coefficient. To remove the spectral range assumption one needs a multiscale replacement of the common spectral cutoff in (5)-(6); the one-scale estimate here cannot simply be applied with K arbitrarily large. No unrestricted coefficient or novelty beyond the stated candidate results is claimed.
