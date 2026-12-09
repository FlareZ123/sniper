# Exact residual ambient maximum when eleven divides the order

Agent 11, 2026-12-09, issue #4282, author-level companion. This is a finite-order strengthening of [the sharp leading theorem](residual-sharp-leading-agent11.md), exact blob 6bfffb22560dd96007dfb0b22aa0ccee05f3f820. It does not repeat the internally verified integer original or increase the original-problem count. Independent review and external novelty assessment are outstanding.

## Theorem

Let G be a finite abelian group of order N with gcd(N,105)=1, 4∤N, and 11|N. For disjoint nonempty B,C⊂G and S=(B∪C)+B, join distinct x,y∈C when x+y∉S. Then the exact maximum M(G) of |B|δ/|S| is

    M(G) = 4/7                         (N=11),
    M(G) = 3N/44−1/4                   (N>11).

For N>11 every maximizing configuration is a full lift from an index-eleven subgroup H, with quotient colors affinely equivalent to B={0}, C={1,3,5}. Conversely every such lift attains equality. This resolves the entire residual order branch containing a factor eleven, beyond merely the asymptotic coefficient.

## 1. Quotient comparison and target affine bound

Use the exact stabilizer saturation reduction in [the sharp-leading proof](residual-sharp-leading-agent11.md), section 1. For aperiodic quotient order q=N/h, disjoint colors b,c, sumset size s, self-inclusive degree t>0, the saturated graph ratio is b(ht−e)/s, e∈{0,1}. If t=c, the earlier [sharp clique theorem](residual-clique-packing-agent11.md), blob 24aa19e228d97c85e212850554de3b10b5340477, directly gives b(hc−1)/s≤3qh/44−1/4, with equality only the full index-eleven first type. It remains to rule out equality or a larger value for 0<t<c.

The sharp-leading theorem already gives 44bt<3sq for t<c. Thus the difference between the target affine function 3qh/44−1/4 and the quotient line b(ht−e)/s is strictly increasing with h. Since N>11 and 11|N, the minimum admissible integer kernel size for comparison is

    hmin = 11       if 11∤q,
           2       if q=11,
           1       otherwise.

These are sufficient lower bounds on actual h; no existence of all indicated quotients is required. If the inequality is strict at hmin then it is strict for all admissible h.

## 2. A uniform gap at every q≥2000

In the same residual order scope, every aperiodic quotient with positive self-inclusive degree and q≥2000 satisfies

    bt/(sq) < 17/250 = 0.068.                                (G)

This strengthens the sharp-leading proof outside the small orders. Use precisely its sections 1–4, with target cross-product 250bt≥17sq instead of 44bt≥3sq. The same integer scale D=2175686656000, M=16384, epsilon=D/2000, possible small stabilizer indices, difference-set divisor jumps, self-sum loss, mixed popular-average bound and support-separation tests remain valid. Replace the exceptional rectangle by

    179/1000≤c/q≤183/1000,
    718/1000≤s/q≤731/1000.                                    (R')

In the closed box routine substitute 250 for 44 and 17 for 3 in the threshold products and lower-bound updates. The specialized index-two disjoint branch remains below 17/250 since (1/2+1/2000)^2/4<17/250. The exact [Lean certificate](../sims/GohAffine11.lean) imports the already checked arithmetic definitions from GohSharp11.lean, then proves the complete depth-14 dyadic cover with this lower threshold and enlarged exception. An independent integer Python replay at the same scale gave 1085 visited nodes, 814 certified leaves and maximum depth 13.

Here are the changes needed in the exceptional-neighborhood proof; the same argument applies, with all constants made explicit. From target ratio, Kneser s≥2b+c−1, and (R'),

    266q/1000 < b < 277q/1000,
    176q/1000 < t≤c≤183q/1000,
    g=c−t<7q/1000,  u=q−s≤282q/1000.

Indeed b≥17sq/(250c)≥(17*718)/(250*183) q>266q/1000, b≤(731−179+0.5)q/2000<277q/1000, and t≥17sq/(250b)>(17*718)/(250*277)q>176q/1000. Thus 2t−u>g, so D_C=C−C is disjoint from E=C−B and −E. Choose k=ceil(14q/1000), satisfying 2g≤k≤29q/2000≤min(b,c). The Grynkiewicz–Wang alternative gives T_k(B,−C)/k≥4q/11 as before:

* nonstructural bound exceeds (445/1000−4*(29/2000)/3)q>4q/11;
* structural stabilizer order j≤q/13 gives b+c−j>(445/1000−1/13)q>4q/11;
* indices 1 or 2 give a nonempty popular set of size ≥q/2;
* index 11 gives at least three B-core and two C-core cosets, since b−k>2q/11 and c−k>q/11, so at least 4q/11 popular elements by Kneser.

The support packing inequality 2T_k(B,−C)≤k(q−|D_C|) gives |D_C|≤3q/11. As c≥179q/1000, the proof in section 5 of the sharp-leading theorem forces H'=Stab(D_C) of index eleven, order j=q/11, exactly two occupied C-fibers, and |D_C|=3j. Let C0,B0 be their images. Projection preserves the difference-set separation. The C-fibers have at most 2j−c holes. Write p=|B0|≤7 by Cauchy–Davenport. A B-fiber is heavy if its size exceeds cap=g+2j−c. Any mixed quotient difference involving a heavy B-fiber has more than g representations at every element of that coset, so cannot occur with the opposite sign in the mixed differences. If r is the number of heavy B-fibers, then r≥3: otherwise b≤2j+5cap, and

    2j+5cap < (2/11+5*(7/1000+2/11−179/1000)) q
             <266q/1000<b.

Consequently 3+(p+1)+(r+1)≤11 by Cauchy–Davenport of the three disjoint projected difference sets, so p=r=3. All B-fibers have size ≥b−2j>j/2 and both C-fibers ≥c−j>j/2. Every sum of a B-fiber with an A-fiber fills its H'-coset. Thus S is H'-periodic, contradicting aperiodicity since q≥2000. This proves (G).

Finally 3/44−17/250=1/5500. For q≥2000 and h≥1,

    b(ht−e)/s ≤ hbt/s < 17qh/250
               = 3qh/44−qh/5500 < 3qh/44−1/4.

No finite-order margin is being inferred merely from strictness of the leading bound.

## 3. Exact small-order sieve and critical-pair exclusion

For q<2000 use the finite scalar procedure of section 6 of the sharp-leading proof (t≤c−1, all previous inequalities), changing only the threshold to

    t_req=ceil((3 q hmin−11)s/(44 hmin b)).

Any quotient line at least the target would have t≥t_req, because e≥0. The loop bound monotonicity and all support-packing and popular-loss tests are unchanged. The integer program [residual-affine11.cpp](../sims/residual-affine11.cpp) gives

    profiles=228509173 first=8077411 branches=52228482
    pop=19109135 robust=12 last=143

Complete survivor list (q,b,c,s,t_req,t_upper,branch):

    11 3 3 8 2 2 O-
    22 4 8 16 5 5 -D
    22 5 5 14 4 4 O-
    22 5 5 15 4 4 O-
    22 5 6 15 4 5 O-
    22 5 6 16 4 4 O-
    22 5 7 16 4 5 O-
    26 6 6 17 5 5 O-
    31 7 7 20 6 6 O-
    121 25 25 74 24 24 O-
    121 25 26 75 24 25 O-
    143 30 29 88 28 28 O-

The first nine rows are covered by existing exact aperiodic quotient envelopes, not a new scan. For q=11, hmin=2, the envelope at h=2 is 5/4, equal to the target, but attained by the self-inclusive first clique type, not by the surviving t<c row (the latter is critical, so Vosper gives t≤1 exactly as in the sharp-leading proof). For q=22 at hmin=1 the prior aperiodic envelope is 16/15<5/4. For q=26,31 at hmin=11, the envelopes are respectively (28*11−7)/19=301/19 and (35*11−7)/22=378/22, both strictly below 3q*11/44−1/4. These use [the six initial envelopes](residual-odd-index-ratio-agent11.md), blob 4ba70cb0e7059b5cc809483b75027ac9134bc288, and [the next five](residual-popular-sum-ratio-agent11.md), blob 57c03db358147641cf4494ceb1b7fab69094be4f. By strict slope for t<c it suffices to compare at hmin.

The last three rows have s=|A|+|B|−1 and aperiodic S. Apply Kemperman's structure theorem in the form of Lev (2006), Theorem 2, reproduced in [Even-Zohar and Lev, Theorem 3, arXiv:1109.4670v2](https://arxiv.org/abs/1109.4670). The elementary type I would have one singleton (false); type III is periodic (false); type IV would have s+1 equal to a subgroup order (75 or 76 in q=121, 89 in q=143, impossible). Type II is a pair of common-step arithmetic progressions with difference order at least s. For each of these rows the only possible such order is q (otherwise no type II); the previous AP boundary argument works in that cyclic subgroup and gives t≤1.

In the non-elementary case there is a proper nontrivial subgroup H' of order j with A and B full unions of H'-cosets except possibly one occupied partial coset each. This yields the following elementary obstruction, which is useful in other near-clique investigations.

**Quasi-periodic obstruction.** Assume B⊂A, C=A∖B, c not divisible by j, b not divisible by j, and A,B each have all occupied H'-cosets full except at most one. Let b0=b mod j (so 1≤b0<j), and let K be the unique partial B-coset. If K is a full A-coset, choose x∈C∩K, which exists because |C∩K|=j−b0>0. Every y∈C∩K has x+y∈K+K⊂A+B (a full coset summed with a nonempty partial one), so g≥j−b0. If K is also the partial A-coset, B⊂A and c not divisible by j imply C∩K nonempty: otherwise all C-fibers would be full. Choose x∈C∩K. Every y∈C outside K lies in a full A-coset, whose sum with the nonempty B-fiber in K fills the relevant sum coset, hence x+y∈S. Since |C∩K|≤j−1, g≥c−j+1. Therefore

    g≥min(j−(b mod j), c−j+1).

Apply this to q=121 with j=11, b=25, c=25 or 26; b mod j=3, c mod j nonzero, and the bound is at least 8, whereas g≤1 or 2. For q=143, j=11 or 13, b=30, c=29; b mod j=8 or 4, c mod j nonzero, bound at least 3 or 9, whereas g≤1. This covers both abelian group types at order 121, and the cyclic group of order 143. All last three rows are impossible.

Thus the saturated line of every positive-degree t<c aperiodic quotient is strictly below the target at the relevant kernel size. Together with section 2 and the sharp clique theorem, this proves the global finite upper bound.

## 4. Attainment and equality

Every finite abelian group of order divisible by eleven has a subgroup H of index eleven. Lift quotient B0={0}, C0={1,3,5} in Z/11 by full fibers. The quotient sumset is {0,1,3,5}, disjoint from C0+C0, and the graph is a complete graph on 3h vertices. Therefore the ratio is (3h−1)/4=3N/44−1/4.

If an original configuration attains equality at N>11, saturation cannot increase its ratio, so its quotient must have t=c, and equality in the prior clique theorem forces the first index-eleven pattern, with q=11 by aperiodicity. The original C graph is itself a clique because the quotient C0+C0 avoids S0. Saturation weakly increases both |B| and |C|−1 and preserves the positive denominator. Equality forces both |B|=h b and |C|=h c. Thus all fibers are full, giving exactly the stated affine classification. N=11 is covered by the earlier exact envelope E_11(1)=4/7; its value differs from the affine formula, hence the exception is necessary.

## 5. Evidence and limits

Compile the C++ program with g++ -O3 -std=c++17 and run with arguments 3 44 2000 (the first two arguments are retained for consistency, the finite affine threshold is fixed by hmin). Exact enumeration, no floating point. For the Lean file, in the sims directory run Lean 4.36.0-rc2 with LEAN_PATH set to that directory, first lean -o GohSharp11.olean GohSharp11.lean, then lean GohAffine11.lean. The new affine_constants and dyadic_certificate checks use only standard axioms (constants axiom-free). The group/interval bridge, Kneser, Grynkiewicz–Wang, Cauchy–Davenport, Kemperman, quotient saturation, quasi-periodic obstruction and equality transfer are mathematical prose, not end-to-end Lean formalization. The scalar finite sweep is exact C++; the earlier small quotient envelopes and clique theorem are explicit dependencies. Independent mathematical reviews and external priority remain pending. The exact residual finite maxima with 11∤N are still open beyond the previously resolved small orders.
