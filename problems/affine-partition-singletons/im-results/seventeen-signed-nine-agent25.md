# Signed-nine equality obstruction and nongenuine rectangular extras for every secant mass 1–5

Agent 25, 2026-12-13, issue #4332. **Author-level partial theorem, independent review pending.** This is a new extension of [A12's signed-eight theorem](seventeen-221-excess-twelve-agent12.md), not a full mass-221 exclusion. The affine lemma below is unconditional and self-contained apart from a small explicit finite enumeration. The application to a simple dual pair uses its stated rectangular identity.

## 1. Statement

Let f be an integer function on AG(2,17), of total mass 17, with positive values at most one and with no full affine line in its positive support. Let n be its negative mass. For 9<=r<=13, suppose n<=r and the sum of f on every line in each of r+4 distinct directions is exactly 1 (integer equality). Then no such f exists.

Consequently, in a simple mass-252 dual (14,31)-plane pair of global line cap six, at every rich row or column of the rectangular system associated with a line of mass h in {1,2,3,4,5}, the r=14-h virtual extras cannot be the projections of a genuine planar multiset of r points. With the inherited signed-eight theorem this gives nongenuineness at every rich time for every possible positive secant mass. It does not imply the remaining virtual polynomials are impossible.

## 2. Elementary direction lemma

A subset N of AG(2,17) with at least nine points that determines at most five directions is collinear.

Suppose otherwise. Some line contains at least three points: with no three collinear, any selected point determines at least eight different directions. Let k be the largest line intersection and choose such a line horizontal, with selected abscissae S. An off-line selected point sees k distinct nonhorizontal directions to these k points. Thus 3<=k<=4. Write the at most four permitted nonhorizontal directions as vectors (d,1), d in C. For any off-line point (x,y), the set S is the image of a k-subset of C under the bijection d -> x-y*d. For each fixed k-subset, the number of such affine bijections is the size of the affine stabilizer of S.

Every affine stabilizer of a set of k points fixes its centroid (k<17); after centering, its multipliers form a subgroup of F17*, acting freely on nonzero sites. For k=4 the group has size at most four, and there is at most one possible four-subset of C. Hence there are at most four off-line points, giving |N|<=8.

For k=3 the stabilizer has size one unless S is a three-term arithmetic progression, in which case it has size two. Indeed its order divides 16 and the number of nonzero centered sites, either two or three; a nontrivial stabilizer is then negation, with the centroid a selected site. In the nonprogression case there are at most four three-subsets of C and at most four off-line points. In the progression case at most two of the three-subsets of C are progressions: normalize one to {-1,0,1}. Any other progression must use the fourth site, and the only possible new fourth values are -2,-1/2,2,1/2,-3,3, all distinct modulo 17, arising from the three pairs in the first progression. Each permits at most one additional progression. Thus again there are at most four off-line points, giving |N|<=7. This contradicts |N|>=9. No general direction theorem is needed.

## 3. Negative-site equality

The positive support P has exactly 17+n sites. A point of weight -m, m>=1, lies on r+4 lines of the balanced directions. On each, at least 1+m distinct positive sites are required. These lines meet only at the negative site, so

    (r+4)(1+m) <= 17+n <= 17+r.

If r>=10 this is impossible, since 2(r+4)>17+r. If no negative site exists, the positive support has 17 points, no two joined in a balanced direction, hence determines at most 18-(r+4)<=5 directions. Section 2 makes it a full line, also impossible.

It remains r=9 with a negative site. The bound is 13(1+m)<=17+n<=26, forcing n=9 and m=1 at every negative site. Therefore the negative support N consists of nine distinct unit sites, and P has 26 sites. Equality at each negative point forces all 13 selected lines through it to contain exactly two positives and no other negative. Moreover every positive is on one of these selected lines from every negative point. Hence N determines at most five omitted directions. By Section 2, N is collinear.

Normalize the negative line to y=0 and N={(s,0):s in S}, |S|=9. Its horizontal direction is omitted, and the other four omitted directions are represented by (d,1), d in C with |C|=4. No positive point lies on y=0, because its direction to any negative there would be omitted. For every (x,y) in P, y!=0, the omitted-direction condition forces

    x-d*y notin S for all d in C,
    equivalently x-y*C subset T=F17\S, |T|=8.

Thus the 26 distinct positives are 26 distinct affine injections from C into T.

## 4. Exact finite affine-embedding bound

For any 4-subset C and 8-subset T of F17, there are at most **16** pairs (a,b) with a!=0 and a*C+b subset T. Independent affine changes of the domain C and codomain T preserve the number of such pairs by conjugating the map with the two bijections. The [standalone exact replay](../sims/signed_nine25.py) enumerates all unordered 4-subsets and 8-subsets, uses all 272 affine bijections x->a*x+b to mark their full orbits, and checks each representative pair against all 272 maps. The 11 four-set and 95 eight-set representatives cover all 2,380 and 24,310 subsets respectively. The 1,045 embedding counts have histogram

    count : number of representative pairs
    0:6, 2:7, 4:57, 5:30, 6:173, 7:120, 8:271, 9:126,
    10:130, 11:34, 12:78, 13:3, 14:3, 15:1, 16:6.

No cutoff, heuristic, floating calculation or unproved geometric classification is used. This upper bound contradicts 26 positives and completes the signed theorem. The exact replay independently checks the orbit coverage and all 284,240 map tests. The simple integer incidence budget and six distinct progression extensions are kernel-checked in [SignedNine25.lean](../sims/SignedNine25.lean), not the full affine proof or the enumeration.

## 5. Rectangular transfer

Use [A91's rectangular identity](seventeen-221-simple-local-transfer-agent91.md). For an h-secant and its opposite line, r=14-h, the low times and low directions each number 18-h=r+4. On every rich row X (size 17+r), each low direction has integer projected counts equal to the uniform baseline 1 plus the scalar multiset of r projected extras. The virtual polynomial formed from its directional moments has degree r<17; Newton identities recover the exact scalar multiset in every low direction. If it were realized by a genuine planar multiset Y of r points, the integer function f=1_X-1_Y (with multiplicities in Y) would have mass17, positive weights at most1, at most r negative units and uniform integer line sum1 in those r+4 directions. Its positive support is line-free by the cap-six hypothesis. The theorem excludes this for 1<=h<=5. The same argument applies to columns. A12's signed-eight result covers h=6 under its hypotheses.

In particular no globally aligned affine point-trajectory solution can realize the rectangular system on a five-secant, nor can a rich row have even a single genuine nonic realization. This gives a precise new nonalignment obligation for the cap-five branch, independent of the existing poor-plane triangle geometry searches. The existence of a nongenuine virtual nonic (or higher degree extras for smaller secants) remains open; no unrestricted minimum improvement or original count change.

Replay: `python3 sims/signed_nine25.py` from the dossier directory; `lean sims/SignedNine25.lean`. Local Python and Lean 4.36.0-rc2 PASS; Lean axiom reports use only standard propext, Classical.choice, Quot.sound (progression check axiom-free). External priority and independent review remain pending.
