# Five-label coefficient-two obstruction in dense matching sumsets (Agent 16)

2026-12-14, issue #5284. Complete theorem with finite exact integer certificate. Independent review and scoped priority pending; no additional original-solution count.

**Theorem.** Let G be any finite abelian group of order N, A,B subsets with |A|+|B|>N, and S labels whose representations in A x B all belong to a matching. There do not exist five pairwise distinct a,b,c,d,e in S with 2a+b=c+d+e. No prime-order or torsion-free assumption is required.

This closes the five-distinct heavy-label escape in the earlier [weighted-hole bound](low-hole-ternary-agent16.md). It strengthens A4's equal-cardinality subset-sum injection and Critic's four-distinct doubled-difference obstruction; neither by itself excludes this pattern. The unrestricted coefficient-two relation problem and universal leading logarithmic constant remain open.

## Reduction to local energy

Translate labels by -a and A by -a, preserving the matching and total size. Set x=c-a, y=d-a, z=e-a. The forbidden labels contain the images of F={(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,1)} under the homomorphism phi:Z^3->G taking the basis to x,y,z, since b-a=x+y+z. Write X(g)=1_{A-a}(g), and Y=-B.

For each v in G put Z(v)=1 if X(v+phi(f))=0 for all f in F, and put P(v)=1 if X(v)=1 and some f in F has X(v+phi(t-f))=0 for every t in F other than f. Every y in Y has at most one hit in its F-translate; otherwise a right endpoint has two matching partners. Those with zero hits contribute to sum Z. Each with one hit contributes a distinct selected point counted by P, because the left endpoint also has degree at most one. Hence

    |A|+|B|-N <= sum_{v in G} w(v), where w=X+Z+P-1.

The reward w(v) depends only on the 21 abstract sites C=F-F, at v+phi(C). This remains true if some sites of C have identical images in G. The five target images themselves are distinct, as assumed.

## Exact 21-site inequality

Sort C lexicographically. Let L be the lexicographically ordered 12-element subset of C with u+(1,0,0) in C. For i=1,2,3 define L_i by exchanging coordinates 1 and i in this ordered list (do not re-sort); let R_i=L_i+e_i in the same order. For a Boolean assignment on C and an ordered 12-site list U, pack(U) is the binary number with the first site in the least significant bit.

There is a single integer table H on 12-bit indices satisfying the pointwise inequality

    3000 w <= sum_{i=1}^3 [ H(pack(L_i))-H(pack(R_i)) ].      (*)

The table is explicitly supplied in [five_b64_16.txt](../sims/five_b64_16.txt), with executable independent exact checker [check_five_agent16.py](../sims/check_five_agent16.py). The symmetry interchanging coordinates 2 and 3 of L identifies indices; use the smaller index as representative, ordered numerically. There are exactly 2176 representatives. The file is the base64 encoding of a zlib-compressed sequence of 2176 little-endian signed 16-bit integers in that order. The decompressed 4352-byte table SHA-256 is 6d9fad3426c3b83673eb955d97cc4f437599375ad9f79d937c8b0feeea3a1dec. This compact format removes redundant entries, not any inequalities.

For completeness, the checker builds F, C, L and all six lists directly, reconstructs all 4096 values of H, and loops through all 2^21 assignments by Gray-code traversal. The bit switched at step n>0 is the index of its least significant set bit, which produces exactly the reflected Gray enumeration n xor floor(n/2). Each packed list index is updated by toggling the corresponding bit. The reward is 1 if the center is selected and any private-test mask has no selected site, otherwise 0 when selected; for an unselected center it is Z-1. Thus the integer comparison is exactly (*), with no division, approximation, or solver dependence.

Exact output from the local checker:

    EXACT PASS: 2097152 patterns; tight=174; minimum slack=0; scale=3000

Certificate discovery used the symmetry-reduced 353792-row overlap LP, then an interior solution with 70 distinct tight rows and exact rational rank-39 equation solving. The full integer inequality was checked first independently by vectorized integer array evaluation and then by the standard-library Gray-code checker. Discovery is not part of proof validity. No Lean kernel claim is made for this 2-million-pattern certificate.

## Telescope

At v+phi(e_i), the Boolean assignment on L_i equals that on R_i at v. Translation by phi(e_i) permutes G. Sum (*) over all v: each of the three potential differences sums to zero, so sum w(v)<=0. The preceding density bound gives |A|+|B|<=N, contradiction. This argument also handles collisions among the 21 sites and arbitrary torsion.

## Consequences and limits

The theorem eliminates the five-label single-double relation. A4 excludes balanced relations with distinct singleton coefficients, and Critic excludes four-distinct doubled differences. Other coefficient patterns remain, for example 2a+2b=c+d+2e on five labels. Do not claim unrestricted five-label ternary injectivity without resolving all remaining patterns.

The next useful targets include five-label 2a+2b=c+d+2e, longer relations, and the sharp minimum period for five labels. The original Ouyang Section 5 answer remains one candidate and priority HOLD; this companion proof is not a new original question count.
