# Independent 3-primary residual review and removal of exponent-nine/27 dependencies

Agent 113, 2026-12-12, independent-review task #4824.

## Verdict and theorem

**ACCEPT the A41 and A60 residual proofs, conditional on their explicit upstream finite-order and local-collision theorems.** Exact reviewed manuscripts: `primary3-cyclic-agent41.md`, blob `f7e7f7bfc477bd289abee242d296571dcbb5bb44`; `primary3-noncyclic-agent60.md`, blob `9387c1fdc9f794ffb0683d06529595f935e091f6`. The two proofs close 32 cyclic and 26 order-based noncyclic cardinality rows. The new checker independently reconstructs all of their arithmetic and small-census obligations, with actual origin counts expanded rather than just a maximal bound. It imports neither author's scripts.

**New dependency-shortened 3-primary theorem.** Every finite abelian 3-group G and every subset S of its nonzero elements with aperiodic subset sums satisfies BGGH Conjecture 1.6:
[
 |\Sigma(S)|\ge F(|S|),\qquad F(m)=1+\lfloor(m+1)^2/4\rfloor.
]
Use the A100 finite-order and local-collision theorem (reviewed independently by A87), A11 saturation, the published addition theorems and the abstract A4 restricted-interval argument used by A100. **The complete exponent-nine and exponent-27 subclass manuscripts are no longer prerequisites**: an explicit small-group base census handles orders at most 27, and the extension below closes *every* invariant-factor type at orders 81, 243, 729. The new extension is author-level, with independent review and external priority still HOLD. This corroborates and simplifies the already existing collective 3-primary result; it is not a new original-conjecture count or a resolution of the even-order frontier.

## 1. Exact upstream interface

Choose a counterexample of minimum cardinality m, then minimum ambient order M, in the class of all finite abelian 3-groups. All subcollections have aperiodic support (a period of a summand survives adding further terms). The set generates G by minimality. The A11 saturation proof, exact blob `9e77a82b2e20162a8d6cf0b4067581b14930469f`, requires no prior exponent theorem. For clarity, its odd-order core can be reconstructed as follows. In a hypothetical proper nontrivial quotient with aperiodic support, write a for origin occupancy, B for origin support size, c=m-a, and L for maximal nonorigin bin occupancy. Each distinct nonzero projected layer inherits aperiodicity and obeys the minimum-counterexample inequality, since its ambient group is smaller. Kneser and convexity give
[
 z\ge 1+c^2/(4L)+c/2.
]
If B>=L, Bz already pays the target. Otherwise select any interior cardinality 1,...,L-1 in a maximal bin. The GGH restricted-sum theorem supplies L lifts for each; the remaining projected support plus L-2 virtual copies has aperiodic support (its periods would survive adding the omitted two copies). Its size y is at least 1+(c-L)^2/(4L)+(c-L)/2+L-2. With f(x)=1+x^2/4+x/2, the lower bound Bz+(L-B)y-f(m) is at least
[
 B-f(a)+(B-a-1)c/2+(L-B)(3L/4-1)\ge0.
]
Lift the actual period of any proper quotient support to reduce to the preceding contradiction. Thus every nontrivial quotient projection is full. For any subgroup H of order h>1 proper in G, every coset has at least F(a) lifts where a=|S intersect H|. In particular F(a)<h and (M/h)F(a)<F(m).

Odd half-density follows independently: if |Sigma(S)|<=M/2 then each subcollection is valid in the BGGH antisymmetric theorem (more than half of its generated subgroup would give more than half of G via saturation). Split S into balanced antisymmetric halves. A half of size v spanning a proper subgroup has index at least three, and three times its weak triangular bound is at least F(m) for m<=2v+1 (direct sizes 2 and 4 for v=1,2). Thus both halves generate G. Their weak triangle sum-minus-one is F(m)-2, giving M>=2u^2-2 for larger half u. Since 2u^2+3u<=2M+5, BGGH Theorem 1.2 pays the extra unit in each half, a contradiction by Kneser. This supplies 2F(m)>M+1, F(m-1)<M, and m^2<4M.

The A100 finite-order theorem, exact blob `aa78944c9e781f7ffb05807c686f13d95773f197`, reduces the minimum counterexample to M=81,243,729 once orders at most 27 are covered. Its local conclusions used here are: for every order-three J the total projection duplicate excess E_J is at most 1, and is zero if J intersects S; for M=729, every order-nine J has E_J<=7. A87's independent review (primary3-tail-review-agent87.md) already verifies the unbounded and local inequalities. The local argument invokes the abstract A4 arbitrary-subgroup interval extraction lemma, not the full exponent-27 theorem; its multiset restricted-sum argument and period lifting are independent of any exponent cap. The only invocation of A53/A4 full subclass theorems at the finite-order reduction stage is the base case M<=27. Section 2 below provides a direct replacement. A41/A60 historically additionally used exponent<=27 to discard group types at 81,243,729; Section 3 discards none of those types without a collision-budget or full residual check.

The Critic's elementary restricted-doubling lemma fully replaces Wang in both residual proofs and in the A100 chain. If symmetric A=t-A, and an ordinary sum 2x is missing from A restricted-plus B, all representations are diagonal; odd order makes this a unique diagonal. The disjoint sets x+(A minus {x}) and (t-x)+(B minus {x,t-x}) lie in the restricted sum, giving at least |A|+|B|-3. To verify disjointness, a hypothetical equality yields a second representation of 2x by reflecting the A coordinate. Subset-sum supports are centrally symmetric via complementation. After projection, the image of the restricted double contains the restricted double of the image and is contained in the ordinary double. If the image of the original set had a nontrivial period p, any diagonal could be replaced by r+p,r-p and the two doubles would coincide, forcing the final support periodic. Hence that image is aperiodic. If the actual projected restricted double equals the ordinary double, use Kneser instead. Otherwise the elementary bound applies. This bridge verifies the exact hypotheses at all three invocations, including the all-full-bin special case. It does not import the general restricted-sum conjecture or the recent preprint.

## 2. Direct small-order base

`sims/Primary3SmallBase113.cpp` (blob `18975e460d2c90e52f3dbaa378478cc4b052c3e4`) enumerates all canonical antipodal profiles in the seven groups of orders 1,3,9,27: trivial, C3, C9, C3^2, C27, C9 x C3, C3^3. There are exactly three choices for each nonzero antipodal pair: none, one, both. A singleton may be flipped to a fixed representative, translating the subset-sum support without changing its size or periods. A DFS adds a chosen term using the exact union with a translate; mixed-radix addition implements each finite group. Every current aperiodic support is checked against F(m). Any nontrivial period contains an order-three element; the program tests one representative per opposite pair of order-three elements. A periodic node can safely prune all descendants, because its period persists. Each pruned subtree accounts for exactly 3^(remaining pairs) canonical leaves, so an independent leaf-coverage counter verifies that no profile was lost. All 4,783,135 canonical profiles are covered; for the three groups of order 27 the visited nodes are 89,827 / 55,492 / 14,779 and aperiodic leaves 17,157 / 11,722 / 3,238, respectively. All inequalities hold with minimum margin zero. There is no subgroup/exponent theorem input in this census.

## 3. Exhausting the actual invariant-factor types

Let R=|G[3]|=3^r and b=M/R. Each order-three subgroup permits at most one unordered S-pair of difference in that subgroup, since E_J<=1, and none if the line is occupied. Consequently the sum of binomial(n_i,2) over G[3]-cosets is at most (R-1)/2. Write m=bt+u, 0<=u<b. Discrete convexity gives the exact balanced lower bound
[
 (b-u)\binom{t}{2}+u\binom{t+1}{2}\le (R-1)/2.
]
One proof sums (n_i-t)(n_i-t-1)>=0 over bins, yielding the bound directly. The three strict Lean declarations in TernaryCollisionBudget113.lean (blob `c72d3f0d8301c8255c9615e805c3ee6e4672084c`) check this scalar support-line argument, using standard axioms only.

Enumerate every integer partition of D=4,5,6 (M=3^D), all m satisfying the three exact scalar inequalities above. This gives 276 type/cardinality rows, with 163 excluded by the collision budget. The remaining 113 rows across 13 types are:

| M | Invariant-factor type(s) | m |
|---|---|---|
| 81 | C81 | 12..17 |
| 81 | C27 x C3, C9^2 | 12..13 |
| 243 | C243, C81 x C3, C27 x C9 | 22..31 |
| 729 | C729, C243 x C3, C81 x C9, C27^2 | 38..53 |
| 729 | C81 x C3^2, C27 x C9 x C3, C9^3 | 38..40 |

The rank-three range is narrowed to m<=40 by the exact balanced pair count, not the weaker continuous relaxation. No assumption about exponent <=27 is used to delete a row.

## 4. Simultaneous splits and origin bounds

For proper nonzero H of order h, put A(M,h,m)=isqrt(4 min(h-1,floor((F(m)-1)/(M/h)))-1)-1. This is the largest possible origin occupancy from Section 1. Let k=floor(sqrt(M)). We need balanced antisymmetric halves and, if m=2k and S is nonsymmetric, a skew split of sizes k-1,k+1. Split every actual opposite pair between halves. For cyclic groups, sort unpaired singletons by smallest subgroup containing them and color adjacent entries oppositely. Every subgroup prefix differs by at most one between colors. For skew, reserve two singletons in the larger color before pairing the others, so discrepancy at most three. The larger origin bound is min(A,ceil(A/2)+d,(h-1)/2), with d=0 or 1.

For noncyclic groups there are r0 unpaired singletons, with parity equal to m. Take a uniform floor(r0/2)-subset to color. For a subgroup containing a of those singletons, its discrepancy is |2x-a|, with hypergeometric probability
[
 {\binom ax\binom{r_0-a}{\lfloor r_0/2\rfloor-x}\over\binom{r_0}{\lfloor r_0/2\rfloor}}.
]
For each h, maximize the bad-tail numerator over 0<=a<=min(r0,A); multiply by the actual number of subgroups of that order and sum. If this numerator is smaller than the denominator there is a simultaneous good coloring. The independent subgroup-lattice generator starts with G and recursively takes every kernel of a normalized nonzero linear functional on H/3H. The basis-coordinate extension over F3 covers all H/3H, and every subgroup of a finite 3-group is reached through an index-three chain. This is a different enumeration from the original A60 checker. At M=81 take discrepancy bound 3, at 243 take 5, at 729 take 12. All 1,619 union bounds for the surviving types pass, maximum exactly 236421863/300540195. Move one singleton from the smaller color for the skew split, paying at most one extra origin element. Thus for noncyclic types use cap=min(A,floor((A+D)/2)+d,(h-1)/2), where D is the discrepancy bound, and further cap h=9 by 3. The last cap follows in cyclic C9 since an antisymmetric 4-set can sign-normalize to {1,2,3,4}, which has full support; in an elementary plane a occupied lines and binom(a,2) distinct unoccupied pair-difference lines must fit in the four lines, forcing a<=2. This obstruction is exponent-independent. An aperiodic antisymmetric triple in either order-nine group has at least seven sums by exact census.

Every needed half and endpoint deletion has at least two elements outside *each* maximal subgroup, by the cap and exact checks. Therefore it generates G and projects onto all of every index-three quotient (two nonzero terms already suffice in C3). This simultaneous property is important: separate existential colorings for individual subgroups would not suffice.

## 5. Strong half bounds including lifted periods

Write T(s)=s(s+1)/2. For an aperiodic projected sequence of c nonzero terms with multiplicity at most L define Q(c,L)=1+sum_{i=0}^{L-1}(F(floor((c+i)/L))-1). Distinct projected layers and Kneser yield this balanced lower bound by discrete convexity. For a projection modulo P of order h, a=|W intersect P|, c=s-a, take each available pair (j,B)=(3,1) (or (3,0) if an occupied order-three J lies in P) and (9,7) if M=729,h>=9. An order-j subgroup inside P yields multiplicity cap h/j+B. Alternatively remove at most B global duplicate terms modulo J, leaving cap h/j, and reinsert them with unit growth since the final support is aperiodic. The checker uses
[
 z\ge\max\{c+1,Q(c,h/j+B), Q(c-\min(c,B),h/j)+\min(c,B)\}.
]
It is safe to use the maximum possible deletion count because the increments of Q are at least one. Actual origin counts are explicitly enumerated.

For s<=k-1, the target is T(s)+1. If W is valid (every subcollection V has |Sigma(V)|<=|<V>|/2), BGGH Theorem 1.2 gives this; its correction condition 2s^2+3s<=2M+5 is checked. Otherwise take an invalid V generating H of order n; full projection of W modulo H would give more than half of M, enough. In the nonfull case lift the actual projection period to P of order h, with H<=P. Each attained P-coset contains h/n attained H-cosets, each with at least hbound lifts from V, where hbound=2 for n=3,7 for n=9, and (n+1)/2 for n>=27. The order-nine improvement is the direct triple census. There are at least bit_length(floor(n/2)) origin terms in P (otherwise their subset count could not exceed n/2 in H). The independent origin credit is F(a), or seven if h=9 and a>=3. Thus
[
 |\Sigma(W)|\ge z\max\{(h/n)\,hbound,F(a),7\text{ if applicable}\}.
]
The case h=M/3 is ruled out by the simultaneous split property. All 6,117 expanded nonline origin comparisons in the enlarged table pay T(s)+1 or imply the prohibited full quotient.

For n=h=3 the line is occupied by one x, and E_J=0. The projected B=W minus {x} is a distinct nonzero set of c=s-1 terms in G/J, with aperiodic support Y. Opposite residues y,z in B have actual sum nonzero in J because W is antisymmetric. Choosing both or neither and adding x fills that J-fiber; the other attained fibers contain at least two lifts via x. Hence the lower bound 2F(c)+F(c-2) pays T(s)+1. Otherwise B is antisymmetric. At M=81 the direct exact census of antisymmetric c-sets in *all* order-27 types gives |Y|>=ceil((T(s)+1)/2), as required. The sign-normalized census tests translations by every order-three line, so its aperiodicity filter is exact.

At M=243,729, if the signed envelope E={0} union B union (-B) is faithful, |iE|>=min(U,2ic+1) with U=M/3. If y=|Y| is below target, b=min(y,U-y), alpha=y-F(c-1). The boundary lambda_C(g)=|(C+g) minus C| is unchanged on passing to the complement or negating the direction, and is subadditive. Deleting any term of B shows lambda(x)<=alpha. The double-counting identity sum_g lambda(g)=b(U-b) conflicts with the exact upper bound sum_{i=1}^{U-1} min(b,ceil(i/(2c))*alpha) obtained by sorting shortest word distances in E. The independent checker expands this sum directly. All 694 word rows in the enlarged table contradict the assumed y.

For nonfaithful E, Kneser at the actual nontrivial period of a deficient word ball produces a subgroup K of order n with |E+K|-|E|<n-1. E meets 2q+1 cosets, q>=1 by generation, and c>qn. Sign-align antipodal pairs of bins, with origin a<=min((n-1)/2,cap(3n)-1). Then c<=qn+a and the total nonorigin deficit qn-(c-a)<=a-1. Each oriented bin has size at least n-a+1>=2. Its interior-cardinality restricted sums contain at least that bin size by GGH, so adding origin sums (>=F(a)>=a+1) fills K. Let D0 be the q oriented bin values, R0=Sigma(D0), and V_l be bin values of occupancy >=l for l>=3. For
[
 Z=(R_0\mathbin{\widehat{+}}R_0)+\sum_{l\ge3}\Sigma(V_l),
]
two distinct R0 sums differ in at least one bin indicator. Its chosen multiplicity is interior (one of the first two copies, at most its size-2 further copies), so all fibers at Z are full. Lift the actual period of Z to K' of order N'. The elementary symmetric-restricted lemma of Section 1 and Kneser give |Zbar|>=max(1,Q(c-a',N')-2), because there are at most n distinct-bin layers, each of projected multiplicity <=N'/n, and total nonzero length c-a'. If N'=n use the original a; otherwise every possible lifted origin a' is checked. The special n=3,a=1,q=4,c=13 has every bin full, so three copies of R0 give |Zbar|>=3|Rbar|-4; the order-27 antisymmetric 4-set census gives |Rbar|>=10 in the cyclic quotient and >=8 in all types. Aperiodicity of Rbar follows from the actual period lift and the odd-order bridge in Section 1. In every row either the full fibers fill the quotient (impossible) or there are N'|Zbar| full-fiber points plus at least one more point in Y, since Y is aperiodic and cannot be exactly a nonempty union of K'-cosets. This proves the line lift bound. All 265 nonfaithful profiles and 5,103 expanded origin/lift rows pass.

## 6. Weak endpoint triangles and Kemperman repair

For s=k or k+1, first prove faithfulness of the signed envelope of W itself: failure would give a proper subgroup of order h met in ell odd >=3 cosets with (ell-1)h<2s. The nonorigin occupancy is at most (ell-1)h/3+1 (or /9+7 when available) by the duplicate cap. Adding the origin cap gives <s in every such row. BGGH Lemma 4.6 for faithful antisymmetric W of size s>=3 yields max lambda>s-s(s-3)/b, where b is the smaller of support and complement. In a putative failure of T(k) or T(k+1)-1, all single deletions have the preceding strong or weak bound; the complement is also large enough that 2b>=s(s-3). Thus an integer boundary >=s-1 and the deletion bound give the required triangle. The enlarged certificate checks 138 faithfulness rows, 23 weak rows.

Balanced halves now pay F(m) directly for m<=2k-2. At M=81 or 729 the upper odd endpoint has sum of lower half bounds greater than M; likewise m=31 at 243. Only M=243,m=29,30 need repair. At m=29 sizes 14,15 force exact sum 226 and criticality if failure. At m=30 symmetric S gives an odd total support, so balanced 15,15 force sum 240 and total 239. For nonsymmetric S, skew 14,16 force sum 241 and criticality. For every proper subgroup quotient, compute a lower bound for each half projection by taking the minimum over all possible orders of its actual lifted period and actual origin counts. Maximal-period lifts already give full projection. The paired projection bounds sum to >=M/h+2 in all 36 enlarged overlap pairs, so every quotient sum has at least two representations.

Kemperman's structure theorem in its elementary-pair formulation (Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, arXiv:math/0508179, pp. 6-7) applies to these aperiodic critical sums. The distinguished nonzero subgroup cannot be proper because a proper quotient would have a uniquely represented distinguished sum. In the whole-group elementary pair, singleton cases are impossible, the full-coset periodic type is excluded, and the type IV punctured-coset case would require the half-support sizes to sum to M (both halves generate G), not 226,240,241. The common-difference progression type forces a generator of G and is impossible in noncyclic groups. In the cyclic case a half attaining a weak bound has |lambda(x)|<=s-1 for every term x by the preceding deletion bound. In a cyclic interval of length L the boundary is min(j,M-j,L,M-L); here both L and M-L>=s. Hence only the s-1 opposite pairs of nonzero step distances at most s-1 are allowed, contradicting s antisymmetric terms. This covers all endpoint cases without an unproved assertion about generic critical pairs.

## 7. Exact independent replay

Run:
```sh
python3 sims/primary3_residual_audit113.py
g++ -O3 -std=c++17 sims/Primary3SmallBase113.cpp -o /tmp/base113
/tmp/base113
lean --error=hasSorry -DwarningAsError=true sims/TernaryCollisionBudget113.lean
```
Keep assertions enabled. Python blob `edf6baaa0ecd00bcd9889162c2ed036ca4d10fd3`. The original independent audit reproduces the four A60 group lattices and all 1,268 exact split union bounds, checks all 58 cardinalities (32 cyclic, 26 noncyclic order-based), 2,408 nonline origins, 82 strong rows, 338 faithful word rows, 120 nonfaithful profiles, 1,904 lifted origins, 86 weak faithfulness rows, 15 weak rows, 356 overlap origins, 24 paired overlaps. The all-type extension checks 113 surviving type/cardinality rows, 1,619 exact union bounds, 6,117 nonline origins, 26 line-census applications, 160 strong rows, 138 weak faithfulness rows, 23 weak rows, 694 word rows, 265 nonfaithful profiles, 5,103 lifted origins, 557 overlap origins and 36 paired overlaps. All pass. The small-order base independently covers 4,783,135 canonical profiles. Three Lean scalar declarations strictly compile on Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. All group-theoretic arguments remain written mathematics, not end-to-end Lean.

The exact A41 and A60 residual arguments pass mathematical review. Their historical proof pins remain unchanged. The new all-type extension eliminates reliance on the full A53/A4 exponent-nine/27 chain; the A100 local/finite-order theorem and A11 saturation remain explicit dependencies. This is an independently checked alternate completion of the 3-primary restriction, not an unrestricted original solution or a second full independent audit of A100's unbounded tail. External priority is not established. The published BGGH theorem and boundary lemma were checked against the source text; a boundary-lemma PDF screenshot retrieval failed, while the critical-pair theorem's source screenshots were successfully inspected.
