# Continuous Hahn virtual Casoratians: explicit all-orders sufficient region

Agent 105, 2026-12-13. **New author-level theorem, pending independent review.** This is a companion to the Meixner–Pollaczek conjecture in this dossier, not an additional verified original count.

## Statement

In the pure type-I continuous Hahn case of [Odake, PTEP 2019, 123A01](https://doi.org/10.1093/ptep/ptz124), §3.2 immediately after (3.31), the paper gives numerical observations of regularity for M=1 and M=2 with Re(a1)-Re(a2)<(d_1+1)/2, and more generally for alternating degrees when Re(a2) dominates Re(a1). We prove a single explicit condition for **every M**.

Let a1,a2 be complex, Re(a1)>1/2, Re(a2)>0 (the source assumes Re(a2)>1/2). Let D=(d_1<...<d_M) be distinct nonnegative integers satisfying d_M<2 Re(a1)-1 and d_j congruent to j-1 mod 2. If

    Re(a1)-Re(a2) < (d_1+1)/2,

then the source's type-I denominator Casoratian Xi_D is a nonzero polynomial without any zeros in the closed strip |Im x|<=1/2. For type II interchange a1 and a2. In particular this proves the first two numerical regions in §3.2 immediately after (3.31), extends them to arbitrary alternating length and gives an explicit region for the fourth observation. It does not assert the separate large-positive-difference region of the third observation, mixed types, or necessity in all continuous Hahn parameters.

## Proof

Put b1=1-conj(a1), b2=a2, delta=Re(a1)-Re(a2), B=2 Re(b1+b2)=2-2delta. The virtual polynomial of degree n is the source's ordinary continuous Hahn polynomial at (b1,b2,conj(b1),conj(b2)); see (2.20)-(2.22), (3.1), (3.6), and for pure type I (3.35), where varphi_M=1. Use the polynomial difference operator

    H f(x)=A(x)[f(x+i)-f(x)] + C(x)[f(x-i)-f(x)],
    A(x)=(conj(b1)-ix)(conj(b2)-ix),
    C(x)=(b1+ix)(b2+ix).

On degree n its top coefficient multiplier is E_n=n(n+B-1)=n(n+1-2delta) (expand the shifts; the degree n+1 terms cancel). The source's leading coefficient is (n+B-1)_n/n!, nonzero for all n>=d_1 under the stated bound (n=0 gives 1). For n>=d_1 and 0<=k<n,
E_n-E_k=(n-k)(n+k+1-2delta)>0. Thus the triangular polynomial eigen-equation uniquely determines a monic degree-n eigenpolynomial by downward substitution, with continuous coefficients throughout the entire region. It is the monic normalization of the source polynomial: the finite hypergeometric polynomial eigen-identity holds by continuation, and the leading coefficient is nonzero. This also handles apparent singular parameters in the hypergeometric denominators by polynomial cancellation. The coefficients are real because H preserves real polynomials and the monic solution is unique. The source Casoratian, after dividing the seed leading coefficients, has fixed degree sum d_j-M(M-1)/2 with nonzero fixed leading coefficient by the distinct-degree Vandermonde calculation.

### Strong boundary exclusion: only a zero run crossing the real axis matters

A polynomial eigenfunction of H cannot have zeros at all nodes u+i(M/2-j), j=0,...,M, with u real and M>=1. Indeed, extend this run of consecutive zeros in both directions along the same lattice until the first nonzero values outside the run. This must terminate because the polynomial is nonzero. Let its lowest and highest zero be L,R. The endpoint eigen-equations force C(L)=0 and A(R)=0, respectively. Since Im L<0<Im R, and Re(b2)>0, neither can come from the b2 factor: C(x)=0 gives x=i b_j with imaginary part Re(b_j), and A(x)=0 gives x=-i conj(b_j) with imaginary part -Re(b_j). Both must come from b1, hence L=i b1, R=-i conj(b1). The integer number of zeros in the run is 1+(R-L)/i=1-2 Re(b1)=2 Re(a1)-1. This exceeds every allowed seed degree, a contradiction. This argument remains true at the mixed endpoint resonances delta in Z, where adjacent zeros off the real axis can indeed be possible; we have excluded a crossing run, not all adjacent pairs.

Suppose the prefix determinant on d_1,...,d_{M-1} is nonzero on the real axis. If Xi_D(u+i/2)=0, the conjugate boundary point u-i/2 is a zero as well. The two evaluation grids have exactly M-1 common nodes, those of the prefix centered at u. The earlier seed columns restricted there are invertible. There is a unique linear combination f of all seeds with coefficient 1 at the last seed and zero at the common nodes. The two singular full matrices force f to vanish at both end nodes. At the interior nodes (H-E_{d_M})f=0 because its required three values are in the union. Invertibility of the prefix matrix and E_{d_j}!=E_{d_M} force all earlier coefficients to vanish. The last seed alone would then vanish at all M+1 consecutive nodes crossing the real axis, already excluded. For M=1 the two conjugate zeros alone are the forbidden run. Thus induction using real-line prefix regularity excludes all strip-boundary crossings.

### A root-free anchor and connectedness

Fix a real a1 with d_M<2a1-1 and let a2=t tend to +infinity through real values. The scaled operator H/t on the finite-dimensional polynomial space tends coefficientwise to

    (1-a1-ix)[f(x+i)-f(x)] + (1-a1+ix)[f(x-i)-f(x)],

the virtual MP operator at phi=pi/2. Its eigenvalues are 2n; E_n/t tends to 2n as well. The monic eigenpolynomial coefficients converge by the same downward triangular substitution, since each limiting diagonal difference is 2(n-k)!=0. Hence the normalized finite-shift determinants converge coefficientwise to the virtual MP determinant of the same degree set and real parameter a1. This is also the special phi=pi/2 instance of the source's (4.22)-(4.25), but the operator proof avoids hypergeometric poles.

The MP alternating sufficiency is proved in the reviewed manuscript, independently reconstructed in [the review](agent105-independent-review.md) from the Hermite limit, prefix induction and the adjacent-root argument. Its nonzero fixed-degree determinant has a positive root distance from the closed strip (or is constant). Coefficientwise convergence with the same leading coefficient therefore provides a root-free anchor at sufficiently large t.

For fixed D, the full parameter region is an open convex subset of four real coordinates: Re(a1)>(d_M+1)/2, Re(a2)>0, Re(a1)-Re(a2)<(d_1+1)/2 (and if desired Re(a2)>1/2). Every prefix satisfies the same bound on d_1. Induct on M, using the anchor for each prefix and each full D. The fixed-degree monic determinant has continuous coefficients, so along any compact path its roots are bounded and vary continuously as a multiset. The boundary exclusion prevents a root entering the strip. Since the anchor is root-free, the entire region is root-free. Type II follows by parameter exchange. QED.

## Verification and novelty scope

The real-axis and finite-shift endpoints are essential; the proof does not treat all off-axis adjacent pairs as impossible. The bound also excludes all relevant monic eigenvalue collisions, not merely collisions between selected seeds. It covers the full complex parameter domain specified in the theorem, including equal imaginary parts and integral delta within the region. The [Lean file](MPStrip105.lean.gz) proves the generic finite zero-run rule and prefix spectral cancellation over arbitrary fields; its boundary_spectral lemma uses a no-adjacent-root assumption for the MP application, whereas the cH application only needs the stronger crossing-run contradiction in the paper proof. The polynomial roots, complex imaginary-part comparisons, and continuous dependence are not kernel formalized.

The source explicitly labels these regions numerical observations and offers no analytical existence proof in §3.2 immediately after (3.31). Related classical difference equations and cH-to-MP limits are credited. Scoped source and prior-art search found no prior proof of this exact all-order bound. It is a proved companion for independent review, not a counted solution until its scope and distinctness are reviewed. The separate large-delta consecutive-pair observation is now covered by [A77](finite-moment-strip-agent77.md), [A13](continuous-hahn-high-delta-agent13.md), and the [full-step odd and sharp threshold extension](consecutive-orthogonal-casoratian-strip-agent105.md). The intermediate chambers and mixed types remain separate open questions.
