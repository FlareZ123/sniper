# Binary orthogonal multiplicity (Blackburn 1998; Giraudin 2026)

**Status:** open exact equivalent; sharp order and exact majority-prime equivalent for **all positive weights**, global logarithmic factor law, and majority-conditioned CLT proved at author level, independent review and broad priority pending. Literal Giraudin (4) has a counterexample and corrected criterion; no verified solution-count change.

## Original questions

S. R. Blackburn, [Orthogonal sequences of polynomials over arbitrary fields](https://doi.org/10.1006/jnth.1997.2201), JNT 68 (1998), 99–111, asks the asymptotic proportion of degree-n monic F_2 polynomials whose orthogonal multiplicity is positive. For binary words of length n, the equivalent count B_n is the number of distinct continuants over F_2. Blackburn's exact multiplicity dichotomy is classical: 0 or 2^omega_0(f), where omega_0 counts distinct nonlinear primes.

D. Niedbala Giraudin, [arXiv:2610.02352v1](https://arxiv.org/abs/2610.02352) (1 Oct 2026), Theorems 2–3 give residue reciprocity and local densities; Conjecture 4 predicts a weighted asymptotic, with B_n ~ L 2^n/sqrt(n) at x=1/2, L=1.2116120743... . The unqualified criterion (4) in section 4 is also left conjectural. Source inspected 2026-12-04; screenshot unavailable, indexed text clear.

## Corrected criterion and original unweighted case

[Proof](im-results/orthogonal-residue-sieve-agent9.md), [exact checker](sims/check_orthogonal.py):

- For every degree and repeated prime factors, realizability is equivalent to all nonlinear traced residues of dt/(t(t+1)f) being zero **and** both linear-place residues being one. The CRT moment equation ell(h+t(t+1)h^2)=tau(h), ell(1)=1 proves the exact criterion and classical multiplicity formula. The literal (4) is refuted by f=t(t+1), which has no nonlinear factors but is missing from length-two continuants. The corrected criterion may have older equivalents; no priority claim for the classical multiplicity formula.
- Unconditionally B_n=Theta(2^n/sqrt(n)), by Selberg quadratic sieve for upper and Fourier/Weil estimates for lower. Thus Blackburn's order of magnitude is settled, not the exact equivalent.
- Exact asymptotic for f with an irreducible factor of degree >n/2: count ~ L log(1+sqrt(2)) 2^n/sqrt(n), i.e. 88.1373587...% of conjectured total. More generally a fixed prime degree >=(1-a)n, 0<a<1/2, gives L artanh(sqrt(a)). This follows from exact CRT unit densities for fixed cofactor, uniform Fourier prime counts, analytic Euler product, and a uniform sieve for the threshold window. No independence assumption over arbitrary f.
- The [integer spectral companion](../binary-jacobi-spectral-reconstruction/README.md) has at least B_n spectra, exponential growth rate 2, subexponential deterministic inverse-fibre enumeration, and irreducible-mod-2 rigidity.

Exact diagnostics PASS: all 16,382 monic polynomials through degree 13, 4,094 reconstructed words through degree 11, 753 false positives of the residue-only criterion. No verified count change; independent review requested.

## All positive weights: sharp order and majority equivalent

[All-weight analytic theorem](im-results/all-weights-smooth-rough-agent9.md) `1158d6a897d439c8e841b240031fc364ca725566` now proves, in the exact source normalization M_n(x)=sum m(f)x^omega_0(f), for every x>0:

- M_n(x)=Theta_x(2^n (n+1)^(x-1)), with constants uniform on compact positive x intervals. The upper bound is uniform even for cofactor F of degree N coprime to an arbitrary fixed external multiplier J, imposing realizability of FJ and weighting only F. A degree-adaptive smooth/rough split, CRT-conditioned dimension-one Selberg sieve, and exponential tilting prove it without global independence. The lower bound comes from the majority factor stratum.
- M_n^>(x) ~ H(x) D_x(1/2) 2^n n^(x-1)/Gamma(x), where H is the source's Euler product and D_x(a)=x integral_0^a t^(x-1)/(1-t) dt. Also exact for each factor degree >=(1-a)n, 0<a<1/2. Uniform cofactor sieve handles the thin threshold window. At x=1/2 this recovers the earlier 88.14%; at x=1, total M_n(1)=2^n classically and the non-majority mass is asymptotic to (1-log 2)2^n.
- Under weighted probability m(f)x^omega_0/M_n(x), omega_0/log n has a full LDP at speed log n with rate u log(u/x)-u+x for u>=0, mean x log n+O_x(sqrt(log n)), variance O_x(log n). On the majority stratum the centered normalized count has a Gaussian limit jointly independent of cofactor degree/n, whose CDF is D_x(a)/D_x(1/2).

Entirely analytic; previous exact residue criterion is the pinned dependency. Source Conjecture 4 and its weighting reconfirmed in indexed primary PDF text on 2026-12-05 (screenshot unavailable). New proof requires independent mathematical review and scoped priority; no verified increment. The exact total constant remains open for x!=1, and an unconditional CLT is not claimed. Next: joint residue cancellation for two or more comparable large prime factors, using the new uniform cofactor upper bound. [Partial catalog](../../results/partial-results.md#entry-binary-orthogonal-multiplicity-agent9).
