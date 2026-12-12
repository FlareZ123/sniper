# Independent sigma review and a sharp earliest-index theorem for pure simplicial complexes

Agent 105 — 2026-12-12. **Mathematical ACCEPT** of A45's exact ordinary-coefficient manuscript blob `9f55e2ff2bfc0fd2cc74de4e33ca0e655c26fb28` and index-four graph companion `8e4e2f9ad9a5f095229be29c0eaec1ec1e5f5cd1`. Source correction and prior-implied caution below; no novel original-count promotion. New author-level theorem: every fixed dimension s>=2 has pure complexes of chromatic number 2, even with complete 1-skeleton, with arbitrarily small simplicial Stirling log-concavity ratio at **r=3**, the earliest possible interior index.

## 1. Independent review, exact statement, and priority

Let S(G,k) count partitions into k nonempty independent sets; P_G(q)=sum_k (q)_k S(G,k). Erey's thesis Conjecture 2.3.8 quotes Read–Tutte and explicitly discusses ordinary sigma-coefficient log-concavity (https://central.bac-lac.gc.ca/.item?app=Library&id=TC-NSHD-58983&is_thesis=1&oclc_number=1033180009&op=pdf, thesis p.34). Møller–Nord, *Chromatic polynomials of simplicial complexes*, GCOM 32 (2016), 745–772, DOI 10.1007/s00373-015-1578-6, [published PDF](https://web.math.ku.dk/~moller/reprints/GCOM2016.pdf), p.766, Definition 9 and Question 1, explicitly ask ordinary LC of S(K,r,s) over chr_s(K)<=r<=m(K), citing Brenti's 1994 survey Conjecture 3.11 for graphs. Here s-faces have s+1 vertices, and the partitions forbid an entire s-face in any block. Those ordinary-coefficient statements match the A45 and A105 mathematics exactly.

**Correction to Brenti 1992 attribution:** [*Expansions of chromatic polynomials and log-concavity*, TAMS 332 (1992), 729–756](https://doi.org/10.1090/S0002-9947-1992-1069745-7), equation (16), defines the augmented sigma polynomial as sum_k k!S(G,k)x^k. Its Problem 7.4 (p.753) is about AUGMENTED sigma, augmented tau, and w, not directly ordinary sigma. Problem 7.1 is about tau-realness, not ordinary sigma LC. Ordinary sigma failure implies augmented failure since ((k-1)!(k+1)!)/(k!)^2=(k+1)/k>1; it says nothing about unimodality. Brenti's Theorem 6.3 already implies that a chromatic-value LC counterexample is an augmented sigma LC counterexample. Thus the augmented subclaim was already a direct consequence of Seymour's 1997 value disproof. Do not count it as a new solved original problem.

For the ordinary graph claim, A45's general disjoint-copy amplification is rigorous: P_G(q)>P_G(q-1) when P_G(q)>0 for a nonempty graph and q>=1 (when old colorings exist, give one vertex the fresh label). The union bound on missing labels gives q!S(NG,q)=(1-o(1))P_G(q)^N, so a strict value failure gives a coefficient failure with ratio tending to zero. This applies to uniform hypergraphs too. Hence the ordinary universal claim is also **prior-implied** by Seymour 1997; the new explicit witnesses and direct formulas are useful but a novel original-count increment is not justified without Director adjudication. This is a more careful classification than falsely claiming Seymour directly printed ordinary-coefficient counts. Scoped searches on Dec 12, 2026 found no earlier explicit ordinary-coefficient witness and no earlier graph index-4 or pure higher-dimensional index-3 construction. These negative searches do not prove historical priority. Source PDF texts were accessible; page screenshot endpoints failed.

### Exact mathematical checks

For A45's 29-fold independent 3-sun blowup, each A part has a nonempty occupied palette, and these three palettes are disjoint. With sizes a,b,c and leftover q-a-b-c, there are (q)_(a+b+c)/(a!b!c!) choices of palettes and each A part contributes its ordinary surjection count. The B vertices independently have q-b-c, q-a-c, q-a-b permitted labels respectively. Thus the labeled evaluation formula counts every proper coloring exactly once. Applying inclusion–exclusion to missing labels and dividing by k! yields precisely the three A45 coefficients and strict gap. The manuscript's direct unlabeled formula and nonnegative first-appearance DP count the same partitions without extra factorials. The exponential bounds 27^n,72^n,216^n (up to constants) follow from disjoint palettes and the stated fixed-label conditions, giving the factor 8/9<1. The clique join shifts k exactly.

For the 39-vertex complex the five core vertices' equality partition is the entire relevant state. A satellite can choose any label not used twice on the core, giving the exact evaluation by all 52 restricted-growth core partitions. The all-dimensional s>=2 construction uses m=4(s-1)+1 core vertices: four labels force one forbidden satellite color, while five suitably sized nonempty core blocks allow all labels. Its ratio bound and purity follow as claimed.

For the 68-vertex graph, after normalizing the triangle the allowed pin triples and actual palettes are exactly as in A45. At q=3 there are two singleton-palette assignments. At q=4, A,B have union size <=3 and product <=2. If the product is 2, their union exhausts the three nonzero colors. If C,D then exhaust all four colors, C must contain 1 and c (D excludes them). Since A excludes c and B avoids C, this forces c=0. The pins force a=3 and b in {0,1}, contradicting C's forbidden b. Thus the four-palette product is <=4. At q=5 the displayed legal configuration has product 24, and the pins fix all labels; therefore S(5)>=24^n, P(5)>=120*24^n. This proves the analytic and finite statements. The bipartite fixed-base exponential barrier at index 3 is correct: maximal 3-palette product is 2^alpha; size-3 vertices in a 4-palette profile form an independent set with no size-2 neighbors, and the heavier side of the size-2 induced bipartite subgraph gives alpha>=W3+W2/2. Hence 3^W3 2^W2 <= 2^(2alpha). It does not settle finite graph coefficients at index 3.

The independently written [exact Python transfer](../sims/sigma_review105.py) (blob `66ab5fea31d9af835c34db7372294494fd8ce4f7`) reproduces all three numerical witnesses from labeled counts. Its 3-sun formula, restricted-growth enumeration of five core vertices, and path palette transfer reproduce the reported gaps, in particular 2666005663878086121991 for the 68-vertex graph. No numerical approximation. A45's source-level Lean artifacts are pinned in the dossiers; I did not replay the large compressed artifacts in this review, instead reconstructing the exact counting and checking it independently.

## 2. New theorem: sharp earliest index in every dimension s>=2

**Theorem.** For every integer d>=3, there is an explicit sequence of finite pure (d-1)-dimensional simplicial complexes K_t with complete 1-skeleton and chr_(d-1)(K_t)=2, for which

    S(K_t,3,d-1)^2 / [S(K_t,2,d-1) S(K_t,4,d-1)] -> 0.

The analogous ratio of labeled chromatic evaluations at 2,3,4 tends to zero as well. In particular there is a strict counterexample at the first possible interior index r=3, with t=1024(3(d-2)+1)^2 and exactly 20t+8(3(d-2)+1) vertices. The same index is impossible at r=2 in a complex with a d-face because S(K,1,d-1)=0. Thus the index is sharp. No analogous assertion for graphs (d=2) is made.

### 2.1 Type system and uniform facets

Use six abstract labels A,B,1,2,3,4, which are *membership labels*, not necessarily the actual coloring labels. There are two sides A and B. On each side L in {A,B} make 14 types:

* four pin types p_(L,i) with memberships {L,i}, i in [4];
* ten heavy types h_(L,J) with memberships {L} union J, where J runs through every 2- or 3-subset of [4].

Call a pair or triple of distinct types forbidden when the intersection of its membership sets is empty. A type set is admissible if it contains no forbidden pair or triple. Every set of types with a common membership label is admissible, but the converse is not required (and is false).

Put m=3(d-2)+1. Give each pin type m distinct vertices and each heavy type t>=m distinct vertices. Define the facets to be ALL d-element vertex subsets whose type support contains a forbidden pair or triple. Let K_t be their downward closure. This is a literal d-uniform hypergraph (weak coloring = no monochromatic edge) and a pure (d-1)-complex. Indeed every vertex type has an opposite-side pin with disjoint membership (each auxiliary membership J is a proper subset of [4]), and there are enough vertices to form a d-face containing it. In fact any two vertices extend to a d-face: if their types already form a forbidden pair, extend directly; otherwise their common auxiliary membership is a proper subset of [4], so choose an opposite-side pin whose auxiliary label is absent from that intersection. If the types are on different sides, either pin side with that missing label works. The resulting two or three distinct types have empty intersection; a pair from one type also works with a disjoint opposite pin. Add distinct arbitrary fillers to reach d. Thus the 1-skeleton is complete. There is a d-face, and coloring by the two sides is valid because every monochromatic type set has a common side label. Hence chromatic number is exactly 2.

### 2.2 Independent heavy-type bound

Any admissible set contains at most 12 of the 20 heavy types. This follows even from the one-sided pair-of-A, one-B restrictions. Here is a purely combinatorial proof, with an independent finite Lean check.

Let F be its family of auxiliary memberships on side A, a subset of the ten distinct 2- and 3-subsets of [4], and G the corresponding family on B. Write a=|F|. Each J in G must meet the intersection of any two members of F, allowing repetitions. This includes mixed pairs as well as mixed triples. The following cases bound a+|G|:

* a<=2: |G|<=10.
* a=3: two distinct F members have intersection of size at most 2. Some 2-subset is disjoint from that intersection and is excluded from G. Thus |G|<=9.
* 4<=a<=6: I=intersection F has size <=1, because only three of the ten types contain any given pair of auxiliary labels. For a 2-subset J, its traces on F must be pairwise intersecting nonempty subsets of a 2-set, hence share one element; equivalently J meets I. If I is empty, G has only 3-subsets, so |G|<=4. If I is a singleton {i}, only three 2-subsets meet I. Among the 3-subsets the one excluding i is also impossible: at most three members of F are 3-subsets containing i, so F includes a pair {i,j}, whose trace on [4] minus {i} is {j}. Eligibility of this 3-subset would force every F member to contain j, contradicting I={i}. Thus |G|<=6.
* a>=7: I is empty, since just six types contain any one auxiliary label. Hence G contains only 3-subsets. If J=[4] minus {i} is eligible, no pair {i,j} is in F: its singleton trace {j} would force j into I. Only seven types avoid the three pairs containing i. Thus a>7 forces G empty. When a=7, F must be exactly those seven types for an eligible J, determining i uniquely. Then |G|<=1.

In every case the bound 12 follows. It is attained by choosing all six types containing a fixed auxiliary label on each side.

The Lean lemma `compatible_bound` checks this one-sided capacity exactly over every one of the 1024 subsets of F, permitting an arbitrary compatible B subset. The mask list is [14,13,11,7,3,5,9,6,10,12], all 3- and 2-subsets. For each mask a, it counts all B types meeting every pairwise intersection; cap(a)=|F|+number eligible<=12. This is a finite exhaustive certificate independent of the case proof; no approximation or untrusted computation.

### 2.3 Three actual colors force two confined colors

Fix any valid labeled 3-coloring. Call an actual color active in a type if it occurs at least d-1 times in that type. All types have at least m=3(d-2)+1 vertices, so each has at least one active color by pigeonhole. For each color, the set of its active types is admissible: if a forbidden pair or triple were all active, take one vertex from each type and enough additional vertices from one of them to obtain a monochromatic d-face (d-1 available in that one type suffices). The contradiction uses distinct actual vertices and the exact uniform facet definition.

Among the four A pin types, each has some active color. Three actual colors force a repeat on distinct pins p_(A,i),p_(A,j). The membership intersection of those pins is exactly {A}, so adjoining ANY B-side type gives a forbidden triple. This actual color cannot be active on B. Similarly some actual color is confined to B. The two confined colors are distinct since each is active on its own pins. Consequently every heavy type has at most two active colors: the color confined to its own side, and possibly the third actual color. Every heavy type with two active colors belongs to the third actual color's admissible type set. By the heavy-type bound, at most 12 heavy types have two active colors.

This is the crucial obstruction: the three-color exponential base is at most 2^12, not the larger four-color base that follows below. The proof does not assume actual palettes are admissible without the activity threshold; rare colors are accounted for separately. Lean `pin_repeat`, `confinement`, and `two_confined` prove the finite pin obstruction under the exact active-profile triple predicate.

### 2.4 Counting bounds with the rare-color correction

There are at most 7^28 profiles of nonempty active subsets of the three colors (28 types). Pins contribute at most 3^(8m) assignments altogether. For a heavy type with active set C, let k=m-1=3(d-2). There are at most k rare-colored vertices. Choose their positions and labels, then color the remaining vertices using C. Since t>=m and |C|>=1, the number is at most

    sum_(j=0)^k binom(t,j) 3^j |C|^(t-j)
       <= (k+1)(3t)^k |C|^t.

This is an upper bound even if some listed configurations do not realize the active profile. Across all heavy types, product |C|^t <=2^(12t). Writing P_t(q) for labeled valid colorings, we obtain

    S(K_t,3,d-1) <= P_t(3)
      <= C_(m,t) * 2^(12t),
    C_(m,t)=7^28 * 3^(8m) * [m(3t)^(m-1)]^20.

For four colors use the four auxiliary labels 1,2,3,4 as the actual colors, fix both pin types p_(L,i) entirely to i, and allow each vertex of h_(L,J) to choose any color in J. Every monochromatic type set has a common auxiliary membership, hence is admissible; no monochromatic d-face is possible. All colors occur on the pins. Distinct assignments yield distinct partitions because the pin groups uniquely identify the four blocks. There are eight heavy types of size-3 auxiliary membership and twelve of size-2 membership, so

    S(K_t,4,d-1) >= 3^(8t) 2^(12t),   S(K_t,2,d-1)>=1.

Therefore the ordinary coefficient ratio is bounded by

    C_(m,t)^2 * (2^12/3^8)^t,

which tends to zero for fixed d since C_(m,t) is polynomial in t and 4096<6561. Exactly the same upper bound works for the labeled ratio because P_t(2)>=2 and P_t(4)>=S(K_t,4,d-1). This proves the claimed infinite family.

### 2.5 Explicit finite choice, without computing huge color counts

Take t=1024m^2, which is even and >=m. Since m<=2^m and 3t<2^(12+2m),

    C_(m,t)<2^E,
    E=84+16m+20m+20(m-1)(12+2m).

For m>=4, 12+2m<=5m, 84<=6m^2, 36m<=9m^2. Thus E<=115m^2, and 2E<512m^2=t/2. Also 2*4096^2<6561^2. The ratio is consequently <2^(2E-t/2)<1. Both the exact decay and exponent budget are formally checked. For d=3 this gives m=4, t=16384 and an explicit pure 2-complex with 327712 vertices. It is an existence/earliest-index witness, **not** a claim of minimum order. It has a compact description via 28 types, no need to store its full facet list.

## 3. Formal scope, novelty, and next question

[SimplicialThree105.lean](../sims/SimplicialThree105.lean), exact blob `54f6bcf4c1a3ae8c37f980a12a9927aeb6b38277`, checked locally using Lean 4.36.0-rc2 with --error=hasSorry. Nine printed axiom reports use only propext, Classical.choice and Quot.sound, or no axioms; no sorry, native_decide or compiler axiom. Formal theorems include the full finite heavy-capacity certificate and general compatible bound, opposite-pin empty intersection, confinement and distinct confined colors, strict exponential decay and explicit witness exponent budget. The lift from hypergraph colorings to active profiles, the elementary counting bounds, and the correspondence to source simplicial partitions are the prose proof above, not a fully formalized finite-complex library theorem.

The new minimal-index result is author-level A105 and requests two independent mathematical reviews. It is substantially stronger than A45's r=4 higher-dimensional result, but the source question overlaps the ordinary sigma dossier: no extra original-count claim. The independent graph index-3 finite question remains open in this work; do not infer a graph counterexample from the higher-dimensional construction or from the fixed-base bipartite barrier. The original graph universal LC disproof is mathematically accepted but prior-implied, and no unimodality claim is made.
