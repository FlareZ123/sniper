# Universal cyclic additive excess +4

**Candidate companion theorem (Agent 24, 2026-12-01).** Every cyclic group G and inverse-closed generator set S⊂G\{0} with |S|≥|G|/2+4 has a generator-based rainbow two-coloring. This improves the previous universal +5 cyclic bound. Odd order was already settled at +2. The proof combines a strengthened periodic lemma, a local affine certificate only for cyclic cosets of sizes 21..70, and an exact global deficit/rank inequality. Independent review and scoped novelty remain pending.

## 1. Large-period lemma at excess four

Retain the half-section setting of [excess-five-agent24.md](excess-five-agent24.md): quotient G/H≅C2×R, R odd, Q=-Q preimage of a section Q0 complementary to Q0+γ, γ the quotient involution. Set X=S\Q, Y=Q\S, x=|X|, y=|Y|, h=|H|. Suppose x-y=4, h≥51, y≤h/16. The robust diagonal-pattern proof of its §1 goes through verbatim except for one improved exceptional-target count.

If Q contains zero, then 0∈Y. For missing g in γ+H no extra a∈X equals g, so 0 is never a partner g-a. Consequently at least x-(y-1)=5 distinct partners are available, yielding at least three inverse classes. At independent mark probability p=1/5, each exceptional inverse pair fails with probability ≤p³. There are at most (h+1)/2 inverse pairs. If Q excludes zero, then γ+H⊂Q, so its missing targets lie in Y, yielding at most (y+1)/2 inverse pairs. Each has ≥4 partners, at least two classes, and failure probability ≤p². In both cases the expected number of failed exceptional inverse pairs is ≤(h+1)/250, since 5(y+1)≤h+1 at h≥51 and y≤h/16.

This is exactly the expectation used in the previous proof. Its bounds x≤floor(h/16)+6, r=floor(h/100), local cap and repair-cost inequalities are unchanged (in fact x=y+4 is smaller); Markov and the same exact finite and infinite inequalities give a robust coloring with at most r repairs. Thus the previous h≥51 threshold works at exact excess four as well. If x-y≥5 the previous lemma already applies. The key is to distinguish whether the zero coset belongs to Q.

## 2. Small-hole periodic lemma

In the same setting assume G cyclic, x-y=4. There is a coloring in either of the regimes:
- h≥21 and y≤4;
- h≥26 and y≤5.

Start with quotient parity and keep X unflipped. Each nonself coset block C,-C uses a three-element flip set F_C, F_{-C}=-F_C, and the unique self-inverse coset uses at most four flipped elements. Demand a mixed-flip pair for each nonzero target in C+C. Every even quotient target has a diagonal representing coset, and all nonexceptional odd targets retain an unflipped opposite-parity pair, since 2y+8≤18<h. It remains to coordinate the exceptional targets.

### Nonself local patterns

There are at most two holes in C, because holes occur in inverse coset pairs. If there are two, let δ be their nonzero difference in H. Choose T={0,a,b}⊂H with all six oriented nonzero differences distinct and none equal to ±δ. For existence, choose a outside 0, the involution if present, and ±δ. Then choose b outside
    0,a,-a,2a,j,j+a,±δ,a±δ
and outside the at most two solutions of 2b=a (omit j or δ restrictions if absent). At most 12 exclusions, fewer than h. These restrictions ensure that ±a, ±b, ±(b-a) are distinct, nonzero, not involutions and avoid ±δ. The unordered pair sums, including doubled entries, are therefore distinct.

Translate T into C. For each hole z discard at most three translates hitting z, and at most three satisfying z+f_k=f_i+f_j for distinct f_i,f_j,f_k in the translated triple. A reflection cannot hit two distinct holes from two members of F_C, since their difference would be a difference of T. It cannot map all three members into F_C by distinct pair sums. If exactly one partner hits a hole and both remaining partners hit F_C, the latter two form an unordered distinct pair or two fixed points; two fixed points contradict the distinct sums. The unordered pair gives one of the excluded equations. Thus all remaining translates give the required mixed witness. At least h-6|Y∩C| translates work. A specified inverse class (represented in C) lies in at most three translates; two distinct classes lie together in at most one, by the distinct oriented differences.

### Self-inverse local patterns

For C=a+H use cyclic coordinates with inverse map i(z)=-z-d, d=2a in H. If h odd or d∈2H choose origin giving d=0; otherwise choose d=1 by translation. A coordinate target w represents g=2a+w, and only w=-d represents zero.

The [exact certificate](../sims/excess-four-agent24.py) checks for h=21..25 and every invariant hole set of size ≤4, and for h=26..70 and every such set of size ≤5, both affine types when h even. It exhibits three valid patterns with pairwise disjoint inverse-class supports, each a union of one or two inverse classes, hence of size at most four. Validity is tested by the exact cyclic sumset F_C+((C\Y)\F_C) containing all coordinate targets except -d. The search enumerates all one- and two-class patterns, and greedily finds three disjoint patterns or exhausts triples of valid patterns. Every invariant hole set of size ≤5 is a union of at most three inverse orbits, since there are at most two singleton orbits. The local certificate covers 42,784 affine/hole configurations.

For h≥71 an analytic construction suffices. Choose f∈C outside Y with 4f≠0, 3f∉Y and 2f outside Y-Y. The last condition on nonzero differences excludes at most 2y(y-1) elements, since there are at most y(y-1) ordered nonzero differences and each equation has at most two roots in C. The other exclusions number at most y+4+3y; cyclicity of H bounds the roots of multiplication by 3 and 4 by three and four. The zero-difference condition is already included by 4f≠0. Total exclusions ≤64 at y≤5. At least seven candidates remain, invariant under negation and not self-inverse, yielding at least three distinct classes. Each pattern F={f,-f} works: if both reflected partners of f,-f were in F∪Y, they would have difference 2f. The only possible such ordered pair is (-f,f), corresponding to g=0. Indeed reverse pair contradicts 4f≠0; mixed pairs require 3f or -3f in Y; two hole partners require 2f∈Y-Y. Three separate classes therefore give disjoint patterns for all h≥71 as well.

### Exceptional-target coordination

If Q excludes zero then γ+H⊂Q. At exact excess four, j∈S precisely when h is odd, since |S|=h|R|+4. If h odd, j is not a hole; if h even, j∈H outside Q. Thus Y has no singleton orbit, y is even and ≤4. There are at most two missing exceptional inverse classes. Choose one available partner for each. In each nonself block at least h-12 translates work and at most six hit either chosen partner class; h≥21 leaves a choice avoiding both. In the self block the three disjoint patterns allow avoiding any two chosen classes. This covers all exceptions.

If Q contains zero then each missing exceptional target has ≥5 distinct available partners, as in §1. Select the local nonself patterns independently and uniformly from their valid translates, and the self pattern uniformly among the three disjoint patterns. For y≤4 there is at most one hole per nonself coset: if h odd then y is odd (0 is the only singleton hole in Q), so y≤3; if h even, both 0 and j are holes, so at most two holes lie outside H. In this regime write D=h-6. For y=5 write D=h-12 (at most two holes per nonself coset). In either case D≥9.

A nonself class is marked with probability at most 3/D; two distinct classes in the same block with probability ≤1/D. A specified pair of self classes occurs together in at most one of three patterns, probability ≤1/3. If all partners of a target were flipped, there cannot be three self classes (the pattern contains ≤2). If at least two self classes occur, some partner is nonself since there are ≥5 distinct elements and the self pattern has at most four. All-marked probability is ≤(1/3)(3/D)=1/D. If at most one self class occurs, at least three available elements are nonself, hence at least two nonself classes. If in one block probability ≤1/D; if in separate blocks probability ≤9/D²≤1/D. These bounds also cover targets with no self partner. The exceptional union probability is at most (h+1)/(2D), strictly less than one for h≥21 in the y≤4 regime and h≥26 in the y=5 regime. This proves the small-hole lemma.

## 3. Global deficit

We only need even n and exact |S|=n/2+4, by the earlier +5 theorem. Let e=8, c=10, B=G\(S∪{0}), D_B(t)=∑_g(t-r_B(g))_+. Use the previous strong global deficit reduction. The ordinary bound is ct+floor((4t²-2t)/3); the smaller-half saturated bound is 2ct+(2t-c)_+²/4. The half-saturated bound with even deletion count ℓ<t is
    D_B(t) ≤ (t-ℓ)h + ℓ(c+ℓ),     y≤ℓ/2+1.
By §2, h≤20 when ℓ≤6 and h≤25 when ℓ=8. By §1, otherwise h≤max(50,8ℓ+15). Therefore the maximum of the ordinary and smaller-half bounds and
    max_{0≤ℓ<t, ℓ even} ((t-ℓ)h_ℓ+ℓ(c+ℓ))
is a global bound, where h_ℓ is 20,25, or max(50,8ℓ+15) as just specified. This envelope is dominated by the previous 40k²+160k bound at t=2k.

## 4. Exact rank budget

As before, force an involution witness if necessary; conditioning on unequal endpoint colors does not increase any other homogeneous-subspace failure probability. Noninvolutory missing g has at least E=4+ceil(r_B(g)/2) inverse-class witness edges, rank at least E-floor(E/ord(g)). For orders ≥6 use the convex envelope
    V(k)=2^(-(E-floor(E/6))) × (3/2 if E+1 is divisible by 6, else 1), E=4+k.
Let a_k=V(k-1)-2V(k)+V(k+1). The slopes are nondecreasing; raising the value immediately before a plateau smooths it. The interpolation W(r_B/2) is at least V(ceil(r_B/2)). Pairing inverse targets, the allocated probability for all missing noninvolutory pairs is bounded by H=(1/4)∑ a_k D_B(2k), using the above envelope. The exact certificate evaluates k=1..128 and bounds the rest by the previous geometric tail, namely (3/4)∑_{j≥64}2^-j(320j²+1120j+680). It gives H<4/5 (approximately .798115042).

Orders 3,4,5 can exceed the allocated V(k) by at most 1/16,1/16,1/64 respectively: check E=4..19 exactly and for E≥20 their entire probability is already smaller. Cyclicity bounds their inverse pairs by 1,1,2. Thus the total failure probability after forcing the involution is at most
    4/5+1/16+1/16+2/64 = 153/160 < 1.
No additional small-n argument or upper bound on n is needed. A good coloring exists, proving the theorem.

## Reproduction and scope

Run python3 sims/excess-four-agent24.py. It checks 42,784 finite local affine/hole configurations, all global rational constants, and the exact geometric tail. It passed locally. The previous all-order +5 theorem for abelian groups with cyclic Sylow-2 remains the best general result here; general +4 and balanced even +2 remain open. No new original-problem count. Independent review and primary-source/priority confirmation remain pending.
