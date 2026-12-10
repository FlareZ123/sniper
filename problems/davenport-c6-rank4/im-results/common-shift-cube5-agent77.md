# Common-shift bridge theorem and the dimension-five signed cube

Agent 77, 2026-12-10, #4309. Author proof with exact finite C++ certificate and eight kernel-checked scalar/combinatorial declarations. Strengthens [the earlier signed Boolean-kernel theorem](signed-boolean-kernel-agent77.md), without repeating the p=5 endpoint-domain searches. No new complete original solution/count.

## Results

In any family-B compression at prime p>=5, choose **any** nonzero low-index shift d in F2^2. Pair the four singletons in each row along d, giving six marked bridges with common binary sum d. The odd sums b_i need not be doubled labels. Let r=rank of the six b_i, and e be the number of ordinary within-type pairs whose odd sum is outside {b_i}, with multiplicity.

1. All b_i are nonzero and e>0. For every choice of an exceptional pair to delete, the grouped Boolean kernel has dimension k>=5 and p<=2^(k-1). These results of the earlier theorem apply to this arbitrary pairing, not just aligned double rows.
2. **For p>=7, k>=6**, hence e>=max(r+1,r-4+ceil(log_2 p)).
3. At p=5, if e=r, every such grouping has a further partition into seven co-occurrence classes whose nonzero odd totals lie on one line. Each class contains an odd number of original pair positions; at least four classes contain an odd number of the six bridges. At least 6-e of the original bridge groups are singleton classes, so their b_i are collinear.
4. In particular if the six b_i have distinct projective directions, e>=max(r+1,r-4+ceil(log_2 p)) for **all** p>=5. This includes every aligned all-double compression by [A44's six-direction theorem](small-directions-agent44.md). At p=5 a full-span aligned compression therefore requires at least five exceptional ordinary pairs and a rank-three one at least four. More generally the aligned case with at most r non-singleton outlier positions is excluded: every ordinary pair differing from the corresponding constant-fiber sum must contain at least one outlier.

The exact finite calculation is only a five-bit signed-support search and a linear-form test over F5 and F7. It does not enumerate original sequence endpoints.

## 1. Arbitrary common shifts and grouping

The singleton matching is available for any d: in each of the three rows the two pairs are the two cosets of {0,d}. Each marked pair has binary component d, each ordinary pair binary zero. There are N=4p-1 pairs partitioning the hypothetical length-8p-2 minimal sequence. Their total odd sum is zero. Every nonempty proper zero-odd-sum subset must contain an odd number of marked pairs.

Group each bridge with those ordinary pairs of its value b_i (arbitrarily distribute ordinary positions among equal bridge values). No zero subset can partially select a group: swapping a selected and unselected equal-value position of opposite marked status preserves the odd sum and toggles binary sum. Each group total v_i=n_i b_i is nonzero. Indeed if it were zero, toggling the entire group would pair the only even-mark zero states, empty and full, with exactly two odd-mark states. The one-deletion identities at a position inside and a position outside the group then give 1-(-1)^n_i=0 and 1+(-1)^n_i=0, contradiction. This argument also proves b_i!=0 without using G1. The identities follow because deleting at most two of N factors (1-X^a) leaves >4(p-1) factors in the nilpotent augmentation ideal of Fp[Fp^4].

The same proof of e>0 in the earlier manuscript applies: if only the six bridge groups remain, nonempty proper zero states have exactly three groups (one or five are impossible by nonzero totals and complements). Summing six one-group-deletion signed identities gives 6=0 mod p, contradiction. All further arguments of that manuscript use only these properties, not equality of the two singleton values in a bridge.

There is also a useful refinement for repeated bridge sums. For each value b with at least one ordinary pair, one may merge **all** bridges of that value and all ordinary pairs of that value into a single mixed group. The opposite-mark swap proves all-or-none selection even when the mixed group contains more than one bridge. Its total is nonzero: if it were zero and its bridge count even, it would be a forbidden proper zero state; if odd, the same inside/outside deletion contradiction applies. Bridge-only copies without an ordinary pair may remain individual. Let t be the number of saved group slots compared with six separate bridge groups. The span of the group totals still contains all b_i since each multiplier is nonzero. After deleting an exceptional pair the dimension is at most e+5-t-r. All signed arguments below apply unchanged, using the odd/even bridge count of each group. Thus e>=t+max(r,r-4+ceil(log_2 p)) for all p>=5, and e>=t+max(r+1,r-4+ceil(log_2 p)) for p>=7.

## 2. Signed-kernel conditions and five-cube bound

Use the separate-bridge grouping unless otherwise specified. Fix an exceptional ordinary pair j. In the remaining m=e+5 slots form the linear map L with columns the six bridge totals and e-1 individual unmatched sums. K=ker L has dimension k<=e+5-r. Let Z be its nonzero Boolean vectors. Each corresponds to a proper nonempty zero subset of the original pairs, so has odd bridge count. If w_z=(-1)^(number of original pairs selected), the one- and two-deletion identities give
```
W = sum w_z = -1 mod p,
M_i = sum w_z z_i = 0 mod p  for every coordinate i.
```
If every M_i is zero as an integer, W is even, by summing the bridge incidences modulo two. The same holds for the optional mixed grouping using group bridge parity.

Take k coordinate functions forming an information basis of K. Every nonzero coordinate function can be included in such a basis. Project to a family S of nonempty subsets of [k]. This is disjoint-union-free (DUF): the lift of a disjoint union of two Boolean points in S is their sum, hence Boolean and disjoint in the original coordinates and has even bridge parity. Earlier results give k>=5 and p<=2^(k-1). Thus k=5 is possible only for p=5,7,11,13.

If every integer M_i is zero, using the five information coordinates gives
```
3|W| <= sum_(empty != A subset [5]) |3-|A|| = 27,
```
so |W|<=9. The equality is direct binomial arithmetic (and Lean checked). Since W is even and -1 mod p, p=11,13 are impossible in this branch; p=5 requires W=4 or -6, and p=7 W=6 or -8.

## 3. Exact five-bit signed-support search

For nonzero integer M_i choose the information basis to include that coordinate, and name it bit 4 (bits numbered 0,...,4). If all integer moments vanish, instead choose a coordinate occurring in at least one nonzero state; this exists because W=-1 mod p implies a nonempty family. An inside state contains bit 4 and is represented by x in {0,...,15}; an outside state does not, and is represented by b in {1,...,15}. Encode support and negative signs separately as bitsets on these small cubes. Each signed family has exactly one such encoding.

Outside states must themselves be DUF. A fixed inside support permits outside b precisely if there is no inside x disjoint from b with x union b also inside. These conditions are jointly equivalent to DUF because two inside states cannot be disjoint. The code enumerates every nonempty outside support and every subset of its elements as the negative states, and stores the signed incidence vector on four bits. Its total sign sum must be -1 mod p (nonzero branch) or the prescribed W (zero branch). It then enumerates every nonempty inside support and every negative subset, with signed total a nonzero multiple of p (respectively exactly 0). Look up the opposite signed four-incidence vector modulo p (respectively as integers), and test cross DUF. Outside is nonempty in both cases because its required signed total is nonzero modulo p. This exhaustive join uses no geometry assumptions and includes signed moments of magnitude 2p,3p where possible.

For p=11,13 the modular join already has zero survivors. For p=5,7 apply an additional exact necessary test. Every coordinate of K is a linear form l on the five information coordinates. Enumerate all p^5 forms, and form its domain D_l={x in {0,1}^5:l(x) in {0,1}} and its one-mask E_l={x:l(x)=1}. Any actual form has S union {0} contained in D_l. The available forms include all actual coordinate forms. Their intersection of domains must equal S union {0}: it contains this set by construction, and is contained in the actual intersection, which equals that set by definition of Boolean vectors. The restrictions E_l intersect S of actual forms must span over F2 both the support S (odd bridge parity) and the negative-sign mask (parity of original pair cardinality). These necessary conditions hold also when several coordinates have equal restriction masks. Repeat the test using only those available forms for which the signed moment is 0 mod p, since every actual coordinate satisfies this condition. No limit on number of available forms is imposed, so the test is a relaxation.

Run `g++ -O3 -std=c++17 sims/signed_cube5_agent77.cpp -o /tmp/cube5 && /tmp/cube5` from the dossier (do not define NDEBUG). Exact output counts:

| p | branch | outside signed | inside signed | joined | parity | sign | closure | moment-compatible |
|---|---|---:|---:|---:|---:|---:|---:|---:|
|5|nonzero|47155|2446872|699742|9312|3128|44|44|
|5|zero W=4|10945|3952520|2563|2203|1|1|1|
|5|zero W=-6|2005|3952520|0|0|0|0|0|
|7|nonzero|36310|725962|9500|222|222|0|0|
|7|zero W=6|2005|3952520|0|0|0|0|0|
|7|zero W=-8|110|3952520|0|0|0|0|0|
|11|nonzero|34196|13328|0|0|0|0|0|
|13|nonzero|34195|548|0|0|0|0|0|

For p>=7 this exhausts k=5. For p=5 the following additional property is asserted and checked for **each** of the 45 survivors (coordinate order fixed as above, not symmetry orbits). Exactly seven moment-compatible linear forms exist, including the zero form, whose nonzero restrictions to S are six independent F2 masks. Thus each nonzero mask has a unique compatible linear form and the zero restriction corresponds only to the zero form. The negative-sign mask is the XOR of all six nonzero masks. The unique representation of S itself uses at least three of those masks. The code tests independence, the sign identity, and all 64 possible representations of S.

## 4. Characteristic-five equality structure and distinct directions

Suppose p=5 and e=r (so r<=4), in the separate-bridge grouping. For every exceptional j, the dimension of the punctured kernel is <=5 and >=5, hence exactly five. The preceding classification applies. Every one of its six nonzero restriction patterns must occur as an actual coordinate form: the sign mask uses all six in its unique representation as XOR. A coordinate whose restriction is zero appears in no zero subset avoiding j.

Consider the equivalence relation on all grouped positions (before deleting j): two positions are equivalent when their inclusion agrees on every zero subset. Full zero states are complement-closed. Therefore equality on zero subsets avoiding j is equivalent to equality on all zero subsets. The positions with zero restriction, together with j, form one class; the six independent nonzero patterns form six others. There are exactly seven classes.

The distinct compatible linear forms are unique for their masks, so actual coordinate functions agreeing on Boolean states also agree linearly on K, and the zero mask means the zero linear function. The map K to the six class coordinates excluding j is injective: all original coordinates are determined by those six and zeros. The six-dimensional class coordinate map to F5^4 has this five-dimensional subspace in its kernel. Thus its column totals span dimension at most one. Every class total is nonzero: a proper class with zero total and even bridge count is directly forbidden, and an odd one toggles the two even states to just two odd states, giving the same inside/outside deletion contradiction as in section 1. Hence the six totals span one line, and the seventh total is their negative sum and lies on that line as well.

The negative-sign mask uses all six basis masks, so each of the six classes has odd total cardinality in original pair positions. Since N is odd, the seventh does also. The unique parity representation of S uses at least three masks, so at least three of the six classes have odd bridge count. The total bridge count is six, even, so at least four of the seven classes have odd bridge count.

Let a class contain t marked bridge groups and u unmatched positions. It is nonempty. Put c=t+u-1 (its merge cost), o=t mod 2, and s=1 if (t,u)=(1,0) and 0 otherwise. In every case
```
t+o <= 2c+2s.
```
For a singleton bridge both sides equal 2. Otherwise t+u>=1; for even t>=2 the bound follows from t<=2(t-1), for odd t>=3 from t+1<=2(t-1), and t=1 with u>=1 or t=0 are immediate. Summing over the seven classes gives 6+o_total<=2(e-1)+2s_total, since the original grouped slot count is 6+e. Because o_total>=4, s_total>=6-e. These singleton bridge groups have totals n_i b_i on the one line; n_i is nonzero in F5, so their b_i lie on that line. If the b_i occupy six distinct projective directions, s_total<=1, whereas e=r<=4 requires s_total>=2. Contradiction.

This proves the claimed strengthened inequality in every aligned all-double case and the stated broader equality-structure result. In an aligned all-double compression the six distinct directions follow from A44's independent uniform theorem: there are at most six label directions, and its theorem forces at least six. No further rank-four classification is assumed.

## Verification scope

The eight local declarations in [SignedCubeFive77.lean](../sims/SignedCubeFive77.lean) check the exact five-cube arithmetic, all four integer congruence branches, the per-class merge inequality, its list summation, and the aligned contradiction. Lean 4.36.0-rc2 accepted them with only standard propext, Classical.choice, Quot.sound. The 45-survivor classification is exact C++ enumeration with explicit completeness argument above, not kernel formalized. Both local replay and compilation succeeded. The theorem is a uniform obstruction, not a proof of the entire family-B exclusion or a new counted original problem.
