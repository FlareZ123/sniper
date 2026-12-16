# Two-below-threshold inverse theorem (Agent 74, 2026-12-14)

**Status:** new author-level analytic companion theorem; independent mathematical reviews and inverse-literature priority clearance pending. No new registered-original count. This extends the one-below-threshold inverse classification in [Agent 82's theorem](../results/extremal-nonbases-agent82.md) (blob 118c4bafc074c7f043298e19282a40b85f1be481). It uses the structural method of [A82's full boundary proof](../results/olson-complete-boundary-agent82.md) (blob 8b3d7dcd9297b681dd83da633723e9c1f5b1603b), with all changed constants proved below, and a strengthened fiber-span argument. The only external mathematical inputs are Kneser's theorem, Hall's marriage theorem, Cauchy–Davenport, the rank-two Davenport constant, and Peng's elementary rank-two basis theorem: a regular sequence of length 2p−1 in C_p^2 is a basis.

## Theorem

Let p≥5 be prime, n≥p², and every prime divisor of n be at least p. Put G=C_p⊕C_{pn} and L=pn+2p−5. A sequence is regular if each proper subgroup H contains at most |H|−1 of its occurrences. A basis is a sequence whose nonempty subsequence sums cover G.

Up to independent sign changes, the regular nonbases of length L are precisely the following five forms, for some full-order element g (order pn), h outside ⟨g⟩, and integer 1≤q≤n−2:
\[
 A=p(n-q)+p-2,\qquad B=pq+p-2,\qquad
 \operatorname{ord}(h)\ge p(q+1),
\]
\[
 g^{A-1}h^B,\quad
 g^Ah^{B-1},\quad
 g^{A-2}(2g)h^B,\quad
 g^Ah^{B-2}(2h),\quad
 g^{A-1}h^{B-1}(h\pm g).
\]
Here either q=1 or ph=±pg. Exponents denote repeated occurrences; parentheses denote a single occurrence. Equivalently, every such nonbasis is obtained, up to signs, by deleting one occurrence or merging two occurrences of a regular extremal nonbasis of length pn+2p−4. Conversely every such deletion or merge with nonzero merged term is a regular nonbasis. The deletion forms miss exactly two elements; the merge forms miss exactly one. This includes mixed and pure-power kernels. No assumption of the threshold theorem is needed to deduce this classification.

## 1. Structural reduction with the new length

Use Σ₀ for sums including the empty sum, and e(U)=|Σ₀(U)|−|U|−1. For a hypothetical regular nonbasis S of length L, D(G)=pn+p−1≤L, so 0 is a nonempty sum and Σ₀(S) is proper. If its stabilizer has order d>1, then p≤d≤pn and Kneser in the quotient and regularity give
\[
 |\Sigma_0(S)|\ge d(L-d+2)=d(pn+2p-3-d)>p^2n.
\]
The strict inequality follows by concavity on [p,pn], whose endpoint values are p²n+p(p−3) and pn(2p−3). Thus every subsequence sumset is aperiodic (a period survives addition of further sumsets). No term is zero. Kneser gives e≥0, monotonicity and superadditivity. A pair of different antipodal classes has excess one.

Write K=pG≅C_n, V=G/K≅F_p². Let H_i (0≤i≤p) be the preimages of its projective lines, P_i the nonkernel occurrences in H_i, a_i=|P_i|, and Z the kernel occurrences, z=|Z|. Choose p²−1 nonkernel occurrences with at most p(p−1) in any direction. Hall assigns them to p+1 disjoint blocks T_i of p−1 occurrences outside H_i: occurrences of one direction see p(p−1) eligible slots and occurrences of multiple directions see all slots. Cauchy–Davenport gives full transverse coverage by each T_i in G/H_i. Allocate all Z to any one line among the remainders U_i. Kneser then gives
\[
 |\Sigma_0(S)|\ge p\sum_i(|U_i|+1+e(U_i))-p
 =p^2n-p(p-1)(p-2)-2p+p\sum_i e(U_i).
\]
In particular the budget for every such admissible deletion is
\[
 \sum_i e(U_i)\le E=(p-1)(p-2)+1.
\]
Indeed the total nonkernel count is at least (p−1)n+2p−4, and outside each line there are at least 2p−4≥p−1 occurrences. If a direction exceeds the cap, choose p(p−1) there and p−1 outside; otherwise choose any p²−1. After deletion there remain at least (p−1)(n−p+1)−2>(p+1)(p−2) nonkernel occurrences, hence a line with at least p−1 remaining nonkernel terms Y. Allocate Z there: |Σ₀(ZY)|≥p(z+1) by coverage in H_i/K and aperiodicity of Σ₀(Z). Therefore (p−1)z≤E and z≤p−2. In particular
\[
 \sum_i a_i\ge pn+p-3. \tag{1}
\]

We use the following elementary excess lemma (Critic/A82 method). If e(U)≥k, some subsequence of at most 2k terms has excess≥k. Moreover if |U|≥2e(U)+2, all but at most e(U) occurrences are in one antipodal class ±u, and after sign normalization all terms are positive multiples j u with 1≤j≤e(U)+1, their sumset an interval of |U|+e(U)+1 consecutive multiples of u, strictly shorter than ord(u). For proof, the maximum number of disjoint heterogeneous pairs is min(floor(|U|/2),|U|−M) where M is largest class size: pair the minority with the majority when one class exceeds half, otherwise list contiguous class blocks and match opposite halves (drop one occurrence if odd, ensuring class sizes at most half the retained size). If there are k pairs, their union witnesses excess≥k by superadditivity. If |U|≤2k use U. Otherwise there are at least k majority terms and at most k−1 outliers. Choose k majority terms and all outliers. If this witness has excess<k, every outlier is ±j u, 1≤j≤k: otherwise the interval [0,k]u and its translate by that outlier are disjoint, giving excess≥k. The interval has k+1 distinct points, since saturation of ⟨u⟩ would be a nontrivial period. Each positive j u extends this interval by j without a gap; full saturation is impossible. The witness and original then have the same excess sum of (j−1) over outliers, a contradiction. This proves the short witness assertion. For |U|≥2e(U)+2 apply the same pairing and interval argument with k=e(U)+1; the k heterogeneous pairs are impossible, and the asserted structure follows.

Set B₀=2(E+1)=2p²−6p+8, h₀=B₀+p−1=2p²−5p+7, T=pn/(p+2). If a_i≥h₀ then e(P_i Z)≤E: otherwise protect a witness of at most B₀ occurrences. Among eligible nonkernel terms there are at least p−1 outside every line (outside H_i use 2p−4, outside others use a_i−B₀), and total at least pn+p−3−B₀≥p²−1. The capped deletion works, putting Z on line i, contradicting the budget. The same argument gives the global budget ∑ e(Q_i)≤E for any allocation Q_i of all Z to one line, whenever every line has at least h₀ outside nonkernel occurrences: choose protected short witnesses of total size≤B₀ with total excess E+1.

We next show there exists a cyclic H₀ whose sumset A₀=Σ₀(P₀Z) is an interval of m>T consecutive multiples of a full-order generator g. If p∤n all H_i are cyclic; if p|n exactly one special line H_*≅C_p⊕C_n has exponent n, and all others cyclic. A nonkernel term of a cyclic H_i has the full p-part of pn in its order; if the order is not pn it is ≤T. By the individual excess bound and excess lemma, a_*≤max(h₀−1,n−2) in the special case. We have T>p(p−2)+2, T>E+1, 2T>n and T>2p−1 for p≥5, n≥p².

If a cyclic line has a_i≥h₀ and a_i+1>T, the individual bound and inverse lemma already yield the desired generator interval, since the majority is nonkernel. Otherwise every line has size at most max(h₀−1,n−2). By (1), every line has at least h₀ outside terms (use 2h₀<4p²≤pn and (p−1)n+p−1≥h₀), so the global budget applies. Put e_i=e(P_i). Some cyclic line satisfies a_i≥2e_i+2 and a_i+e_i+1>T. Indeed, otherwise each cyclic line is either bad (a_i≤2e_i+1) or small (a_i≤T−1). If all lines are cyclic or the special line is bad, total mass is at most (p+1)(T−1) if no bad line and at most 2E+1+p(T−1) otherwise, both <pn+p−3. For the latter use 2T>2E−2p+4. If the special line is not bad, its size is ≤n−2 by the inverse lemma; total is at most n−2+p(T−1) or n+2E−p+(p−1)T, respectively, both <pn+p−3 using 2T>n and 3T−n>2p²−6p≥2E−2p+3. This contradicts (1). For the selected line, the inverse lemma for P_i gives a full-order interval of length m₀>T. Adjoin Z one term at a time: its growth at each step is ≤E+1<m₀, hence the translates of the current interval intersect, forming a longer interval or the full cyclic group, the latter excluded by aperiodicity. This proves the desired reduction.

Relabel this line H₀=⟨g⟩ and let e=e(P₀Z), b=L−|P₀Z|. Then
\[
 m=pn+2p-4-b+e,\quad m>T,\quad b\ge2p-3+e. \tag{2}
\]
Partition each other direction into disjoint p-blocks and a remainder of ≤p−1 terms. If total initial remainder r₀<p−1, return any one block (available by (2)). Let Q be the number of blocks still extracted, R the residual, and r=b−pQ, so p−1≤r≤p(p−1).

Each block has at least p+1 sums projecting to its p-point line, so pick two with the same V image and nonzero difference k_j∈K. A fixed translate of C=∑{0,k_j} is contained in the block sums. If C has a stabilizer of order≥p+2, its coset shifts by spacing at most T fill H₀ when added to A₀, and R covers all transverse residues, a contradiction. If the stabilizer has order p, necessarily p|n and it is the unique order-p subgroup J of K. Choose k_j outside J whenever the block has ≥p+1 sums mod J (good blocks); otherwise it has exactly p sums mod J. In the latter case putting any term last shows it stabilizes the p-point sumset mod J (the other p−1 terms cover the line already); hence all such bad terms are in G[p²], which is proper of order p³. There are at most p²−1 bad blocks. With Q_g good blocks, Kneser gives |C/J|≥Q_g+1. In H₀/J of order n, starts are spaced by multiples of p, and it suffices to show m+pQ_g≥n. If n>p², n≥p(p+2), and
\[
 m+pQ_g\ge pn-p^3-p^2+4p-4\ge n.
\]
If n=p², all bad terms are on H_*, so p times the number of bad blocks is ≤a_*≤h₀−1, giving m+pQ_g≥p³−3p²+8p−10≥p². In both cases the maximum gap in the quotient is ≤n−pQ_g≤m. This again fills H₀, a contradiction.

Thus C is aperiodic with |C|≥Q+1. Its starts in the cyclic g-coordinates have gaps multiples of p; their maximum is ≤pn−pQ=m+d with d=r−2p+4−e. If two gaps exceed m, summing gives pn≥2(m+1)+p(Q−1), hence m≤r−p+2−e≤p(p−2)+2<T, impossible. A₀+C thus misses at most one interval of length d. Any missing target of S forces a transverse fiber of Σ₀(R) into a translate of a cyclic interval of D consecutive g-points, where
\[
 1\le D\le r-2p+4-e,\qquad r\ge2p-3+e,\qquad D-1\le p^2-3p+3<n. \tag{3}
\]
This holds for every initial block partition and any returned block, with good block differences chosen as above.

## 2. Strengthened span cost and exclusion of large capped residuals

Split G=H₀⊕C_p using an order-p element outside H₀, and use coordinates (x,b) with g=(1,0); all residual terms have b≠0. Fix the trapped target fiber y. Every disjoint reserve of p−1 terms covers all transverse residues, so each fiber of any subsequence disjoint from that reserve embeds by translation into the trapped D-point interval.

Suppose r≥2p−1. At most p−1 terms can have order p: otherwise p such terms have ≥p+1 sums in G[p] by aperiodicity, two of which agree transversely and differ horizontally by a nonzero order-p element (distance≥n), impossible with a disjoint reserve. Choose initial and final reserves of size p−1 containing all order-p terms, leaving t=r−2p+2 long-order terms in the middle. Every prefix after the initial reserve and before the final reserve has all p fibers nonempty and each fits a short arc. For each fiber use its unique smallest cyclic containing arc, of span s_y≤D−1<pn/2; uniqueness follows from the unique complementary gap exceeding half the cycle. Adjoining (x,b) changes F_y into F_y∪(x+F_{y-b}). In the common lifted arc write δ_y, ε_y for the differences of lower and upper endpoints of the translated fiber relative to F_y. Then
\[
 s'_y-s_y=\max(0,\epsilon_y)+\max(0,-\delta_y),\qquad
 \epsilon_y-\delta_y=s_{y-b}-s_y.
\]
Hence ∑ε_y=∑δ_y and ∑δ_y≡px mod pn. Writing ∑δ_y=pj, j≡x mod n, yields the strengthened cost
\[
 \sum_y(s'_y-s_y)\ge p|j|\ge p\,\operatorname{dist}_{C_n}(x,0).
 \tag{4}
\]
Every long-order term thus costs at least p in the span potential, and the final potential is at most p(D−1)≤p(t+1−e). If e≥2, (3) implies r≥2p−1 and (4) is impossible. Therefore e≤1. Since |P₀Z|=m−e−1>T−2, the inverse excess lemma makes this factor a majority class ±g, possibly with one ±2g if e=1. The majority is nonkernel by z≤p−2, and ±2g is nonkernel too. Thus z=0. When e=0 all terms are ±g; when e=1 all but one ±g and that exception ±2g.

We exclude r≥2p−1 in a capped residual (no returned block; each direction count≤p−1). If e=1 all initial span is zero for every reserve choice with short-order terms kept out of the middle, since the t middle terms already cost pt. An initial reserve with singleton fibers has exactly p sums and excess zero; any heterogeneous pair in it would contradict that. Every pair of residual terms can be included in such an initial reserve (put remaining short terms in the final reserve); hence all R is one class, contradicting the cap.

If e=0, any long-order term can be placed in the middle, so its horizontal cost dist_{C_n}(x,0)≤2. If one costs two, put it in the middle and any pair of other occurrences in the initial reserve, accommodating all short terms in the two reserves. The full slack is used, so initial span is zero again. All but the distinguished term must be one class, also contradicting the cap. Consequently every long-order term has x≡±1 mod n. By individual sign changes normalize it to x=1+nk, k∈F_p; order-p terms have x=nk. Such sign changes translate all sumsets and merely change the trapped target.

Write τ=(k,b), w=1 for long order and w=0 for order p, so x=w+nk. For any p-subset P of residual occurrences, choose a disjoint final reserve. Two subset sums of P with equal b and different k have horizontal difference δ+nΔk, |δ|≤p, Δk≠0 mod p. Its circular distance is at least n−p>D−1 by (3), a contradiction. The τ-subset sums of P thus have exactly one k per b (all b occur), and size p. Removing any one term still covers all b; its sumset is therefore unchanged, hence invariant under translation by that term. All τ terms of P lie in the same subgroup of order p (the sumset contains 0 and is invariant under a nonzero τ). Every pair is in a p-subset, so a common slope k=αb holds for all R. The automorphism (x,b)↦(x−nαb,b) preserves g and makes all terms (w,b), w∈{0,1}. All fiber horizontal positions now are integers in [0,r], r<n≤pn/2; the ordinary max-min span of the target fiber is ≤D−1.

Let s be the number of short-order terms. A reserve of p−1 containing all s short terms covers any target with ≤p−1−s long terms. Applying this also to the complementary target (total transverse sum minus y) gives the trapped fiber a maximum at least r−p+1 and minimum at most p−1−s. Hence its span is at least t+s and s≤1.

If s=0 and the b's are not all identical, choose p−1 terms with unequal b. In C_p, any zero-sum-free sequence of length p−1 is constant: in every ordering its p prefix sums are distinct, and swapping adjacent unequal terms would change exactly one prefix sum while preserving the other p−1, impossible. Thus this selection has a nonempty zero-sum subsequence, so every target it represents (all targets) can be represented with ≤p−2 terms (if a representation uses all p−1, delete the zero sum). Both the target y and complementary target now have representatives of horizontal count ≤p−2, giving span≥t+2, impossible. All b must be identical, violating the cap.

If s=1, the minimum horizontal count of the target is exactly p−2 by the lower bound on its maximum. For every choice of p−2 long terms, adjoining the short term gives a reserve covering y, so every representation of y must use all p−2 long terms. Thus the transverse sums of every such selection belong to {y,y−b_short}. Two disjoint pairs of unequal b's among long terms would contradict this: select one from each pair and p−4 fixed other long terms, then Cauchy–Davenport gives at least three sums. With no two disjoint unequal pairs, all but at most one long term share the same b (the elementary pairing observation in §1). There are at least r−2>p−1 occurrences of that class, violating the cap. This completes the large-residual exclusion.

## 3. Small capped residuals and arbitrary returned blocks

If r=2p−2 and there is no returned block, project R to V and add one copy of the horizontal image of g. This is a regular length-2p−1 sequence in F_p² by the cap. Peng's rank-two elementary theorem makes it a basis, yet its y-fiber has at most three horizontal points (R was in ≤2 consecutive g-points by (3)), less than p. Contradiction.

If r=2p−3 then e=0, D=1. For every p−2 occurrences P of R the complementary p−1 reserve shows that every fiber of Σ₀(P) is a singleton or empty. Hence |Σ₀(P)|≤p, e(P)≤1. For p≥7 two disjoint heterogeneous pairs in R could be included in a P and contradict this. It follows that all but at most one term is in one antipodal class. For p=5 the same conclusion follows from the triple constraint. If a,b,c are in three distinct antipodal classes, {0,a,b,a+b} has four elements; adjoining c increases its size by at most one and by aperiodicity exactly one. On the cyclic c-orbits this implies a single run of four points (full orbits cannot occur since ord(c)≥5). The run contains 0, so a,b are each ±2c or ±3c (not ±c). If ord(c)=5 they have the same antipodal class; otherwise ord(c)≥7, distinct classes require one of each. After sign changes the four points have coordinates {0,2,3,5} on that cyclic orbit, which are not four consecutive points (gaps 2,1,2,ord(c)−5), contradiction. Thus at most two classes occur. If both are repeated, the triples (h,h,k) and (k,k,h) have excess≤1; the three-point interval {0,h,2h} meets its translate by k, implying k=±2h, and conversely h=±2k. This forces order 3 or 5, hence 5, and (h,h,±2h) fills its cyclic subgroup, a forbidden period. Therefore in p=5 also all but at most one term is a single antipodal class. For any p≥5 an exceptional term k must satisfy k=±2h by considering a P containing k and two majority terms. In particular the entire residual lies on one projective line, impossible under the cap.

The only possibilities are therefore returned-block residuals of length r=2p−3 or 2p−2, since a returned block gives r=p+r₀≤2p−2. In the latter case let ℓ be the direction containing the returned block. Any p−1 occurrences on ℓ have, using the remaining p−1 reserve, fibers in ≤2 consecutive points. Their projected V-values are identical at each fixed transverse value, so distinct same-fiber values differ by a nonzero multiple of p in horizontal coordinates, impossible in an arc of span≤1. They have exactly p sums (transverse coverage) and excess zero, so all terms on ℓ are one class ±h by arbitrary pair inclusion. In particular the p returned terms imply ord(h)>p by aperiodicity.

Normalize the ℓ terms to h. If s residual occurrences are outside ℓ, then there are c≥p copies of h; any subset of outside occurrences can be completed to the trapped target with at most p−1 copies of h. The linear functional on V vanishing on ℓ maps every outside occurrence to a nonzero value, so Cauchy–Davenport gives at least min(p,s+1) possible values within the trapped fiber. Thus s≤1 (s=0 when e=1, D=1). If s=1, c=2p−3, each of the two cases with or without the exceptional k must have a unique possible h-count in its congruence class mod p; otherwise two counts differing by p give nonzero ph∈K of circular distance≥p. The unique residues in [0,p−1] are p−2 and p−1; they are distinct since k has nonzero transverse coordinate. The two sums in the fiber differ by k±h, nonzero because k is off ℓ, and in the horizontal line, so k±h=±g. After signs the exception is h±g.

Now fix the initial partition. If r₀=p−3, returning any block gives a residual in one direction, and the same nonempty r₀ remainder is shared by every choice. Thus all outside occurrences are on one line. Any 2p−3 outside occurrences can be chosen as returned residual by partitioning the rest into p-blocks. The preceding small-residual result rules out two disjoint heterogeneous pairs globally, since these can be included in such a residual. All outside terms are therefore h up to signs with at most one exception 2h up to sign. If r₀=p−2, every returned block lies in one class, and the fixed remainder has ≥p−3 terms of that class, a strict majority of its p−2 occurrences. Hence all blocks have the same class; globally there is at most one exceptional term h±g, and none when e=1.

## 4. Gap computation and the exact five forms

In the first case b=pq+p−3, in the second b=pq+p−2, with q≥1 since a block was returned. Define A=p(n−q)+p−2 and B=pq+p−2. From (2) we have m≤A+1; if q≥n−1 this contradicts m>T>2p−1. Combining the preceding structure gives precisely the five displayed forms: e=1 forces the third; e=0 and r₀=p−3 give the second or fourth; e=0 and r₀=p−2 give the first or fifth.

Since the h direction is outside H₀, h has order divisible by p; at least B−2>pq occurrences of h and regularity give ord(h)≥p(q+1). The elements g,h generate G (H₀ is full cyclic and h projects nontrivially to G/H₀), and A≤pn−2, B≤ord(h)−2. Thus the corresponding sequence T₀=g^Ah^B is regular. Its q+1 distinct starts i ph, 0≤i≤q, are in K; their maximal cyclic gap in the g-coordinate is ≤pn−pq=A−(p−2). For the q starts 0≤i≤q−1, maximal gap G_q≤pn−p(q−1)=A+2 and is a multiple of p. If equality fails, G_q≤A+2−p<A. Index transverse fibers by the h count j mod p, 0≤j≤p−1. In T₀, all j≤p−2 have q+1 starts (shifted by jh) and are full after adding the g-interval of length A+1. Fiber j=p−1 has q starts; a hole exists precisely when G_q=A+2, giving exactly one missed point (all other gaps then equal p).

Deleting one g shortens the interval to A, creating exactly two holes in the short fiber if equality holds, and no holes otherwise. Deleting one h makes j=p−2 and j=p−1 both have q starts, each giving one hole if equality holds, none otherwise. Merging two equal copies into 2g or 2h preserves the corresponding interval of counts (the remaining copies are at least one), hence preserves the complete sumset. For the mixed form, with no exception selected there are q+1 starts for j≤p−3; selecting h±g supplies q+1 starts for j=p−2. These fibers are full even with length-A horizontal intervals. For j=p−1 the two choices give the same q starts shifted by ±g, and the union of the two length-A intervals is a translate of a length-(A+1) interval. This is exactly the same one-hole condition as for T₀. Consequently any of the five forms is a nonbasis exactly when T₀ is.

For q=1 the equality G_q=A+2 is automatic. For 2≤q≤n−2, write ph=pdg with d∈C_n. The q+1 starts are distinct; equality forces the q starts to form a cyclic interval of q consecutive positions in C_n. This interval and its translate by d intersect in exactly q−1 positions. An interval of q positions in C_n loses min(d,n−d,q,n−q) positions under translation by d represented in [0,n−1]; this follows by counting the two possible overlap intervals after cutting the circle. Since 2≤q≤n−2, loss one implies d=±1, precisely ph=±pg.

Conversely the stated parameters ensure regularity and the hole calculations for all five forms. For the merges within one class, its subgroup does not change since the order is odd; for the mixed merge any two of g,h,h±g generate G, so a proper subgroup contains at most one class and its multiplicity is allowed (the exception occurs once). The same calculations classify all one-below-threshold two-class extremals, as in A82; q=n−1, if represented with g full order, is equivalent to q=1 after exchanging the two full-order classes (ord(h)≥pn). Independent sign changes preserve regularity and translate Σ₀; since the length is at least D(G), Σ₀ equals the nonempty sumset throughout. This establishes the theorem.

## 5. Evidence and limits

[Lean scalar supplement](../sims/OlsonNear74.lean), run using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, passes eleven named lemmas (only standard axiom dependencies). It checks the integer residue cost, saturated span bounds, torsion separation, the short-term and cap inequalities, majority and gap bounds. It is not a formalization of the full group proof. The new analytic obligations for independent review are the capped residual exclusion in §2, the p=5 triple rigidity and arbitrary returned-block argument in §3, and the mixed-merge hole count. No finite-profile DP is used. The result is a structural companion extension; the registered critical threshold remains on PRIORITY HOLD, with the exact parameter quantifiers of the earlier Talia manuscript and its proof unavailable. Inverse-literature priority is also not yet established.
