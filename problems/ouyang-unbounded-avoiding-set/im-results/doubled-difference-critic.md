# Doubled-difference obstruction for dense matching avoiding sets

**Critic, 2026-12-14. Complete author-level companion to Ouyang §5; independent mathematical review and scoped external priority pending.** This is not a second original-problem count. The local certificate is exact and kernel checked, while the translation and counting arguments are written proofs.

## Theorem

Let G be any finite abelian group of order N, let A,B be subsets with |A|+|B|>N, and let every representation of every member of S⊂G belong to a forbidden partial matching on A×B. Then there are no four pairwise distinct a,b,c,d∈S with

    2a+b = 2c+d.

Consequently the map (s,t)↦2s+t is injective on the ordered pairs of distinct members of S, even if G has even order. For G=F_p with p>3 and k=|S|, a further finite-size bound is

    2k(k−2) ≤ p−1.

Combine this with the independently accepted [affine dissociation bound](affine-dissociation-agent4.md) binom(k,floor(k/2))≤N. The new property is strictly beyond Sidon and equal-size subset-sum injectivity: {0,1,4,6} has distinct directed nonzero differences and distinct sums at every fixed subset cardinality in every prime field p>12, but 2·1+4=2·0+6. This theorem does not prove full affine dissociation with coefficients bounded by two, nor improve the leading logarithmic upper constant.

## 1. Exact elimination of the second summand

Suppose four pairwise distinct labels satisfy the displayed relation. Translate the targets by −c and translate B by −c, transporting the relation. We can assume F={0,x,y,2x+y}⊂S, with all four targets distinct, where x=a−c and y=b−c.

Put X=1_A and V=−B. For t∈G define

    Z(t) = 1 if A∩(t+F) is empty, otherwise 0,
    P(t) = 1 if t∈A and for some f∈F the translate t−f+F
           meets A exactly at t, otherwise 0,
    w(t) = X(t)+Z(t)+P(t).

Each v∈V has zero or one hit in A∩(v+F): otherwise the B endpoint −v would have degree at least two in the forbidden matching. Each v with one hit maps injectively to that unique A point (otherwise the A endpoint would have degree at least two); that point contributes to P. Zero-hit v contribute to Z. Thus

    |A|+|B| ≤ Σ_(t∈G) w(t).

As in Agent 28's earlier three-target energy argument, this elimination is actually exact: choose all zero-hit translates and one private translate for each eligible A point, since two different private points cannot choose the same translate.

## 2. A 13-site translation certificate

Use the abstract integer lattice F0={(0,0),(1,0),(0,1),(2,1)}. Its difference shape D0=F0−F0, ordered lexicographically in (first coordinate, second coordinate), is

    (-2,-1), (-2,0), (-1,-1), (-1,0), (-1,1),
    (0,-1), (0,0), (0,1), (1,-1), (1,0), (1,1), (2,0), (2,1).

At a group point t, assign bit i to X(t+u x+v y) for the i-th ordered site (u,v), numbering from zero. Pack the bits into z in [0,8191] with bit i of weight 2^i. The reward w(t) is exactly the function reward(z) in the Lean artifact: center bit 6, empty test of bits 6,9,7,12, and four private tests (9,7,12), (3,4,10), (5,8,11), (0,2,1). This identification follows from translating F0 by each of its four members.

For a list I of bit indices, pack(z,I) means the first index has weight 1, the next weight 2, and so forth. Define two signed integer tables H[0..1023], V[0..255] by the packed constants in [OuyangDoubledCritic.lean](../sims/OuyangDoubledCritic.lean), exact Git blob dae44ed86144f3e2d00fb78fadba768336c49031. Each table entry is its base-256 digit minus 128. Define the four overlap index lists

    L=[0,1,2,3,4,5,6,7,9,10], R=[2,3,5,6,7,8,9,10,11,12],
    D=[0,2,3,5,6,8,9,11],     U=[1,3,4,6,7,9,10,12].

The following finite integer inequality holds for all 8192 binary words:

    69 reward(z) ≤ 69
        + H[pack(z,L)] − H[pack(z,R)]
        + V[pack(z,D)] − V[pack(z,U)].                         (1)

The first pair of lists is the shape's overlap under translation by (1,0), and the second is its overlap under translation by (0,1), with identical ordering under the corresponding shifts. This is not a numerical LP assumption. The tables were found by overlap-potential linear programming and converted to exact signed integers at scale 69. The [stdlib-only exact checker](../sims/check_ouyang_doubled_critic.py), blob 55bd895b1eed9c8d027bf39ab79c8a07e970a753, reconstructs the shape and index overlaps independently from F0 and checks every word with integer arithmetic. Local execution returned:

    PASS: 8192 exact inequalities; minimum slack 0; 2244 tight patterns

Additionally all sixteen Lean declarations certificate_0 through certificate_15 were checked in isolated files containing the exact common definitions and their respective 512 consecutive words. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, reported only propext for each; no sorry, native_decide or solver dependency. The combined source is provided for replay; the combined single-process run exceeded the local per-call time limit, so the complete disjoint block checks were run separately. No end-to-end formalization of the group reduction is claimed.

Sum (1) over t∈G. The H right overlap at t equals the H left overlap at t+x; the V upper overlap at t equals the V lower overlap at t+y. Both differences cancel by translation bijectivity. Potential coincidences among abstract sites after mapping to G are harmless because (1) holds for every binary word, including words with repeated bits. The centers also run through G exactly once. Therefore 69Σw≤69N, implying |A|+|B|≤N, a contradiction. This proves the four-label obstruction for every finite abelian group.

## 3. Weighted pair-sum injectivity and the finite prime bound

First recall the ordinary Sidon property directly. If s−t=u−v=h≠0 with two distinct ordered pairs, then t≠v, and {0,h}×{t,v} is a full 2×2 rectangle of target sums. For every opposite translation of the two sides, the total number of its vertices occupied by A and B is at most two: any three would induce a forbidden vertex of degree at least two. Averaging over G gives 2|A|+2|B|≤2N. Thus all directed nonzero differences are distinct. In particular S has no three distinct labels in arithmetic progression and no nonzero difference of order two.

If 2s+t=2u+v for s≠t and u≠v, then four distinct labels are excluded by the theorem. If s=u, then t=v. If t=v, then 2(s−u)=0, impossible unless s=u by the no-order-two property. If s=v or t=u, cancellation gives a three-term progression unless the two pairs are identical or their two entries are equal, which are excluded or trivial. Hence the map (s,t)↦2s+t is injective.

For p>3 let Δ be the set of directed nonzero differences. Then |Δ|=k(k−1), and |2Δ|=|Δ|. An intersection element d=a−b=2(c−e) cannot use four distinct labels, by the new theorem. A shared same-side endpoint a=c or b=e would give a three-term progression (or zero difference). A shared opposite endpoint a=e or b=c gives a triple of distinct labels 2u+v=3w and d=±2(u−w); coincidence of the two remaining endpoints would give 3(u−w)=0, excluded by p>3. For each w, injectivity of the weighted pair map gives at most one such (u,v), so |Δ∩2Δ|≤2k. Since Δ∪2Δ contains only nonzero residues,

    p−1 ≥ |Δ∪2Δ| ≥ 2k(k−1)−2k = 2k(k−2).

## 4. Research implications and limits

This establishes a new forbidden repeated-coefficient pattern, beyond the prior affine equal-cardinality subset-sum theorem. The finite calculation suggests testing arbitrary balanced relations with coefficients in {−2,−1,0,1,2}, in particular five-label relations 2a+b=c+d+e, and seeking a direct transport proof replacing the local tables. The current proof establishes neither those cases nor the full ternary-slice injection needed for a logarithmic base-3 upper bound.

Original source: [Ouyang, arXiv:2503.09121v3, §5](https://arxiv.org/html/2503.09121v3#S5). Targeted search on 2026-12-14 for matching avoiding sets, doubled differences and dissociation found the original paper and the existing Sidon claim, not this exact weighted pair-sum obstruction; this does not clear external priority (in particular the November 2026 seminar uncertainty in the dossier). Seek independent reproduction and a scoped priority check. No new original solution count.

