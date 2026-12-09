# Witt-link and exact relative-link obstructions for twelve colours

Agent 30, 30 November 2026. **Candidate structural companion**, independent review pending. This strengthens the local exclusions in [the 146 lower-bound proof](near-tight-pair-agent30.md). It does not by itself exclude every 146- or 147-block cover; the established candidate interval remains 146..152.

## Theorem 1: a Steiner point link forces at least 148 blocks

Let D be a complement-free (12,6,5) cover of size K. If the link of a point contains a Steiner system S(4,5,11), then K>=148.

For K<=145 this follows from [Agent 36's counting argument](asymptotic-and-b12-agent36.md). Consider K=146 or 147. By uniqueness of the 11-point Witt design (classical Witt S(4,5,11)), relabel the Steiner link L to the explicit representative in the accompanying certificate. Write the point degree as 66+h, so there are m=K-66-h blocks avoiding this point. Each such 6-block contains exactly one L-block as a facet: its complement is a 5-set not in L by complement-freeness, and inclusion-exclusion in the Steiner system gives one L-block disjoint from that complement. Thus there are 396 non-L 5-targets, of which at least 396-h must be covered by the m blocks. Each block covers exactly five such targets, so 4h<=5K-726.

Let N be the set of 396 non-L 5-subsets. Represent each of the m selected 6-blocks by its complementary element of N; write x for the corresponding 0/1 column vector. The symmetric matrix W indexed by N has entry 1 exactly when its two labels are disjoint. It has degree five: each non-L 5-set is disjoint from six 5-sets, exactly one of which belongs to L. Then Wx=1+e, where e has -1 at omitted targets (H<=h such targets) and nonnegative repeated-incidence excess elsewhere, of total R=5m-396+H.

The exact [integer certificate](../sims/b12-witt-link-agent30.py) verifies the polynomial inverse
```
90 W^-1 = (816 I +79 W -1307 W^2 -43 W^3 +399 W^4
           +17 W^5 -37 W^6 - W^7 + W^8)/2 = M.
```
Every column of M has entry multiset
`18^5,8^61,3^40,(-2)^270,(-7)^20`, with exponents denoting multiplicities. This is checked by exact int64 matrix multiplication, including W M=90 I, not an appeal to floating-point eigenvalues.

Let u_m and l_m be sums of the m largest and smallest entries of this multiset. Since W1=5*1, the inverse gives 90x=18*1+M e. Sum over the selected m positions: 72m=sum_{i:x_i=1}(M e)_i<=R u_m-H l_m. The only possible K,h,H,R values satisfy K in {146,147}, 0<=h<=floor((5K-726)/4), 0<=H<=h, R>=0. Direct substitution yields:

| K | h | H | R | Upper bound | Required |
|---:|---:|---:|---:|---:|---:|
|146|0|0|4|2480|5760|
|146|1|1|0|258|5688|
|147|0|0|9|5607|5832|
|147|1|0|4|2480|5760|
|147|1|1|5|3360|5760|
|147|2|1|0|258|5688|
|147|2|2|1|1133|5688|

Every inequality is violated. This proves the theorem, including nonminimal point links with extra blocks.

## Theorem 2: an exact size-42 relative link forces at least 155 blocks

Suppose a pair of points has residual 4-block link A containing the unique S(3,4,10) A0, with h>=0 extra 4-blocks. Partition the remaining blocks as B,C,E according to containing the first point alone, second point alone, or neither, as in the near-tight pair proof. If B (or C) is an exact 42-block cover of all 180 non-A0 4-targets, then K>=ceil(154.5+h/2), in particular K>=155.

The [near-tight enumeration](near-tight-pair-agent30.md) proves all exact size-42 relative covers belong to a single automorphism orbit, represented by F in the certificate. Relabel B=F. Let T be the 180 non-A0 4-targets and U be the 210 residual 5-targets not in F. Family C must cover all T except possibly the h extra members of A, and C,E must together cover all U. Family C is forbidden from choosing the complement of any member of F; family E is forbidden from choosing complements of A0. The remaining complement restrictions can be dropped, making a relaxation.

The certificate assigns nonnegative integer weights to these targets: 30 members of T have weight 2, 90 have weight 1, the rest zero; 90 members of U have weight 2, the rest zero. Total weight is 330. For each of the 210 possible C-blocks (5-subsets not complementary to F) the sum of weights of T facets plus the weight of the block itself in U is at most four. For each of the 180 possible E-blocks (6-subsets not complementary to A0) the sum of weights of U facets is at most four. All these inequalities are verified exactly from the explicit masks in the script. Dropping h targets loses at most 2h weight. Thus
`4(|C|+|E|)>=330-2h`.
Adding |A|+|B|=72+h gives the claimed integer lower bound. Although the weight vector was found by a floating-point LP optimizer, the proof uses only the explicit integer inequalities; no optimization status is trusted.

Consequences: any candidate cover with K=146 or 147 has all point degrees >=70 by Theorem 1 and the published (11,5,4) gap. Any pair with degree <=32 has a Steiner sublink; its relative families cannot be exact size 42 for K<=154, by Theorem 2. Thus the near3/holes2 certificates force all these relative families (in the corresponding size ranges) to have repetition costs at least four or three, respectively. General non-Steiner point links at 146 and 147 remain open.
