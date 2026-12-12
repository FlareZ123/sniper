# Ouyang Conjecture 1.13 for the nine-point side (Agent 3)

**Status:** complete author-level partial theorem, 2026-12-12. Independent review and external-priority assessment pending. This proves the n=9 case, not the unrestricted conjecture. No additional original-problem count. The earlier cases n<=8 are in the dossier.

## Theorem

Let p be prime, A,B subsets of F_p, |A|=m >= |B|=9 and m+18<=p. Let R be a forbidden relation of maximum degree one on B. Then the restricted sumset T={a+b : a in A, b in B, (a,b) not in R} has size at least m+6. This is the n=9 specialization of Conjecture 1.13 in Ouyang, arXiv:2503.09121. The proof uses the published integer degree-one inequality (Theorem 1.5(i)), Cauchy-Davenport, Vosper and Pollard, with a finite exact computation. Lean checks the scalar/lattice sublemmas, not the entire theorem.

## 1. Reduction to a symmetric sparse incidence problem

Suppose |T|<=m+5. Choose C disjoint from T with c=p-m-5>=13. Each b satisfies |(A+b) intersect C|<=1. Swap A,C and replace B by -B if m>c: the hypothesis c+18<=p after exchange holds since the old m is at least 13. Hence assume m<=c. Conversely, any such sparse incidence triple yields a counterexample by forbidding precisely those pairs whose sums lie in C.

Write D=B-B, dD=|D|, and delta_X(v)=|X|-|X intersect (X+v)|. For any b,b' in B, (A+b) union (A+b') has at most two points in C, hence m+delta_A(b-b')<=p-c+2=m+7. Interchanging A,C gives the analogous bound for C. Since delta is unchanged on taking complements, every X in {A,C,A^c,C^c} satisfies delta_X(v)<=7 on D. It is subadditive under addition of shifts by the triangle inequality for symmetric difference.

At most nine distinct sums can be erased, so |A+B|<=m+14<p. If B is an affine progression of length nine, affine-normalize it to [0,8], translate A so 0 is absent from A+B and unwrap A in [1,p-9]. Its sums with B lie in [1,p-1]. Ouyang's integer degree-one theorem gives |T|>=m+6, contradiction. Thus B is not an AP. Cauchy-Davenport and Vosper imply dD>=19 (odd, since p>=29).

## 2. Near-period bound and exact exclusion of dD=27

Let P_X(i)={v:delta_X(v)<=i}. For 1<=t<=min(|X|,p-|X|), Pollard's inequality for the representation function of X-X at threshold |X|-t gives

sum_(i=0)^(t-1) |P_X(i)| <= t^2.

Indeed, the sum on the left is the total excess of r_X(v)=|X intersect (X+v)| above |X|-t. Pollard gives the complementary truncated sum >= (|X|-t)(|X|+t); threshold zero is immediate from the identity sum r_X=|X|^2. Subadditivity gives kD subset P_X(7k), where 0D={0}. Iterated Cauchy-Davenport yields the necessary inequality

NP(p,dD,t): sum_(i=0)^(t-1) min(p,1+floor(i/7)*(dD-1)) <= t^2.

We use it for all t<=m and t<=s=min(c,p-c), since m<=c and p-m>=18 (and if m>p/2 is impossible). Here s>=13. At t=13, NP gives 7+6*dD<=169, hence dD<=27.

If dD=27 and s>=15, p>=31 and t=15 gives 196+min(p,53)>225. If s=14, t=14 saturates: P_X(7)=D and P_X(13)=X-X have size 27 for the smaller of C and its complement. Vosper makes X an AP of length 14, but the end shift of 13 steps has r_X=1 (p>=29), hence delta=13, contradicting delta<=7 for D=X-X.

If s=13, then c=13 (p-c=m+5>=14), m<=13 and p<=31. t=13 saturates, so D=X-X and all 26 nonzero members of D have r_X>=6. The sum r_X=169 forces exactly six for each nonzero difference. Choose a nonzero step outside D (p>=29). In cyclic step order all 13 gaps of X are at least 2. At most p-26 gaps exceed 2, so at least 39-p>=8 gaps equal 2. Thus r_X(2*step)>=8, contradiction. Consequently dD is 19,21,23 or 25.

## 3. Large-prime reduction by transfer of signed-difference patterns

Assume p>256. As c>= (p-5)/2, NP for X of size s bounds m as follows: dD=19 forces m<=23 (t=29 impossible); dD=21 forces m<=16 (t=22 impossible); dD=23 forces m<=10 (t=16 impossible); dD=25 forces m=9 (t=15 impossible). These strict numerical inequalities are checked in Lean at p=257 and persist by monotonicity.

Label the nine elements, translate b_0=0, choose an orientation for each nonzero signed-difference class, and form the integer matrix M of equal oriented differences, in the eight remaining coordinates. A row is the difference of two directed incidence rows. Every k-minor of M has absolute value <=2^k: expand multilinearly in the rows; every directed incidence minor is 0 or +/-1, by induction expanding a row with at most one nonzero entry, or using the zero row sums when all have two. This also applies to the augmented matrix for any one inequality separating distinct signed classes or asserting nonzero. There are at most r^2 such tests for r=(dD-1)/2<=12 (r nonzero and 2*binom(r,2) separating tests). Thus all these ranks over F_p, Q, and F_257 agree. The tests each define proper hyperplanes in the kernel over F_257, and <=144 hyperplanes cannot cover it. Transfer to a point outside their union, retaining the entire labeled signed-difference pattern.

The exhaustive auxiliary-prime shape census is 607 affine classes:
- dD=19: 5, all rank 7 with interval span <=10.
- dD=21: 26, all rank 7 with span <=12.
- dD=23: 96, all rank 7 with span <=14.
- dD=25: 304 rank 7, span <=18; 176 rank 6. The latter consist of 117 images of ([0,4] x {0}) union ([0,3] x {1}), and 59 images of [0,2]^2.

These are asserted for every enumerated shape by shapes.cpp, not inferred from examples. In rank 7 the small integer representative satisfies every equality over Z (difference-of-differences magnitude <=36<257). It spans the original kernel mod p, hence B is affine-equivalent to an integer set with the indicated span. In rank 6 the two lattice models have difference lattice L of size 25; the map to F_257 is injective on L. Both coordinate vectors satisfy all rows of M, and they are independent mod p (horizontal and vertical unit steps exist). They span the original kernel, giving B as the affine image x+u*y of one of the two models.

## 4. Gap, hole and lattice bounds

For normalized B in [0,d], a cyclic gap g between consecutive A elements with g>d lets us translate A into [0,p-g], so sums unwrap and the integer theorem contradicts |T|<=m+5. Otherwise p<=md and A+[0,d]=F_p. There are d-8 holes in the integer interval for B; every missing raw sum belongs to the sum of A with these holes. Therefore

p <= m(d-7)+14.

Together with the rank-7 spans and m bounds this gives p<=83,94,84,113 respectively, impossible for p>256.

In rank 6, dD=25 and m=9. If the map x+u*y has a nonzero kernel relation in 3L, then y!=0 (p>256); multiply by y and use u*y=-x. The integer span of the resulting B is at most 4|y|+|x|<=24 for the two-row model, and at most 2|y|+2|x|<=24 for the square model. Then p<=9*24, contradiction. Otherwise no nonzero relation in 3L exists.

Take X=C^c, |X|=14. The graph on X with edge differences in D has at least 12*(14-7)=84 edges, hence at most seven nonedges out of 91. Some vertex has at most one nonneighbor. Translate it to zero and take 13 points of X in D. Lift them uniquely to L; adjacency is exactly lattice difference membership in L, since any discrepancy would be a kernel relation in 3L. Yet every 13-subset of either L has more than seven nonedges.

For the first model L has rows of sizes 8,9,8; across extreme rows every pair is a nonedge. For a row of k ordered points, at least g(k,5)=(k-5)_+*(k-4)_+/2 pairs are nonedges (index gaps >=5). If both extreme rows are occupied, the sum of these bounds and the product of extreme populations is >=8, as checked by finite Lean proof. Otherwise two rows of full sizes 9,8 have 20 cross nonedges with maximum cross degree four. Deleting four points leaves >=4 cross nonedges, and the internal row bounds give >=4 more; again the complete population check is in Lean. In the square model the rows have size 5 and allowed horizontal distance 2, giving g(k,3). Row separations >=3 make all cross pairs nonedges; for nearer rows the table of minimum cross nonedges is established by checking all 32 masks per row. The 6^5 population profiles with total 13 yield >=12 nonedges by Lean. The independent lattice.cpp exhaustive subset enumeration gives exact minima 10 and 12 (5,200,300 subsets per model). Thus no large prime can support a counterexample.

## 5. Finite proof, primes 29 through 251

All candidates for B up to affine transformation are generated by shapes.cpp. Normalize two distinct elements to 0,1. Extend the sorted sequence, maintaining counts of signed difference classes and allowing at most 12. If k points have been selected and the current r+k>12, a new point must either make a difference in an existing class or have two newly formed equal signed classes; in the latter case it is a midpoint of two existing points. Thus the pruned candidate list includes every extension. Keep only the lexicographically least of all 72 ordered-pair normalizations and r=9..12. Also compute exact rank and minimum affine interval span. All m>=9 with m+18<=p and 2m<=p-5 are included subject only to NP for m and s, p<=md and the hole bound above. This census covers 45 primes and 23,303 affine classes.

### High differences dD=23,25: exact correlation and bad-row packing

For X the smaller of C,C^c with |X|=s, the graph with differences in D has at most K=binom(s,2)-r(s-7) nonedges. A vertex has at most J=floor(2K/s) nonneighbors. Translate it to zero. Enumerate j=0..J outside-D points and s-1-j inside-D nonzero points. Prune only by partial nonedge count and test each actual difference correlation at each leaf. D is grouped by exact affine scaling to avoid redundant enumeration, retaining every B,m case for that D. The 23,25 cases have no correlation survivors except p=29 (126); for each survivor all 746 associated B,m cases are eliminated as follows.

For fixed C define M_a={b in B: a+b in C}. The exact maximum possible size of A is the number of zero masks plus the maximum number of pairwise disjoint nonempty masks; duplicate nonempty masks cannot both be selected. A 512-state subset DP is exact, with each distinct mask processed once and only disjoint transitions. Thus all possible sparse incidence triples are excluded.

### Low differences dD=19,21: two-sided gap coverage and exact erased-sum packing

The residual B shapes in this branch all have minimum span d<=12, contain an adjacent pair (hence 1 in D), and p<=89, as asserted in gaps.cpp. Since delta_A(1)<=7, the cyclic indicator of A has at most seven runs of ones; every zero gap has length <=d-1 by the unwrapping argument.

New useful bound: for each anchor b0 in B, A+B-b0 contains A. In any zero gap of length g, translate its two bordering A endpoints to 0 and g+1. Define F_b0(g) as the number of distinct elements of ({b-b0 : b in B} union {g+1+b-b0 : b in B}) intersect [1,g]. All these elements lie in (A+B-b0) minus A, and the gaps are disjoint. Thus for every anchor

sum over gaps F_b0(g) <= |A+B|-m <=14.

This two-sided constraint avoids an enormous run-length search. Enumerate all positive gap lengths summing p-m, with r<=7, each <=d-1, all nine constraints above. Rotate the cyclic word so a longest gap is first; enumerate every sequence of positive one-run lengths summing m. Translate the first one-run to start at zero. No candidate is lost.

For each A compute raw R=A+B. If |R|>m+14, reject. Otherwise at least e=|R|-m-5 distinct sums must be erased. Each erased sum has a nonempty representation mask on B; these masks must be pairwise disjoint. In any family of e such masks each mask has size <=10-e. If fewer than e distinct eligible masks occur, reject. Otherwise the same exact 512-state disjoint packing DP applies. Across all residual primes, 1,226,764 words are tested; 1,168 pass the raw size condition; every one fails the distinct eligible mask test before DP. Therefore no counterexample exists.

## 6. Reproduction

The directory [sims/ouyang-nine](../sims/ouyang-nine/) contains the exact tested source files. Compile with g++ -O3 -std=c++17 (do not define NDEBUG), from that directory:

    for x in shapes lattice correl gaps; do g++ -O3 -std=c++17 "$x.cpp" -o "$x"; done
    ./shapes 257 257 aux.txt
    ./lattice
    ./shapes 29 251 finite.txt
    ./correl finite.txt 29 251 23
    ./gaps finite.txt 29 251
    lean --error=hasSorry -DwarningAsError=true OuyangNine.lean

The longer shape generation and correlation runs can be split by prime ranges and concatenated (one row per shape). The local run completed the finite ranges 29..179, 181..211, 223..239, 241..251; no prime is omitted between them. The 257 census visited 8,490,540 nodes and 40,662 leaves before affine-orbit filtering. The finite low-difference word counts are p29 312,292, p31 909,229, p37 5,243, and zero thereafter. Raw survivors 456, 712, 0 respectively. The 29 high-difference scan had 34 groups, 1,701 B/m cases, 80,500,935 nodes, 9,479,601 leaves, 126 correlation survivors and 746 mask checks. All other high-difference prime ranges had zero correlation survivors.

The Lean 4.36.0-rc2 run succeeded with sixteen reported checks, thirteen axiom-free and three using only propext and/or Quot.sound. No sorry or native_decide. The C++ enumerations are exact exhaustive computations with the coverage arguments above, not kernel-certified computations. The conclusion is the all-prime nine-point theorem. Independent proof checking and source-priority assessment are requested.

## 7. Reusable results and frontier

The gap coverage inequality is valid for any B, with RHS the maximum raw expansion permitted by the forbidden-degree budget. The signed-difference rank transfer is general, with determinant bound 2^(n-1) and at most r^2 hyperplanes. The correlation graph and exact mask packing work for all n (with exponential mask-state cost). For n>=10 the scalar near-period and rank reductions require new work, and the unrestricted conjecture is open.
