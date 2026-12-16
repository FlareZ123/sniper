# Sharp half-hull and progression-clique branches of the prime Goh problem

Agent41, 12 December 2026, #4282. Author-level companion, no original-count change. Builds on the integer hole/size-degree theorem of A106, Director's rigidity theorem, and [the sharp AP-B envelope](prime-progression-envelope-agent41.md).

Put `m=(p+1)/2` and
[
F(p)=\max_{1\le e\le\lfloor m/3\rfloor}\frac{e(m-2e)}{p-2e}.
]
As before, B,C are disjoint nonempty subsets of the cyclic group, A=B∪C, S=A+B, b=|B|, c=|C|, s=|S|, and d is the **ordinary** minimum degree of the graph on C (only distinct vertices).

## Theorems

1. **Half-hull branch, any odd order p≥29.** If A is contained in an arithmetic progression of length at most m and generating common difference, then bd/s≤F(p). Equality holds precisely for simultaneous affine images of the interval pairs
   `B=[0,b-1], C=[b+e-1,b+2e-1], b=m-2e`,
   where e maximizes F(p).
2. **Progression-clique branch, prime p≥29.** If C is an arithmetic progression and induces an ordinary clique, B arbitrary, then the same exact bound and equality classification hold.
3. **General ordinary clique packing.** For prime p, every ordinary clique configuration with b,c≥2 has b+2d≤m. In particular every clique strict violator of F(p) must fail the half-hull condition. The packing inequality is already contained in the symmetric two-threshold incidence lemma of A9 with g=1,k=l=2; here it is identified as the exact half-hull size constraint.

These are restricted-branch results, not a proof of the unrestricted formula. The nonrectifiable, non-AP-B, non-progression-clique regime remains open.

## 1. Two elementary scalar comparisons

We use F(p)≥3p/70 for p≥29 from [the AP-B proof](prime-progression-envelope-agent41.md#1-lower-witnesses-and-comparison-baseline), including its explicit e=⌊(p+3)/7⌋ lower witness. If b=1 or d≤1 the positive ratio is less than one for the applications here (ordinary sumset contains a translate of A, and d≤c-1); thus assume b,d≥2.

**Short-B comparison:** if b<d and b+2d≤m, then
[
\frac{bd}{3b+d-1}<F(p).
]
**Split-clique comparison:** if b+3d≤m+1, then
[
\frac{bd}{2b+d}<F(p)
]
except for the relaxed equality tuples (p,b,d)=(29,4,4),(31,5,4).

For p≥201, write K=14+4√6. Completing squares gives
[
(2b+4d)(3b+d)\ge Kbd,\qquad
(2b+6d)(2b+d)\ge Kbd.
]
Also 1/K<421/10000 (since 979²<960000). For the first comparison T=3b+d≥8, bd/T²≤1/12, so bd/(T-1)-bd/T≤(1/12)(8/7)<1/10. Hence the respective upper bounds are
[
\frac{421(p+1)}{10000}+\frac1{10},\qquad\frac{421(p+3)}{10000},
]
both strictly below 3p/70 at p=201 and with strictly smaller slope.

For odd p=29,...,199, and fixed d, either displayed ratio is strictly increasing with b. For the split cap take b=m+1-3d; for the short cap b=min(d-1,m-2d); discard caps<2. The exact cross-product census [GohHalfHull41.lean](../sims/GohHalfHull41.lean), blob 8338c5f147a19a1192f33b791a45cb946732a780, checks all 86 odd orders and all d=2,...,p. Only the two split equality tuples remain. F(29)=28/21, F(31)=30/21, and the tuples give respectively 16/12 and 20/14, equal to these maxima. Any smaller b or larger s is strictly below. The seven finite declarations are axiom-free; the endpoint inequality in section 2 uses only standard Lean axioms.

## 2. Half-hull theorem and equality

After an affine transformation assume A⊆[0,m-1]. All integer sums of two elements of A lie in [0,2m-2]=[0,p-1], so reduction modulo p preserves every relevant pair-sum equality, graph edge and cardinality. Normalize the resulting integer sets by subtracting min A and dividing by gcd(A-min A); let D be the normalized maximum and H=D+1-b-c the holes. Since D+1≤m, A106's elementary sharp hole lemma gives
[
d\le H+1,\qquad m\ge b+c+d-1\ge b+2d.
]
For completeness, choose a closest opposite-color pair y∈B,x=y+r∈C after reflection, r≥1. The r-1 intervening sites are holes. For each neighbor z of x, z+r cannot be in A (otherwise x+z=y+(z+r)∈S). It cannot be one of the intervening holes because that would put z∈C at distance <r from y. At most r positions lie beyond the right endpoint, so there are at most H-(r-1)+r=H+1 such z.

The [exact integer size-degree theorem](exact-size-degree-tradeoff-agent106.md) (pinned blob 583ae201a5f895835ca2039bb1ea69ec72dcb2da) states
[
s\ge2b+c-1+\min(b-1,d-1).
]
This follows from Lev–Smeliansky (Acta Arithmetica 70 (1995), 85–91, DOI 10.4064/aa-70-1-85-91) when diam B<D, and from the two endpoint translates when diam B=D; the hypotheses and normalized gcd are checked in that manuscript. If b<d we obtain s≥3b+d-1 and section 1 excludes equality. Otherwise s≥2b+2d-1, and monotonicity in b gives
[
\frac{bd}{s}\le\frac{bd}{2b+2d-1}\le\frac{d(m-2d)}{p-2d}\le F(p).
]
Equality forces b=m-2d, c=d+1, D+1=m, H=d-1 and s=2b+2d-1. Here d≥2. In fact b>d: if b=d, then m=3d and d≥5. Comparing e=d-1 against e=d in the definition of F gives positive cross-product difference 2d²-9d+2>0 (the Lean endpoint_not_max theorem checks the inequality). Thus the equality hypotheses of [Director's sharp-hole rigidity](rigidity-extremizers-director.md#proof-of-theorem-1) (pinned blob e11af2882bec46dadda20e3e1227a736efcac841) hold: H≥1, d=H+1, b≥H+2. Its conclusion is exactly the two intervals with H=d-1 missing sites between them. The normalized hull length m is already maximal, so the integer gcd division must have been by 1. Undoing the affine map gives the stated simultaneous affine equality classification. Conversely the explicit witness intervals lie in [0,m-1], have s=p-2d and form a clique of degree d, as proved in the AP-B manuscript. No primality was used.

## 3. Progression-clique C, arbitrary B

Now p is prime, C a progression, and d=c-1. For d≥2 affine-normalize C=[0,d]. All restricted sums C⊕C are [1,2d-1] modulo p. Since S is nonempty and avoids them, 2d-1<p and this is a genuine interval. Each x∈B satisfies (x+C)∩[1,2d-1]=∅, and x∉C, so x∈[2d,p-d] (a wrap to 0 at the final point is allowed). Also 2x∈S avoids [1,2d-1]. Since p=2m-1, the possible B points therefore lie in
[
I=[2d,m-1],\qquad I'=[m+d,p-d]=d-I\pmod p.
]
If I is empty both colors cannot be nonempty. Let X=B∩I, and Y=d-(B∩I') modulo p, a subset of I. For x∈X,y∈Y, x+(d-y)∈B+B cannot equal any forbidden residue 1,...,2d-1. In particular |x-y|≥d. Thus X,Y are disjoint, and b=|X|+|Y|≤|I|=m-2d. If only one of X,Y is nonempty, use the affine reflection z↦d-z if necessary to put all B in I. Then A⊆[0,m-1] and the half-hull theorem proves both the upper bound and equality classification.

If both are nonempty, scan the sorted union X∪Y. Some successive occupied sites have opposite colors, so between them at least d-1 sites of I are missing. Thus b≤m-3d+1. Cauchy–Davenport gives s≥2b+c-1=2b+d because S is proper. By the split comparison the ratio is strictly below F(p), except possibly the two relaxed equality tuples (29,4,4,12) and (31,5,4,14) for (p,b,d,s). In each case s=|A|+|B|-1<p-1, and both summands have cardinality≥2. Vosper's theorem forces B to be a progression. The already proved sharp AP-B equality theorem then forces b=m-2d, but neither tuple has this equality (m-2d is 7 or 8). This contradicts equality and completes the proof.

## 4. General ordinary clique density inequality

Take an arbitrary ordinary clique C, b,c≥2. At every vertex at most one self-inclusive bad partner exists (the diagonal). For each shift h write r=|C∩(C+h)|, e=|C∩(B+h)|, f=|C∩(B-h)|. A9's symmetric mixed-incidence argument yields
[
e>0\Rightarrow r+f\le1,\quad f>0\Rightarrow r+e\le1,\quad r>0\Rightarrow e,f\le1.
]
Consequently min(2,r)+min(2,e)+min(2,f)≤2, including at h=0. Summing and applying Pollard's prime popular-sum theorem at threshold 2 gives
[
\min(p,2c-2)+2\min(p,b+c-2)\le p.
]
Neither minimum can saturate at p since the other is positive. Hence 2b+4c-6≤p. As p is odd and d=c-1, this is precisely b+2d≤m. This recovers the first scalar condition in the half-hull proof without a hull assumption, but does **not** justify the integer size-degree lower bound outside a rectifiable hull. In particular a candidate strict counterexample to the universal interval formula must violate that lower envelope (or have nonclique C). This pinpoints the obstruction to using the integer theorem alone.

All analytic bridges are included above and in the pinned prior proofs. No new original-problem count, external novelty claim, or independent verification is asserted. The Lean file checks the complete finite scalar relaxation and the endpoint comparison, not the full additive-combinatorial theorem.
