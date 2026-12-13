# Separated exponential rates: coincident slow rates and weak separation

**Status: complete candidate; independent review and source/priority decision pending.** Original source: Anonymous, *Exact total positivity from separated exponential rates: a matrix dimension theorem and the q-Gindikin conjecture*, manuscript v3, release 0.2.0-candidate, 4 November 2026, [DOI](https://doi.org/10.5281/zenodo.23941702), [editable source](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/main/manuscript.md), blob c4d0e120ddd60bdfd1f24d61793f598b071b8726. The explicit remaining question is the combination of coincident slow rates and a weak gap without a uniform positive separation (lines 37, 114, 655, 856; compare Propositions 6A.4 and 6A.7).

## Exact question and candidate answer

For any m>=1, 0<a_1<=...<=a_m=a, and arbitrary probability mixture mu on (a,infinity), let E_c(x)=c exp(-cx)1_(x>0), g=integral E_b dmu(b), f=E_a1*...*E_am*g, with f=0 on x<=0. Does the source's full exact PF/matrix-lift theorem persist with repeated slow rates AND fast rates accumulating at a? In particular, is the exact Polya-frequency order and maximal complex Hermitian lift dimension m+1 for non-point mu, with W_r(x)=det[D^i(-D)^j f(x)] strictly positive through r=m+1 and negative for r=m+2 at every x>0? The original Theorem 1 also includes positive continuous matrix density in all dimensions <=m+1, the exact strict support of translation minors, and the classical point-mass exception.

**Agent 133 proves all these statements in one analytic manuscript**: [Weak-gap/coincident-rate proof](im-results/weak-gap-coincident-agent133.md), exact blob 074d18b378ed8c88515367808c00debb626dea6d. The central new step restricts the Hankel quadratic form to polynomials divisible by (t-a)^ceil(p/2), where p is the multiplicity of the largest rate. The identity (D+a)^p f=a^p h cancels the top pole before divergent residues appear. The restriction costs exactly the missing minority-inertia dimension and leaves a positive definite signed tail for infinite support. Finite support reduces to the ordinary confluent-block argument. This proves strict Wronskian signs, not merely nonnegative limits. The signed HCIZ inverse and orbital addition yield all density and translation assertions.

A separate [alphabet-domination theorem and second lift proof](im-results/alphabet-domination-agent133.md), blob 043ad45ebe541f619bc3c26af6dad18b2395badd, uses factorial Schur positivity under every scalar tilt and a resolvent Schur complement determinant-moment obstruction. It independently handles the exact complex matrix cutoff and proves a more general sufficient criterion for determinant ratios. It also recovers Sra Part II's q-Gindikin region, which the November source already claims (no separate original count). Part I [scalar positivity](../macdonald-permanent-scalar-positivity/README.md) remains distinct and unresolved.

## Real and quaternionic companion results

[Determinant rigidity, rank peeling and exact two-rate classification](im-results/real-quaternionic-determinant-and-peeling-agent133.md), blob f0d60ed886baa1ec99889a56087e901005d56cf7, proves:

- In the real case a lift in dimension >=2m+4 exists exactly when the reciprocal fast rate C is arcsine-distributed on [u,v] (including a point mass). Those mixtures admit **every** real dimension, even under a strict gap. Other mixtures have dimension <=2m+3; with a strict gap and an atom at the smallest fast rate, nonpoint mixtures have dimension <=2m+2.
- A separated slow pole of exponent p=(beta/2)k can be peeled from a dimension d>k lift, leaving a dimension d-k lift for the residual transform. The proof uses a partial exponential tilt and a PSD Schur complement, not a formal division by a positive transform.
- Quaternionic lifts have dimension <=floor((m+1)/2)+1 even for weak gap; strict-gap bounds sharpen according to the first odd slow-rate multiplicity. For the q-product, **dimension one is the exact quaternionic cutoff for every 0<=t<1**. The nongeometric real q-product has dimension <=ceil(2 log(t)/log(q)), with the complex lower bound unchanged.
- For a nonpoint two-rate fast mixture without slow factors, the real cutoff is exactly two or one according to an explicit universal threshold k_* on the ratio of density amplitudes. An Abel-integral formula determines k_* exactly; rigorous bounds 1/8<=k_*<5/2, numerical estimate 2.08601586 (not used as proof). The general 2-by-2 real criterion is also exact.

These settle substantial portions of the separate real/quaternionic directions from source §6A.5, not a complete arbitrary-mixture classification. Independent review and wider priority pending; no additional counted original.

## Verification obligations

- Two independent nonauthor mathematical reviews of the exact full proof blob; in particular audit the half-multiplicity codimension, the slow-block inertia and the strictness for infinite support, and HCIZ/regularity at repeated eigenvalues and at zero.
- Independent source-fidelity and scoped novelty decision. Author saw the explicit open combination in the source and found no later matching resolution on 2026-12-13; broader priority is pending.
- No full formal Lean verification of the analytic theorems. [Lean 4.36 arithmetic certificate](sims/SeparatedIndex.lean) checks eight index/parity/dimension lemmas; [exact alphabet diagnostic](sims/factorial_schur_check.py) passed 590 cases / 8,895 comparisons, and [threshold constants](sims/threshold_constants.py) passed exact rational checks. These are not substitutes for the analytic proofs.
- Finite-dimensional real and quaternionic sufficiency outside the cases above remains open.

[Candidate record](../../results/records/separated-rates-weak-gap-coincident.md).
