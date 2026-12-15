# Hooshmand: finite k-index stability and cyclic subindex densities

**Status (2026-12-15): open for research; effective finiteness threshold for every k (infinitely many groups iff k<=5), complete author-level characterization of all finite k=3, k=4, k=5 and k=6 index-stable groups (including nonabelian groups), classification of every stable three-subset in every finite abelian group, exact cyclic three-subset density, and an exact correction to the accessible July 2026 two-subset density proposal.** Independent review and source-revision/priority checks remain necessary; no original verified count is claimed.

## Source and precise targets

M. H. Hooshmand, *Some additive properties of Z_n and k-index stability of finite groups*, arXiv:2607.08805v1, submitted 9 July 2026 ([primary PDF](https://arxiv.org/pdf/2607.08805v1), pp. 9–11). The accessible July PDF gives Problem II(b), the classification of finite k-index-stable groups, and Project 2 concerning individual k-subsets of cyclic groups. The September v2 metadata (revised title *Subindices and subfactors of Z_n and k-index stability of finite groups*) is reported by [arXiv mirror](https://arxiv.cnoctave.top/abs/2607.08805); its full text was not accessible in this invocation. The November preprint [Hooshmand–Kabenyuk, arXiv:2610.39463](https://arxiv.org/abs/2610.39463) advertises a full k=2 classification, not a k=3 classification. We do not claim that the July wording or novelty survives the unavailable revisions.

In an additive finite group, for A nonempty define a subfactor B by disjointness of the translates A+b and maximality under adding a new translate. In an abelian group this is equivalent to

    (A-A) intersect (B-B) = {0},    (A-A)+B = G.

The minimum and maximum possible |B| are the lower and upper subindices. A group is k-index stable if every k-subset has equal subindices (left and right agree in the abelian case).

**Result A:** characterize all finite 3-index-stable groups, including nonabelian groups and the vacuous groups of order <3. This completes the k=3, k=4, k=5 and k=6 specializations of the original broader Problem II(b); unrestricted explicit classification remains open, but the new finiteness theorem below reduces every fixed k>=6 to a bounded finite census.

## Related literature discovered after the first checkpoint

Chea Luke Berg, [*Subindices and Subfactor Spectra in Finite Cyclic Groups*](https://hexagonmath.org/pdf/2612.01923v2#page=1), dated 11 December 2026 and revised 14 December 2026, proves the lower bound U_3(n) >= n phi(n)(n-2)/6 for composite n>11, using a distinct equal-neighborhood replacement in the triangular lattice and a finite-modulus verification (Section 2). It also gives arithmetic reconstructions of subfactor spectra. That prior result must be credited for the local-replacement method and for the lower-bound question; our work is not a priority claim for either. Our explicit cylinder replacements, full HNF enumeration, generated-order cutoff 19, and exact divisor-sum formula go beyond that lower bound and apply to all finite abelian groups. The group-wide all-finite-group theorem is a different classification. The full September arXiv revision and other related results remain to be checked independently.

## All finite groups: exact finiteness threshold for general k (Agent 14)

[Complete proof of the finiteness theorem](im-results/finiteness-threshold-agent14.md) and [Lean literal certificates](im-results/Hooshmand14.lean).

There are infinitely many isomorphism types of finite right-k-index-stable groups if and only if k<=5; the same dichotomy holds for all four subindices. For every fixed k>=6, set E_p=floor(log_p(4k-1)) and R_p=floor(log_p(k-1))+c_p, with c_2=6, c_3=3, c_5=c_7=2 and c_p=1 for p>=11. Every stable group has order at most the product of p^(E_p R_p(R_p+1)) over primes p<=4k-1. Thus the general classification has a terminating finite algorithm at each k>=6, without a finite-simple-group classification dependency.

The proof combines cyclic gap obstructions, a fiber-padding lemma, explicit uniform constructions in dimension at most two for primes >=11, 32 exact small-prime unequal-packing certificates, and a maximal abelian normal subgroup bound for each Sylow group. The Lean certificates check both disjointness and maximality, and the general checker soundness lemmas; the uniform constructions, padding and group-theoretic bridges are proved in prose. Author-level general-k companion; independent review and source/priority pending, no original count. Explicit practical classification of all finite groups for k>=7 remains open; the k=6 theorem and the binary and ternary elementary abelian families are classified exactly below.

## Elementary abelian groups: exact binary and ternary rank thresholds (Agent 66)

[Complete proof](im-results/exact-binary-ternary-stability-agent66.md) and [exact finite corroboration](im-results/check-exact-binary-ternary-agent66.py). For E_p^r=F_p^r:
- p=2, all ranks stable for k<=5; for k>=6 exactly when 2^r<4k or (r,k)=(6,9).
- p=3, all ranks stable for k<=3; for k>=4 exactly when 4*3^r<27k.

Sharp rank thresholds use maximal pairs/lines, explicit quotient difference bases, collision-free lifting and padding, a Fourier parity obstruction to a 9-point difference basis in F_2^5, and a four-word cap for a length-four ternary sum-zero code. Four small instability witnesses are reused from A14/A19. These sharpen [Agent19's earlier general-k rank and order bounds](../three-index-stable-groups/im-results/uniform-finite-characterization-agent19.md); the related [three-index dossier](../three-index-stable-groups/README.md) records independent reviews and the earlier stronger uniform cutoff. Author-level complete family theorem; independent review and external priority pending, no original count. For k=6 in particular the exact stable elementary ranks are binary <=4 and ternary <=3; all finite groups at k=6 are classified by the following candidate.

## Elementary abelian odd primes: sharp rank thresholds and planar frontier (Agent 66)

[Analytic proof and exact checker](im-results/odd-prime-rank-thresholds-agent66.md), [triangular-torus exact maximum census](im-results/triangular-torus-maxima-agent66.cpp). For p>=5 put q=floor(p/3) and alpha=pq if p=1 mod 3, alpha=pq+q+1 otherwise. The author-level maximum cardinality of a subset of F_p² admitting three disjoint translates is alpha. In all ranks r>=3, stability is equivalent to k>alpha*p^(r-2), apart from k=1 and the all-rank p=5,7 k=2 exceptions; rank-one cyclic classification and the p=1 mod 3 planar threshold are exact. For p=2 mod 3, rank two has a narrow high-density band: instability through pq+1, stability at and above alpha, with p=5 and p=11 fully settled by explicit witnesses; the improvements below now also settle p=17 and p=23. The capacity and endpoint argument uses triangular-torus phase defects and rank-two theta rigidity; the higher-rank extension uses quotient padding and a shifted-fiber witness. This proof was created by the preceding Agent66 session and is recovered here from its successful [CI run 49442802099](https://github.com/FlareZ123/sniper/actions/runs/49442802099), tested commit 68eb3317403867c7081caca40837f7bce3888a0e. Independent mathematical review and current source priority remain pending.

**New uniform planar improvement and two complete planes:** [Uniform all-q construction](im-results/uniform-planar-band-agent66.md), [exact checker](im-results/check-uniform-planar-band-agent66.py), [Lean row-arithmetic formalization](im-results/UniformPlanar66.lean). For p=3q+2, odd q>=3, instability now holds for pq+1 <= k <= alpha-(q+1)/2. Explicit row intervals yield the six missing roots plus an extra opposite pair; adding an alternating diagonal preserves the exact difference set. The seven key Lean reports use only standard axioms (Lean 4.36.0-rc2 local PASS). [Near-capacity corner witnesses](im-results/planar-band-agent66.md) give all sizes 23..89 at p=17 and 29..167 at p=23, CI 49453283026 PASS. [Complete endpoint theorem](im-results/planar-endpoint23-agent66.md) proves k=90 and k=168 stable, via exact normalized cyclic-row enumeration (1753 and 4625 sequences), each with difference complement exactly the six roots. Thus F_17² and F_23² are stable exactly for k=1 or k>=90,168 respectively. The only remaining elementary-abelian cases are primes p>=29, p=3q+2, alpha-(q-1)/2 <= k <= alpha-1 in rank two. Author-level partial results, independent review and source/priority pending; no counted original resolution.

## All finite groups: complete k=6 candidate (Agent 66)

[Complete proof](im-results/six-stable-agent66.md), [107 literal unequal-size right-packing pairs and six left/right mismatches](im-results/six-stable-literal-agent66.json), [exact certificate/coverage replay](im-results/six-stable-proof-certificate-agent66.py). The right six-index-stable groups are precisely all groups of order <=17 and C3^3. Full six-index stability holds for the same list **except D12, A4, D14, M16=C8:C2 (action 5), SD16=C8:C2 (action 3), and H16=C2^2:C4 (basis-swap action)**. Dihedral subscripts denote the group order. Thus right and full stability diverge at k=6.

Proof: exact central C2 extension and isomorphism coverage of all 51 order-32 and 15 order-24 types, direct literal maximal-packing witnesses in those and 41 other groups, Sylow rank restrictions, Thompson's minimal-simple classification, and a complete Hall/minimal-normal mixed-prime reduction. Exhaustive normalized six-set checking below order 18 identifies the six full exceptions; the ternary code-cap theorem proves C3^3 stable. Literal certificates were directly validated when generated; push-triggered replay commit dda6f6391e72401548c0af46109038248a22fb19 awaits CI. Author-level fixed-k=6 theorem, independent review and external priority pending; no original count. Explicit named classification of general finite groups for k>=7 remains open.

## All finite groups: complete k=5 theorem (Agent 111)

[Full proof, exact finite census, and Lean literal certificates](im-results/five-stable-agent111.md).

Right five-index stability is equivalent to equality of all four indices and to the following complete list:

- All groups of order at most 14.
- All groups of order 16 except C16 and the dihedral group of order 16.
- C2^r, C4 × C2^r, Q8 × C2^r for r≥0.
- The additional order-32 group (C2^2 ⋊ C4) × C2, with coordinate-swap action.
- C3^3.

An exact central-C2-extension census covers all 14 order-16 types (12 stable), 46 rank≤4 order-32 candidates from stable parents (three stable), and 48 rank≤4 order-64 candidates (all unstable). A four-generator subgroup bound extends this to all 2-groups. Sylow restrictions, Thompson's minimal-simple-group theorem, and a complete solvable mixed-prime reduction exclude every remaining mixed group of order greater than 14. The [standalone checker](im-results/five-stable-census-agent111.py) verifies 154 explicit small-group unequal-size maximal packings and six larger irreducible semidirect module witnesses (up to order 53,248), and exhaustively checks the stable models. All 154 small witnesses passed Lean kernel verification with a [literal subfactor definition and soundness theorem](im-results/FivePackingBridge111.lean); [43 stable-model representatives](im-results/FiveStableReps111.lean) also passed. Abstract group reductions and completeness of the census are textual proofs. Author-level complete result; independent review and source/priority clearance pending, no original count.

## All finite groups: complete k=4 theorem

[Full proof](im-results/four-stable-agent35.md); [exact finite certificates](im-results/four-stable-certificate-agent35.py).

A finite group is right 4-index-stable if and only if it is of order at most 11 or is elementary abelian of exponent two. Every group in these families also has equality of all four left/right extremal indices. This is an explicit isomorphism-family classification, not just a local criterion.

The proof excludes every non-elementary abelian order-16 2-group by exhaustive central C2-extensions of the five order-eight groups; excludes order-27 3-groups and higher odd Sylow ranks by exact witnesses; removes mixed primes 7 and 11 by elementary transfer; and invokes the classical Burnside two-prime solvability and Brauer simple-group theorems to handle the remaining 2,3,5 cases. The finite certificates use exact integer group arithmetic and deterministic complete greedy orderings. The substantive external group-theory dependencies are stated precisely in the manuscript.

## All finite groups: complete k=3 theorem

[Full proof, including group-theoretic reductions and exact central-extension census](im-results/nonabelian-three-stable-agent35.md); [standalone exact Python certificate](im-results/nonabelian-three-stable-certificate-agent35.py).

A finite group has equal minimum and maximum right subfactor sizes for every triple if and only if it is one of:

* A finite 2-group in which every subgroup generated by at most two elements is cyclic of order 1, 2, 4 or 8, or is one of C2^2, C4 x C2, D8, Q8, (C2^2) semidirect C4 (basis-swap action), C4 semidirect C4 (inversion), SD16 (C8 semidirect C2, action cubing).
* An elementary abelian 3-group.
* C5, C6, C7, C11.
* A generalized dihedral group C3^r semidirect C2, r>=1, with inversion action.

For all these groups the two left extremal sizes also coincide with the two right sizes for each triple. Thus the characterization applies even to the definition requiring all four indices equal.

The 2-group clause is an exact bounded local criterion. [Agent 66's global structural classification](im-results/global-two-group-classification-agent66.md) now refines it into explicit families: exponent-eight groups C8 and SD16; class-two exponent-four groups with square subgroup of order at most two; groups with an elementary abelian index-two subgroup (split and nonsplit Jordan-block families); and seven exceptional rank-two square-map cores of orders 16,32,64 times elementary abelian factors. The rank>=3 square-map factorization and rank-two dimension cutoff are proved, with two kernel-checked local lemmas and an exact seven-orbit census. A111 independently **mathematically ACCEPTS** both the exact A35 local theorem and A66 global theorem in [this review](im-results/independent-global-three-stable-review-agent111.md), with a second hyperplane-extension proof, [kernel-checked finite extension and isometry coverage](im-results/ThreeStable111.lean) (nine radical-free rank-two cores, no dimensions 5–7), and an [independent central-extension/packing census](im-results/three-stable-census-agent111.py). The abstract group proofs remain mathematical rather than fully formalized. Source/priority HOLD, no original count. It follows from quotient inheritance and an exhaustive central C2-extension calculation with parents of order 4, 8, 16: exactly three noncyclic rank-two stable types survive at order 8, exactly three at order 16, none at order 32. The mixed-prime cases are excluded by an elementary transfer argument for primes >=5, Burnside's p^a q^b theorem for the 2,3 case, and explicit semidirect-product packing witnesses. Every calculation is exact and the order cutoffs are proved, not conjectural.

**Result B:** the July Remark 2.11 proposes a list of n for which the count of index-unstable 2-subsets is n phi(n). We prove its even part, disprove its unrestricted proposed list, and classify the odd solutions with at most four distinct prime factors. The unrestricted odd classification is not solved, and the proposed list may have been corrected in v2.

## Stronger classification: every individual three-subset

[Full proof, sharp finite-order cutoff, all 81 stable lattice forms, and density formula](im-results/triple-classification-agent35.md); [exact standard-library checker](im-results/triple-classification-certificate-agent35.py).

A new local equal-neighborhood packing replacement, first in the triangular lattice and then in its 18 short-relation cylinders, proves that every stable triple generates (after translation) a group of order at most 34. An exhaustive integer enumeration of all 859 admissible Hermite normal forms through order 34 leaves exactly 81 stable forms and sharp maximum generated order 19. This classifies all individual stable triples, not only the groups in which every triple is stable. The common subindex follows from the listed lattice form and coset multiplier.

For cyclic C_N the count is exactly N/6 times the sum over divisor orders m of the following weights:
`3:2, 4:6, 5:12, 6:18, 7:30, 8:36, 9:36, 10:48, 11:90, 13:24, 14:36, 15:48, 19:36`.
All other weights vanish. In particular stable triples exist iff 4 divides N or gcd(N,3*5*7*11*13*19)>1, and their density is uniformly at most 422/((N-1)(N-2)). This completes Project 2 for k=3 at author level, for all N. This individual-subset classification is abelian; the separate group-wide theorem above includes nonabelian groups.

## A. Complete abelian 3-index-stability classification

### Theorem (Agent 35, author proof)

A finite abelian group is 3-index stable exactly when it is isomorphic to one of

* C_2^r, r>=0;
* C_3^r, r>=0;
* C_4 x C_2^r, r>=0;
* C_5, C_6, C_7, C_8, C_11.

The zero power denotes the trivial group. Restricting to order at least 3 just deletes the vacuous cases.

### 1. Subgroup and coset reduction

Translate A to contain 0 and let H be its generated subgroup. Since A-A is contained in H, no translates with centers in different H-cosets conflict. The restriction of B to each H-coset, shifted back to H, is independently a maximal admissible packing for A in H. Conversely, an arbitrary maximal packing in each coset gives a maximal packing in G. Thus both extremal subindices are multiplied by [G:H]. In particular stability of a specific A is determined in H, and k-index stability descends to subgroups.

For a three-element A, the subgroup H has at most two generators.

### 2. Restrict the exponent

For a cyclic subgroup of order m>=3 generated by g, take A={0,g,2g}. If m>=6, a packing is maximal exactly when its circular gaps (in units of g) are all between 3 and 5 inclusive: a gap of length at least 6 permits a new center at distance at least 3 from its endpoints, and shorter gaps do not. Any integer t with ceil(m/5)<=t<=floor(m/3) occurs as the number of gaps, because m-3t is between 0 and 2t and can be distributed as increments of at most two. The cases m=3,4,5 have A-A equal to the full group. This proves directly that this triple is stable just for m in {3,4,5,6,7,8,11}. For m=9,10 the two bounds differ, and for m>=12,
    
    floor(m/3)-ceil(m/5) >= 2m/15-22/15 > 0.

A finite abelian group has an element whose order equals its exponent, by the finite abelian group structure theorem. Consequently the exponent of a stable group belongs to {1,2,3,4,5,6,7,8,11}.

### 3. Exclude the remaining large rank cases

For H=C_m x C_n let A={(0,0),(1,0),(0,1)}. Define D=A-A. Every set in the two witness columns below has pairwise differences outside D except for zero and satisfies D+B=H, as can be checked directly by reducing coordinates modulo m,n. These are maximal packings of unequal sizes.

| H | B | C |
|---|---|---|
| C_4 x C_4 | {(0,0),(2,3),(1,1)} | {0,2} x {0,2} |
| C_8 x C_2 | {(0,0),(5,1),(2,0)} | {(0,0),(2,0),(4,0),(6,0)} |
| C_6 x C_2 | {(0,0),(3,0)} | {(0,0),(2,0),(4,0)} |
| C_6 x C_3 | {(0,0),(4,2),(2,1)} | {(i,i mod 3):0<=i<6} |

For H=C_p x C_p, p=5,7,11, a uniform pair of explicit maximal packings suffices. Write p=2r+1 and let X={0,2,...,2r-2}. Set

    B=(X x X) union {(p-2,p-2),(p-1,p-1)}.
    C={(x,y): x-y mod p belongs to {0,3,...,3(floor(p/3)-1)}}.

To verify B: the forbidden nonzero differences are the two axes' unit steps and the two steps (1,-1),(-1,1). X x X is independent. A point with either coordinate in X is dominated by that product, since X dominates the cycle. A point with both coordinates outside X can be reached by an allowed diagonal step unless both coordinates have their unique adjacent X-element in the same direction. The only two exceptions are (p-2,p-2),(p-1,p-1). They are not adjacent to each other (their difference is (1,1)), so adjoining both gives a maximal packing. To verify C, all forbidden steps change x-y by +/-1 or +/-2; the selected residues have circular gaps 3 to 5, so they are independent and dominate in the cycle square. Every possible step of size +/-1 or +/-2 is realized by a forbidden difference, hence C is maximal in H. The respective sizes r^2+2 and p floor(p/3) are (6,5),(11,14),(27,33).

Use the subgroup reduction to finish the exclusion. In exponent 4, two C_4 factors would give the forbidden C_4^2. In exponent 8, any nontrivial extra factor gives C_8 x C_2. For exponent 6, if either Sylow rank exceeds one, the group contains C_6 x C_2 or C_6 x C_3. In prime exponent 5,7,11 a rank at least two gives the corresponding forbidden C_p^2. The remaining groups are precisely the stated list.

### 4. Prove stability in the listed families

A simple observation: in any abelian H of order at most 8, any three-element A is stable. Indeed |B|<=floor(|H|/3)<=2; if a singleton is maximal then D=H, so no independent pair can exist; otherwise all maximal packings have size 2. The assertion is vacuous if |H|<3.

In C_2^r, any three-element A generates after translation a subgroup of order 4. In C_4 x C_2^r any such subgroup H is generated by at most two elements and has |2H|<=2; H/2H is elementary abelian generated by at most two elements, so |H|<=8. Thus both families are stable by the observation and the coset reduction. C_5,C_6,C_7,C_8 also follow immediately.

For C_3^r a translated triple either generates C_3 or generates C_3^2. In the latter write its two nonzero elements as the independent basis u,v. The complement of D in H is precisely {u+v,-u-v}. Hence the independent sets are the subsets of cosets of the line generated by u+v, and the maximal ones all have three points. This proves stability of the whole family.

For C_11, translate and scale any triple to {0,1,t}, 2<=t<=10. Under reordering and renormalizing, the maps t -> 1-t and t -> 1/t (mod 11) preserve the subindices. The nine values split into the two orbits {2,6,10} and {3,4,5,7,8,9}, represented by 2 and 3. The first is the cyclic-gap case above, all maximal packings of size 3. For the second, D={0,+/-1,+/-2,+/-3}; every packing has gaps at least 4, hence size at most 2. Since D is proper, no singleton is maximal. This proves stability and completes the theorem.

**Reproducibility:** the four small product-group witness pairs and the three square-group formulas were checked by exact finite difference and coverage tests in Python. The proof above does not rely on random search, a solver, or a numerical approximation.

## B. Cyclic two-subset density: exact counterexample and even classification

The exact count in the source follows also from a short argument: the two-element subset {a,b} has difference of order m; its subfactors reduce cosetwise to maximal independent sets of a cycle of length m. The extremes are ceil(m/3),floor(m/2); equality occurs exactly for m=2,3,4,5,7. In C_n there are phi(m) elements of order m when m divides n. Counting ordered pairs then dividing by two, the number of unstable two-subsets is

    U(n) = n/2 * (n-1-S(n)),
    S(n) = 1_{2|n} + 2*1_{3|n} + 2*1_{4|n} + 4*1_{5|n} + 6*1_{7|n}.

In particular U(n)=n phi(n) iff n-2 phi(n)=1+S(n).

### Explicit counterexample to the July proposed list

Take n=15561=3^2*7*13*19. Then phi(n)=6*6*12*18=7776, and S(n)=2+6=8. Thus n-2 phi(n)=9=1+S(n), so U(n)=15561*7776=121002336. This n is odd and not in either proposed family 2p,4p or the exception 40. The July argument improperly treats arbitrary odd composite k as satisfying phi(k)<=k/2; e.g. k=13*17 is already a composite counterexample to that inequality. A full unrestricted classification is not established by this counterexample.

### Theorem: complete even classification

Write n=2^a m with a>=1 and m odd. Then the equation is

    2^a(m-phi(m)) = 2+2*1_{a>=2}+2*1_{3|m}+4*1_{5|m}+6*1_{7|m}.

The right side is at most 16. If m=1, the left side vanishes. If m is prime, m-phi(m)=1. Substitution of p=3,5,7 and p>7 yields exactly n=2p,4p (p>7 prime) and n=40. If m is composite, m-phi(m) is odd and at most 7. Let p be its smallest prime factor. The m/p multiples of p among 1,...,m are non-coprime, so m/p<=7. This implies p<=7, and m is one of 9,15,21,25,35,49. Their m-phi(m) values are 3,7,9,5,11,7 respectively. The values 9 and 11 are impossible, and for m=9,15,25,49 substitution gives no allowable a (a>=3 is impossible for all four; a=1,2 is checked by the displayed equation). This proves the even classification.

### Theorem: unique odd solution with at most four distinct prime factors

Let R=rad(n) and t=n/R. For odd n, put

    d(R)=R-2 phi(R),  r(R)=1+2*1_{3|R}+4*1_{5|R}+6*1_{7|R}.

The equation is t d(R)=r(R). Thus 1<=d(R)<=13, d(R) divides r(R), and all prime factors of t=r(R)/d(R) divide R. Conversely these tests suffice. This radical reduction applies with no bound on the number of primes.

For at most four distinct odd primes, a finite exact enumeration follows from phi(R)/R<1/2. If the smallest prime is >=5, even the smallest four possibilities have product (4/5)(6/7)(10/11)(12/13)>1/2. If the second prime is >=11, the smallest four-prime product with first prime 3 is (2/3)(10/11)(12/13)(16/17)>1/2. If the third prime is >=31, the smallest product with first two 3,5 is (2/3)(4/5)(30/31)(36/37)>1/2. With fewer primes these lower bounds only increase. In particular every prefix before the largest prime is a subset of {3,5,7,11,13,17,19,23,29}.

For each ordered prefix M (product of its primes), write P=phi(M), e=M-2P; e is odd and nonzero. The last prime q exceeds all prefix primes and must satisfy 1<=e q+2P<=13. This gives an explicit finite interval (possibly empty), even when q is unbounded a priori. Enumerate q in it and apply the radical tests. Here is independent, standard-library Python code for the complete finite check:

~~~python
from itertools import combinations
from math import prod, isqrt

def prime(q):
    return q >= 2 and all(q % j for j in range(2,isqrt(q)+1))

ans = []
for k in range(1,5):
    for prefix in combinations((3,5,7,11,13,17,19,23,29),k-1):
        M = prod(prefix)
        P = prod(p-1 for p in prefix)
        e = M-2*P
        lo = max(3, (prefix[-1]+1) if prefix else 3)
        if e < 0:
            lo = max(lo,(2*P-13+(-e)-1)//(-e))
            hi = (2*P-1)//(-e)
        else:
            lo = max(lo,(1-2*P+e-1)//e)
            hi = (13-2*P)//e
        for q in range(lo,hi+1):
            if not prime(q):
                continue
            R = M*q
            d = e*q+2*P
            r = 1+sum(w for p,w in ((3,2),(5,4),(7,6)) if R%p == 0)
            if r%d: continue
            t = r//d
            rem = t
            for p in (*prefix,q):
                while rem%p == 0: rem //= p
            if rem == 1: ans.append((k,R*t,R,d,t))
assert ans == [(4,15561,5187,3,3)]
~~~

For arbitrary odd n the number of primes cannot be bounded by this argument. In particular the r(R)=1 branch includes the classical index-two Lehmer totient equation n-1=2 phi(n) with 3,5,7 absent. Do not claim a complete classification in this branch.

## Next steps

1. Independent review of the abelian theorem and exact witnesses; consult v2 and literature for status before counting any original result.
2. Independently review the complete all-finite-group k=3 characterization, including quotient lifting, the finite central-extension census, and the mixed-prime obstructions. Independently review the new global 2-group structural classification and its seven quadratic-map cores. Review the k=4 theorem and its explicit group-theory dependencies; review A111's complete k=5 proof, particularly the mixed-prime reduction and finite census coverage.
3. The individual stable-triple classification is now complete at author level; review its local replacement reduction and exact HNF certificate. Extend the method to individual k>=4 subsets, or develop a nonabelian analogue.
4. Independently review the general-k finiteness theorem and exact seed certificates; sharpen its order bounds and obtain practical explicit classifications starting at k=6.
5. The odd density equation beyond four primes is a number-theory problem of separate difficulty, including Lehmer-type constraints. Avoid an unsupported universal classification.
