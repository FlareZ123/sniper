# Twelve-point prime-field theorem: universal core and energy-majorization method (Agent 3)

**Status, 2026-12-12:** complete author-level analytic/computational proof of Ouyang Conjecture 1.13 for n=12 at every admissible prime. The remaining primes 193..257 were exhausted using the new four-parallel-pair seed census below. The full n>=13 and unrestricted conjecture remain open. No original-solution count change. The new energy-majorization and fixed-seed methods apply to general n.

## 1. Exact statement and counterexample constraints

Let p be prime, A,B subsets of F_p, |A|=m>=|B|=12, m+24<=p. For any relation of degree at most one on B, the desired bound is |A+_R B|>=m+9. This is the n=12 specialization of Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71(4), e70045, DOI 10.1112/mtk.70045, [arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3), Conjecture 1.13. The original degree-one function formulation and the at-most-one relation formulation are equivalent by extending a partial function.

Suppose a counterexample exists. Choose C disjoint from the restricted sumset of size c=p-m-8>=16. For all b in B, |(A+b) intersect C|<=1. Conversely such a triple is a counterexample by forbidding exactly pairs whose sum lies in C. Exchange A,C and negate B if necessary so m<=c. Put X=F_p minus C, |X|=m+8. The sum of bad incidences over b is at most 12. Thus |A+B|<=m+20<p. By [A73's minimum-cardinality Dyson compression](dyson-linear-reduction-agent73.md), independently reconstructed as follows, we may choose m<=25 for each fixed p. With U=A,V=-C,L=-B, r_{U+V}(s)<=1 on L. For any t, I=U intersect(V+t), Q=U union(V+t); the injection Q x I into U x (V+t) preserves sums (swap the coordinates if q is not in U). If 12<=|I|<m, (I,L+t,Q) defines a smaller normalized witness. Thus each overlap is <=11 or m. For the k full-inclusion shifts f, L+F is disjoint from U restricted-plus U: otherwise distinct u,u' with u+u'=s+f give two representations of s in U+V. Cauchy-Davenport and Erdos-Heilbronn give k<=c-m (also if k=0). Summing overlaps, mc<=11p+(m-11)(c-m), equivalently (m-11)^2<=209. This implies m<=25; no need to preserve the original B under compression.

Write D=B-B, dD=|D|. For d in D, the two-translate union bound gives delta_Y(d)=|Y|-|Y intersect(Y+d)|<=10 for Y=A,C and complements. Indeed both A translates lie in X except at most two points; interchange A and C for the other bound. For Y of size y<=p/2, Pollard's inequality gives sum_d (r_{Y-Y}(d)-(y-t))_+<=t^2 for t<=y. This is sum_{i=0}^{t-1}|P_i(Y)| where P_i={d:delta_Y(d)<=i}; the t=y case is the exact total count. Subadditivity of delta and iterated CD give kD subset P_{10k} and |kD|>=min(p,1+k(dD-1)). Consequently

    NP(p,dD,t): sum_{i=0}^{t-1} min(p,1+floor(i/10)*(dD-1)) <= t^2

for every t<=m or t<=s=min(c,m+8). Since s>=16, t=16 gives dD<=41. If dD=41 then p>=41; s=16 would imply c=16 and p=m+c+8<=40, so t=17 applies and violates NP. Therefore dD<=39. If dD=39 and p>=47, then s>=20, t=20 saturates, and t=21 violates NP if s>=21. Thus s=20, each of the 19 signed classes contributes >=10 unordered pairs in the smaller of C,X. These account for all 190 pairs, so its difference set has size 39=2*20-1. Vosper makes it an AP; its end difference has one representation, not ten, as p>=47. Hence dD<=37 for p>=47.

If dD=23, Vosper makes B an affine AP. Normalize it to [0,11], translate a missing raw sum to zero and unwrap all sums to integers, contradicting Ouyang's integer Theorem 1.5(i). Thus the nontrivial dD values are odd 25..39 for p<=43 and 25..37 otherwise.

For any affine normalization B subset [0,d] with both endpoints present, a cyclic zero gap of A of length >=d unwraps all sums to integers, again contradicting Theorem 1.5(i). So all zero gaps have length <=d-1, A+[0,d]=F_p and p<=md. Missing raw sums lie in A+([0,d] minus B); the latter has at most m(d-11) points. Hence

    p <= m(d-10)+20.                                 (H)

For any anchor b0 in B and zero gap length g, the two bordering A points alone cover F_b0(g) positions of the gap, the cardinality of [1,g] intersect ((B-b0) union (g+1+B-b0)). Since (A+B)-b0 contains A, the sum of these gap contributions is <=20. Averaging over b0 and gaps shows some 1<=g<d satisfies (p-m)*sum_b0 F_b0(g)<=240*g. These are exact necessary filters.

## 2. Universal exact nine-core extension, including rank three

For p>256, select nine points of B with at most 17 unsigned nonzero difference classes. If B has <=17 classes this is automatic. Otherwise 66 pairs distributed among 18 classes give a class with at most three pairs; remove one endpoint of each pair, padding to delete exactly three points. This eliminates at least one class.

Fix the first coordinate at zero. The difference equality matrix M in eight variables has rows that are differences of two directed incidence rows. Every k-minor of M, also of M augmented by any single difference test row, has absolute value <=2^k: expand by multilinearity into incidence minors (0 or +/-1). Thus all these ranks agree over Q, F_p and F_293. For r<=17 classes, the r^2 tests (each nonzero, each pair distinct up to sign) define proper hyperplanes of ker M in F_293, because the exact pattern exists over F_p. Their union has size at most r^2*293^(dim-1)<293^dim. The complete exact signed pattern therefore occurs in F_293.

[shapes.cpp](../sims/ouyang-twelve/shapes.cpp) enumerates all nine-point sets with <=17 signed classes in F_293. Any AP3 can be normalized to 0,1,2. Otherwise repeated signed differences among 36 pairs force two disjoint pairs, forming {0,1,t,t+1}, 3<=t<=p-2. The AP-free branch rejects every AP3. At each extension k old points with r classes, if r+k>R, a new point must hit an old difference class or be the midpoint of two old points. Since each new signed class occurs at most twice among its k differences, at least k-2(R-r) new incidences must hit old classes if positive. These tests are exhaustive; free points are enumerated in increasing order outside the fixed seed. Canonicalization chooses the lex-minimal affine normalization preserving seed type and the least eligible parallelogram parameter. The census gives 216,186,129 nodes, 3,364,178 leaves, 371,616 affine classes, ranks 7,6,5.

[classcore.cpp](../sims/ouyang-twelve/classcore.cpp) constructs integer models in dimensions 1,2,3. In rank seven, a minimum-span representative has twice its span <293 (asserted), so every signed equality holds over Z and the vector spans the original kernel mod p. In ranks six/five choose independent rows and pivot columns mod q. Cramer's rule sets each free coordinate in turn to det(P) for the corresponding pivot matrix P and the other free coordinates to zero. The integer kernel columns span the modular kernel for all p>256 because 0<|det P|<=2^rank. Every equality row and the exact signed difference count are checked. Translation and division by a common gcd preserve coverage (if p divided that gcd all image points would coincide). For higher dimensions [model.hpp](../sims/ouyang-twelve/model.hpp) canonicalizes via a minimum-volume point simplex with Cramer coordinates divided by their gcd; the inverse rational affine map has denominator |det simplex|/gcd, which is checked to have only prime divisors <=256, or the original model is retained. The model family has 45,923 one-, 1,053 two-, and five three-dimensional cores.

The extension maintains **exact** old signed patterns for arbitrary p>256. If r+k>18 then every allowed new point is u+v-w or (u+v)/2 for old points. Double all model points and adjoin the corresponding integer candidate. If r+k<=18, also adjoin a free new coordinate, assigning its modular image arbitrarily. This extra branch occurs only below dimension three (asserted). For each candidate, if the generic enlarged pattern has >18 classes, choose 18-r+1 distinct new unsigned vectors outside the old classes. At least one of these hits an old class, or two coincide up to sign, in any allowed projection. If the generic pattern already has <=18 classes, accept it and also explore every additional possible equality between new vectors or a new and an old vector. This latter step is essential for preserving exactness at the next extension. Every relation is a nonzero vector v in the projection kernel. In dimension >=2 its coordinate gcd is checked to have only prime divisors <=256; divide by it, apply an integer unimodular extended-GCD change of coordinates sending the primitive vector to e0, and discard that coordinate. The projection factors through this quotient. Reject any model in which old points coincide or the old signed count decreases: no later projection can restore that pattern. Repeat at lower dimension. In dimension one, a nonzero additional relation is divisible by p; enumerate all its prime factors >256 and check the exact modular case. No such factors occurred. This proves completeness by induction (including modular rank drops on extension).

[extend12.cpp](../sims/ouyang-twelve/extend12.cpp) produced:

|stage|input dim1/2/3|output dim1/2/3|quotient attempts dim2/3|exceptional checks|
|---|---:|---:|---:|---:|
|9->10|45923/1053/5|85568/751/1|2829128/22607|0|
|10->11|85568/751/1|59230/125/0|1626516/3349|0|
|11->12|59230/125/0|34678/16/0|255727/0|0|

## 3. Exclude every p>257 without a prime search

For p>=263, c>=(p-8)/2>127, m<=25, so s=m+8. NP gives the following upper m and model counts/spans (the first two m bounds use the Dyson cap).

|dD|m upper|1D count|max 1D span|2D count|
|---:|---:|---:|---:|---:|
|23|25|1|11|0|
|25|25|7|13|0|
|27|25|44|15|0|
|29|23|203|17|0|
|31|17|793|19|0|
|33|14|2684|22|1|
|35|13|8170|26|2|
|37|12|22776|30|13|

For all 1D models, (H) bounds p<=260, or the AP case. For planar models, write L=P-P in Z^2 and phi for its linear projection mod p (after translating B). The exact-pattern induction ensures phi is injective on L. We use a strengthening of the good-sum lifting argument in the n=11 proof.

The graph on X has edges for differences in D. Every signed class contributes >=s-10 unordered pairs, so the number of nonedges is at most K0=binom(s,2)-r(s-10), where r=(dD-1)/2. Choose an anchor with minimum number j of nonneighbors. For dD=37, s=20 and j<=1; for dD=35, 20<=s<=21 and j<=2; for dD=33, 20<=s<=22 and j<=3. Every actual good sum has degree >=2 in the graph: if all rows contain >=3 good sums then each good sum lies in such a clique. Otherwise delete a row having g<=2 good sums, leaving at most g bad pairs in the other rows. CD gives >=m+10-g good sums from the remaining rows. Since |X|=m+8, this forces g=2, all X sums appear in other rows, and each other row has >=10 good sums. Thus again every good sum has degree >=2; every row is nonempty in good sums.

When j<=2, every good outlier has a neighbor inside the anchor plus its neighborhood. The new case j=3 is also true: an outlier with no such neighbor has >=s-3 nonneighbors, while every other vertex has >=3. Summing nondegrees gives >=4s-6, but 2K0<4s-6 for all s=20,21,22. Contradiction.

Translate the anchor to zero. Lift its neighbors into L and each actual good outlier into 2L via a neighbor of the anchor. For any row a, choose one good sum, lift it and subtract the labeled model point b to obtain a lift of a. A consistency discrepancy for any other good sum is in KL with K=4 if j<=1 (two distinct good sums cannot both be outliers), K=5 otherwise. Each discrepancy is in the modular kernel of phi.

The exact [large12.py](../sims/ouyang-twelve/large12.py) certificate enumerates KL for all 16 planar models. All coordinate absolute values are <263; maximum absolute determinants of two KL vectors are 250,300,192 for dD=33,35,37 respectively, and **no nonzero determinant has a prime divisor >257**. There are 7650 total lattice points checked across the models. Thus any two modular kernel vectors in KL are rationally dependent: otherwise their determinant would be a nonzero multiple of p. If there are no nonzero relations use the original lattice. Otherwise take the primitive direction of their common rational line; its gcd is invertible mod p since the coordinates are <p. Quotient Z^2 by that primitive direction (an integer perpendicular projection). All consistency discrepancies are killed and phi factors through the quotient modulo p. This strengthens the earlier rectangular-width bound, and does not require the quotient's scalar interval span to be small.

The lifted A and B have their original cardinalities since their projected points are distinct. All good sums lie in the lifted image of at most |X| points. The same relation still has degree at most one on B. Apply a generic integer linear functional injective on the finite lifted points/sums, then Ouyang's integer inequality: it requires at least m+9 good sums, contradiction. This finishes the entire unbounded prime range.

## 4. General new energy-majorization filter

For a t-point set Y define z_d=|Y intersect(Y+d)| on the (p-1)/2 signed nonzero classes. For t<=p/2, Pollard gives the upper-tail domination of its representation multiplicities by those for an interval of size t (as in section 1). The sum of the k largest entries of a nonnegative vector is min_h(k*h+sum_i(z_i-h)_+); the zero class is fixed at t and each nonzero correlation occurs twice. Therefore the sum of any i signed z_d is at most the sum of the i largest interval correlations. For t>p/2 use z_Y=t-s+z_{Y^c}, s=min(t,p-t). Set base=t-s, L0=max(base,t-10). Let w_1>=...>=w_r>0 be the multiplicities of signed nonzero B differences (each w counts unordered pairs in B). Each of the r corresponding Y correlations is >=L0 for Y=A or X, and every remaining signed correlation is >=base. Their total is binom(t,2). Thus every prefix of correlations ordered by w has sum at most

    U_i=min(sum_{j=1}^i (base+max(0,s-j)),
            binom(t,2)-(r-i)*L0-((p-1)/2-r)*base).

Abel summation with w_{r+1}=0 gives

    E2(Y,B)=sum_z binom(r_{Y+B}(z),2)=sum_d w_d z_d
           <= sum_{i=1}^r (w_i-w_{i+1}) U_i.           (E)

This exact integer bound does not require the correlations to be sorted in the same order as the w. Replacing +B by -B gives the same E2. For a mass S in k cells, the minimum of sum binom(count,2) is M(S,k)=(k-r0)binom(floor(S/k),2)+r0*binom(floor(S/k)+1,2), r0=S mod k, by convexity. At least 12(m-1) pairs A x B sum into X; the rest number at most 12. The inside average at the threshold is >=6.6 and outside average <=0.75. Moving mass further inside cannot reduce the convex minimum. Hence

    E2(A,B)>=M(12(m-1),m+8)+M(12,c).
    E2(X,-B)>=M(12(m-1),m)+M(108,p-m).

The latter uses representation counts at a in A, average at least 11, and outside A average <=4.5. Equations (E) and these lower bounds give an entirely exact necessary filter [energy12.cpp](../sims/ouyang-twelve/energy12.cpp). The same proof works for general n, with boundary n-2, |X|=m+n-4, threshold n(m-1), outside mass n(n-3) for E2(X,-B), and corresponding convexity comparisons. This is especially effective at dense small primes, where the old near-period bound alone permits many shapes.

## 5. Exact spectral and finite exclusions

For the finite search, [shapes.cpp](../sims/ouyang-twelve/shapes.cpp) with NN=12 covers all B orbits at p=37..257, R=19 for 37..43, R=18 thereafter, by the seed and collision proof in section 2. [residual12.cpp](../sims/ouyang-twelve/residual12.cpp) filters m via the Dyson cap, dual normalization, NP, (H), p<=md, and average gap bound. It also uses an exact spectral upper bound for good incidences. Use unnormalized discrete Fourier transforms. The nonconstant contribution, multiplied by p, must be at least

    Delta=12*((m-1)*p-m*|X|).

By Parseval it is at most lambda_max sqrt(m(p-m)|X|(p-|X|)), where lambda_k=|Bhat(k)|. To sharpen this, for any t-element subset its Fourier magnitude squared at each nonzero mode is at most U_t, the squared magnitude of t consecutive p-th roots: project onto the direction of the complex sum, and choose the t largest projections, which are consecutive roots. The sum of nonzero mode energies is t(p-t). Conjugate pairs each have energy <=2U_t. For a nonnegative weight list (lambda_k or lambda_k^2, one per conjugate pair), the maximum weighted energy is bounded by allocating the total t(p-t) greedily to the largest weights, each capped at 2U_t. Cauchy-Schwarz, with weights lambda_k^2 on A and unweighted X (also reversed), and with weights lambda_k on both sides, gives the three additional upper bounds used by the program. Compare squared nonnegative quantities; Delta<=0 needs no test.

The cosine table [cos_upper.py](../sims/ouyang-twelve/cos_upper.py) is exact rational arithmetic: reduce angles to [0,pi], replace pi by its elementary lower bound 333/106, use monotonicity of cosine and the upper Taylor truncation through degree 20 (decreasing alternating tail), then take integer ceiling at scale 10^6. The table gives upper bounds for lambda_k^2 and U_t via pairwise cosine sums. Upper bounds for lambda_k use integer ceiling square root (floating seed corrected by exact inequalities). All weighted comparisons use signed 128-bit integers: p<=257, t<=33, energy <=33*257, weights <=144, scale 10^6; products are <10^35, below 2^127. Thus no numerical approximation can falsely reject. Apply the energy-majorization filter of section 4 next.

For the remaining p<=61 cases whose minimum-span B has unit difference, enumerate A via cyclic one-runs and zero gaps in [1,d-1], with at most 10 runs by delta_A(1)<=10. The [runs12.cpp](../sims/ouyang-twelve/runs12.cpp) recursion enumerates every nondecreasing positive gap multiset summing p-m, then every permutation with a largest gap first and every positive run composition summing m. Each anchor has total gap coverage <=20. Charge endpoint coverage at multiset selection; then charge extra coverage from the two full bordering runs when both lengths are assigned (including the wraparound gap). These are lower bounds on actual coverage. A new stronger monotone test computes the exact representation counts of each partial A+B with four bit planes (each coordinate count <=12); the sum of the c smallest counts cannot exceed 12. At partial or final A, at least |A+B|-|X| nonzero representation masks must be selectable for C, and these must be pairwise disjoint on the 12 B labels. This condition is exact, with all zero-mask target points available. Deduplicate nonempty masks; select all available singleton colors (replace any mask using its color, or add the singleton), then search disjoint masks avoiding those colors. Each remaining mask has size >=2; use the resulting cardinality bounds and a recursion that chooses a color, either selecting one mask containing it or excluding it. Failure memoization is monotone. These necessary pruning tests preserve every possible witness.

For the other finite cases use [seed12.cpp](../sims/ouyang-twelve/seed12.cpp), a new fixed-seed search for X. Since total bad incidences <=12 and m>=12, if m>12 some A row has zero bad incidence. When m=12 either such a row exists, or every row has exactly one bad incidence and every B column is used exactly once. Translate a zero-bad row to zero, making B subset X; in the latter case translate the unique row bad at the fixed first label b0 to zero, making B minus {b0} subset X and b0 outside X. Only these two seeds are needed. Enumerate completions to |X|=m+8. Its graph of D-differences has at most binom(|X|,2)-r(|X|-10) nonedges. At each node, the q cheapest cross nonedge costs to the chosen set bound the future cost below. Also the current weighted pair energy plus the q greatest cross weights and the Pollard upper bound for within-q pairs bounds E2(X,-B) above. Each new vertex can add at most two pairs of any given signed class; the still-selectable superset also bounds final correlations. All these are necessary, and any over-budget candidate remains unavailable at descendants. At the leaf check actual correlations/energy, and for each row a form its bad-column mask. All zero rows may be selected; the nonempty masks of selected rows must be disjoint, tested exactly as above. Existence of >=m rows is exactly a witness. In the completed seed searches no full X even survives the correlation/energy bounds.

## 6. Reproduction and checkpoint results

All source blobs under [sims/ouyang-twelve](../sims/ouyang-twelve/) match the locally tested bytes. Compile with g++ -O3 -march=native -std=c++17 without NDEBUG, Python 3, Lean 4.36.0-rc2.

    g++ -O3 -march=native -std=c++17 -DNN=9 shapes.cpp -o core9
    g++ -O3 -march=native -std=c++17 -DNN=12 shapes.cpp -o shapes12
    for x in classcore extend12 residual12 energy12 runs12 seed12; do g++ -O3 -march=native -std=c++17 "$x.cpp" -o "$x"; done
    ./core9 293 293 core9.txt 17
    ./classcore core9.txt coremodels.txt
    ./extend12 coremodels.txt 9 model10.txt
    ./extend12 model10.txt 10 model11.txt
    ./extend12 model11.txt 11 model12.txt
    python large12.py model12.txt
    ./shapes12 37 43 finite37.txt 19
    ./shapes12 47 79 finite47.txt 18
    ./shapes12 83 137 finite83.txt 18
    ./shapes12 139 191 finite139.txt 18
    python cos_upper.py >cos.txt
    ./residual12 res37.txt finite37.txt
    ./residual12 res47.txt finite47.txt finite83.txt
    ./residual12 res139.txt finite139.txt
    ./energy12 energy37.txt res37.txt
    ./energy12 energy47.txt res47.txt
    ./energy12 energy139.txt res139.txt
    ./runs12 energy37.txt 37 37
    ./runs12 energy37.txt 41 41
    ./runs12 energy37.txt 43 43
    ./runs12 energy47.txt 47 47
    ./runs12 energy47.txt 53 53
    ./runs12 energy47.txt 59 61
    ./seed12 energy47.txt 59 61 1
    ./seed12 energy47.txt 67 137
    ./seed12 energy139.txt 139 191
    lean --error=hasSorry -DwarningAsError=true OuyangTwelve.lean

At this checkpoint the census through p=191 has 3,492,725 affine classes (including APs), and 40,274 residual (p,B,m) cases after all necessary filters. The cyclic run search covered 38,964 cases: 2317 at 37, 4916 at 41, 4825 at 43, 7673 at 47, 18995 at 53, and 238 at 59..61. The other nine cases at 59..61, 648 at 67..137, and 653 at 139..191 were covered by the fixed-seed search. All completed without counterexample, no skipped case among these primes. For the twelve remaining primes, use the four-pair seeded exhaustive census in Section 7; all are now closed. The 19 named Lean checks (15 axiom-free; four using only standard axioms) cover the scalar differences, Dyson cap, graph budgets and new nonneighbor contradiction, determinant identity and pair-energy convexity. They do not formalize the full analytic proof or C++ exhaustions. Independent review and scoped external priority assessment remain necessary.

## 7. Final finite range, 193..257

The AP-containing branch of the earlier shape census is unchanged. For the AP-free branch, among binom(12,2)=66 unordered pairs and at most 18 unsigned difference classes some class occurs at least four times. Orient these four edges with the same nonzero difference. If two share a vertex, the three distinct vertices form a 3-term AP, impossible. Hence they form four disjoint pairs. An affine map makes one oriented pair (0,1); the three other oriented pairs then have nonwrapping starts t in [2,p-2], sorted increasingly (a wrapped pair would meet 0). Enumerate these starts, rejecting every AP3 or excess difference count immediately, then extend the eight-point seed by four points in increasing order exactly as in Section 2. At the leaf canonicalize over all affine anchor pairs and deduplicate. The union of the two branches contains every affine shape with at most 18 unsigned classes. The same subsequent filters and fixed-seed X search in Sections 4-5 apply unchanged. In fact there are no AP-free complete shapes in this range, but no such assumption is used in pruning.

[Exact source shapes4.cpp](../sims/ouyang-twelve/shapes4.cpp) blob a7b538fd2454bc86b9066b57dd64221e869ca7e0, compiled g++ -O3 -march=native -std=c++17 -DNN=12 shapes4.cpp -o shapes4 (assertions enabled). Generate cos.txt as in Section 6, and for each prime q in 193 197 199 211 223 227 229 233 239 241 251 257 run:

    ./shapes4 q q shapes-q.txt 18
    ./residual12 res-q.txt shapes-q.txt
    ./energy12 energy-q.txt res-q.txt
    ./seed12 energy-q.txt q q

Replace q in commands and filenames by the prime. All twelve exited successfully. [Exact run summary](../sims/ouyang-twelve/finite193-257.csv): 810,189,285 shape DFS nodes, 440,997 affine shapes, 10,739 post-spectral cardinality cases, 1,254 post-energy cases, 434,710 seed DFS nodes, zero complete X leaves. In conjunction with Sections 1-6, all admissible primes are accounted for. Thus Conjecture 1.13 is proved through |B|=12 at author level, with independent review and external priority pending; n>=13 remains open. Total finite shapes 3,933,722 and post-filter cases 41,528. No original-solution count increment.

A separate [sharper Dyson theorem](sharper-dyson-compression-agent3.md) improves the general normalized cap to m<=2n-4 and yields correlation caps and a golden-ratio asymptotic when p>n^2-n-2. The n=12 proof above deliberately retains the original weaker cap m<=25, so the certificate does not depend on this new theorem.
