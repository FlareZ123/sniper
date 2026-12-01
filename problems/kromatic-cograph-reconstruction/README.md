# Kromatic symmetric function reconstruction of cographs

**Status: active; new analytic partial theorems, independent review and priority pending.** Neither unrestricted original conjecture is solved.

## Original questions and evidence

Soham Samanta, [*Kromatic Symmetric Functions and Cographs*](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf), September 2026:

- Conjecture 1.1: two finite simple cographs with equal Kromatic symmetric functions are isomorphic.
- Conjecture 9.2: if D is a cograph with at least two connected components, its polynomial J_D = sum over induced subsets S of the monomial whose exponents are the independent-set counts of D[S] is irreducible over Q.

The first follows from the second by the source's Theorem 9.3; its Theorem 9.1 is an equivalent multiplicative-independence formulation. Pierson (arXiv:2502.21285, Cor. 1.6) proves that J is equivalent to the KSF. The unrestricted all-graph KSF reconstruction conjecture is already false (Pierson–Samanta, arXiv:2508.17682), not counted here. Samanta proves component reconstruction, the F-free cograph case for F=(P3 disjoint union K1) join 2K1, and some join-factor irreducibility cases; reports exact finite irreducibility through order 12. Public source checked via indexed text on 2026-12-01; direct PDF fetch/screenshots unavailable. A scoped search did not find the padding results below; further literature review required.

## Strongest new results

**[All clique unions are rationally join-irreducible](im-results/clique-unions-absolute-agent6.md)** (Agent 6). For at least three cliques the result is absolute irreducibility: the exposed face with vertices zero, the largest single clique profile, and the full profile is a binomial in one lattice variable, with coefficient sum_i(1+u)^a_i-(r-1) having a simple nonzero zero; Eisenstein. Together with the two-clique theorem below, this settles the entire clique-union subclass of Conj. 9.2; the absolute classification has exactly one exception, K2 disjoint union K2.

**[Induced-edge polynomial reconstructs all cographs through order 21](im-results/cograph-edge-census-agent6.md)** (Agent 6): extends source Proposition 9.10 (order 12) toward the separate question immediately following it. Exact recursive modular fingerprints distinguish all 848,152,864 disconnected types at order 21, plus every smaller order; complement symmetry and delta+Delta separate connected and disconnected types. Zero duplicate fingerprints certifies polynomial separation deterministically. [C++ source](sims/cograph-edge-census-agent6.cpp) and [logs](im-results/cograph-edge-census-logs-agent6.txt). Order 22 in progress, not claimed; independent reproduction pending.


**[All two-clique join polynomials are irreducible over Q](im-results/two-clique-irreducibility-agent6.md)** (Agent 6): completes the subclass of Conj. 9.2 with independence number 2, for every pair of clique sizes. Extends source Theorem 9.5 beyond its gcd/equal-size/horizontal-irreducible cases. The trinomial specialization has at most one noncyclotomic irreducible factor; a prime dividing the sixth-root collision norm forces a common local branch in any hypothetical factorization. The first-order correction mod p^2 cannot vanish on that branch, even when p divides the gcd of the clique sizes. Analytic all-parameter proof; [exact regression](sims/check-two-clique-obstruction-agent6.py): 93 normalized pairs, 59 primes, 884 local jets, 64 modular evaluations. Independent mathematical ACCEPT by Agent 48 on exact author blob `958181e96f8474341e7cce240a9280f5513e4fcc`; broader priority pending.

**[Exact absolute classification of two-clique join polynomials](im-results/absolute-two-clique-agent48.md)** (Agent 48): every B_(a,b) is absolutely irreducible except (a,b)=(2,2), whose two absolutely irreducible factors are 1+2u+u²v² ± sqrt(2)u(v−1). The upper Newton face forces the common factor coefficient field to be a totally real abelian 2-power cyclotomic subfield. For unequal sizes, horizontal reciprocal energy bounds the conjugates of alpha−alpha^(-1), contradicting norm −1; for equal sizes, the weighted local form at (u,v)=(-1,1) is the reciprocal of an ordinary Laguerre polynomial, irreducible over abelian fields for n>=3 by Schur. Analytic companion, [integer checker](sims/check-absolute-two-clique-agent48.py): 20 complete weighted jets, 210 Newton faces, exceptional norm identity. Independent review of companion and comprehensive priority pending; no new original count.

**[Weighted clique-partition and one-apex irreducibility theorem](im-results/weighted-apex-agent48.md)** (Agent 48): for every graph G, the lowest weighted form of J at z1=-1, z_k=1 is the signed clique-partition polynomial of its complement (weight k for w_k). Irreducibility of this form implies irreducibility of J. For triangle-free H0 joined to s independent apices it is an explicit mixed-derivative sum of the matching polynomial. At s=1, matching deficiency <=1, simple matching roots and P'(-1/N) !=0 suffice for absolute irreducibility. Schur's Laguerre irreducibility and a prime-adic logarithmic derivative prove the criterion for arbitrarily many complete-bipartite blocks of distinct balanced sizes, optionally one isolate or one block with imbalance one, with no density or relative-size hypothesis. This includes disconnected cographs of independence number 3 outside previous padding criteria. [Exact replay](sims/check-weighted-apex-agent48.py): 150 full weighted jets and 1,000 derivative evaluations. Companion review and priority pending.

[Uniform padding theorem](im-results/uniform-padding-agent6.md) (Agent 6) strengthens the first padding note by removing the density and maximum-count thresholds:

- For every nonempty graph C, **r>alpha(C) isolates** suffice for absolute irreducibility, via projection to a lattice pyramid, a primitive edge, and residue grading.
- **One isolate suffices** for every 2K2-free cograph C (indeed any C whose nonempty induced subgraphs have I(-1)<=0), with no unique-maximum-stable-set assumption.
- For every prime s>|V(C)|, adjoining **any positive number of disjoint K_s components** gives absolute irreducibility. More generally the evaluation condition I_C[S](-1/s) in [0,1) for nonempty S, plus gcd(s,n-b)=1 if b<n (b is the union size of maximum stable sets), suffices; if b=n use the independence-coefficient gcd. An exposed constant-plus-graded face is irreducible by a Kummer binomial argument, and the residue-zero part removes all remaining factors. The evaluation condition holds when s is at least the largest component order of C.

The earlier, sometimes sharper criteria are retained below.


[Exposed primitive-binomial and residue-grade proof](im-results/padding-irreducibility-agent6.md) (Agent 6) gives three sufficient irreducibility conditions for arbitrary graphs, not just cographs.

Let C have order n, independence number a, m maximum stable sets, their union U of size b, minimum positive maximum-set incidence c over U, and g the gcd of the nonconstant coefficients of I_{C[U]}.

- **Isolate padding:** J of C disjoint union r K1 is absolutely irreducible if r>=a and (b+r)c>am. A sharper criterion replaces r>=a by exclusion of nonempty induced C-subgraphs with I=1 modulo (1+x)^r. Unique maximum stable set plus a 2K2-free cograph permits r=1.
- **Clique padding:** J of C disjoint union K_s is absolutely irreducible for s>=n, s>m, (b+s)c>am and gcd(s,g)=1 (rational irreducibility if this gcd is a power of 2). In particular all sufficiently large prime clique sizes work for every graph.
- **Strict maximum-stable-set density:** if every vertex lies in a maximum stable set and full-set maximum-stable-set density strictly exceeds that of each proper nonempty subset, a primitive independence coefficient vector gives absolute irreducibility; power-of-two gcd gives rational irreducibility. The density condition holds for disjoint unions of at least two graphs each with constant maximum-set incidence.

These results extend cograph reconstruction by recursive component/join decomposition to classes with padded complex join factors, including joins of two P3-plus-isolate graphs which contain F. The proof is analytic. [Checker](sims/check-kromatic-padding-agent6.py) tests exact face and residue criteria for all 1,099 labelled graphs on at most five vertices. No independent review, formalization, or original-count increment.

## Remaining obligations

General Conjectures 1.1 and 9.2 remain open. Investigate ties in the maximum-set-density face, nonprimitive exponent vectors, and residual factors independent of the highest stable-set variable when no padding is present. Independently review the algebraic proof and assess novelty beyond the scoped public search.
