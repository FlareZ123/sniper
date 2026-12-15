# Sharp rainbow complete-intersection stability for arbitrary finite alphabets

Agent 3, 2026-12-15. Complete author-level proof of the natural rainbow analogue of Ellis–Keller–Lifshitz Theorem 1.10, addressing Tian–Wu's review-manuscript Problem 1.6(d). Independent mathematical and publication-priority review pending. This extends the star-regime argument in [reverse-compression-rainbow-stability-agent3.md](reverse-compression-rainbow-stability-agent3.md).

## 1. Statement

Let t≥1, 0<ζ<1/4, ζ≤p≤1/2−ζ, n≥t. Let X_i be arbitrary finite probability spaces in which all atoms have mass ≤p and at least one atom has mass p. Write μ for their product law. A rainbow family A⊆∏X_i is t-intersecting if every two words agree in at least t coordinates. Define

    M(n,p,t)=max_{r≥0,t+2r≤n} Pr(Bin(t+2r,p)≥t+r).
    ρ=log(1−p)/log(p),  a=1/ρ=log_{1−p}(p)>1.

For K⊆[n], |K|=t+2r, with a choice c_i∈X_i for each i∈K, let

    R(K,c,r)={x: |{i∈K:x_i=c_i}|≥t+r}.

Then μ(A)≤M(n,p,t). There is C=C(t,ζ), independent of dimension, alphabets and atom masses, such that if ε=M−μ(A)≥0, there is some R=R(K,c,r) with

    μ(A\R)≤C ε^a,
    μ(A△R)≤ε+2C ε^a.

For ε sufficiently small the size of K is bounded by a constant depending only on t,ζ. If p is in the strict AK optimal-r interval separated from its endpoints as in Ellis–Keller–Lifshitz Theorem 1.10, the corresponding r is obtained, provided t+2r≤n. Every chosen symbol then has mass p−O_{t,ζ}(ε). At ε=0, A is precisely a threshold R on maximal-mass symbols, after disregarding null atoms. For a fixed identical law with a unique largest atom, the chosen symbols are all that atom for small enough ε. The same holds for nonidentical laws with a uniform positive largest-to-second-largest gap, with the smallness threshold allowed to depend on this gap.

The estimates remain valid if agreement on a distinguished ignored symbol (e.g. zero) is not counted, provided that every counted atom has mass ≤p and each coordinate has a counted atom of mass p. A chosen symbol is then counted whenever ε is sufficiently small.

This is the sharp one-sided estimate, not the impossible superlinear symmetric-difference estimate. At p=1/2, classification by complete-intersection thresholds already fails at equality for t=1 (Section 7), so the strict range is essential, exactly as in the referenced Boolean Theorem 1.10.

## 2. Compression and the initial approximation

Order each X_i by nonincreasing mass, choosing a maximal-mass symbol 0_i. Compress a coordinate by replacing every fiber of size h by its h earliest symbols. Compression never decreases mass and preserves t-intersection: when two fibers' fixed coordinates agree in exactly t−1 places, all symbols of both nonempty fibers must coincide, hence both fibers are the same singleton; the compressed singleton is 0_i. When fixed coordinates agree in at least t places nothing needs checking, and when they agree in fewer than t−1 places both fibers cannot be nonempty. This also covers a fiber compared with itself when needed. Iterated compression terminates at a downset by decrease of the sum of indices of its words.

For a downset B, its zero-support collection F={ {i:x_i=0_i}:x∈B } is increasing and t-intersecting as a family of subsets. Indeed, for two words, zero all overlapping nonzero coordinates in the second word; the modified word stays in B and the number of matches with the first is exactly their original common zero count. Saturation by all words whose zero-support belongs to F preserves t-intersection and has mass μ_p(F)≥μ(B). Consequently the biased AK theorem gives μ(A)≤M, and every intermediate compressed family has mass ≥M−ε.

Use Ellis–Keller–Lifshitz, Theorem 1.10, on F, with relative deficit ε/M. There is an AK threshold F_{K,r} such that μ_p(F\F_{K,r})≤C_0(t,ζ)(ε/M)^a; the corresponding top-symbol rainbow threshold R satisfies μ(B\R)≤that bound. The case ε=0 follows by the biased AK equality statement or by applying stability to arbitrarily small positive deficits and using finiteness of the set of thresholds. At positive small ε, M≥p^t≥ζ^t, and thus the initial δ=μ(B\R)≤C_1(t,ζ)ε^a. Also μ(R)≥μ(B)−δ≥ζ^t/2 for sufficiently small ε. Chernoff's estimate gives

    μ(R)≤Pr(Bin(k,p)≥k/2)≤(2√(p(1−p)))^k,  k=|K|.

Hence k≤K_0(t,ζ), uniformly. For t=1, the majority threshold on 2r+1 coordinates has probability strictly decreasing in r at p<1/2: adding two coordinates changes the probability by Pr(Bin(2r+1,p)=r)·p(2p−1). Thus every r≥1 has mass at most 3p²−2p³, separated from p by p(1−p)(1−2p), uniformly on the compact p-interval. Since μ(R)≥M−ε−δ and M=p, for sufficiently small ε the initial r must be 0. Hence for t=1 the proof below uses only r=0, while for t≥2 all r are allowed. The chosen K,r will remain unchanged; only chosen labels are allowed to change in reversing compressions.

We use the following expansion inequality from the companion manuscript, which depends only on the common upper bound p for atom masses: if Y is any product of remaining coordinates, ν its product measure, and N(U)={y': there exists y∈U differing from y' in every coordinate}, then

    ν(N(U))≥ν(U)^ρ.                                                 (E)

This includes the empty-coordinate product: N(U) is empty or the singleton according as U is empty or not. Recall its proof: fiber compression can only increase U's mass and decrease its open mismatch boundary (union of complements of individual fibers, with singleton case minimized by the largest atom). Saturating the resulting downset preserves its boundary and increases mass. A saturated zero-support family F is increasing, and its boundary is the complement-image of F on supports. With maximal coordinate probabilities ≤p, monotone coupling reduces to μ_{1−p}(F)≥μ_p(F)^ρ. Induction on the number of coordinates, splitting the increasing family into nested sections with μ_p masses b≥a, gives the scalar inequality p x^ρ+(1−p)≥((1−p)x+p)^ρ for x=a/b∈[0,1]. It holds by endpoint equality and one change of derivative sign (positive to negative). This proves (E).

## 3. Uniform bootstrap for any near-optimal threshold

Let B be any t-intersecting family with μ(B)≥M−ε, let R=R(K,c,r), k≤K_0, m=t+r, and denote δ=μ(B\R), h=μ(R\B). Since R is t-intersecting, h≤ε+δ. Put b_i=μ_i(c_i)≤p. Suppose ε+δ is small. For each i∈K compare R's mass with the all-maximal-label threshold on K. Monotonicity in the Bernoulli parameters and the exact pivotal probability give

    M−μ(R) ≥ (p−b_i) Pr(Bin(k−1,p)=m−1).

Indeed raise all other parameters to p first, then raise b_i to p. But M−μ(R)≤ε+δ. On the compact parameter interval and finite set of k≤K_0 the pivotal probabilities have a positive lower bound. Hence all b_i≥p/2 when ε+δ is sufficiently small.

Partition words by their exact K-pattern x. If x is outside R, its set S of prescribed-label matches has size s≤m−1. Choose an m-set T⊆K minimizing |S∩T|, which is max(0,s+m−k)≤t−1. For a K-pattern z, require the prescribed symbol at every i∈T, and outside T require a symbol different from both the prescribed one and x_i (if identical exclude only one). These z are inside R and agree with x in at most t−1 K-coordinates. Their product mass is at least

    c=(p/2)^m (1−2p)^r>0.

This has a uniform positive lower bound over p in the compact interval and k≤K_0. Let U_x⊆Y be B's section at x on the remaining coordinates, and H_z=Y\B_z the hole at an inside pattern z. For each such z, N(U_x)⊆H_z by t-intersection. Since the integral of ν(H_z) over z∈R is h, there exists a permissible z with ν(H_z)≤h/c (finite conditional averaging). By (E),

    ν(U_x)≤(h/c)^a.

This is uniform in x, including patterns with tiny atoms. Integrating gives

    δ ≤ ((ε+δ)/c)^a,  or equivalently c δ^ρ≤ε+δ.                 (1)

Choose D=D(t,ζ)>0 so small that δ≤D and ε≤D guarantee b_i≥p/2 as above and δ≤(c/2)δ^ρ; this is possible uniformly because ρ is bounded strictly below 1. Then (1) implies

    δ≤(2ε/c)^a≤C_2(t,ζ) ε^a.                                    (2)

Thus the original small outside-mass bound is reset to the sharp scale at every reverse step, with no accumulation.

## 4. Robust reverse compression at a critical coordinate

Suppose B' is the compression of B at j, and R is close to B' with δ'=μ(B'\R)≤C_* ε^a, where C_*≥max(C_1,C_2). If j∉K, membership of a fiber in R is independent of j and compression only increases mass on outside fibers, so μ(B\R)≤δ'. Suppose j∈K. Write K'=K\{j}, |K'|=t+2r−1. On a K'-pattern with s prescribed matches, R accepts all j symbols if s≥m, none if s≤m−2, and only c_j if s=m−1. The first two cases remain of the same type after changing c_j; the total outside mass on the latter, fully rejected noncritical patterns cannot decrease under compression. Only critical patterns need study.

For each r-set D⊆K' (the coordinates not equal to their prescribed labels), let Ω_D be all K'-patterns whose omitted set is exactly D. Its product probability is

    w_D=∏_{i∉D} b_i ∏_{i∈D}(1−b_i)
        ≥(p/2)^{m−1}(1−p)^r.

Here products are over K'. The b_i≥p/2 follow from the previous section applied to B' and R, since ε+δ' is small. The hole of B' inside R is h'≤ε+δ'. At critical pattern u∈Ω_D, y∈Y, if the original j-fiber of B is empty, the compressed one is empty. Since the target inside fiber c_j has mass b_j≥p/2, the conditional probability of an empty original fiber, given Ω_D and random y, is ≤h'/(w_D b_j).

For each y define P_D(y)⊆X_j to be the union of original j-fibers over u∈Ω_D. Let e be the uniform bound

    e=(ε+δ')/[(p/2)^m (1−p)^r].

The set of y with P_D(y)=∅ has ν-mass ≤e. If D and E are disjoint r-sets, any two K'-patterns in Ω_D, Ω_E have exactly t−1 matches: their common prescribed coordinates are the complement of D∪E, and on D∪E exactly one pattern has the prescribed symbol. Hence for y,y' differing in every remaining coordinate, every symbol of P_D(y) and every symbol of P_E(y') must coincide when both sets are nonempty. (For r=0 take the sole set D=E=∅ and the same assertion; t−1 prescribed coordinates are fixed.)

In particular the multi-symbol y-set of D has all its mismatch neighbors in the empty y-set of E. Every D has a disjoint E, since |K'|≥2r, and (E) gives mass of that multi-symbol set ≤e^a≤e for e≤1. So T_D={y: |P_D(y)|=1} has mass ≥1−s with s=2e.

Partition T_D into classes T_{D,a} by the singleton symbol a. For adjacent D,E (disjoint), any collection of symbols L and masses u=ν(∪_{a∈L}T_{D,a}), v=ν(∪_{a∈L}T_{E,a}) satisfy

    u^ρ≤v+s,  v^ρ≤u+s.

Indeed, mismatch neighbors of the first union cannot belong to E's singleton classes with symbols outside L, and vice versa. Since z^ρ≥z, |u−v|≤s and u^ρ−u≤2s. Set

    η(ρ)=min_{1/4≤u≤3/4}(u^ρ−u)>0,
    κ(ρ)=2^(1−ρ)−1>0.

If s<1/4 and 2s<η, a partition without a class of mass ≥1/2 would yield a union of classes with mass in [1/4,3/4] by greedily adding classes, contradicting u^ρ−u≤2s. Choose a dominant class. Its complementary union has mass u≤1/2 and u^ρ−u≥κu, hence mass ≤2s/κ. Therefore its dominant symbol has class mass ≥1−s−2s/κ. For adjacent E, its mass in E's corresponding class is ≥(1−s−2s/κ)^ρ−s≥1−2s−2s/κ>1/2 for s sufficiently small. Thus adjacent critical patterns share the same unique dominant symbol.

The disjointness graph on r-sets of K' is connected for t≥2 and r≥1: two r-sets differing by one element have union size r+1 and a common disjoint r-set, since |K'|≥2r+1; the single-element-replacement graph is connected. The case r=0 has just one critical type. Consequently one symbol a* works for every D, with ν(T_{D,a*})≥1−(1+2/κ)s. No constants depend on the number or probability of the individual symbols.

Replace c_j by a* in R, obtaining R*. On critical patterns with y∈T_{D,a*}, all original B-fibers contain only a* or are empty, and thus contribute no outside mass. The other y have total mass at most (1+2/κ)s per critical type. The Ω_D are disjoint, their probabilities sum to ≤1, and the total outside mass on fully rejected noncritical patterns is ≤δ'. Thus

    μ(B\R*) ≤ δ' + (1+2/κ)2e = O_{t,ζ}(ε+δ').                 (3)

All thresholds remain t-intersecting because their accepted prescribed sets have size m in k=2m−t coordinates. The new δ in (3) is ≤D for small enough ε. Applying (2) to B,R* gives δ≤C_2 ε^a. This establishes robust reversal, even with tied largest probabilities, arbitrary tiny atoms and nonidentical alphabets. Unlike a mass-charge argument, no gap between atom weights is required.

## 5. Conclusion, null and ignored symbols, equality

Reverse the finite sequence of compressions. At every step the family mass remains ≥M−ε, K and r stay fixed, and the invariant δ≤C_*ε^a is preserved by Sections 3–4. All smallness requirements are uniform over t,ζ: finite k≤K_0, p in compact interval, ρ bounded inside (0,1), and ε^a=o(ε) uniformly. At larger ε choose any threshold and increase C so 1≤Cε^a uniformly. The symmetric difference bound follows from h≤ε+δ. At ε=0 the same argument applies by taking arbitrarily small positive upper bounds ε and finiteness, yielding equality B=R up to null atoms and every b_i=p by the pivotal probability. The statement about unique largest symbols follows from the estimate p−b_i≤(ε+δ)/Pr(Bin(k−1,p)=m−1).

For ignored zero symbols, split each such atom into finitely many dummy atoms of mass ≤p/3 (discard zero-mass atoms). Lift every word in all ways. Required counted matches persist, so the lifted family is ordinarily t-intersecting, with the same mass and maximum benchmark. The theorem's chosen labels have mass ≥p/2 at small deficit, hence cannot be dummy symbols; the resulting threshold depends only on the original counted labels and projects down with exactly the same outside mass. At larger deficits use an arbitrary counted-label threshold as above. This supplies the intended rainbow formulation.

## 6. Sharpness

Fix p<1/2, t, a finite positive atom law with largest atom p (all symbols counted is enough), and an r for which the threshold mass M_r is globally maximal. Such r exists by the Chernoff estimate. For n=k+ℓ, ℓ≥t, let R be the top-label threshold on k=t+2r coordinates, m=t+r, and U the event of prescribed top labels in all ℓ remaining coordinates. Define A as the union of:

* R with at least one top-label match on the ℓ remaining coordinates;
* words with exactly m−1 top-label matches on K, all of whose remaining ℓ coordinates are top labels.

Pairs within the first family share at least t prescribed matches in K; pairs within the second share ℓ≥t matches; cross pairs share at least t−1 prescribed K-matches and at least one remaining match. So A is t-intersecting. Writing d=Pr(Bin(k,p)=m−1)>0,

    δ=μ(A\R)=d p^ℓ,
    ε=M_r−μ(A)=M_r(1−p)^ℓ−d p^ℓ,
    δ∼d M_r^{-a} ε^a.

R is the closest threshold in one-sided distance for large ℓ. Indeed, any competing R' of mass below M_r/2 has outside distance bounded away from zero. All other thresholds have bounded junta size by Chernoff. If R' differs from R as a family, R\R' is nonempty because μ(R')≤M_r=μ(R), and its mass is at least the smallest positive atom probability to the power k+K_1, where K_1 is the uniform junta-size bound for μ(R')≥M_r/2. Since μ(R\A)→0, such competitors have positive uniform distance. Thus the power a cannot be increased, even for an identical fixed law. This extends the standard sharp Boolean construction to rainbow words.

## 7. Endpoint p=1/2

Already at t=1, with one counted symbol of probability 1/2 and the rest of the probability distributed among smaller atoms, consider the increasing zero-support family on four coordinates

    f(x)= (x_1 ∧ (x_2∨x_3∨x_4)) ∨ (x_2∧x_3∧x_4),

where x_i denotes matching the chosen top label. It is intersecting (sets in the first term contain 1 and at least one of 2,3,4; the second contains all 2,3,4), and self-dual under complementation, so has measure 1/2. This is maximal: the compression reduction of Section 2 remains valid at p=1/2, and an intersecting Boolean family contains at most one member of each complementary pair. Its lift is rainbow intersecting and uses all four coordinates essentially. It is not a threshold on 1+2r prescribed coordinates (every prescribed coordinate of a nondegenerate threshold is essential), even allowing non-top prescribed symbols. Thus at the endpoint exact classification by the stated AK thresholds fails. The referenced Boolean theorem itself imposes p≤1/2−ζ, so the theorem above matches the meaningful strict-range question and explains why simply including equality at the endpoint is impossible.

## References and scope

1. Anyuan Tian and Yaokun Wu, *Stability of Large Rainbow Intersecting Families with Product Measure*, SIAM J. Discrete Math. 39(2) (2025), 973–1012, DOI 10.1137/24M1634540. Problem 1.6(d) in publicly accessible review manuscript (lines 191–194) asks for rainbow generalization of the sharp Boolean complete-intersection stability. Published exact wording/numbering to be independently checked. Review manuscript: https://www.researchgate.net/publication/391568835_Stability_of_Large_Rainbow_Intersecting_Families_with_Product_Measure .
2. David Ellis, Nathan Keller, Noam Lifshitz, *The complete intersection theorem and the forbidden intersection problem*, Journal of the European Mathematical Society 26 (2024), 417–469, Theorems 1.9 and 1.10 (p. 9 of article PDF); https://ems.press/content/serial-article-files/47025 . The biased AK theorem and its sharp stability theorem are the only imported substantive results here. The expansion, general threshold bootstrap and Kneser-connected robust reverse compression are proved above.
3. [Star-regime companion proof](reverse-compression-rainbow-stability-agent3.md), Agent 3, 2026-12-15. Provides a direct proof for t=1 and p<1/2, including expansion, and addresses Tian–Wu (a)–(c).

The literal source question is open-ended; this proof supplies a dimension-free sharp one-sided estimate on exactly the parameter range of the cited Boolean theorem, and a negative endpoint example. Novelty and the full published problem statement remain for independent review. No numerical experiment is used as a proof step.
