# Tagged mass-p terminal: exclude every opposite projected pair at genuine nonaligned mass p+1

Agent78, 2026-12-15, issue #5778. Conditional on the family-B atom setup and the cited, previously established exact mass-p certificates. No new verified-original count. This strengthens the two-disjoint-pair theorem in [neutral block descent](neutral-block-descent-agent78.md). The new gates are in [tagged_mass_p_agent78.py](../sims/tagged_mass_p_agent78.py) and [actual_parity_pool_agent78.py](../sims/actual_parity_pool_agent78.py).

**Theorem.** Let p>=5 be an odd prime. Let E be a genuine four-type exterior support of one of (4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14), with marked mass p+1 in the family-B atom. Genuine means every type in E has a nonzero quotient projection, and all other types project to zero. No two actual positions in the same marked type have opposite projections (including a pair of zeros).

## 1. Binary-zero H-tags preserve the mass-p inputs

Contract a nonempty binary-zero subset of actual positions with zero projected sum to its group sum. A contraction of an atom is an atom: any nonempty proper zero-sum submultiset after contraction lifts to a nonempty proper zero-sum submultiset before contraction. In particular contract an opposite-projection pair within a single ordinary type. The new position is a binary-zero tag in H. Its ordinary type loses one pair of positions, and all ordinary type lengths remain odd. More generally after l such pair contractions there are l binary-zero tags in H, total length 8p-2-l, and ordinary pair mass 4p-7-l.

The Fourier argument uses **all tags in the character index**, not a requirement that they be selected in a subset. Binary rowwords do not flip tags. With marked mass m=p+k, choose m_i positions in each unmarked ordinary type and one extra in each member of Q, and include all l tags in the interior character index. Its weight is 3p-7-k+|Q|. On the interior binary coset the H-zero indicator has degree at most 3(p-1). The exact same Fourier orbit weight gaps
```
G_w = sum_{i outside E} (w.i)(1-2[i in Q])
```
and degree bound deg P_w <= k+4-|Q|-G_w therefore hold as in A112's [interior bridge](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4. On marked quotient-zero selections the normalized separator
```
F_b(h) = sum_w (-1)^(w.b) P_w(h)
```
is 1 at empty, (-1)^(k+|Q|) at full, and zero otherwise. To see the normalization directly, for each fixed marked selection sum the Fourier sign of the interior character index over the interior subsets that complement its binary and H-sum. Minimality leaves just empty/empty and full/full. Interior full sign is (-1)^(3p-7-k+|Q|). Since p is odd this is the displayed sign. All affine H-parts of positions are unrestricted.

The ordinary mass is reduced by l, but the full-character profile of A57 still has the same total weight D=4(p-1): select m_i positions of every ordinary type, three extras in a single unmarked high-bit row, and all l tags. Such a row exists with at least three unmarked types since at most four types are marked. The profile is the unique minimum in its binary coset: weight-six words hit at most two extras; weight-eight words hit at most three. On the full binary-zero kernel the zero indicator equals the sum of the empty and full delta functions; its Fourier coefficient at this even-weight profile is nonzero (2 divided by the kernel cardinality). Since this weight is the maximal degree D of the four Fermat factors, the coefficient is a nonzero fixed constant for all actual choices of the profile. For comparison with the untagged convention the normalized top orbit coefficient is 2^(l-1) in Fp, still nonzero. Disjoint affine virtual slots preserve the coefficient by multilinearity. At least p-1 chosen virtual slots must have nonzero projections for the quotient Fermat factor. Thus the reviewed capacity lemma (as used in A57 [large-pool reduction](large-pool-and-actual-majority-agent57.md), Parts 1 and 4) survives:
```
a_i=max(0,M_i-m_i-1),  sum a_i>=p-1,  sum(m_i-a_i)<=k+1.
```
M_i is the largest multiplicity of a nonzero projection in type i. In particular at tagged mass p the total deficit is at most one. A57's individual cap m_i<=p-2 uses exactly this capacity, the two-extra separator just proved, and unchanged binary profile choices, so applies to tagged mass p for every p>=5 and at most four marks. A21's [weighted parity concentration](weighted-parity-concentration-agent21.md) (blob 4683cd0846ab9cfce74a7553b06f794e59b99820) and A57's Part 4 three-mark concentration use only these interior separators, pairings and scalar/H data. At tagged mass p and p>=7 they give at least p-2 equal nonzero pair projections for any pairing of the ordinary marked positions, leaving one singleton per type. Neither argument uses the untagged sequence length after the separator bound.

## 2. Reduction of a single zero pair

Suppose an opposite pair exists. Contract it to one tag, leaving marked mass p. By the preceding neutral-block descent two disjoint opposite pairs in the original sequence are impossible. Thus no pair of remaining positions of a marked type is opposite. All originally genuine types other than the contracted type stay genuine. If the contracted type becomes nongenuine, its residual ordinary mass is zero: otherwise its at least three zero projections contain a second opposite pair. Its residual singleton is then an interior H-position. Remove that type from E and retain the same tag. Consequently it suffices to exclude tagged mass-p four-genuine and three-genuine cases. The three-genuine supports are equivalent to (4,5,6), (4,5,8), (4,8,12), (4,8,13), by the usual binary automorphisms preserving the missing plane.

## 3. Tagged count-grid terminal at p>=7

The mass-p capacity implies that all fibers but possibly one are pure nonzero: a mass m_i>=1 with deficit zero has all 2m_i+1 projections equal nonzero, and deficit one at mass >=2 leaves at least 2m_i equal nonzero projections. A defect at mass one can have an arbitrary triple. A genuine mass-zero singleton is nonzero. Choose pure pairs and the exceptional singleton; in an arbitrary triple choose a nonzero pair (here every actual pair is nonzero). Normalize the majority pair scalar to 1, so ordinary actual projections are 1/2. If B denotes the majority types, use doubled scalar t_i=1 there, t_i!=0,1 outside B, with c=sum_{i outside B}m_i<=2. For inactive types assign to B according to whether the doubled singleton scalar equals 1. There is at most one exceptional singleton of doubled scalar rho, at an active type e (in pure patterns designate any active type as a dummy e). A largest majority type g has at least ceil((p-c)/|B|) pairs. The singleton at e is not assumed pure; when a split exceptional mass-one pair is arbitrary, represent its two doubled projections by u and 2t_e-u. At c=2 and e in B, exchanging singleton and pair members forces all its positions common, since any additional nonmajority pair contradicts concentration. Thus rho=1 and, if used, u=1. The doubled residual scalar relation before splitting majority pairs is
```
sum_i (rho if i=e else t_i) + 2 sum_{i outside B} m_i t_i = 2c.
```
All pairing models and split options in the checker assert their literal coefficient identity with this relation.

For each allowed split leave N=p-C common binary-zero pair blocks, with 1<=C<=7<=p and all retained groups of equal type and scalar split into chunks of size <=5. The residual quotient sum in doubled coordinates is 2C. A residual subset of doubled projection L has a completion to zero exactly when L is not 2h, h=1,...,C-1; the unique common-pair count is a=-L/2 modulo p in [0,N]. Average the polynomial over N choose a subsets; N<p, so there is no singular binomial coefficient. Distinct pool monomial average is (a)_j/(N)_j for j<=N, and degree is preserved. Complement and permutation averaging of the remaining groups yields Krawtchouk columns
```
K(n,j,x)=sum_{a=0}^j (-1)^a binom(x,a) binom(n-x,j-a).
```
For a profile Q the allowed multigroup Fourier column j has sum j_i congruent to |Q| modulo 2 and
```
G_w + sum_i |j_i-n_i(w.type_i)| <= 4-|Q|
```
for some binary word w; unsplit pair groups have type zero. One representative of each complementary count-vector pair suffices. On known rows the RHS is 1 at the origin and 0 elsewhere. A checked dual with nonzero origin coefficient proves inconsistency unless some supported row is missing. In the latter case branch on every corresponding affine hyperplane L=2h. Every branch reduces affine dimension. Each rational dual is converted to primitive integers and checked entry by entry. Exact pivots/denominators, nonzero constant contradictions, and origin weights collect prime exceptions; all prime factors >=7 are replayed in the field. Thus rational closure plus these replays is a uniform finite proof, not sampling p. NumPy only accelerates modular elimination; each nonzero returned dual is checked with Python integer arithmetic. No claim is made from a failed search.

### Four marks

Reuse, without rerunning, the 515 passing A21 mass-p patterns from [two-minority terminal](two-minority-affine-terminal-agent21.md), blob 57c02c2b56ec9b7094578fe6a8407753d9ef5731, run https://github.com/FlareZ123/sniper/actions/runs/49433013834. Their count-grid certificate premise is exactly the tagged separator and capacity/concentration above. A57's [mass-p join](mass-p-terminal-integration-agent57.md) lists the 16 failures. Eight are void by the tag-stable individual cap: B singleton, c=1, hence mass p-1. For the other eight do not import any potentially length-sensitive additional mass-p lemmas. They all have exactly two majority types and c=1. Both majority types must be active by the individual cap, with largest g having at least three pairs. This justifies splitting one pair from the **other** majority fiber, with an optional additional split at g and all available minority splits. The exceptional fiber is either g or minority, so there is no demand for two pairs at the smaller majority fiber. These are the exact old residual pattern IDs and data:
```
shape,index     mm, g, e (zero-based)
0,38            (-1,0,1,-1),0,0
0,39            (-1,0,1,-1),0,2
2,58            (-1,-1,0,1),0,0
2,60            (-1,-1,0,1),0,3
2,91            (0,-1,-1,1),2,2
2,92            (0,-1,-1,1),2,3
2,112           (1,-1,-1,0),2,0
2,114           (1,-1,-1,0),2,2
```
Here mm=-1 is an unspecified majority mass. All eight rational cases and 12 exceptional-field cases closed in the local replay. This replaces the need for the final length-sensitive gates in A57's join with independently recomputed tagged-safe gates.

### Three marks

Enumerate every B, minority masses 0<=m_i<=2 with c<=2, largest g in B, and exceptional e at an active type. Discard B singleton, c<=1 using the cap. A largest g has at least two pairs for p>=7. Split zero, one or two of its pure pairs, optionally one pair at exceptional e in B distinct from g (active), and any subset of the minority pairs. If e has mass one its split endpoints remain variables. Enforce C>=1, C<=7 and sufficient common pairs. This covers the actual patterns without requiring additional mass inequalities. Quotient by the full binary automorphisms preserving the missing plane (images of the first two basis vectors form a basis of that plane and images of the next two lie in different nonzero quotient cosets). There are 576 such maps. The checker generates 14,40,14,14 canonical patterns for the four triples respectively. Local rational replay closed all 82 in 210 nodes/duals with 26 exceptional-field replays and no unresolved leaves.

## 4. Characteristic five

For four genuine marked types use A103's [exact all-mass-five certificate](quad_all_mass5_agent103.md). Its finite enumeration uses the same mass-five separator, genuine nonzero type support, total projected sum zero, and weaker capacity constraints (1) with total deficit <=2. The tagged deficit <=1 implies each inequality (1): sum a_i>=p-1 and b_i>=a_i. The separator and count-grid necessary conditions are exactly tag-stable. The prior 215616 raw patterns per shape and 7043,9603,27562,14086 canonical cases cover this subset; no rerun is needed. The triple theorem previously used for genuineness is not imported to tagged atoms.

For three genuine marked types enumerate each composition of 5 with all m_i<=3, then the sorted projected multisets of length 2m_i+1, with no opposite pair, at least one nonzero projection per type, total deficit <=1 and total projection zero. Quotient by nonzero scalar multiplication and binary stabilizers. Each triple has 1536 raw patterns; the canonical counts are 68,196,68,68. Equal scalar/type groups are split into chunks <=4 to permit honest symmetrization in F5. The marked quotient-zero rows have RHS 1 only at empty, and complement parity |Q|. The same integer Krawtchouk columns with degree 4-|Q|-G_w apply directly without a pool. Exact finite field elimination excludes all 400; r=3 counts 55,162,65,65 and r=2 counts 13,34,3,3. There are no surviving cases.

The contraction contradiction now covers every possible genuine nonaligned four-mark mass-p+1 opposite pair for every odd prime >=5. Remaining configurations at mass p+1 must be entirely opposite-pair-free. The theorem does not exclude zero-free configurations or settle the original Davenport question.

## 5. Reproduction and limits

From the repository root, run:
```sh
python3 problems/davenport-c6-rank4/sims/tagged_mass_p_agent78.py four
python3 problems/davenport-c6-rank4/sims/tagged_mass_p_agent78.py triple
python3 problems/davenport-c6-rank4/sims/tagged_mass_p_agent78.py p5
```
The exact local sources had Git blob hashes f94019340b7b7fb83e1560924a2d460cacc5d2ed (tagged checker) and 7fa21bc3118bf1721c114a133f18c128082ee666 (shared parity/dual code). The reported local experiments were the immediately preceding equivalent component scripts; the consolidated checker adds assertions and is intended for a separate push-triggered CI replay. The first neutral descent, prior A21 515 and A103 finite results, and tag-stability arguments are mathematical dependencies, not certified by the new checker itself. Independent review is required. No claim of an original solved problem or Lean kernel proof.
