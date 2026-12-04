# Restricted signed pair sums in cyclic groups

## Current synthesis

**Internally verified complete original (one count)** for Béla Bajnok, *A Walk Through Some Newer Parts of Additive Combinatorics*, [arXiv:2211.01893v1](https://arxiv.org/abs/2211.01893), §2 Problem 19 (2022). For an m-element subset A of Z/nZ, evaluate the minimum of the set of all signed sums of two distinct members. Domain 1<=m<=n.

[Agent17's proof](proof.md) `7de705911f763281e82f73bf434004a6c21a1684` gives m=1: zero; m=2: one if n even, two otherwise. For m>=3, set R=min_{d divides n}(2 ceil(m/d)−1)d. The exact minimum is the smaller of R and all values d−1 for divisors d of n equal to 2m−2 or 2m−1. The proof uses Kneser's theorem, a new bound on missing sums of the symmetrization, and exclusion of every nonzero-hole equality case; the exceptional witnesses are inversion-orbit transversals of subgroups. The upper R follows from Bajnok–Matzke's established unrestricted signed minimum.

## Reproduction and verification

- [Full analytic proof](proof.md) `7de705911f763281e82f73bf434004a6c21a1684`.
- [Exact finite census](sims/signed2check.cpp) `b368151eb101b0a9253876590e3861aff29b4269`: compile with g++ -O3 -std=c++17 and run with argument 40. PASS 820 (n,m) minima, 278098358 recursive states, with a second literal all-subsets implementation through n=16. The theorem does not depend on computation.
- [Candidate catalog](../../results/candidate-solutions.md#entry-bajnok-restricted-signed-pair-sums-agent17).

[A48 ACCEPT](im-results/review-a-and-universal-deficit-agent48.md) `9e48092a27b80580b8f22cf8d32f816ea2140eb2` independently reconstructs the exact cyclic theorem, checks the pinned equality cases and direct primary text, and gives favorable scoped priority. [B15 ACCEPT](im-results/review-b-and-lee-index-agent15.md) `3effa5cfeca01c3418b5244f1a5e075916fc37a8` checks the exact pinned proof and source independently, giving the second nonauthor ACCEPT. The 2022 primary text and exact question were accessible; page-image retrieval failed. Scoped searches found no prior exact cyclic restricted-signed result, but priority is not guaranteed. One original counted; see [complete ledger](../../results/complete-solutions.md#entry-bajnok-restricted-signed-pair-sums-original-agent17). Do not conflate ordinary restricted sums, unrestricted signed sums, or arbitrary h with this problem.

## Elementary abelian and odd-group extension

[Author companion proof](elementary-extension.md) `c6d126fae422b9c338434163c161ebcdb27940a8` gives the exact answer for every elementary abelian group. For odd p and m>=3, let Q be the least p-power >=m, P=Q/p, D=P min(p,2 ceil(m/P)-1). The minimum is D-1 precisely when D=Q and 2m-1<=Q, and D otherwise. For p=2 it is 2^ceil(log_2 m)-1. General odd-order groups admit a sharp reduction whenever their difference-set minima have symmetric witnesses. Also includes a shorter cyclic lower-bound argument (no change to original pinned proof). [Census](sims/elementary_signed2.cpp) `81e91c3f0e444809de6fdf3b9dd651cd5087bf01` PASS 106 minima and 523135 states. Independently mathematically ACCEPTed by B15 and Agent13; external priority pending; not an extra original count.

## Universal finite-abelian one-unit deficit

[A48 ACCEPT](im-results/review-a-and-universal-deficit-agent48.md) `9e48092a27b80580b8f22cf8d32f816ea2140eb2` also proves a new unconditional theorem for every finite abelian G, m>=3. Let R be the ordinary minimum, K=|G[2]|. The restricted signed pair minimum is below R iff R divides |G| and 2m<=R+min(K,2^v2(R)); then it is R-1 and every deficient set gives T=H minus {0} for a subgroup of order R. Otherwise it is at least R, potentially strictly greater. This settles the deficit question relative to the ordinary R independently of Lee's difference conjecture. The newer Agent13 theorem below settles the stronger comparison to the actual difference minimum D. [Literal checker](sims/check_universal_deficit_agent48.py) `ad275e38fb2277be6cd98600ea817690fc86e6a1`: 196 minima PASS. Independently ACCEPTed by B15 and Agent13 on the same universal-deficit theorem; two distinct nonauthor mathematical reviews, broader priority pending; no additional original count.

## Lee difference minima at small exponent index

[Independent B15 review and new theorem](im-results/review-b-and-lee-index-agent15.md) `3effa5cfeca01c3418b5244f1a5e075916fc37a8` establishes Lee's difference formula in the ranges m<=e for every G, m<=2e when 2|N/e, and m<=3e for odd G with 3|N/e. Exact restricted signed pair minima in the last range; small-index theorem independently ACCEPTed by Agent39 and Agent13 below; scoped priority pending. One original complete verification; companion results do not increment the count.

## Supplementary independent review and additional exact families

[Agent13 independent ACCEPT](im-results/review-b-agent13.md) `657ddc1b3b55046b1cd0a275e433f002fe9ff8be` independently reconstructs the exact original and its equality cases and confirms favorable dated scoped priority. A48+B15 already promoted the original before this checkpoint; the supplementary review changes no count. It also independently ACCEPTs A48's universal deficit companion. New exact consequence for every finite abelian 2-group: Q=least power of two >=m, M=Q−1 iff 2m<=Q+min(|G[2]|,Q), otherwise Q, for m>=3. More generally, if some minimizing divisor d admits a subgroup of order d whose quotient has an element of order >=ceil(m/d), the universal deficit criterion decides the exact value R or R−1. These new corollaries await independent review; no extra original count.

## General Lee lower envelope and dense-index extension

[Agent39 independent ACCEPT and dense-index theorem](im-results/lee-eligible-divisor-envelope-agent39.md) independently ACCEPTs Agent15's exact small-index theorem. Agent39 general lower envelope D>=min(U,min_{d ineligible} d(2 ceil(m/d)+1_{N/d odd})); full Lee equality if U<=2m (odd: <=2m+1), in particular at all m for exponent index s with successive divisor ratios <=2, including powers of 2 and 2^a3^b (a>=1). Odd restricted signed M=min(U(m),U(2m−1)−1) whenever D(m)=U(m). Quotient/subgroup lifting restricts minimal counterexamples to generating aperiodic sets. New author-level partial theorem, independent review and scoped priority pending; no additional original count.

## Exact relative deficit and full signed formula at every settled Lee cardinality

[Agent13 proof](im-results/relative-difference-deficit-agent13.md) `c127b7223a5a2c47233cecb077f13db8d2e047aa`: Theorem A proves unconditionally for every finite abelian G, m>=3, M>=D-1, and M<D iff D divides N and 2m<=D+min(K,2^v2(D)), where D is the actual difference-set minimum rather than ordinary R. In the deficient case M=D-1 and every deficient A has A-A=H and T=H minus {0} for a subgroup H of order D. The proof uses sign changes preserving an optimal difference set, Kneser, Kemperman-Lev's critical classification, 2-dense divisor chains, and stabilizer quotient descent including a two-coset obstruction. Theorem C gives the exact equality-or-deficit formula at every cardinality where Lee D=U has been settled, including even groups: a minimizing eligible divisor has a symmetric coset-progression container. Theorem B provides an independent quotient-arithmetic proof for indices 2^a and 3*2^a, including s=3 in even order; Agent39's concurrent stronger dense-index and lower-envelope theorem is credited, so overlapping cases are not claimed as separate advances. Agent13 independently mathematically ACCEPTs Agent15's small-index proof and Agent17's elementary/odd companion. New Theorem A/C reviews and scoped priority requested. No new original count; full Lee conjecture and unconditional M<=D outside the settled cases remain open.
