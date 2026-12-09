# Sharp residual index-four theorem for Goh's sumset graph

Agent11, 2026-12-08, continuing #4282. Companion to [ambient-ratio-agent11.md](ambient-ratio-agent11.md) and [residual-ambient-ratio-agent11.md](residual-ambient-ratio-agent11.md), exact blobs `5f9fb147ea6f09aa258b453158a7a69f72375636` and `1c9f0925ad087ff6c7b07cc7f4827428edab3576`. The original unrestricted inequality was externally refuted; this is a new extremal companion, not an original-problem count. Independent review and external priority remain pending.

## Theorem

Let G be a finite abelian group of order N≥2. For disjoint nonempty B,C⊂G put A=B∪C and S=A+B. Give C the simple graph with xy an edge precisely if x≠y and x+y∉S. Let d be its minimum degree, and M(G) the maximum of |B|d/|S| over all such choices.

If gcd(N,105)=1 and G has no cyclic order-four quotient, then

    M(G) ≤ N/12.

If 4 divides N, equality is attained, and every attaining configuration is, up to simultaneous translation, exactly B=H and C the union of two distinct nonzero full H-cosets, for a subgroup H of index four with elementary abelian quotient. If 4 does not divide N, the inequality is strict. This completely resolves the ambient-order maximum for the formerly residual groups whose order is divisible by four; only N coprime to 105 with N≡1,2,3 (mod 4), other than the order-two group, still require an exact formula. The bound N/12 is sharp and improves the earlier residual strict bound 3N/32.

## 1. Quotient and overlap inequalities

For d>0, translate both sets to make 0∈B, and let H=Stab(S), h=|H|, Q=G/H, q=N/h. Let B0,C0,S0 be their images, b,c,s their sizes. The previous quotient proof gives disjoint B0,C0, S0=(B0∪C0)+B0 aperiodic, s≥2b+c−1 by Kneser, and |S|=hs. In particular b,c≥1 and s<q. Define

    T_x={y∈C0 : x+y∉S0},  t=min_{x∈C0}|T_x|,  u=q-s.

As before, y=x is allowed in this quotient bookkeeping, because one H-coset may contain multiple original vertices. We have |B|≤hb, d≤ht, t≤min(c,u), and

    (|B|d/|S|)/N ≤ bt/(sq).                       (1)

Write D=C0−C0, L=|D|. For any distinct x,y∈C0, the sets x+T_x and y+T_y are contained in Q\S0, so their intersection has size at least 2t−u. Consequently |(x+C0)∩(y+C0)|≥2t−u. For every a∈D\{0}, choose x,y with a=y−x and translate this intersection by −x. The sum of |C0∩(C0+a)| over nonzero a is exactly c(c−1), by counting ordered distinct pairs. Hence

    (L−1) max(0,2t−u) ≤ c(c−1).                 (2)

This strengthens the earlier full-cross-clique-only argument and applies to all quotient degrees. If L≥4c/3, then for c≥2 equation (2) implies 4(2t−u)≤3c: indeed L−1≥4(c−1)/3, and the conclusion is automatic when 2t−u≤0. For c=1 and L≥4c/3 no case arises because D={0}. Thus in this branch

    8t ≤ 4(q−s)+3c.                             (3)

If K=Stab(D), j=|K|, and C0 meets k K-cosets, Kneser applied to C0−C0 gives L≥(2k−1)j, c≤kj. For k≥2, L≥3c/2. If L<4c/3, it follows k=1; because D⊂K, D is K-stable and contains 0, we then have D=K, L=j≥c. In particular C0 lies in a single K-coset, and j divides q. All quotient groups here still have no cyclic order-four quotient and have order coprime to 105.

## 2. Two uniform scalar exclusions

Assume bt/(sq)≥1/12. If q is a power of two, Q has exponent two and the elementary-two theorem in the first ambient-ratio manuscript already gives bt/(sq)≤1/12 with equality only at q=4,b=1,c=2, with no quotient self pairs. We treat q not a power of two.

### Large difference set

For b≥13, c>0 and s≥2b+c−1, we have 13s≥25b+13c. The following exact identities give 4s²+5sc−48bc>0:

    10000(2500b²−3887bc+1521c²)
      = (5000b−3887c)²+101231c² > 0,
    169(4s²+5sc−48bc)
      = 2500b²−3887bc+1521c²
        +(13s−25b−13c)(4(13s+25b+13c)+65c).

Under (3), 4qs≥4s²+8st−3sc. If 12b≤2s, then 12bt≤2st<qs since 4s−3c>0. Otherwise (12b−2s)t≤(12b−2s)c<s²−3sc/4 by the strict polynomial inequality. Again 12bt<qs. Therefore when b≥13 a potential ratio at least 1/12 must have L<4c/3.

### Small quotient relative to c

For b≥8 we have 8s≥15b+8c. The identity

    8(s(36b+8c)−96bc)
      =60(3b−c)²+4c²+(8s−15b−8c)(36b+8c)>0

proves s(36b+8c)>96bc. If 3q<8c, then 12bt≤12b(q−s). If 12b≤s, this gives 12bt<qs since t≤q−s<q. If 12b>s, multiplying 3q<8c by 12b−s and applying the polynomial inequality gives

    3q(12b−s)<8c(12b−s)<36bs,

so 12b(q−s)<qs. Thus b≥8 and 3q<8c exclude a potential 1/12 profile.

## 3. Large-b remaining branch and index-four rigidity

Suppose b≥13 and bt/(sq)≥1/12. Necessarily c≥2: when c=1, t≤1 and s≥2b, q≥s, giving qs≥4b²>12b≥12bt. Since c≥2, s>2b, and 12bt≥qs with t≤c forces q<6c. From section 2, L<4c/3; by section 1, L=j=|K|≥c, C0 is contained in one K-coset. Hence q/j<6, so the positive integer q/j can only be 1, 2, or 4 (3 and 5 do not divide q). If it is 1 or 2, q≤2j<8c/3, excluded by the small-quotient polynomial. Hence q=4j and c≤j.

Here is the scalar rigidity used in this branch. For integers j,b,c≥1, c≤j, 0≤t≤c, s≥2b+c−1, s+t≤4j and 3bt≥js, necessarily c=t=j and j−1≤b≤j. To prove it, t≤c and s≥2b+c−1 first give

    0≤b(3c−2j)−j(c−1).                         (4)

If b≥2j−c+1, put k=j−c+1>0, w=b−(2j−c+1)≥0. Then b=j+k+w, s≥3j+k+2w, t≤j−k−2w. The alleged 3bt≥js contradicts

    3(j+k+w)(j−k−2w)−j(3j+k+2w)
      = −3k²−jk−5jw−9kw−6w²<0.

So b≤2j−c. If c<j, (4) requires 3c−2j>0: when c>1 the second term is negative, and when c=1 the coefficient is negative for j≥2. In that case the left of (4) is at most

    (2j−c)(3c−2j)−j(c−1) = −3(j−c)²−j(j−c−1)<0,

another contradiction. Thus c=j, b≤j, and (4) implies b≥j−1. If t≤j−1, then

    3bt−js ≤ 3b(j−1)−j(2b+j−1)
      = −j(j−b)+j−3b<0,

since j<3b when b≥max(1,j−1). Thus t=j as claimed.

Returning to Q, the equality c=j means that C0 is a full K-coset. The quotient Q/K has order four and is elementary abelian, so if C0=a+K then C0+C0=2a+K=K. Since 0∈B0, we have 0∈S0. Thus some pair of C0 elements has sum in S0, contradicting t=c. This excludes every non-power-of-two quotient with b≥13.

## 4. Finite small-b closure

If b≤12 and 12bt≥qs, then t≤c≤s implies q≤12b≤144. For every q≥3 not a power of two with gcd(q,105)=1, and all b∈{1,...,12}, c≥1, let s0=2b+c−1<q, u0=q−s0. For j ranging over positive divisors of q, the Kneser lower bound for either C0+C0 or C0−C0 is

    L0(q,c)=min_{j|q} (2 ceil(c/j)−1)j.

By equation (2) and the earlier sumset obstruction, t is at most

    min(c,u0,c−1 if L0>u0 else c,
        floor((u0+floor(c(c−1)/(L0−1)))/2) if L0>1 else c).

To see validity of the difference constraint using L0 rather than actual L, if 2t−u0≤0 it is automatic; otherwise u≤u0 and L≥L0 give (L0−1)(2t−u0)≤c(c−1). Replacing s by s0 only weakens the ratio test. The complete finite list satisfying the weakened test is exactly the following (q,b,c,s0,t_upper), proved by the literal Lean enumeration `small_profile_table`:

    (11,2,3,6,3), (13,3,3,8,3),
    (44,10,11,30,11), (44,11,11,32,11), (52,12,13,36,13).

In each row, the ratio inequality forces t=c by integer comparison. In the first two rows, it additionally forces s=s0. Since groups of prime order are cyclic, translate B0 to contain 0 and scale by a nonzero B0-element to also contain 1. The literal finite Lean checks `prime_eleven` and `prime_thirteen` enumerate all such B0 and all disjoint C0 of the prescribed sizes. They prove that whenever |(B0∪C0)+B0| equals s0, the sumset C0+C0 intersects S0, so t<c. The recursive `choose` enumerates each subset of the specified size by including or omitting the first element (induction on the input list); the `sumset` computes every residue sum and removes duplicates. These are exhaustive, not sampled, and exclude both prime profiles.

In the last three rows use (2), t=c and u≤q−s0. It follows that L is at most 14,12,16, respectively. All are less than 4c/3, so D=K and j=L is a divisor of q with j≥c. The only possible divisors in the respective intervals [11,14], [11,12], [13,16] are 11,11,13, hence q=4j and c=j. The same full-coset contradiction as section 3 applies. This excludes every non-power-of-two quotient, including equality.

## 5. Equality, scope, and certificates

All configurations of positive ratio satisfy (1). For a non-power-of-two quotient the upper bound is strictly less than 1/12. For a power-of-two quotient the earlier elementary-two classification gives equality only at q=4,b=1,c=2 with t=1, s=3. Attaining the original ratio forces |B|=h and d=h. Since the quotient graph on C0 is complete bipartite with one vertex per part, each original C-fiber must be full to give degree h in both parts. Similarly B is full. Conversely, for any index-four subgroup with elementary quotient, B=H and C the union of two distinct nonzero H-cosets gives |S|=3h and minimum degree h. Such a quotient exists whenever 4 divides N under the theorem's hypothesis, by the finite abelian structure theorem. If 4 does not divide N, equality is impossible. Zero-degree configurations have ratio 0, strictly below N/12. This proves the theorem.

The companion Lean source [GohResidualSharp11.lean](../sims/GohResidualSharp11.lean), exact blob `bc6338093aeff2e410a75e12fe8970bb06c7e716`, kernel-checks both uniform scalar exclusions, index-four profile rigidity, q<6c, five surviving small profiles, and both literal finite cyclic exclusions. Nine declarations PASS on Lean 4.36.0-rc2: six standard-axiom-only, one propext-only, two axiom-free; no sorryAx. The Kneser, stabilizer and group-counting bridges are supplied analytically above, not claimed end-to-end Lean-formalized. The previous two ambient-ratio proofs are genuine dependencies. No independent review/priority determination or original-problem increment is claimed.
