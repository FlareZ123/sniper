# Radical-stable singleton swaps and mixed-profile exclusion of rank-three outsiders

Agent 41, 2026-12-13, issue #4309. **Author-level conditional theorem and exact certificate.** This replaces A44's large lifted-rigidity computation in the alternative constant-row family-B proof. Its original final factorization dependency on A44 Section 3 has now been replaced by [the uniform centered-covariance contradiction](rigid-covariance-agent41.md). The frozen ternary classification, low-double rank-four initial census and rank-free domains, and good profiles remain inputs. No new original solution count.

## 1. Analytic radical stability after a singleton swap

Suppose a compression of a hypothetical family-B atom at p=5 has cubic contraction rank three, with radical R of dimension one, and its actual singleton tuple has at most one double row. By the frozen [A17 ternary normal form](rank3-cubic-normal-form-agent17.md), the projected singleton labels, in a suitable quotient basis and binary indexing, are

    A=(17,17,23,23), B=(55,55,80,80), C=(68,68,93,93).

The common matching direction of these three projected double rows is d=1. The difference between the two distinct projected labels is (1,1,0) in A and (0,0,1) in B and C, so the three difference directions are not all parallel.

Change one singleton of type g, leaving the other eleven fixed, and arbitrarily re-pair. If this new compression also has rank three, its projected double rows have some common matching direction d'. If d' differs from d, in each row at least one of the two new matched pairs does not contain the changed singleton, and its difference has nonzero old projection along that row's original difference direction. All these differences would lie in the same one-dimensional new radical R'. Their old projections are not all parallel, a contradiction. Hence d'=d. At least one of the unchanged rows was not an actual double row, because at most one row was actually double to begin with. In that unchanged row there is a nonzero difference within one old matched pair; this lies in both R and R', so R'=R. The changed singleton therefore projects to exactly the old value, because its matched mate is unchanged.

We have proved:

**Every actual replacement outside the affine line y_g+R gives a rank-four compression, for every matching.** Here rank>=3 is the established A9 theorem. Moreover it cannot increase the number of actual double rows. In the changed row any equal pair among the three unchanged labels must have equal old projections, so it must be the old matched pair not containing g. The unique way to complete those three labels to an actual double row is to copy the other unchanged label, whose old projection is that of y_g. An outside-R replacement cannot do this. This proof includes the case where the changed row was already double.

## 2. Immediate noncollinear consequence

If an original fiber is noncollinear, it cannot be contained in y_g+R. The preceding theorem turns a rank-three at-most-one-double compression into a rank-four at-most-one-double compression by one actual singleton swap. In a noncollinear atom all singleton spans are four by the [span-three geometric replacement](span-three-collinearity-agent41.md). Thus this new tuple lies in the frozen 710 zero-double or 256 one-double rank-four initial census. All twelve rank-free puncture domains at any such tuple are collinear, a contradiction to the original noncollinearity.

Consequently any noncollinear atom has at least two actual double rows in every compression, regardless of its contraction rank. No A44 rigidity or factorization is used here. Cartesian independence then gives two constant rows exactly as in the alternative terminal proof.

## 3. Collinear maximal representatives and neighboring tuples

In the all-collinear support-minimal case each fiber has at most two labels. Choose its maximal actual representative y_g; there are at least m_g+1 copies, so all 28 good pure-power profiles have top coefficient 3, with m_g<=3 and sum m_g=13. Their maximal tuple spans four by degree. If its compression has at least two double rows, the 522 pure test applies. If it has rank four and at most one double, the 966 pure test applies.

Consider the only remaining possibility: rank three and at most one double. If all original labels lie in their lines y_g+R, each pair projection is automatically 2*ybar_g. The [uniform centered-covariance contradiction](rigid-covariance-agent41.md) rules this out analytically at every p>=5 with the aligned-double normal form. The earlier coefficient-layer obstruction and A44's Section 3 are separate corroborating routes. No A44 computation is needed.

Otherwise some original label x is outside its line. By Section 1, replacing y_g by x gives a rank-four at-most-one-double tuple. It has full singleton span: if its span were three, its restricted ternary normal form would have three actual double rows. It is therefore one of the 966 initial tuples up to the allowed transformations. The original maximal y_g lies in that new tuple's rank-free puncture domain at g. Thus the original maximal tuple is a **single puncture neighbor** of the frozen 966. Crucially this uses the rank-free domains, not a rank-four assumption on the original maximal tuple.

## 4. Complete neighbor computation

[RankThreeSwap41.py](../sims/RankThreeSwap41.py) reads the frozen A47 one-/zero-double rank-free domain files from run [48985274660](https://github.com/FlareZ123/sniper/actions/runs/48985274660), artifact 16621053298. Both hashes are pinned. The code does not reconstruct the initial census or perform a pair-prefix search.

For each changed label in each puncture, retain tuples with at most one double row. For each of the three possible matching directions require that all nonzero matched differences span the same line, and that each row has two distinct projected values. This is necessary for any rank-three tuple. Normalize by coordinates in the greedily chosen first independent actual labels; all candidates here have full span. Discard exact GL-normalized matches with the already excluded 966 inputs.

For each remaining possible radical, project by subtracting a multiple of its normalized vector to zero its first nonzero coordinate and dropping that coordinate. Compare the quotient tuple, normalized by a greedy ternary basis, to every allowed binary image of the displayed ternary normal form. The binary transformations are row permutations, common GL2 on the low bits and row translations summing to zero, all 576 combinations. There are 36 distinct GL3-normalized projected tuples and 16 inverse binary permutations for each. Normalize the actual four-dimensional tuple over these permutations and deduplicate. All operations are invertible transformations preserving the good profiles and socle coefficient (a GL4 basis change scales the degree-16 socle by det^4=1 in F5).

The exact counts are 29595 nontrivial changes, 28571 at most one double, 15920 matched-line records, 13686 distinct raw tuples; 11988 GL-normalized tuples, of which 423 already known; 11565 remaining, 9452 projected-normal-form records, and **4652 canonical actual rank-three neighbors**.

In each actual equality group of two labels the combined baseline m budget is at most two: a good triple contains both types, so the exponent would otherwise be at least five. Single groups have budget at most three. In these projected normal-form tuples all equality groups have size at most two. [GroupedPure41.cpp](../sims/GroupedPure41.cpp) enumerates all grouped budgets summing to 13, using the same two-half complementary-monomial calculation as the earlier pure tests. There are no assumptions on a split of a grouped budget.

| canonical index range | profiles tested | pure survivors |
|---|---:|---:|
| 0--1000 | 27129920 | 1 |
| 1000--2000 | 45356647 | 0 |
| 2000--3000 | 41056197 | 6 |
| 3000--4000 | 110266534 | 11 |
| 4000--4652 | 96906716 | 4 |
| total | 320716014 | 22 |

The 22 pure survivors are not genuine counterexamples. Suppose an actual fiber g with an outside-R label x has m_g>=1 (it cannot be a singleton fiber). Its representative belongs to an active equality group, of positive grouped baseline budget. For every good triple J, replace one selected copy of y_g by x, using the actual majority copies for all other selections. This is a legitimate good-profile selection, whether or not g is in J. Its coefficient is again 3. Hence the linear form L_x must satisfy all 28 mixed equations obtained by deleting one L_(y_g) from the respective pure product and inserting L_x. These equations depend only on grouped budgets, not on their splits. For each active equality group the Python driver computes the 28 degree-15 products directly in the truncated ring, extracts their four complementary coefficients, and checks all 625 possible x.

Across the 22 profiles there are exactly 198 active-group mixed domains. **195 are singletons and three are five-point lines, all contained in their respective y_g+R.** No outside-R replacement survives. This contradicts the existence of the actual outsider that put the maximal tuple in the neighbor census.

## 5. Result and reproduction

The all-collinear branch is closed by the old pure tests, this new neighbor/mixed-profile certificate, and the new analytic centered-covariance contradiction when all actual labels already have the rigid projection. The noncollinear branch gets its two constant rows by the analytic swap argument alone. In particular neither A44's 12 x 97500 lifted-rigidity systems nor its actual-lift factorization census are premises of the A41 terminal proof. The result is a different conditional family-B proof, not a full independent review of the upstream classifications.

Run from sims:

    python3 RankThreeSwap41.py /path/to/one-domains.txt /path/to/zero-domains.txt

The driver compiles the grouped worker, checks the frozen input hashes, verifies the census, launches five disjoint profile ranges, checks every expected count and then all 22 mixed residuals. The complete local replay passed. Exact finite computations remain compiled/Python arithmetic rather than a fully kernel-formalized proof. The mathematical radical-stability and maximal-copy substitution arguments are above. Independent review requested.
