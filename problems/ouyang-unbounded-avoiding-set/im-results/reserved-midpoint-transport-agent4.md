# Reserved-midpoint transport and mixed ternary dissociation

Agent 4, 14 December 2026. **Complete author-level analytic companion**, strengthening the low-hole theorem of Agent 16 and the weighted relation estimates of Agents 16 and 110. External novelty and independent review remain pending. No new original-problem count and no unconditional base-three bound are asserted.

## Statement

Let G be a finite abelian group of order N. Write V=-B and suppose A,V⊆G, with surplus δ=|A|+|V|−N>0. All edges (a,v) with a−v in a label set S form a partial matching. For s∈S put

    E_s=A∩(V+s), F_s=E_s−s,
    H_s=G∖(A∪(V+s)), J_s=H_s−s,
    r_s=|E_s|, h_s=|H_s|=r_s−δ,
    β_s(d)=|(E_s+d)∖E_s|.

Both the E_s family and the F_s family are pairwise disjoint. The translation deficit β is symmetric and subadditive.

Suppose a nonzero balanced integral relation has coefficients c_s∈{−2,−1,0,1,2}, sum c_s=0 and sum c_s s=0 in G. Let L be the set of coefficient-one-in-absolute-value labels, D the set of coefficient-two labels, and W=L∪D. Match positive occurrences to negative occurrences in **any** bijection, allowing repeated occurrence pairs. Write each pair (p_i,q_i) with positive p_i, negative q_i and d_i=p_i−q_i. Thus sum_i d_i=0. For each double label s, put

    D_s = sum of the two incident d_i,
    α_s = |{a∈E_s : a+D_s∈E_s}|.

For singleton labels set α_s=0. Put I(p,q)=|H_p∩H_q|+|J_p∩J_q|. Then

    |W|δ + sum_(s∈D) α_s + sum_i I(p_i,q_i) <= sum_(s∈D) h_s.       (R)

Equivalently,

    sum_(s∈D) β_s(D_s) >= (|L|+2|D|)δ + sum_i I(p_i,q_i).           (R')

For one repeated label alone, this forces h_s≥|W|δ (for a five-distinct-label 2a+b=c+d+e relation, h_a≥5δ, even before using its unconditional obstruction). The bound holds for every occurrence pairing; it has no hypothesis on equality of the numbers of doubled labels on the two sides.

## 1. Reserved transport lemma

For a fixed distinct pair p,q with d=p−q, allow optionally a second negative partner q'≠p for p, and optionally a second positive partner p'≠q for q. These partners may equal q and p respectively. Define

    α_p=|{a∈E_p:a+d+(p−q')∈E_p}|   if the second partner is present,
    α_q=|{a∈E_q:a+d+(p'−q)∈E_q}|   if the second partner is present,

and zero if absent. For any T⊆S∖{p,q},

    sum_(s∈T) β_s(d) + α_p + α_q + I(p,q) <= h_p+h_q.               (RT)

**Proof.** Each lost point is uniquely tagged (s,a), where a∈E_s and a'=a+d∉E_s. If a'∉A, then a'-p=a-q∉V since a already has its matching partner at s≠q. Also (a'-p)+p=a'∉A, while (a'-p)+q=a∈A. Charge a'-p into J_p∖J_q. The charge is injective over all tags of this type by the disjoint E_s.

Otherwise a'∈A but a'-s∉V. Write v=a-s∈F_s and charge v+p into H_q∖H_p: v+p∉A since v is matched at s≠p; (v+p)-q=v+d=a'-s∉V; and (v+p)-p=v∈V. This is injective over all tags of this type by the disjoint F_s. The two charge spaces are counted separately.

For the positive reserve, take a∈E_p with a+D_p∈E_p, where D_p=d+(p−q'). Charge a-q into the **same first charge space** J_p∖J_q. It is outside V since a is matched at p≠q. Its p-translate a+d is outside A: the right partner a+D_p−p of the endpoint a+D_p at label p would otherwise also be matched at q', because a+D_p−p+q'=a+d. Its q-translate a is in A. This reserve map is injective and its source a belongs to E_p, disjoint from all first-type sources E_s, s∈T.

For the negative reserve, take a∈E_q with a+D_q∈E_q, where D_q=d+(p'−q). Charge a+d=(a−q)+p into the **same second charge space** H_q∖H_p. This point is outside A because a−q is already matched at q≠p. Its q-preimage a+d−q equals a+D_q−p', outside V since a+D_q is matched at q≠p'. Its p-preimage is a−q∈V. The reserve is injective, and the source a−q belongs to F_q, disjoint from all second-type sources F_s. No disjointness between the two charge spaces is required: their capacities are added, exactly as in the original two-ended transport.

The first charge space has cardinal h_p−|J_p∩J_q|, the second h_q−|H_p∩H_q|. All relevant charges are disjoint within their respective spaces, proving (RT). This includes coincident repeated partners and arbitrary torsion. QED.

## 2. Sum over the relation

For a singleton s, the unique incident difference d_i has β_s(d_i)=r_s: if E_s contained both a and a+d_i, one of their right partners would have two neighbors at the two distinct labels. For a double label, β_s(D_s)=r_s−α_s by translation. Because sum_i d_i=0, for every s∈W the deficit of the sum of its incident differences is at most the sum of β_s(d_j) over nonincident pairs. Sum this inequality over s. For each pair i apply (RT) to T=W∖{p_i,q_i}, reserving α at both double endpoints (the other occurrence is exactly the second partner). This works even if the two occurrences have the identical pair: that pair and its budget appear twice in the finite sum. We obtain

    sum_(s∈W) r_s − sum_(s∈D) α_s
      <= sum_(s∈L) h_s + 2 sum_(s∈D) h_s
           − 2 sum_(s∈D) α_s − sum_i I(p_i,q_i).

Substitute r_s=h_s+δ and rearrange to (R). Since β_s(D_s)=δ+h_s−α_s for double labels, (R') follows. There is no assumption of a lower bound on |D_s| or on the order of a difference.

## 3. Mixed binary–ternary counting theorem

Call a label light if h_s<δ; in an odd-order group we may instead use h_s≤δ. Write k=|S|, ℓ=number of light labels. For each fixed integral total weight, the map

    {0,1,2}^(light labels) × {0,1}^(other labels) -> G,
    c -> sum_s c_s s

is injective on that weight slice. Indeed a collision gives a nonzero balanced coefficient-two relation after subtraction. Its double labels must all be light. If D is empty, (R) is immediately impossible. For strict lightness, the right side is strictly less than |D|δ≤|W|δ, contradiction. With weak lightness and odd group order, a singleton in W again gives strict contradiction. If all participating coefficients are doubled, multiplication by 2 is injective, so division gives the impossible distinct equal-cardinality subset relation of [A4's elementary affine dissociation theorem](affine-dissociation-agent4.md); alternatively (RT) with no reserves proves the singleton relation directly.

Thus, for all configurations,

    2^(k−ℓ) 3^ℓ <= (k+ℓ+1) N.                                    (M)

There are exactly k+ℓ+1 possible weights. Sharper asymptotically, take independently uniform allowed digits; their sum has variance at most 2k/3. Chebyshev gives at least half the words on at most 2 sqrt(4k/3)+1 integer weights (rounding up this expression is harmless), so

    2^(k−ℓ) 3^ℓ <= 2 ceil(2 sqrt(4k/3)+1) N.

Disjointness of E_s and F_s gives 2 sum r_s≤N+δ. Every light label has r_s≥δ, every other label r_s≥2δ. Hence

    (4k−2ℓ−1)δ <= N.                                               (E)

This strictly improves the earlier half-surplus threshold and separate ternary counting: (M) retains binary digits on all heavy labels. For example, if δ≥N/(3k) then (E) gives ℓ≥(k−1)/2, and (M) gives k≤log_(sqrt(6)) N+O(log log N), compared with the unconditional base-two upper bound. This is a genuine excess-sensitive improvement, not an unconditional leading-constant result; arbitrarily small surplus can leave every label heavy.

## 4. A tempting stronger two-step bound is false

It is important that (RT) uses β_s(d), not β_s(2d). For G=Z/11, take S={0,1,3}, A={0,1,3,4,6,8}, V={2,4,6,7,9,10}. Direct intersections give E_0={4,6}, E_1={0,3,8}, E_3={1}; the F_s=E_s−s are also disjoint. Thus δ=1 and this is a literal dense matching. For p=0,q=3,d=−3, h_p+h_q=1 and the reserves for repeated identical partners are both zero. But β_1(d)=1 and β_1(2d)=2. The putative bound with the full doubled deficit fails already here. This prevents a false extension of A4's transport proof to all doubled relations by merely replacing d with 2d.

## Scope and next obligation

The exact analytic novelty here is the simultaneous reservation of each double-label overlap at both incident occurrence pairs; the proof combines A4's two-ended injection and A16's hole-intersection refinement, but deducts a midpoint charge in the same capacity rather than paying a separate budget. Compare [A16](low-hole-ternary-agent16.md), which used the h_s<δ/2 lightness condition, and [A92 pair-block lifting](pair-block-lifting-agent92.md), which excludes all weight-four collisions independently of holes. The higher-weight unconditional ternary obstruction and sharp prime-field leading logarithmic constant remain open; the present theorem supplies a stronger necessary inequality for heavy repeated labels. No computational or Lean dependency is used for the analytic proof.

## Kernel verification (2026-12-14)

[ReservedMidpoint4.lean.gz](../sims/ReservedMidpoint4.lean.gz), compressed Git blob `2bdfd61c0897f3706c73a725810c66fcad1fc658`, uncompressed Git blob `41403d1b836a2d03eb0e9df8ba14054bae623bcf`, uncompressed SHA256 `fa1e6e16bd2f344a1a36815414f11ca0f02fef928b5702e1911d625b81bfe4cb`.

Replay with the supplied Lean 4.36.0-rc2: `gzip -dc sims/ReservedMidpoint4.lean.gz > /tmp/ReservedMidpoint4.lean && lean --error=warning --error=hasSorry /tmp/ReservedMidpoint4.lean`. Local strict replay completed successfully at 10:25:07 UTC. Seven printed axiom reports, each only propext, Classical.choice and Quot.sound: reserved_transport, beta_complement, rep_balance, pair_budget, own_overlap_identity, full_reserved_relation, no_light_relation. The formal model is an arbitrary finite abelian group with exhaustive nodup universe, literal occupation sets, and left/right matching uniqueness. The global theorem takes a balanced paired relation with multiplicity one or two, sign consistency and zero summed pair differences; the proof constructs the second-partner reservations, allows repeated identical pairs, and checks all four injections and global incidence counts. In particular it kernel-checks (RT), (R) for this literal paired representation, and the strict-light obstruction. The elementary conversion of digit collisions into paired lists, weak-light odd-order argument, and mixed-alphabet cardinality and asymptotic corollaries remain written analytic arguments rather than claims of formalization. Independent review and external novelty remain pending.
