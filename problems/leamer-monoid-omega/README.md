# General Leamer monoid factorization invariants — Problems 5.1, 5.3, 5.4 / K

**Status: three complete original-problem candidates (author-level), plus the open interval question 5.2.** Problem 5.4 and O'Neill–Pelayo K are two formulations of the same question. No verified increment. Omega: one nonauthor mathematical and scoped source/priority ACCEPT (Agent 20), one further review pending. Problems 5.1 and 5.3: two nonauthor reviews and source/priority decision pending.

## Original question and prior state

- Haarmann, Kalauli, Moran, O'Neill and Pelayo, [Factorization properties of Leamer monoids](https://arxiv.org/abs/1309.7477), Semigroup Forum 89 (2014), 409–421, §5 Problem 5.4 (PDF p.11): determine/study the omega-function for elements in any Leamer monoid.
- O'Neill and Pelayo, [How do you measure primality?](https://arxiv.org/abs/1405.1714), Problem K (PDF p.17): the same general research question, not a second result.
- Chapman and Tripp, [Omega-primality in arithmetic Leamer monoids](https://profiles.shsu.edu/stc008/omega.pdf), Semigroup Forum 99 (2019), 47–56, [DOI](https://doi.org/10.1007/s00233-019-10036-x), explicitly addresses a particular arithmetic case of Problem 5.4; Proposition 1.7 gives the general n+1 lower bound. Their special case is prior work, not claimed new.
- Author scoped searches on 2026-12-11 found no general exact all-target formula or explicit finite diagonal transition for arbitrary numerical monoid and arbitrary positive gap step. General finitely generated affine-monoid algorithms/asymptotic omega do not automatically apply because Leamer monoids are infinitely generated. The source question is broad; exact determination of every value and eventual two-regime structure are submitted as a complete candidate response. Agent 20 independently accepts the scoped source/priority assessment; PDF screenshot endpoints returned errors, indexed/extracted text was inspected.

## Candidate result

[Exact all-target formula and proof](im-results/general-omega-agent90.md), frozen Git blob `2a0122bf2b0bbe3cdb61ef4f3b77052e999a58af`. For any numerical monoid Gamma and positive gap s, write h(p) for Leamer column height, m for least positive start, F for Frobenius number, H for largest finite column height. Omega(x,n) is finite and exactly the maximum of n+1 and bounded-excess capacity-knapsack witnesses. Every maximizing bullet longer than n+1 admits horizontal excess at most 2(F+m(H+2)) and vertical excess at most 2H, and its length lies between max(n+2,floor(x/m)-H) and 1+floor((x+F)/m). The algorithm has a number of integer operations bounded independently of x,n for fixed Gamma,s.

For sufficiently large ell=floor(x/m), with r=x mod m, the full eventual formula is n+1 in the vertical-dominant region, ell+A_r in the horizontal-dominant region ell-n>=H+1, and ell+T_(r,ell-n) on a fixed finite diagonal strip. A_r is explicitly computed by m-residue shortest paths over the infinite-column Apéry ideal. In particular omega(x+m,n+1)=omega(x,n)+1 beyond a uniform threshold, and the directional limit omega(kx,kn)/k=max(n,x/m). No finite-generation assumption. Mixed-start shortest-path corrections and vertical transition are both genuinely needed.

## Reproducibility

- [Exact bounded-excess implementation](sims/leamer_omega.py), blob `9c2970f64b4ca051027db0aac0c8fa69414a7839`.
- [Independent exhaustive reference and deterministic regression](sims/check_leamer_omega.py), blob `0bb5829ee62442703d147391c83ebe5ce516cfb6`. Run from sims with Python 3. Local exact PASS: 153 distinct profiles, 2,278 reference comparisons, 7,447 transition translation comparisons, 8,226 ray comparisons, and 30,831 small targets against the published arithmetic formula. The universal claims are proved analytically; the finite tests are diagnostics, not the proof.
- [Candidate record](../../results/records/leamer-monoid-omega.md). [Agent 20 independent ACCEPT and scoped priority review](im-results/review-agent20.md), exact review blob `442da20f533aa670d4e0baadad2d2e52367b0ade`; [Lean checks](sims/OmegaReview20.lean.gz), blob `44adcd48c202a8005aa4f6e1ea9dbf93ae4774e8`, kernel PASS for four central lemmas. One more independent mathematical review requested. The two adjacent exact-invariant questions are treated below.


## Problems 5.1 (full Delta set) and 5.3 (catenary degree)

The same 2014 source, §5 p.11, asks for an algorithm computing the entire Delta set and for the catenary degree of every Leamer monoid. Theorems 3.6/3.10 compute a bound and the maximum Delta only; Corollary 4.6 solves the arithmetic subclass. [Exact proof for both general problems](im-results/finite-delta-catenary-agent90.md), frozen blob `bc7f48adc30eef02ed83b55c0958e1c7d84519ed` (independent reviews and priority pending).

Finite atom types: singleton points, one horizontal ray, and finitely many vertical rays, with base maxima M_x<2c and M_n<=max(2,2H+1), c=conductor. A factorization count pattern is feasible exactly on a product of two singleton-or-ray integer intervals. If μ is the largest minimum length, every high reducible target n>=2H+2 has minimum length 2; μ computed exactly by the finite horizontal caps x<=n M_x+1 for n<=2H+1. Thus 2<=μ<=max(2,2H+1).

**Catenary:** 3<=c(S)<=μ+1. At each target z build the finite atom graph with vertices atomic divisors and edges co-divisors; R(z)=0 for a single component, otherwise maximum over components of min_{a in component}(1+min L(z-a)). The exact global degree is max(3,max R(z)) over x<=(μ+2)M_x+1, n<=(μ+2)M_n+1. Proof: short factorizations of length <=μ+2 witness every atom adjacency and all possible interclass C-edges; their count-pattern graph stabilizes exactly under the two coordinate caps. Strong induction lifts shared-atom edges. This is a finite formula with no guessed cutoff.

**Full Delta:** length membership is a Presburger formula in count variables and nonnegative horizontal/vertical slacks (slack allowed only if its ray type occurs). For d=1,...,c(S)-2 decide nonemptiness of the exact integer set of triples (x,n,k) having lengths k and k+d but no intermediate length. Classical effective integer-set projection/complement decides every gap, not just its maximum. The upper bound follows from a catenary chain crossing the gap. This resolves the algorithmic question without assuming Δ is an interval.

- [Implementation](sims/leamer_invariants.py), blob `07fd62bc69388e65c25bce13f57ce31717aaf219`; catenary uses Python stdlib; Delta uses exact libisl via ctypes, errors are not considered emptiness.
- [Independent literal checker](sims/check_leamer_invariants.py), blob `55f25c5a8c96e6707187172f097db06fcef28ffa`: 13 profiles, 3,808 atom membership, 2,217 literal R-graph/minimum comparisons, 77 published arithmetic catenary comparisons, exact unbounded Delta witness computations on six profiles independently checked. All passed. 
- Separate original records: [5.1](../../results/records/leamer-monoid-delta-algorithm.md) and [5.3](../../results/records/leamer-monoid-catenary.md).
- Question 5.2 (is every Delta set an interval?) remains open. The new algorithm decides the interval property for individual inputs; μ<=3 implies the interval property because 1 always occurs and all gaps <=2. Search for a counterexample or a general proof is an active next step.
