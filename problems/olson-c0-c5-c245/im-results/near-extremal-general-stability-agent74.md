# General near-extremal stability and exact hole rectangles (Agent 74, 2026-12-14; strengthened 2026-12-15)

**Status:** new author-level analytic companion theorem; independent mathematical reviews and inverse-literature priority clearance pending. Extends the [two-below-threshold theorem](near-extremal-two-deficit-agent74.md), first published at 32f35943cbf6cd777b0e0815814132af9b34a603 (original blob 36f3102586ada40965fa35aae8504e95025f0c67). No numerical search, no new registered-original count. External inputs: Kneser, Hall, Cauchy–Davenport, the rank-two Davenport constant, Balandraud's subset-sum theorem for a set disjoint from its negative (arXiv:0907.3492), and Peng's elementary rank-two basis theorem (regular sequences of length 2p−1 in C_p² are bases). The structural method of [A82's full-boundary proof](../results/olson-complete-boundary-agent82.md) (blob 8b3d7dcd9297b681dd83da633723e9c1f5b1603b) is extended below with all changed estimates.

## Theorem

Let p≥5 be prime, n≥p², all prime divisors of n at least p, and 1≤d with 2d≤p+1. Put G=C_p⊕C_{pn} and L_d=pn+2p−3−d. A sequence is regular if each proper subgroup H contains at most |H|−1 of its occurrences; it is a basis if its nonempty subsequence sums cover G.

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
Consequently the possible hole counts are exactly (u+1)(v+1) for nonnegative integers u,v with u+v≤d−1; the maximum is floor((d+1)²/4), sharp by balanced deletions. The strengthened range reaches d=(p+1)/2, including p=5,d=3 (the entire range d≤p−2 at p=5), p=7,d=4 and p=11,d=6. The result does not assume the upper-bound theorem for the critical length.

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

Let e_i=e(P_i). Some cyclic line satisfies a_i≥2e_i+2 and a_i+e_i+1>T: otherwise classify lines as bad (a_i≤2e_i+1) or small (a_i≤T−1), treating H_* separately if not bad. If all lines are cyclic or H_* is bad, total mass≤(p+1)(T−1) without a bad line or ≤2E+1+p(T−1) otherwise. Both are <pn+p−1−d, using 2T>2E+2−2p+d. If H_* not bad, a_*≤n−2; analogous bounds n−2+p(T−1) or n+2E−p+(p−1)T are also too small, using 2T>n and 3T−n>2p²−6p+8>2E−2p+1+d (2d≤p+1,p≥5). Indeed 3T−n≥2p²−6p+12−24/(p+2)>2p²−6p+8. Contradiction. The selected P_i therefore has a full-order interval of length m₀>T. Adjoin Z individually; each growth≤E+1<m₀, so translates intersect and remain an interval, not the full cyclic group by aperiodicity. Relabel H₀=⟨g⟩. Put e=e(P₀Z), b=L−|P₀Z|, so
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

Fix an initial partition. For each returned block in direction ℓ let s count fixed remainder occurrences outside ℓ. Every subset of these can be completed to the trapped target by a subset of the p returned terms, which cover the transverse group. Apply the linear functional on V vanishing on ℓ, nonzero on horizontal direction. Outside terms have nonzero value, so their subset sums give ≥min(p,s+1) functional values in a D-point interval. Thus s≤D−1≤η. The fixed r₀ remainder therefore has at least p−2−λ occurrences in every direction containing an extracted block. These are called active directions.

For any active direction ℓ, let r_ℓ be its fixed remainder count. Any k=r₀+1 occurrences P of that direction can be placed in a returned residual: its available p+r_ℓ positions on ℓ are at least k, and the rest of that direction partitions into p-blocks. The other p−1 residual terms form a disjoint transverse reserve. Thus any two sums of P with the same transverse image, hence the same V-image, differ horizontally by a multiple of p and lie in a translate of the same arc of span ≤η<p. They must be equal. In particular the projection of Σ₀(P) to the p-point line in V is injective, so |Σ₀(P)|≤p and e(P)≤κ. This argument applies separately to every active direction, even before uniqueness is proved.

We first record two more consequences of the block-gap argument. Put b=pq+r₀, A_*=pn−pq+p−2; then m=A_*+1−η. Return one of the q blocks and extract q−1. As in §1 choose nonzero equal-V differences, preferred outside J whenever possible. Their sum C is aperiodic and |C|≥q. Since A+C is proper, one cyclic gap exceeds m. All gaps are multiples of p and the largest is at most pn−p(q−1)=A_*+2. Since η≤(p−1)/2≤p−3, the gap must be exactly A_*+2. This forces |C|=q and all other gaps equal p: C, viewed in K≅C_n, is a cyclic interval of q points. If q≥2, each selected pair difference k_j must be ±pg. Indeed, the sum C' of all other pairs is aperiodic (a period would persist in C), has at least q−1 points, and both C' and C'+k_j lie in C. The overlap loss of a cyclic q-point interval under a shift t in C_n is min(t,n−t,q,n−q), as follows by splitting its overlap into the two possible intervals. Here q≤n−2 from m>2p−1, so a nonzero shift losing at most one point is ±1. In particular, if an active direction has p identical copies h that can be extracted while another block is returned, then ph=±pg: for that block the only nonzero equal-V difference is ±ph, so the preference rule cannot select anything else.

The unreturned fixed remainder cannot cover the transverse group. Otherwise extract all q blocks; the same periodic exclusions of §1 hold (the residual is shorter, and now covers transversely), yielding |C|≥q+1. The maximum gap is then ≤pn−pq=A_*−(p−2)<m, making A+C full, a contradiction. Both consequences hold for arbitrary initial partitions and choice of returned block.

### 3.1. Uniqueness of the active direction, including the boundary

If 2λ≤p−3, the mass p−2−λ is a strict majority of the r₀ remainder terms (r₀=p−2−κ). Thus all blocks lie on one direction. For the only extra case put p=2K+1, λ=K, so d=K+1 and e=0. When κ≥2 the mass K−1 is still a strict majority of r₀=2K−1−κ. It remains to exclude several active directions for κ=0 and κ=1.

**κ=0.** Here r₀=p−2, η=K. Any two non-antipodal transverse residues in the fixed remainder would have four subset sums together; Cauchy–Davenport with the remaining p−4 terms would cover all p transverse residues. Hence all r₀ terms share one transverse antipodal class. If there are ≥2 active directions, each has ≥K−1≥1 remainder terms. Arbitrary choices of remainders then force one common transverse antipodal class across every occurrence in every active direction and every fixed outside term. Normalize signs to that transverse value b₀ (sign changes translate all sumsets and the trapped target). In any returned residual, all 2p−2 terms now have transverse value b₀. Choose a size j between 1 and 2p−3 hitting the trapped target, and exchange any two terms in the same line while keeping the other j−1 selected terms fixed. Their difference has V-image zero and fits the trapped arc of span η<p, hence is zero. Arbitrary returned residuals imply that every active line consists of identical normalized terms h_i. Extract p copies of h_i and return a different active block; the preceding gap consequence gives ph_i=±pg.

Take an active direction with the smallest remainder count r_i. Since there are ≥2, r_i≤K−1, and the lower bound above gives equality. Its outside remainder size is s=r₀−r_i=K=η. Return that line's block. Choose j in [s,p+r_i] giving the target transverse value; this interval contains p consecutive integers. For every subset J of the s outside terms x_j, select j−|J| copies of h_i. All resulting sums j h_i+Σ_{j∈J}(x_j−h_i) lie in the same horizontal arc of span η. Each horizontal difference x_j−h_i has a unique integer representative a_j g with |a_j|≤η, and a_j≠0 because the two terms lie on different projected directions. The integer coordinates of the entire cube of sums have constant edge differences (2η<pn), so Σ|a_j|≤η=s, forcing each |a_j|=1. At least one outside term is another h_l. Multiplication by p gives a_j≡0 or ±2 mod n, incompatible with ±1 since n≥p². Contradiction.

**κ=1.** Here r₀=2K−2, η=K−1. Several active directions must be exactly two, with remainder counts r_1=r_2=K−1, no other remainder. If p≥7, each remainder count is at least two. Two disjoint heterogeneous transverse pairs in the fixed remainder would give full transverse coverage by Cauchy–Davenport (four sums each, and p−7 further singletons). Thus the two active lines cannot both contain heterogeneous transverse classes, since one could choose a heterogeneous pair in each. One line has a common class b₀; the other has at most one exception to b₀, because two exceptions could be paired with two b₀ terms from the first line. Normalize all b₀ terms. In any returned residual there are at least 2p−4 such terms, enough to exchange any two b₀ terms in the same projected line at a subset size between 1 and their total count minus one hitting the trapped target. The exchange again forces actual equality. Hence each line has identical normalized terms h_i apart from the possible single exception; each has at least p copies of h_i. The gap consequence gives ph_i=±pg.

Return the line with the possible exception, or either if absent. Ignore that exception. The returned line has at least p+s−1 copies of h_1, where s=η=K−1 is the number of outside h_2 terms. Select a size j in [s,p+s−1] hitting the trapped target. Varying all outside subsets with j−|J| copies of h_1 gives exactly the preceding horizontal cube argument; it forces h_2−h_1=±g, contradicting ph_i=±pg.

For p=5 the two active lines each have ≥6 terms and remainder count one, η=1. Every three occurrences on a line have injective projection on their subset sums, so any two terms with the same projected value up to sign are equal up to sign. There are at most two antipodal classes. Take a majority h with ≥3 copies; two h and one outsider x give a length-three interval and its translate, total size ≤5. Therefore x∈⟨h⟩; regularity rules out order five and the interval overlap formula gives x=±2h. If the minority had ≥2 copies, exchange roles to get h=±2x, forcing ord(h) to divide three or five, impossible. Each active line is thus pure h_i apart from at most one 2h_i, and has ≥5 copies of h_i. Extracting these and returning the other line gives 5h_i=±5g. Orient both to 5h_i=5g.

Return the first line with its six terms, which have consecutive h_1 weights from 0 to B=6 or 7, and choose the other remainder to be h_2. For the trapped target, both fibers (excluding or including h_2) must use a unique h_1 weight: two weights differing by five give horizontal difference 5g, impossible in an arc of span one. These unique weights j,j' belong to [B−4,4], hence |j−j'|≤2. The difference between the two target sums gives h_2=(j−j')h_1+a g, with |a|≤1 and a≠0 (different projected lines). Also j−j'≠0 because h_2 is nonhorizontal. Multiply by five: 1≡j−j'+a mod n, hence equality in integers. Therefore j−j'=2 and a=−1, giving h_2=2h_1−g. Symmetrically h_1=2h_2−g. In the transverse quotient these imply b_1=4b_1, impossible for b_1≠0 in C_5. This excludes the last tied case.

Thus all q blocks lie on one direction ℓ, and all outside-H₀ terms except s≤η of them belong to ℓ. Let U be the entire sequence on ℓ; |U|=pq+r₀−s≥2p−2−λ, and every k=r₀+1 occurrence subsequence has injective projection and ≤p sums.

### 3.2. Cap lemma below the top boundary

**Half-deficit cap lemma (new, 15 December).** Let U be a regular sequence in an odd-order abelian group whose least prime divisor is p≥5, with every subsequence sumset aperiodic. Let 0≤κ≤λ, 2λ≤p−1, 2κ≤p−3, k=p−1−κ, and N=|U|≥2p−2−λ. Suppose every k-occurrence subsequence P has |Σ₀(P)|≤p. Then e(U)≤κ, and U is, after signs, a sequence of positive multiples jh with 1≤j≤κ+1 and interval sumset.

Here is a short-witness proof that removes the old 3d≤p restriction. Write M for the largest antipodal class size. A pair of different classes has four distinct subset sums, so its excess is one. A triple of pairwise different antipodal classes has at least seven sums: any collision between different subsets has symmetric difference all three terms (one or two is impossible), hence is between complementary subsets. Two different complementary collisions would give two distinct sign relations on the three terms; normalize the sign of the first term and subtract. Since multiplication by two is injective, this would force a term zero or two terms equal up to sign. Thus a triple has excess at least three. Aperiodicity gives superadditivity of these excesses by Kneser.

Suppose M≤k−2. Set t=max(0,κ+1−floor(p/3)) and u=floor((k−3t)/2). The scalar inequalities
- 3t+2u≤k and 3t+u≥κ+1, with t,u≥0;
- when t>0, N≥3t, N−M≥2t, and N−2M≥t;
- N−3t≥2u and N−3t−M≥u

follow from N≥2p−2−λ, M≤p−3−κ, 2λ≤p−1 and 2κ≤p−3 (see the kernel-checked relaxed_packing declaration). Explicitly, 3t≥2κ+2−k and 3t≤k follows from κ+2≤k, including each residue of p modulo 3. If t>0 then κ≥floor(p/3), hence 2κ+2≥λ and N−M≥k; moreover N−2M≥4+2κ−λ≥t. The remaining bounds follow from 3t≤k and u≤(k−3t)/2. If t=0 then N−M≥p+1+κ−λ≥u and N≥k. 

There exist t disjoint triples of distinct classes. Indeed, writing m_i for class sizes, the three mass inequalities imply sum_i min(m_i,t)≥3t: with zero, one, two or at least three classes of size≥t use respectively N, N−M, N−2M or 3t. Select exactly 3t occurrences with at most t from each class; place their contiguous class blocks cyclically into t columns. Each column has three entries of different classes. This also handles t=0 by taking no triples. After removing the triples, the pair-matching formula from §1 supplies u disjoint heterogeneous pairs (remaining length≥2u and remaining mass outside the largest class≥u). Their combined excess is at least 3t+u≥κ+1, on at most k terms. Extend to k terms using monotonicity of excess: contradiction. Thus M≥k−1.

Normalize the majority class to h. For any term x outside this class take k−1 copies of h and x. The sumset is the union of a length-k interval in ⟨h⟩ and its translate by x. Since 2k>p, x belongs to ⟨h⟩. This holds for every x, so regularity and N≥2p−2−λ>p−1 rule out ord(h)=p; the least prime divisor condition gives ord(h)>p. Write x=jh with j the least circular distance after a sign change. The cardinality of the union is k+min(j,k,ord(h)−k), by cutting the circle at an interval endpoint and counting the two possible overlap intervals. Since k≥κ+2 and ord(h)−k>κ+1, the cap p=k+κ+1 forces 1≤j≤κ+1. There are at least k−1 unit copies, so the positive-multiplier sumset is an interval, not saturated by aperiodicity, and e(U)=sum(j−1).

If this last sum exceeded κ, choose outliers in decreasing multiplier order and stop at the first prefix of t' terms with excess>κ. Since each j≤κ+1, t'≥2. With j_max its first multiplier, the preceding prefix has excess≥j_max−1+(t'−2) and ≤κ. Hence t'+j_max−1≤κ+2≤k. Add j_max−1 available unit copies to these outliers: their sums fill an interval, with excess>κ, on at most k terms. It is not saturated by aperiodicity. Extend again to k terms, contradiction. This proves the cap lemma without any claim about external priority.

Apply it whenever 2κ≤p−3 to obtain f=e(U)≤κ and an interval of positive h-weights. Only the top boundary κ=λ=(p−1)/2 remains.

### 3.3. Top boundary κ=λ=(p−1)/2

Write k=(p−1)/2≥2. Now e=η=s=0, r₀=k−1, |U|=N=pq+k−1≥3k, and every k-occurrence subsequence has injective projection on its subset sums. In particular actual antipodal classes on ℓ correspond injectively to the k antipodal classes in the projected line: take two occurrences of the same projected value after signs and extend to k. They are equal by injectivity.

There is an actual antipodal class of size M≥k−1. For p=5 or 7 this follows by pigeonhole since there are at most k classes and N≥3k. Otherwise k≥5. Suppose M≤k−2. There are at least four distinct classes. Choose one from each, orient their projected scalars to a set A disjoint from −A. Balandraud's subset-sum theorem for prime cyclic groups ([arXiv:0907.3492](https://arxiv.org/abs/0907.3492)) gives |Σ₀(A)|≥min(p,1+4·5/2)=11. The four occurrences therefore have excess ≥6. Remove them, then set t=floor((k−4)/3) and u=floor((k−4−3t)/2). The remaining mass N−4 and maximum class ≤M satisfy the same distinct-triple packing and heterogeneous-pair inequalities from §3.2, now with N−4−2M≥t, N−4−M≥2t, N−4≥3t, N−4−3t≥2u and N−4−3t−M≥u. The combined witness has at most 4+3t+2u≤k occurrences and excess at least 6+3t+u≥k+1 (all these inequalities follow from N≥3k, M≤k−2; see boundary_quadruple_packing). Extending to k terms contradicts the cap p=2k+1.

Normalize the majority class to h, and orient each other class so its projected value is j times the projection of h, 1≤j≤k. For p≥7 (k≥3), all classes j≤k−1 equal the actual jh, by comparing the singleton with j copies of h on a support of size j+1≤k. All exceptional j=k terms are equal to one x. If any ordinary nonunit class j with 2≤j≤k−1 occurs, compare x with that term plus k−j copies of h, on ≤k terms: x=kh. If ≥2 exceptional copies occur, injectivity on 2x+h, whose projection is zero, gives 2x+h=0. Consequently:
- If there is no x, all terms are positive multiples jh with j≤k−1 and enough unit copies to fill an interval.
- If an ordinary nonunit class occurs and x occurs once, all terms are positive multiples ≤k of h, again filling an interval from the ≥k−1 units. If x occurs twice or more, ph=0, so U lies in an order-p subgroup, contrary to regularity.
- If x occurs at least twice and there is no ordinary nonunit class, h=−2x. After signs U consists of unit x and 2x, and fills an interval.
- The remaining case is one exceptional x and only h otherwise.

For p=5 (k=2), there are at most two actual antipodal classes, h and x with x projecting to twice h. If the minority count is zero or one, U is pure or the single exceptional case. If both counts are at least three, return a residual of three h and three x. The trapped transverse target has some scalar y∈F_5; all points (i,j) with 0≤i,j≤3 and i+2j≡y yield the same actual ih+jx, since the trapped arc has span zero. Their integer differences span the full kernel lattice of (i,j)↦i+2j mod 5: for y=0,1,2,3,4 respectively, the following triples of points have difference determinant of absolute value 5:
  
| y | three points |
|---|---|
| 0 | (0,0), (3,1), (1,2) |
| 1 | (1,0), (2,2), (0,3) |
| 2 | (2,0), (0,1), (3,2) |
| 3 | (3,0), (1,1), (2,3) |
| 4 | (2,1), (0,2), (3,3) |

A rank-two integer sublattice of index five contained in the index-five kernel is that kernel itself. Hence x=2h and 5h=0, violating regularity. If the minority count is two, choose a returned residual of four h and two x (the majority has ≥4). For every y there is one weight i_j∈[0,4] for each j=0,1,2 with i_j+2j≡y. Among the two consecutive differences i_{j+1}−i_j, one must be −2 (both cannot be +3). Their actual sums coincide, so x=2h and U fills an interval.

Handle the single exceptional x case uniformly for all p. The pure terms h^{N−1} have order at least p(q+1): their interval of N consecutive points is aperiodic, so ord(h)≥N+1>pq and is divisible by p. The horizontal pure weight is A_* and the h-weight is B=N−1=pq+k−2. In each transverse residue the h-starts form either q+1 or q consecutive multiples of ph (plus that residue's shift). The q+1 starts have maximum horizontal gap ≤pn−pq<A_*+1 and fill the fiber. For q starts, a missing fiber forces maximum gap pn−p(q−1)=A_*+2 (the next lower multiple of p is too small), and all other gaps equal p. As in the preceding cyclic overlap argument, q=1 or ph=±pg; orient h to ph=pg if q≥2. Direct union of the horizontal intervals in each high residue gives the pure missing set H=ph−g−{1,...,k+2}h. Adding x preserves a hole only if H intersects H+x. Therefore x=±jh for some 1≤j≤k+1. There are N−1 unit copies, so U fills an interval with excess ≤k.

In all other cases already reduced to a positive-weight interval [0,B]h, aperiodicity makes its size B+1 and f=B−N. If f≥k+1, then B≥pq+2k=p(q+1)−1. Each transverse fiber has ≥q+1 h-starts, distinct by aperiodicity and spaced by multiples of p. Their maximum gap is ≤pn−pq<A_*+1. Adding the long horizontal interval would cover G, contradiction. Thus f≤k=κ in every case. The generator is nonkernel on ℓ and all pure multipliers are positive. This finishes the boundary extension of global excess control.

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

For any sequence in the explicit criterion, its expansion cost (sum of pure j−1 and mixed |a_i|+|b_i|−1) plus D_g+D_h equals d−1. Thus all pure j≤d, mixed coefficients of magnitude≤d−1, A₀≥A_*−(d−1), B₀≥B_*−(d−1), and unit pure counts at least A_*−2(d−1), B_*−2(d−1): for either class, unused copies plus mixed-component copies plus twice the pure merging excess bound its loss of unit copies, since j≤2(j−1) for j≥2 and each mixed coefficient magnitude is at most that mixed term's operation cost |a_i|+|b_i|−1. The total operation budget is d−1. Both unit counts are at least p−1≥d−1 because A_*≥3p−2,B_*≥2p−2 and 2d≤p+1. Other pure multipliers≤d, so adding them to initial unit interval extends without gaps. Pure sumsets exactly those in (4), and rectangle intersection gives nonempty holes. Regularity as above. Conversely any regular result of d−1 deletions/merges from an extremal nonbasis is nonbasis since its sumset is contained in the previous one at each operation; the extremal family used here is the one-below classification of A82 (q=n−1 representation exchanged to q=1). Since L≥D(G), Σ₀ equals nonempty sums. Finally all count products arise: choose q=1, delete u g and v h, and make d−1−u−v disjoint equal-g pair merges. This proves all assertions.

## 5. Evidence and limits

Sixteen strict Lean scalar lemmas in [OlsonStability74.lean](../sims/OlsonStability74.lean) pass Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true, checking span budgets, both torsion separation regimes, sorted median and pair-saving inequalities, cap contradiction, multiple-gap mass, small capped and returned-block arithmetic, short-witness capacity, gap jump, coordinate uniqueness and operation counts. Only propext, Quot.sound and (in two declarations) Classical.choice occur. Full group proof not formalized. New primary mathematics: quantitative concentration (r−λ multiplicity), multiple-gap rescue by Peng at n=p², arbitrary returned blocks giving global excess control, and exact coordinate-rectangle intersection. The 15 December cap lemma uses distinct-class triple packing followed by a weighted witness, replacing the original two-term witness limitation and extending the theorem to 2d≤p−1; §3.1 and §3.3 then treat the exact first boundary 2d=p+1 using tied remainder elimination, extracted-step rigidity and the projected-injectivity cap. The inherited structural margins remain valid: the two comparisons involving E in §1 follow from 2(p²)−6p+8>2E−2p+1+d and 2(p²−2p+2)>2E+2−2p+d, and p²−2p+2≥E+1. The remaining inequalities in §1 use only d≤p−2, including both periodic exclusion estimates. The sharper unit-count estimate above handles the converse. Independent review should reconstruct these arguments and check Peng's exact elementary theorem. [Seven new Lean scalar lemmas](../sims/OlsonHalfStability74.lean) pass Lean 4.36.0-rc2 with --trust=0 and warnings as errors; the [finite diagnostic](../sims/check_olson_half_stability74.py) passes 125,249 boundary parameter tuples, 31,465 distinct-class odd cyclic triples, and 174,244 cyclic-interval unions. These are supporting checks, not a formalization of the additive group proof. [Eleven boundary Lean scalar lemmas](../sims/OlsonBoundaryStability74.lean) pass with standard axioms only. [Boundary diagnostics](../sims/check_olson_boundary_stability74.py) pass ten p=5 singleton-fiber checks, 125,245 packing cases and 314,678 overlap cases. These are arithmetic and finite checks, not a fully formalized group proof. Deficits beyond (p+1)/2 remain open here. The original Olson threshold is still PRIORITY HOLD owing to unavailable earlier Talia manuscript. This is a companion extension, not a separately counted original solution; external inverse-literature priority not cleared.
