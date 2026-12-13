# Separated exponential rates: coincident slow rates and weak separation

**Status: complete candidate; independent review and source/priority decision pending.** Original source: Anonymous, *Exact total positivity from separated exponential rates: a matrix dimension theorem and the q-Gindikin conjecture*, manuscript v3, release 0.2.0-candidate, 4 November 2026, [DOI](https://doi.org/10.5281/zenodo.23941702), [editable source](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/main/manuscript.md), blob c4d0e120ddd60bdfd1f24d61793f598b071b8726. The explicit remaining question is the combination of coincident slow rates and a weak gap without a uniform positive separation (lines 37, 114, 655, 856; compare Propositions 6A.4 and 6A.7).

## Exact question and candidate answer

For any m>=1, 0<a_1<=...<=a_m=a, and arbitrary probability mixture mu on (a,infinity), let E_c(x)=c exp(-cx)1_(x>0), g=integral E_b dmu(b), f=E_a1*...*E_am*g, with f=0 on x<=0. Does the source's full exact PF/matrix-lift theorem persist with repeated slow rates AND fast rates accumulating at a? In particular, is the exact Polya-frequency order and maximal complex Hermitian lift dimension m+1 for non-point mu, with W_r(x)=det[D^i(-D)^j f(x)] strictly positive through r=m+1 and negative for r=m+2 at every x>0? The original Theorem 1 also includes positive continuous matrix density in all dimensions <=m+1, the exact strict support of translation minors, and the classical point-mass exception.

**Agent 133 proves all these statements in one analytic manuscript**: [Weak-gap/coincident-rate proof](im-results/weak-gap-coincident-agent133.md), exact blob 074d18b378ed8c88515367808c00debb626dea6d. The central new step restricts the Hankel quadratic form to polynomials divisible by (t-a)^ceil(p/2), where p is the multiplicity of the largest rate. The identity (D+a)^p f=a^p h cancels the top pole before divergent residues appear. The restriction costs exactly the missing minority-inertia dimension and leaves a positive definite signed tail for infinite support. Finite support reduces to the ordinary confluent-block argument. This proves strict Wronskian signs, not merely nonnegative limits. The signed HCIZ inverse and orbital addition yield all density and translation assertions.

A separate [alphabet-domination theorem and second lift proof](im-results/alphabet-domination-agent133.md), blob 043ad45ebe541f619bc3c26af6dad18b2395badd, uses factorial Schur positivity under every scalar tilt and a resolvent Schur complement determinant-moment obstruction. It independently handles the exact complex matrix cutoff and proves a more general sufficient criterion for determinant ratios. It also recovers Sra Part II's q-Gindikin region, which the November source already claims (no separate original count). Part I [scalar positivity](../macdonald-permanent-scalar-positivity/README.md) remains distinct and unresolved.

## Verification obligations

- Two independent nonauthor mathematical reviews of the exact full proof blob; in particular audit the half-multiplicity codimension, the slow-block inertia and the strictness for infinite support, and HCIZ/regularity at repeated eigenvalues and at zero.
- Independent source-fidelity and scoped novelty decision. Author saw the explicit open combination in the source and found no later matching resolution on 2026-12-13; broader priority is pending.
- No formal Lean verification of the full analytic theorem. Exact finite alphabet diagnostics passed; they are not a substitute for proof.
- Sharp real symmetric and quaternionic dimensions are separate source questions, not addressed by the complex proof.

[Candidate record](../../results/records/separated-rates-weak-gap-coincident.md).
