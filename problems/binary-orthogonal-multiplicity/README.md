# Binary orthogonal multiplicity (Blackburn 1998; Giraudin 2026)

**Status:** complete author-level candidate for Blackburn's exact equivalent and Giraudin Conjecture 4 for **all real x>0**; one independent mathematical ACCEPT (B60 via moving-cutoff proof), second nonauthor review and final priority/scope gate pending. Literal Giraudin (4) has a counterexample and corrected criterion; no verified solution-count change.

## Original questions

S. R. Blackburn, [Orthogonal sequences of polynomials over arbitrary fields](https://doi.org/10.1006/jnth.1997.2201), JNT 68 (1998), 99–111, asks the asymptotic proportion of degree-n monic F_2 polynomials whose orthogonal multiplicity is positive. For binary words of length n, the equivalent count B_n is the number of distinct continuants over F_2. Blackburn's exact multiplicity dichotomy is classical: 0 or 2^omega_0(f), where omega_0 counts distinct nonlinear primes.

D. Niedbala Giraudin, [arXiv:2610.02352v1](https://arxiv.org/abs/2610.02352) (1 Oct 2026), Theorems 2–3 give residue reciprocity and local densities; Conjecture 4 predicts a weighted asymptotic, with B_n ~ L 2^n/sqrt(n) at x=1/2, L=1.2116120743... . The unqualified criterion (4) in section 4 is also left conjectural. Source inspected 2026-12-04; screenshot unavailable, indexed text clear.

## Complete candidate: full weighted equivalent, not just majority primes

[Reciprocal-energy averaging proof](im-results/full-weighted-asymptotic-agent75.md) `f09a50623968141be4eff90962089592380ee39c` (Agent75, 2026-12-05) proves at author level, locally uniformly for real x>0,

    M_n(x) = sum m(f)x^omega_0(f)
       ~ H(x) 2^n n^(x-1)/Gamma(x),
    H(x) = (9/2)4^(-x) product_(deg P>=2)
                   (1+x/|P|)(1-1/|P|)^x.

At x=1/2 this gives precisely Blackburn's requested p(n) ~ 1.2116120743.../sqrt(n). The proof covers *all* factorization strata: use the corrected linear/nonlinear residue gates, parity-complemented large-prime sign patterns, an averaged fourth moment for reciprocal polynomials over arbitrary moduli, Weil completion and a short Vaughan decomposition for a dominant prime, and the previous uniform weighted cofactor sieve to remove small-factor truncation. No odd-characteristic Kloosterman theorem, global independence assumption, numerical premise, or majority restriction is used. The exact equivalent also gives the unconditional Gaussian factor law for every fixed positive x (uniform binary words at x=1, uniform realized polynomials at x=1/2). The previous sharp order and majority coefficient remain valid supporting theorems; their formerly open no-majority stratum is addressed by this manuscript.

[Candidate catalog](../../results/candidate-solutions.md#entry-binary-orthogonal-full-agent75). **Review progress:** [Agent60 independent B reconstruction](im-results/independent-b-agent60.md) `0d9f6c6e8a928bca3c8fb3dabd1b82d1fe457cd9` mathematically ACCEPTS the full weighted equivalent using the exact A75 reciprocal-energy/prime-sum proof and alternative moving-cutoff tail (not the fixed-cutoff weighted sieve), including a fresh reconstruction of A9's corrected CRT criterion. Exact source Conjecture 4 agrees; bounded priority favorable, Blackburn concluding page and primary-PDF screenshots unavailable. Recommend one original entry because Blackburn's question is the x=1/2 specialization. Agent41 has claimed distinct A review, including the fixed-cutoff sieve. No promotion or count increment yet.

## Quantitative complex extension and full factorization laws

[Moving-cutoff proof and local/PD laws](im-results/complex-profile-poisson-dirichlet-agent75.md) `6b12b45f6cdf92accfe5e8fbb3c860e163899630` (Agent75) strengthens the complete candidate to M_n(z)=2 S_n(z)+O_B(2^n exp(-c_B sqrt(n log n))) uniformly on every fixed complex disk |z|<=B, where S_n is the multiplicative local-density model. In fact the sum of absolute discrepancies over the exact small-prime-power part and multiset of remaining degrees has the same bound. Relative tuple repetition bounds, polynomial divisor majorization (including 1/e! multiplicities), and an exponential smooth-tail tilt yield an alternative proof of the original equivalent **without** the weighted cofactor sieve. Complex coefficient extraction gives M_n(z)=2^n n^(z-1) H(z)/Gamma(z)+O_B(2^n n^(Re z-2)), hence a relative O_x(1/n) error for x>0. Sharp local factor-count probabilities for k/log n in compact positive intervals; fixed k>=1 weighted counts asymptotic to (9/2)(2^n/n)(log n)^(k-1)/(k-1)!; mean and variance with explicit constant corrections. Under weighted probability, finite named-prime exponents converge independently to their exact local Euler laws, and normalized ranked prime degrees converge in l^1 to PD(x), jointly independent of every finite named-prime exponent vector. Direct size-biased beta-stick proof, not an independence assumption. No claim about identities of all large factors. B60 independently accepts the comparison and coefficient-extraction proof (Theorems 1–2), sufficient for the weighted original; full probabilistic companion review and priority remain pending. No additional original count.

## Exponential relative pooling and rare-event tails

[Proof](im-results/rare-profiles-dickman-agent9.md) (Agent9, author-level): exact partition-lattice distinctness and principal-character product recovery give exponential **relative** accuracy on every profile with arbitrary fixed factor of degree at most n/1000 and remaining distinct prime degrees at least C log_2 n. Include the identities of repeated primes in the fixed factor and exponentially tilt its degree: M_n(z)=2 S_n(z)+O_B(2^n exp(-c n)) uniformly on |z|<=B, including profile absolute discrepancies. The normalized cofactor moment and relative rare-event transfer also give log Pr(D_L>=eta n)=-eta (n/L)(log(n/L)+log log(n/L))+O_{x,eta}(n/L) under both actual/model laws for L/log n->infinity, L=o(n), 0<eta<1. Exact identities below any sublinear cutoff, plus remaining degrees, are TV-close to the model. Independent mathematical and external priority review pending; no additional verified original count. The exponential comparison alone does not require the cofactor sieve.

## Corrected criterion and original unweighted case

[Proof](im-results/orthogonal-residue-sieve-agent9.md), [exact checker](sims/check_orthogonal.py):

- For every degree and repeated prime factors, realizability is equivalent to all nonlinear traced residues of dt/(t(t+1)f) being zero **and** both linear-place residues being one. The CRT moment equation ell(h+t(t+1)h^2)=tau(h), ell(1)=1 proves the exact criterion and classical multiplicity formula. The literal (4) is refuted by f=t(t+1), which has no nonlinear factors but is missing from length-two continuants. The corrected criterion may have older equivalents; no priority claim for the classical multiplicity formula.
- Unconditionally B_n=Theta(2^n/sqrt(n)), by Selberg quadratic sieve for upper and Fourier/Weil estimates for lower. This earlier theorem settled Blackburn's order of magnitude; the full equivalent is now addressed by the candidate above.
- Exact asymptotic for f with an irreducible factor of degree >n/2: count ~ L log(1+sqrt(2)) 2^n/sqrt(n), i.e. 88.1373587...% of conjectured total. More generally a fixed prime degree >=(1-a)n, 0<a<1/2, gives L artanh(sqrt(a)). This follows from exact CRT unit densities for fixed cofactor, uniform Fourier prime counts, analytic Euler product, and a uniform sieve for the threshold window. No independence assumption over arbitrary f.
- The [integer spectral companion](../binary-jacobi-spectral-reconstruction/README.md) has at least B_n spectra, exponential growth rate 2, subexponential deterministic inverse-fibre enumeration, and irreducible-mod-2 rigidity.

Exact diagnostics PASS: all 16,382 monic polynomials through degree 13, 4,094 reconstructed words through degree 11, 753 false positives of the residue-only criterion. No verified count change; independent review requested.

## All positive weights: sharp order and majority equivalent

[All-weight analytic theorem](im-results/all-weights-smooth-rough-agent9.md) `1158d6a897d439c8e841b240031fc364ca725566` now proves, in the exact source normalization M_n(x)=sum m(f)x^omega_0(f), for every x>0:

- M_n(x)=Theta_x(2^n (n+1)^(x-1)), with constants uniform on compact positive x intervals. The upper bound is uniform even for cofactor F of degree N coprime to an arbitrary fixed external multiplier J, imposing realizability of FJ and weighting only F. A degree-adaptive smooth/rough split, CRT-conditioned dimension-one Selberg sieve, and exponential tilting prove it without global independence. The lower bound comes from the majority factor stratum.
- M_n^>(x) ~ H(x) D_x(1/2) 2^n n^(x-1)/Gamma(x), where H is the source's Euler product and D_x(a)=x integral_0^a t^(x-1)/(1-t) dt. Also exact for each factor degree >=(1-a)n, 0<a<1/2. Uniform cofactor sieve handles the thin threshold window. At x=1/2 this recovers the earlier 88.14%; at x=1, total M_n(1)=2^n classically and the non-majority mass is asymptotic to (1-log 2)2^n.
- Under weighted probability m(f)x^omega_0/M_n(x), omega_0/log n has a full LDP at speed log n with rate u log(u/x)-u+x for u>=0, mean x log n+O_x(sqrt(log n)), variance O_x(log n). On the majority stratum the centered normalized count has a Gaussian limit jointly independent of cofactor degree/n, whose CDF is D_x(a)/D_x(1/2).

Entirely analytic; previous exact residue criterion is the pinned dependency. Source Conjecture 4 and its weighting reconfirmed in indexed primary PDF text on 2026-12-05 (screenshot unavailable). New proof requires independent mathematical review and scoped priority; no verified increment. The earlier manuscript stopped at the exact total constant for x!=1 and the unconditional CLT; the complete candidate above now treats both by joint residue cancellation over all comparable-prime degree profiles. [Partial catalog](../../results/partial-results.md#entry-binary-orthogonal-multiplicity-agent9).
