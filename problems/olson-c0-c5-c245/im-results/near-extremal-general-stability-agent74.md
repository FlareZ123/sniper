# General near-extremal stability and exact hole rectangles (Agent 74, 2026-12-14)

**Status:** new author-level analytic companion theorem; independent mathematical reviews and inverse-literature priority clearance pending. Extends the [two-below-threshold theorem](near-extremal-two-deficit-agent74.md), first published at 32f35943cbf6cd777b0e0815814132af9b34a603 (original blob 36f3102586ada40965fa35aae8504e95025f0c67). No numerical search, no new registered-original count. External inputs: Kneser, Hall, Cauchy–Davenport, the rank-two Davenport constant, and Peng's elementary rank-two basis theorem (regular sequences of length 2p−1 in C_p² are bases). The structural method of [A82's full-boundary proof](../results/olson-complete-boundary-agent82.md) (blob 8b3d7dcd9297b681dd83da633723e9c1f5b1603b) is extended below with all changed estimates.

## Theorem

Let p≥5 be prime, n≥p², all prime divisors of n at least p, and 1≤d with 3d≤p. Put G=C_p⊕C_{pn} and L_d=pn+2p−3−d. A sequence is regular if each proper subgroup H contains at most |H|−1 of its occurrences; it is a basis if its nonempty subsequence sums cover G.

Every regular nonbasis of length L_d is, up to independent signs, obtained by d−1 elementary deletions or merges (replace two occurrences by their sum) from an extremal nonbasis of length pn+2p−4. Conversely every regular sequence obtained in this way is a nonbasis. The forward construction can keep all intermediate sequences regular and all merged terms nonzero.

Precisely, there are g of order pn, h outside ⟨g⟩, and 1≤q≤n−2 with ord(h)≥p(q+1), such that
\[
 A_*=p(n-q)+p-2,\qquad B_*=pq+p-2,\qquad
 q=1\ \text{or}\ ph=\pm pg.
\]
Choose the sign of h to make ph=pg when q≥2. Up to independent occurrence signs the sequence consists of positive multiples jg and jh and mixed terms a_i g+b_i h with nonzero integer coefficients a_i,b_i. Let A₀,B₀ be the sums of positive multipliers of the pure classes. The exact criterion is the given length and
\[
 D_g=A_*-A_0-\sum_i|a_i|\ge0,\quad
 D_h=B_*-B_0-\sum_i|b_i|\ge0.
\]
All pure multipliers are ≤d and mixed coefficient magnitudes ≤d−1. The missing set is a translate of a rectangle in g,h coordinates, of exact cardinality
\[
 \boxed{(D_g+1)(D_h+1)}.
\]
Consequently the possible hole counts are exactly (u+1)(v+1) for nonnegative integers u,v with u+v≤d−1; the maximum is floor((d+1)²/4), sharp by balanced deletions. The earlier theorem covers the extra p=5,d=2 case. The result does not assume the upper-bound theorem for the critical length.

## 1. Structural reduction

Write Σ₀ for sums including the empty sum, e(U)=|Σ₀(U)|−|U|−1, K=pG≅C_n, V=G/K≅F_p², L=L_d. Since L≥D(G)=pn+p−1, a nonbasis has Σ₀(S) proper. A nontrivial stabilizer of order h (p≤h≤pn) would give by Kneser in the quotient and regularity
\[
 |\Sigma_0(S)|\ge h(pn+2p-1-d-h)>p^2n
\]
(the concave quadratic is greater than p²n at both endpoints as d≤p−2). Thus every subsequence sumset is aperiodic, no term is zero, and e≥0 is monotone and superadditive.

Let H_i be the p+1 projective line preimages in V, P_i the nonkernel occurrences in H_i, a_i=|P_i|, Z the kernel occurrences and z=|Z|. Choose p²−1 nonkernel occurrences with at most p(p−1) per direction. Hall assigns them to p+1 blocks T_i of p−1 terms outside H_i (one direction sees p(p−1) slots; ≥2 directions see all slots). Σ₀(T_i) covers G/H_i by Cauchy–Davenport. Assign all Z to any one remainder U_i. Kneser gives
\[
 |\Sigma_0(S)|\ge p\sum_i(|U_i|+1+e(U_i))-p
 =p^2n-p(p-1)(p-2)-pd+p\sum_i e(U_i).
\]
Thus every admissible deletion satisfies ∑e(U_i)≤E=(p−1)(p−2)+d−1. Such deletions exist: initially there are ≥(p−1)n+2p−2−d nonkernel terms and ≥2p−2−d≥p−1 outside every line. If one direction exceeds cap select p(p−1) there and p−1 outside, else select any p²−1. After deletion at least (p−1)(n−p+1)−d>(p+1)(p−2) nonkernel terms remain. Pick p−1 such terms Y on a common line and allocate Z there. Coverage in H_i/K gives |Σ₀(ZY)|≥p(z+1), so (p−1)z≤E, hence z≤p−2 and
\[
 \sum_i a_i\ge pn+p-1-d. \tag{1}
\]

We use the elementary excess lemma: e(U)≥k implies a subsequence of ≤2k terms with excess≥k; if |U|≥2e(U)+2, there is a majority antipodal class ±u, all terms are ±j u with 1≤j≤e(U)+1, and after sign normalization their sums fill an interval of |U|+e(U)+1 consecutive multiples of u, strictly shorter than ord(u). Proof: heterogeneous antipodal pairs have excess one. Maximum disjoint such pairs is min(floor(|U|/2),|U|−M) for largest class size M (pair minorities to majority, or match opposite halves of contiguous class blocks, dropping one occurrence for odd length). If |U|>2k and there are fewer than k pairs, choose k majority copies and all ≤k−1 outliers. Unless an outlier is ±j u with 1≤j≤k, its translate of [0,k]u is disjoint, giving excess≥k. Otherwise sign normalization extends this interval by j for each outlier, never saturating the cyclic subgroup by aperiodicity. Protected test and U have equal excess ∑(j−1), proving the witness. Taking k=e(U)+1 with |U|≥2k proves the inverse assertion and the pure multiplier excess formula.

Set B₀=2(E+1)=2p²−6p+2d+4, h₀=B₀+p−1, T=pn/(p+2). For any a_i≥h₀, e(P_iZ)≤E by protecting a witness of ≤B₀ terms: there remain ≥p−1 eligible terms outside each line and total ≥pn+p−1−d−B₀≥p²−1. The capped deletion budget contradicts excess>E. Similarly if every line has ≥h₀ outside nonkernel occurrences, the global budget ∑ e(Q_i)≤E holds for any allocation Q_i of Z to a line: protect witnesses of total size≤B₀ and total excess E+1.

We show a cyclic H₀ has Σ₀(P₀Z) an interval of m>T consecutive multiples of a full-order g. If p∤n all H_i are cyclic; if p|n exactly one special line H_*≅C_p⊕C_n has exponent n, and all others cyclic. A nonkernel element on a cyclic line has full p-part of pn in its order; any smaller order is ≤T. By the individual bound and inverse lemma a_*≤max(h₀−1,n−2). We have T>p(p−2)+2, T>E+1, 2T>n, T>2p−1. If a cyclic line has a_i≥h₀ and a_i+1>T, its bound and inverse lemma suffice (majority nonkernel). Otherwise every line size≤max(h₀−1,n−2), so by (1) every line has ≥h₀ outside terms (2h₀<4p²≤pn; (p−1)n+p+1−d≥h₀). Use the global budget.

Let e_i=e(P_i). Some cyclic line satisfies a_i≥2e_i+2 and a_i+e_i+1>T: otherwise classify lines as bad (a_i≤2e_i+1) or small (a_i≤T−1), treating H_* separately if not bad. If all lines are cyclic or H_* is bad, total mass≤(p+1)(T−1) without a bad line or ≤2E+1+p(T−1) otherwise. Both are <pn+p−1−d, using 2T>2E+2−2p+d. If H_* not bad, a_*≤n−2; analogous bounds n−2+p(T−1) or n+2E−p+(p−1)T are also too small, using 2T>n and 3T−n>2p²−6p>2E−2p+1+d (3d≤p,p≥5). Contradiction. The selected P_i therefore has a full-order interval of length m₀>T. Adjoin Z individually; each growth≤E+1<m₀, so translates intersect and remain an interval, not the full cyclic group by aperiodicity. Relabel H₀=⟨g⟩. Put e=e(P₀Z), b=L−|P₀Z|, so
\[
 m=pn+2p-2-d-b+e,\quad m>T,\quad b\ge2p-1-d+e. \tag{2}
\]

Partition every outside direction into p-blocks and ≤p−1 remainder terms. If total initial remainder r₀<p−1 return any block (available by (2), since b≥p+1). Let Q blocks still extracted, R residual of length r=b−pQ, p−1≤r≤p(p−1). Every p-block has ≥p+1 sums projecting to its p-point line, so choose two equal-V sums with nonzero difference k_j∈K. A fixed translate of C=∑{0,k_j} is contained in the block sums.

A stabilizer of C of order≥p+2 gives translates of the long interval spaced by ≤T<m, filling H₀, and R covers all transverse residues, contradiction. A stabilizer of order p must be the unique J of K (p|n). Choose k_j outside J whenever the block has ≥p+1 sums modulo J (good blocks); bad blocks have exactly p sums modulo J. Putting any term last shows it stabilizes this p-point set because the other p−1 terms already cover the line. All bad terms thus lie in G[p²], proper of order p³; regularity allows at most p²−1 bad blocks. If Q_g good blocks, Kneser gives |C/J|≥Q_g+1. In H₀/J of order n starts are multiples of p. If n>p² and p|n then n≥p(p+2), hence m+pQ_g≥pn−p³−p²+4p−2−d≥n. For n=p² bad terms are on H_*, so p times their block count≤a_*≤h₀−1, giving m+pQ_g≥p³−3p²+8p−4−3d≥p². All quotient gaps ≤m, again filling H₀ after lifting. Thus C aperiodic, |C|≥Q+1.

The starts of Σ₀(P₀Z)+C have positive cyclic gaps divisible by p; maximum ≤pn−pQ=m+r−2p+2+d−e. A new point for arbitrary d is that **multiple uncovered intervals are impossible without strengthening m>T**. If k≥2 gaps exceed m and total uncovered mass is h, other gaps≥p imply
\[
 h\le pn-km-p(|C|-k)\le pn-2m-p(Q-1)
   =r-p+2+d-e-m<p.
\]
Here m>p(p−2)+2 and r≤p(p−1) give h<d−e≤p−2. If r≤2p−2 then h≤p+d−m<0, so r≥2p−1. No block returned (returned length≤2p−2), each residual direction count≤p−1, hence projected R is regular of length≥2p−1 and covers V by Peng. A missing target would force its residual fiber, with p projected values, into a translate of this set of size h<p, impossible.

Thus the uncovered set is a single nonempty interval, and a missing target forces a residual transverse fiber into an interval of D consecutive g-points with
\[
 1\le D\le r-2p+2+d-e,\quad r\ge2p-1-d+e,\quad D-1<n. \tag{3}
\]
This holds for every partition and every returned block choice.

## 2. Quantitative short-fiber concentration

**Lemma.** In C_{pn}⊕C_p with p≥5 prime, n≥p², let every subsequence sumset of R be aperiodic, all terms have nonzero transverse coordinate, and 2p−1≤r=|R|≤p(p−1). If one transverse fiber fits a horizontal arc of span ≤r−2p+2+λ with 0≤λ≤p−3 (span = number of points minus one), then some antipodal class has ≥r−λ occurrences.

Fix the trapped target y. Every disjoint final reserve of p−1 terms covers all transverse values, so every fiber of any subsequence disjoint from that reserve fits a translated arc of the same span. Denote the bound by D−1≤r−2p+2+λ<n. At most p−1 terms have order p: otherwise p such terms have ≥p+1 sums in G[p], two agreeing transversely and differing by a nonzero order-p horizontal element, at circular distance≥n, contradiction with a disjoint reserve.

Set t=r−2p+2≥1. Choose any t long-order terms as middle, reserving p−1 initial and p−1 final terms. Every prefix after the initial reserve and before the final reserve has full transverse coverage and each fiber fits a unique shortest arc of span s_y≤D−1<pn/2. For adjoining (x,b), in the common arc of F_y and x+F_{y−b}, denote lower/upper endpoint differences δ_y, ε_y. Then
\[
 s'_y-s_y=\max(0,\epsilon_y)+\max(0,-\delta_y),\quad
 \epsilon_y-\delta_y=s_{y-b}-s_y,\quad
 \sum_y\delta_y\equiv px\pmod{pn}.
\]
Thus ∑ε_y=∑δ_y=pj with integer j≡x mod n. Total span increases by at least p|j|≥p w, where w=dist_{C_n}(x,0). The weight w is positive for long-order terms and zero exactly for order-p terms. Since total span≤p(t+λ), every t-selection of long terms has total weight≤t+λ.

Normalize signs to x=w+nk, k∈F_p; these sign changes translate all sumsets and the trapped target. In particular w≤λ+1. If t>λ, total excess ∑_{w>0}(w−1) over all long terms≤λ, since otherwise at most λ+1 long terms witness excess>λ and extend to a t-selection. If t≤λ use individual bound instead.

For any p-selected terms P take a disjoint final reserve. Put τ=(k,b) for each term. Two subset sums of P agreeing transversely but differing in k-coordinate mod p would differ horizontally by δ+nΔk with Δk≠0 and |δ|≤weight(P). Circular distance≥n−|δ|>D−1: when t≤λ, |δ|≤p(λ+1)≤p(p−2) and D−1≤2λ≤2p−6; when t>λ, |δ|≤p+λ and D−1≤p²−3p+2+λ, so |δ|+D−1≤p²−4<n. Contradiction. Thus τ-subset sums of P have exactly one k per b, cardinality p. Removing any one term still covers all transverse residues, so the set is unchanged, and adjoining the removed term stabilizes it. Being a p-point set containing 0 invariant under a nonzero τ, it is a subgroup of order p. All τ terms of P lie in one line k=αb. Every pair lies in a P, hence one α works for all R. The automorphism (x,b)↦(x−nαb,b) preserves horizontal differences and makes R consist of (w_i,b_i), integer weights w_i≥0.

Write W=∑w_i. We have W<pn/2: for t>λ use W≤r+λ≤p²−3; for t≤λ use W≤(3p−5)(p−2)<p³/2. Thus ordinary horizontal min-max of the trapped fiber is≤D−1 (all subset weights in [0,W], so circular distance equals ordinary difference). Sort weights and let m=w_p be first after the p−1 smallest. At most p−1 zeros, so m≥1. Let W_low sum the p−1 smallest weights and Δ=∑|w_i−m|. This low reserve covers y and the complementary target (total transverse sum minus y), giving min≤W_low and max≥W−W_low. The sorted low, middle, high blocks have lengths p−1,t,p−1. Their mass difference gives
\[
 W-2W_{\rm low}=tm+\Delta,\qquad t(m-1)+\Delta\le\lambda .
\]
Thus all but at most Δ terms have weight m. Let a count weights below m, a≤Δ; M count weight-m terms.

If k disjoint pairs of weight-m terms have unequal transverse values and 2k≤p−1−a, choose a low reserve containing all below-m terms, these pairs, and enough other weight-m terms to reach p−1 (M≥r−Δ≥p+2). Restrict choices in each unequal pair to zero or one occurrence. Its allowed transverse set has size three; each singleton has size two. Cauchy–Davenport gives full transverse coverage, because 2k+(p−1−2k)=p−1. All such representations have weight≤W_low−km. Using this for y and complementary target gives tm+Δ+2km≤D−1≤t+λ. Put u=λ−t(m−1)−Δ≥0. If floor(u/(2m))+1 unequal pairs exist, their number k satisfies 2k≤u+2≤λ−Δ+2≤p−1−a, contradiction. Maximum disjoint unequal pairs among weight-m terms is therefore ≤floor(u/(2m)). By the pairing formula and floor(M/2)>floor(u/(2m)), some transverse value occurs ≥M−floor(u/(2m))≥r−Δ−u≥r−λ times among them. This exact class after sign normalization and shear is one original antipodal class. Lemma proved.

## 3. No capped residual; common returned-block direction

First e≤d−1. Otherwise (3) gives r≥2p−1 and D−1≤r−2p+1; at most p−1 order-p terms by the same reserve argument, and the basic middle cost above (each long term costs≥p) contradicts the span bound. Thus λ=d−1−e≥0, λ≤p−3. Apply the inverse lemma to P₀Z since |P₀Z|=m−e−1>T−d>2e+2. Its majority is nonkernel (z≤p−2) and all multipliers j≤e+1≤d<p also nonkernel. Hence z=0. After signs P₀ has total positive g-weight |P₀|+e and exactly that horizontal interval.

If no block returned and r≥2p−1, §2 forces one class of size≥r−λ>p−1, contrary to projective cap. If r≤2p−2, add k=2p−1−r horizontal copies of image(g) to projected R. From (3), k≤λ+1≤p−2, so the augmented length-2p−1 sequence is regular in V, yet its trapped fiber has at most D+k≤λ+2<p projected positions, contradicting Peng. Thus a block must return. Write
\[
 r_0=p-2-\kappa,\quad r=p+r_0,\quad
 0\le\kappa\le\lambda,\quad \eta=\lambda-\kappa.
\]
Now D−1≤η, r₀≥p−2−λ≥1.

Fix an initial partition. For each returned block in direction ℓ let s count fixed remainder occurrences outside ℓ. Every subset of these can be completed to the trapped target by a subset of the p returned terms, which cover the transverse group. Apply the linear functional on V vanishing on ℓ, nonzero on horizontal direction. Outside terms have nonzero value, so their subset sums give ≥min(p,s+1) functional values in a D-point interval. Thus s≤D−1≤η. Fixed r₀ remainder has ≥r₀−η=p−2−λ occurrences in ℓ, a strict majority of its r₀ terms because p>2d. The majority direction must be the same for every returned block. Consequently all blocks belong to one direction ℓ and all outside-H₀ terms except s≤η of them are on ℓ.

Let U be the entire sequence on ℓ. For any r₀+1 occurrences P of U choose a returned residual containing P and all the s outside-ℓ terms: there are p+r₀−s positions on ℓ in that residual, enough to hold P, and the rest of U can partition into p-blocks. The other p−1 residual terms are a disjoint reserve. Each fiber of Σ₀(P) lies in a translate of a D-point arc, D−1≤η<p. On ℓ two sums agreeing transversely have equal V-image, hence distinct such sums differ by a nonzero multiple of p in horizontal coordinates, impossible in an arc of span<p. So |Σ₀(P)|≤p, e(P)≤p−r₀−2=κ. If e(U)>κ, the short-witness lemma supplies a witness of ≤2(κ+1) terms; p≥3d≥3(κ+1) gives 2(κ+1)≤r₀+1, so enlarge it to P, contradiction. Hence e(U)=f≤κ. Since |U|≥p≥2κ+2, inverse lemma gives positive multiples jh after signs with total h-weight |U|+f and consecutive interval sumset. The remaining s occurrences k_i are outside both H₀ and ℓ.

## 4. Gap jump, alignment, missing rectangle

Let q≥1 be original block count, b=pq+r₀. Define A_*,B_* as in theorem. The actual pure totals are
\[
 A_0=|P_0|+e=A_*-\eta,\qquad
 B_0=|U|+f=B_*-\beta,\quad\beta=\kappa+s-f .
\]
Thus 0≤β≤λ, 0≤η≤λ. Since m=A₀+1>T>2p−1, q≤n−2. The h-line contains pq+p−2−κ−s≥pq+1 occurrences of multiples of h. Regularity in proper ⟨h⟩ and ord(h) divisible by p give ord(h)≥p(q+1). The q+1 starts i ph, 0≤i≤q, distinct, have maximum cyclic g-gap≤pn−pq=A_*−(p−2)<A₀+1. The q starts 0≤i≤q−1 have maximal gap G_q≤pn−p(q−1)=A_*+2, a multiple of p. If equality fails, G_q≤A_*+2−p<A₀+1 since η≤p−3.

Expand pure factors to g^{A₀}h^{B₀}, preserving interval sumsets. Index transverse fibers by h count j mod p, 0≤j≤p−1. Since β≤p−3, for j≤p−2−β there are q+1 starts shifted by jh and for larger j there are q starts. All fibers full unless G_q=A_*+2, necessary for S to miss any point. Then the other q−1 gaps equal p. If q≥2, writing ph=pd'g, the set {0,d',…,(q−1)d'} is a cyclic interval of q consecutive positions in C_n. Its translate by d' intersects it in q−1 points (q+1 starts distinct). A q-point cyclic interval loses min(d',n−d',q,n−q) under such a shift, by counting two possible overlap intervals after a cut. Since 2≤q≤n−2, d'=±1. Thus q=1 or ph=±pg. Choose sign of h to align ph=pg when q≥2, occurrence sign changes only translating sumsets.

With alignment, high transverse fibers have starts 0,p,…,p(q−1) (q=1 just zero), and length-(A₀+1) intervals overlap since m>p. Their union is [0,pn−2−η]g, leaving [−1−η,−1]g. Exactly j=p−1−β,…,p−1 have this gap. Hence the pure complement is
\[
 H=ph-\{1,\ldots,\eta+1\}g-\{1,\ldots,\beta+1\}h .
 \tag{4}
\]
Adding the s remaining terms replaces H by ∩_{I⊆[s]}(H+∑_{i∈I} k_i). A missing x means x−∑_{i∈I}k_i lies in H for every I. Choose injective coordinates H=c+[0,η]g+[0,β]h. The difference of coordinate pairs on an edge I→I∪{i} represents k_i as a_i g+b_i h with |a_i|≤η,|b_i|≤β. This representation is unique within bounds: transverse congruence fixes b_i mod p and 2β<p; then horizontal congruence fixes a_i mod pn and 2η<pn. Thus edge differences constant for each i and all cube vertices are ordinary integer subset sums in two coordinates. Coordinate spans are ∑|a_i|,∑|b_i|, giving
\[
 \sum_i|a_i|\le\eta,\qquad \sum_i|b_i|\le\beta .
\]
Coefficients nonzero since k_i lies outside both projective directions. This proves nonnegative deletion budgets.

Conversely under these bounds all translates of H by subset sums lie in a box of spans ≤2η,≤2β, injective by the same congruences. Their intersection is an ordinary rectangle with sides η+1−∑|a_i|=D_g+1 and β+1−∑|b_i|=D_h+1. Exact count and shape follow, with no modular wraparound.

Expanding each pure jg or jh into j corresponding copies and each mixed term into |a_i| signed copies of g and |b_i| signed copies of h uses at most A_*,B_* copies. The sequence g^{A_*}h^{B_*} is regular (g,h generate G, A_*≤pn−2,B_*≤ord(h)−2); alignment and (4) at zero deficits give one missing point. Delete unused copies and merge groups, total operations A_*+B_*−L=d−1. For regular intermediate sequences, perform deletions first, merge pure classes within each required group, then merge the two components of a mixed group. Intermediate pure coefficients have magnitude≤d<p, hence coprime to relevant orders; mixed coefficients are nonzero of magnitude<p. A subgroup containing a pure g or h multiple and a mixed term then contains both g and h: any nonzero coefficient of magnitude<p is coprime to pn (least prime factor≥p), and transverse coefficient nonzero. Mixed-only proper subgroups have ≤d−1<p occurrences; pure-only subgroups have multiplicities≤A_* or B_*. All intermediate sequences regular, merges nonzero.

For any sequence in the explicit criterion, its expansion cost (sum of pure j−1 and mixed |a_i|+|b_i|−1) plus D_g+D_h equals d−1. Thus all pure j≤d, mixed coefficients of magnitude≤d−1, A₀≥A_*−(d−1), B₀≥B_*−(d−1), and unit pure counts at least A_*−3(d−1), B_*−3(d−1), both exceed p since A_*≥3p−2,B_*≥2p−2,p≥3d. Other pure multipliers≤d, so adding them to initial unit interval extends without gaps. Pure sumsets exactly those in (4), and rectangle intersection gives nonempty holes. Regularity as above. Conversely any regular result of d−1 deletions/merges from an extremal nonbasis is nonbasis since its sumset is contained in the previous one at each operation; the extremal family used here is the one-below classification of A82 (q=n−1 representation exchanged to q=1). Since L≥D(G), Σ₀ equals nonempty sums. Finally all count products arise: choose q=1, delete u g and v h, and make d−1−u−v disjoint equal-g pair merges. This proves all assertions.

## 5. Evidence and limits

Sixteen strict Lean scalar lemmas in [OlsonStability74.lean](../sims/OlsonStability74.lean) pass Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true, checking span budgets, both torsion separation regimes, sorted median and pair-saving inequalities, cap contradiction, multiple-gap mass, small capped and returned-block arithmetic, short-witness capacity, gap jump, coordinate uniqueness and operation counts. Only propext, Quot.sound and (in two declarations) Classical.choice occur. Full group proof not formalized. New primary mathematics: quantitative concentration (r−λ multiplicity), multiple-gap rescue by Peng at n=p², arbitrary returned blocks giving global excess control for 3d≤p, and exact coordinate-rectangle intersection. Independent review should reconstruct these arguments and check Peng's exact elementary theorem. The p=5,d=2 extra case is covered by the earlier proof; deficits beyond p/3 remain open here. The original Olson threshold is still PRIORITY HOLD owing to unavailable earlier Talia manuscript. This is a companion extension, not a separately counted original solution; external inverse-literature priority not cleared.
