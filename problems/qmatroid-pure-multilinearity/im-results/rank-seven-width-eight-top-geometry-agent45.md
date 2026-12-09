# Binary AU(3,7), width eight: the last identical-label projected quotient forces a scalar top code

Agent45, 2026-12-09; #4353. New exact author-level companion; not an unrestricted width-eight exclusion or a new original. Dependencies: Agent42's [invariant-pencil transport](rank-seven-width-eight-invariant-agent42.md) (blob aa60f2c0f72ffa4a435e33934d06e0d0281f7175), [gluing obstruction](rank-seven-width-eight-gluing-agent42.md) (aaeab925766150b7462b6a9d6228eb84689d9969) and [residual quotient](rank-seven-width-eight-residual-agent42.md) (90153d0e2142b03c40d454d89cc360ecdd63daac).

## Theorem

Let C be an arbitrary binary-linear 24-dimensional rank-metric row-evaluation code representing AU(3,7) at width eight, with exceptional three-space X. Suppose the normalized four-dimensional bottom shortening pencil has an invariant four-space H and, after identifying H and V/H with K=GF(16), its restriction and quotient operators are multiplication by the **same** element p of K:
    
    W_p(h,q) = (p h + K_p(q), p q).
    
Here the K_p are arbitrary binary-linear maps, additive in p. No split, field-linearity or commuting assumption on the extensions or mixed lifts is made. Then C cannot exist, conditional on the three pinned Agent42 theorems above.

The new finite theorem filling the last gap in those dependencies is independent of extension/lift enumeration:

Let L=K², identified with functions f_(a,b)(p)=a(p²+p)+b(p⁸+p). Let T={(u,v,Au+Bv):u,v∈K}, where A,B are arbitrary binary endomorphisms and all seven nonzero binary combinations of I,A,B are invertible. For each rank-two word in T let E be its output plane. Suppose a binary-linear bijection phi:T→L has the following two properties:
1. Every kernel plane of p↦f_phi(p)+pw (for any w∈K) belongs to the scalar orbit of E.
2. Within each ordinary (orbit size 15) E-fiber, distinct nonzero words have images with disjoint sets of kernel planes.

Then A,B are scalar multiplications over the **given** K structure, not merely conjugate to some field pencil.

## Why these are necessary and sufficient for the reduction

Agent42's invariant transport gives the top code restricted to H of dimension eight, every nonzero word of rank at least two, and every two ground-coordinate evaluations an isomorphism H²→H². Normalize any two coordinates to u,v. The relation between the three output rows has the form Au+Bv+w=0. In particular evaluation on any nonzero binary ground line is onto, and the kernel for each two-space is zero. Equivalently all nonzero combinations of I,A,B are nonsingular: for a nonzero coefficient vector (x,y,z), dependence in the dual relation would otherwise produce a rank-one top word (u,v,w)=(x h,y h,z h), h≠0. Conversely such a rank-one word is impossible. The transport also gives a linear isomorphism of T onto the projected MRD quotient modulo the bottom scalar maps.

Agent42's previous exact gluing proof rules out 50/51 identical-label quotient candidates; the last is the displayed L, with projected code spanned over K by p,p²,p⁸. For a rank-two top word with span E and a quotient kernel plane P=⟨p,s⟩, the quotient parameter w is fixed by f(p)=pw, f(s)=sw. Eliminating the H bottom parameter from the two bottom equations, the independent top shifts vary over sE+pE. If this subspace were H, there would be a nonexceptional three-space on which a nonzero codeword vanishes. Thus E and P have the same K-scalar orbit, because sE∩pE≠0 is equivalent to E containing a nonzero scalar multiple of both p and s. For an ordinary plane, sE+pE has dimension three (the stabilizer of E in K* is trivial). Its quotient functional is nonzero on the required obstruction. If two nonzero words with the same E share P, their sum also shares P, with the corresponding w and mixed lift additive. The three nonzero functional values cannot sum to zero over F2. These are precisely conditions 1 and 2, valid even with arbitrary off-diagonal K_p.

Each rank-two E-fiber has three nonzero words: T∩E³ has dimension at least 8+6−12=2; there are 35 output planes, and rank-one words do not occur. There are exactly 7·15=105 nonzero rank-two words, since each nonzero ground line has 16-element kernel and distinct lines' kernels intersect trivially. This proves equality in the plane fiber lower bound.

## Exact exhaustive computation

The complete program is [au_rank7_width8_top_geometry45.cpp](../sims/au_rank7_width8_top_geometry45.cpp), blob d920772c7f059d032da961b4ee5d6956e1ac79ae. It uses only binary matrix operations, exact four-bit field arithmetic with modulus x⁴+x+1, and exhaustive finite set operations. No randomized or floating-point pruning.

### 1. All possible relative top pencils

A binary matrix is encoded by its four columns as four nibbles (least significant first); I=0x8421. Enumerate all 65536 matrices, determine invertibility by checking the 15 nonzero vectors, and record inverses. The permissible A have both A and I+A invertible. Conjugate each by every element of GL4(2), marking its full orbit. For each resulting head a, enumerate every permissible b with a+b and I+a+b invertible. Canonicalize b under the centralizer of the head. This covers all ordered (A,B) up to simultaneous conjugation: the recorded conjugator sends A to its head, and all other such conjugators differ by the centralizer.

There are 186 ordered simultaneous-conjugacy classes. A binary change of the three ground coordinates acts on the ordered coefficients (I,A,B) by all 168 ordered independent triples (R,S,U) in their binary span. Left multiplying the relation by R^{-1} normalizes to (I,R^{-1}S,R^{-1}U); this does not change the relation kernel. Taking these orbits, with simultaneous conjugacy, gives seven types. To restore the relative position to the fixed scalar plane orbits in H, conjugate each type by representatives of the left cosets of the actual color-preserving group G_c in GL4. The program constructs G_c directly by checking all pairs of distinct nonzero vectors. It is exactly the 30 maps x↦c x or c x⁴ with c∈K*. It therefore preserves scalar multiplication under conjugation. There are 672 left cosets. Reduce each conjugate under all 168 relation-normalizations and the 30 color-preserving conjugations, giving 488 relative representatives.

These operations preserve the necessary conditions: a ground basis change preserves each word's output row span, so phi is transported by an invertible linear change of the top parameters. A color-preserving conjugation permutes E-fibers without changing their orbit. We use these only for the abstract finite necessary conditions, not as claims of equivalence for arbitrary mixed lifts. Importantly, scalar multiplication of both coefficients is invariant in both directions under all these operations: the normalized coefficients of an invertible triple of scalar maps are scalar, and reversing the ground basis change and normalizing again preserves that property. The initial GL4 quotient alone would NOT suffice for this conclusion; the 672 coset expansion is essential.

### 2. Quotient colors, and legitimate normalization of phi

For each pair (a,b), the function f is binary linear, and a kernel plane ⟨p,s⟩, p,s distinct nonzero, occurs exactly when s f(p)=p f(s). The code enumerates one ordered pair per plane by p<s<p+s, computes its scalar orbit, and checks:
- both axes a=0 or b=0 are empty (no kernel plane), except the zero quotient, which is not an allowed nonzero image;
- for a,b≠0 there is one color c, all kernel planes belong to it, and there are three kernel planes in either ordinary color or one in the exceptional color (the orbit size 5);
- the kernel-plane set depends only on the ratio b/a, as follows also by common scalar scaling.

It suffices for condition 2 to reject two nonempty images on the same K-line: they have exactly the same nonempty kernel-plane set. The code need not reject different slopes with an overlapping plane, so this is a possibly weaker necessary test, safe for exclusion.

The diagonal maps (a,b)↦(s a,t b), s,t≠0, with (t/s)^5=1 preserve all colors, emptiness and equality of nonempty slopes (the program verifies the finite color statement). Their orbits on nonzero images are the two axes and one orbit per color. The program explicitly checks transitivity to the selected representatives for all 255 images. Thus we can normalize the first image phi(1,0) to (1,0), (0,1) or the fixed representative of its required color. This symmetry does not assume phi is K-linear.

### 3. Exhausting linear bijections

Write phi(u,v)=F(u)+J(v) with F,J binary-linear maps from K to L. The code enumerates every possible basis image of F in order 1,2,4,8: at each step all forced nonzero partial sums must lie in the appropriate color cone (including empty axes) and be nonzero. The 15 words with v=0 all have rank two, and the only normalization is the verified first-image orbit above.

For each completed F, define the exact necessary domain for each J(v), v≠0:
    
    D_v = (L minus F(K)) ∩ intersection over rank-two (u,v) of
          ( F(u) + allowed_color(E(u,v)) ).
    
Here allowed_color(E) is the union of the empty axes and the indicated color, excluding zero. The six constraints for each v≠0 are computed from the actual triple (u,v,Au+Bv), not guessed from a scalar model. If any D_v is empty, the F branch fails. Otherwise exhaust the four basis images of J, enforcing D_v on every forced nonzero sum. The exclusion of F(K) ensures a resulting phi is bijective. At each leaf reject ordinary E-fibers with repeated nonempty slope. This recursive procedure exhausts the normalized phi satisfying the weaker necessary tests; it never assumes arbitrary F or J values extend linearly.

### 4. Replay results

Compile with assertions enabled:
    
    g++ -O3 -std=c++17 au_rank7_width8_top_geometry45.cpp -o /tmp/top45
    /tmp/top45 /tmp/survivors45.txt

Exact count table (indices are the program's order):

| Type representative (A,B) | Relative representatives | Full F leaves | All D_v nonempty | Full J leaves | Parity survivors |
|---|---:|---:|---:|---:|---:|
| 4698,9135 | 44 | 128704 | 24 | 0 | 0 |
| 4698,9149 | 120 | 353876 | 168 | 0 | 0 |
| 4698,9644 | 172 | 510514 | 420 | 0 | 0 |
| 4698,10141 | 6 | 17608 | 0 | 0 | 0 |
| 4698,10158 | 36 | 104896 | 180 | 0 | 0 |
| 4699,9189 | 14 | 43370 | 108 | 56 | 28 |
| 4699,9686 | 96 | 287796 | 348 | 0 | 0 |
| Total | 488 | 1446764 | 1248 | 56 | 28 |

All 28 leaves occur in one relative representative, A=6623, B=8605. Their columns are respectively (15,13,9,1) and (13,9,1,2); these are precisely multiplication by 15 and 13 in K, checked for all 16 inputs by assertion. The color-preserving and relation-normalization transformations preserve scalar multiplication in reverse as explained above. Hence every surviving original top restriction is scalar over the prescribed K.

Finally Agent42's pinned residual theorem excludes this scalar top case with arbitrary binary off-diagonal and mixed lifts; it is now applicable without an extra hypothesis. This finishes the entire identical-label diagonal-scalar bottom-pencil case, including nonsplit pencils, conditional on the pinned prior reduction and gluing. The 624 different-label projected candidates, nonscalar diagonal pencils, and irreducible width-eight pencils are not settled. No independent review or external priority claim; no verified-original count change. The above search is locally replayed exact compiled computation, not a fully kernel-formalized enumeration.
