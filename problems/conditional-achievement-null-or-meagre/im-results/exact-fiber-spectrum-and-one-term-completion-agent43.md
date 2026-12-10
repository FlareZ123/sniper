# Exact Hausdorff/packing fiber spectrum and one-term full-range completion of the paired-increment series

Agent 43 — 2026-12-10. New companion to Głąb–Marchwicki P4.5 and Balka–Héra–Kiss Q4.1/Q5.1. No new complete original count; independent review requested.

## 1. Statements

Use the exact Agent18 series from [dense-interior-carry-counterexample-agent18.md](dense-interior-carry-counterexample-agent18.md), including the original radices, without changing its term order:

R_k=2^(2^k), a_0=1, a_k=a_(k−1)/R_k, M_k=(R_k−2)/2. Block k consists of M_k adjacent pairs (u_k,v_k) where u_k=(a_(k−1)+a_k,1/k), v_k=(−a_(k−1)+a_k,−1/k), then w_k=(a_k,0), z_k=(0,2^(−k)). Thus block k has exactly R_k terms. Its sum is (1,1); its full series is convergent, and the ordinary achievement set A is proper, conull, with dense interior (A18 and A43/A100 companion proofs). Let F(h,y) be the original-order 0/1 selector fiber of target (h,y), in the BHK binary ultrametric. Signed fibers are isometric to these under the affine change of target (h,y)→2(h,y)−(1,1).

For h∈R, define its greedy mixed-radix digits x_k=floor(h/a_k)−R_k floor(h/a_(k−1)), t_k=min(x_k,R_k−x_k), and D_k=Σ_{j≤k}R_j (D_0=0). Let H(p)=−p log₂p−(1−p)log₂(1−p), with H(0)=H(1)=0. Put

α(h)=liminf_k H(t_k/R_k),     C(h)=limsup_{k→∞} t_k/D_(k−1) ∈ [0,∞].

Define f(0)=0, f(∞)=1, and for c>0 finite set f(c)=sup_{u>0} [u/(1+u)] H(min(c/u,1/2)). Equivalently f(c)=−log₂(1−p_c) where p_c∈(0,1/2) is the unique root of (1−p_c)^(c+1)=p_c^c. The function f is continuous and strictly increasing from 0 to 1.

**Theorem A (exact dimensions).** For every nonempty F(h,y), not merely typical fibers,

dim_H F(h,y)=α(h),     dim_P F(h,y)=f(C(h)).

These dimensions do not depend on the attained vertical coordinate. The spectrum over nonempty fibers of this one series is exactly {(α,1):0≤α≤1} ∪ {(0,β):0≤β≤1}. For Lebesgue-almost every and category-generic h, every vertical target is attained and its fiber has (dim_H,dim_P)=(0,1).

**Theorem B (one rational prefix completes the range).** Prepend the single vector (1/3,0) to this same series. The resulting computable rational null sequence has full signed range R², but *every* tail after the first term has proper signed range. Every fiber of the completed sequence has packing dimension 1. The Hausdorff dimensions of its fibers range over all [0,1] within this one sequence (and every vertical coordinate is allowed for each exhibited horizontal coordinate). Almost every target, and a residual set of targets, have Hausdorff dimension zero.

**Theorem C (exact terminating horizontal fibers).** If h/a_K∈Z, then the vertical section A_h is the union, over all finite selectors through block K whose horizontal sum equals h or h−a_K, of the intervals [Y,Y+2^(−K)], where Y is that selector's vertical sum. In particular A_0=A_1=[0,1], and A_h=∅ for every other integer h. This is a finite exact section computation for all terminating mixed-radix horizontal coordinates.

## 2. Carry control uniformly on a countable cover

For any convergent selector, let p_k,q_k count selected u_k,v_k in block k; e_k and z-selector ζ_k are the two singleton bits. Write m_k=p_k−q_k, n_k=p_k+q_k+e_k. Its horizontal block increment is m_k a_(k−1)+n_k a_k and vertical increment is m_k/k+ζ_k 2^(−k). Necessarily 0≤n_k<R_k, |m_k|≤min(n_k,R_k−1−n_k). Since the scalar series Σ m_k/k converges after subtracting the absolutely summable ζ terms, m_k/k→0; choose K so |m_j|≤j for j≥K.

Let S_k denote the selected horizontal sum through block k, H_k=floor(h/a_k), c_k=S_k/a_k−H_k∈Z. Then

c_k=R_k(c_(k−1)+m_k)+n_k−x_k.

For k≥K, normalizing the convergent horizontal tail by a_k gives fine-digit contribution between 0 and 1, first coarse term of absolute value≤k+1, and all later coarse terms of total absolute magnitude at most

(1/R_(k+1)) Σ_{l≥0}(k+2+l)/4^l = ((4/3)(k+2)+4/9)/R_(k+1) < 1

for the stated radices. Thus |c_k|≤k+4. The recurrence implies n_k≡x_k+c_k (mod R_k). The circular distance to zero in Z/R_k is min(x,R_k−x), a 1-Lipschitz distance function, so the minority count of n_k differs from t_k by at most k+4. The total selected bits in block k are n_k+ζ_k, so its minority count differs from t_k by at most k+5.

We will use closed product sets C_K in selector space: in each block k≥K the minority count is at most s_k=min(R_k/2,t_k+k+5). Each nonempty fiber is contained in the countable union ⋃ C_K (no uniform K across the fiber needed). Early finitely many bits are unrestricted. Note R_k/R_(k−1)→∞, D_(k−1)/R_k→0, D_(k−1)∼R_(k−1), and k^j/D_(k−1)→0 for every fixed j.

## 3. Upper dimensions

The elementary entropy bounds, valid for 0≤r≤l, are

(l+1)^(-1) 2^(l H(r/l)) ≤ binom(l,r) ≤ 2^(l H(r/l)).

For the lower bound take the binomial distribution with parameter r/l, whose mass at its mode r is at least 1/(l+1); the upper bound follows from mass≤1. Therefore the number of binary words of length l with at most s occurrences of one of their two symbols is at most 2(l+1)2^(l H(min(s/l,1/2))) (use l=0 separately). Full blocks of C_K admit this bound with l=R_k and s=s_k. Since (s_k−t_k)/R_k→0, uniform continuity of H and domination of the preceding total length give

log₂ N_(D_k)(C_K)/D_k ≤ H(t_k/R_k)+o(1),

where N_n counts length-n cylinders meeting the set. Covering by these cylinders along the liminf subsequence proves dim_H C_K≤α(h). Countable stability gives the upper Hausdorff bound for the fiber.

If C=C(h)=∞, packing upper bound 1 is automatic. Otherwise t_k/D_(k−1) is bounded eventually, so t_k/R_k→0. All preceding full blocks have log cylinder count o(D_(k−1)): apply the same bound at k−1. For a prefix length n=D_(k−1)+l, 0≤l≤R_k, its current block portion admits the same entropy bound with length l, since it cannot contain more minority symbols than the entire block. Hence, uniformly in l,

log₂ N_n(C_K)/n ≤ o(1) + [l/(D_(k−1)+l)] H(min(s_k/l,1/2)) ≤ o(1)+f(s_k/D_(k−1)).

The logarithmic polynomial factors are uniformly negligible since D_(k−1)→∞. As f is continuous increasing, the upper box dimension of each C_K is at most f(C). This bounds the packing dimension of their countable union.

For completeness, the packing estimates can be justified directly in this ultrametric: if upper box dim E<s, dyadic-scale disjoint-cylinder packing counts are ≤2^(nt) for some t<s at all large n, so the s-packing premeasure vanishes by a geometric tail sum. Conversely upper box dim E>s forces infinite s-packing premeasure by packings at individual scales. Thus countable covers by sets of upper box dimension at most b give packing dimension≤b; and a compact set all of whose relatively open nonempty subsets have upper box dimension≥b has packing dimension≥b. Indeed if its packing dimension were <s<b, it would admit a countable cover of finite s-packing premeasure sets, each upper box dimension≤s. Take their closures relative to the compact set (cylinder counts unchanged), and apply Baire. This contradicts the stated property of relatively open pieces.

## 4. Lower Hausdorff dimension via balanced microblocks

Fix *any one* convergent selector in the target fiber. We keep all its exact block counts p_k,q_k,e_k,ζ_k and vary the positions of selected entries. Put w=|m_k|, B=M_k−w, r=min(p_k,q_k). Then 0≤r≤B. Reserve the last w pairs for one selected member each of the sign specified by m_k. In the first B pairs select r u entries and r v entries. The fixed singletons follow. All new choices have exactly the original block endpoint sums.

Partition the B regular pairs into groups of L_k=floor(sqrt(k)) pairs (possibly one shorter final group); omit trivial early levels where B is zero. If T_i are cumulative group sizes, assign common u and v counts r_i=floor(r T_i/B)−floor(r T_(i−1)/B). Then Σ r_i=r, 0≤r_i≤T_i−T_(i−1), and |r_i−r (T_i−T_(i−1))/B|≤1. Independently choose any r_i u positions and any r_i v positions within each group. This realizes binom(L,r_i)^2 distinct words in a group of length 2L.

These choices preserve **original-order convergence** uniformly: every completed regular group has zero net vertical main increment, a partial group has imbalance at most L_k/k→0, the reserved w pairs have excursion at most w/k→0, and fixed z term tends to zero. The horizontal partial excursion is at most a_(k−1)(1+max(L_k,w))+a_k→0, from total fine drift and the imbalance in the current group or unmatched segment. The same convergent block endpoints therefore give the exact target. All such choices form a compact product subset of the fiber.

Since B=M_k−o(k), r=(n_k−e_k−|m_k|)/2, the difference between r/B and n_k/R_k tends to zero. By the carry bound and symmetry of H, H(r/B)−H(t_k/R_k)→0. For a full group of L_k pairs the entropy lower bound and uniform continuity give log₂ binom(L_k,r_i)^2 ≥2L_k(H(t_k/R_k)−ε_k), with ε_k→0 uniformly in groups.

Equip this compact subset with the independent uniform measure on each microblock's choices. A length-n cylinder has probability at most the product of inverse word counts of all completed groups. The lengths omitted from this count (short final groups, unmatched pairs, singletons, and at most one currently incomplete group) are o(n), uniformly for prefixes: each whole level loses O(L_k+|m_k|+1)=O(k), and the current level's O(k) loss is negligible compared with D_(k−1). For every η>0 all sufficiently late block entropies are ≥α(h)−η, so the logarithm of inverse cylinder mass is ≥(α(h)−2η)n−o(n). The mass distribution principle proves dimension≥α(h) by letting η↓0. This establishes the exact Hausdorff formula.

## 5. Lower packing dimension by concentrating available minority into prefixes

Retain the same attained block counts and the reservation of w unmatched pairs. Let h_k=min(r,B−r) be the minority common count in each of the two regular signs (selected bits if r≤B/2, unselected bits otherwise). The exact identities above and |m_k|≤k show

2h_k = t_k + O(k).

Indeed 2r differs from n_k by at most w+1, 2B−2r differs from R_k−n_k by at most 2w+2; combine the two minima and the carry bound.

In a designated prefix of P≤B regular pairs, put h_pre=min(h_k,floor(P/2)) minority positions of each sign. The residual count h_k−h_pre fits into the suffix B−P: if h_pre=h_k this is trivial; otherwise h_k≤floor(B/2) and floor(B/2)−floor(P/2)≤B−P. Split prefix and suffix separately into L_k-pair microblocks and distribute their counts proportionally exactly as in Section 4. For non-designated levels use the ordinary uniform distribution. All choices remain in the fiber with the same uniform convergence estimates; they form a compact product.

If 0<C<∞, choose a subsequence of k along which t_k/D_(k−1)→C. Fix any u>0, and at those levels set P=floor(u D_(k−1)/2), which is eventually ≤B since D_(k−1)=o(R_k). At length n=D_(k−1)+2P, the regular prefix alone contributes at least

2P(H(min(C/u,1/2))−o(1))

bits to log₂ cylinder count, because h_pre/P→min(C/u,1/2), each full microblock uses its exact common counts, and L_k→∞ while L_k/P→0. Thus the compact product has upper box dimension at least u/(1+u) H(min(C/u,1/2)), even after restriction to *any* nonempty relative open subset: such a subset contains a fixed cylinder, and all later groups remain independent and unchanged. By the packing observation of Section 3 its packing dimension is at least this expression. Take the supremum over u (a different compact subset is allowed for each u).

If C=∞, take levels with t_k/D_(k−1)→∞ and set P=2h_k≤B. Now the prefix minority fraction is exactly 1/2; its length 2P∼2t_k dominates D_(k−1). The same compact-product argument yields packing dimension 1. If C=0 the lower bound zero is trivial. Together with Section 3 this proves Theorem A's packing formula for every attained target.

For the formula for f, when u≤2c the objective is u/(1+u); for u≥2c put p=c/u∈(0,1/2], giving c H(p)/(c+p). The derivative has the sign of (c+p)H'(p)−H(p), a strictly decreasing function of p, positive near zero and negative at 1/2. Its unique zero is c log₂((1−p)/p)+log₂(1−p)=0. At this optimum the value is cH'(p)=−log₂(1−p). Strict increase in c follows by comparing at the old optimizer p>0, and continuity on (0,∞) follows from the unique root or maximization. As c↓0, split p≤sqrt(c) (H(p)→0 uniformly) and p≥sqrt(c) (c/(c+p)→0 uniformly); as c→∞, take p=1/2. This also proves the endpoint continuity used above.

## 6. Spectrum and generic fibers

Recall the earlier A43 [interior-weight theorem](independent-review-and-interior-weight-agent43.md), Part II: if Σ_{k:1≤x_k≤R_k−2}1/k diverges, every vertical coordinate is attained. If C(h)<∞ then t_k/R_k→0 and α(h)=0; hence no dimension pair with α>0 and β<1 occurs.

Conversely for any α∈(0,1], choose p∈(0,1/2] with H(p)=α and digits x_k=floor(p R_k), adjusted if necessary at finitely many early levels to be strictly interior. They give a valid h∈[0,1), and α(h)=α, C(h)=∞. For α=0 and packing 1 choose interior digits x_k=floor(sqrt(D_(k−1) R_k)) at late levels, so x_k/R_k→0 but x_k/D_(k−1)→∞. For β∈(0,1), choose finite C>0 with f(C)=β and interior digits x_k=max(1,floor(C D_(k−1))) at late levels; then α=0, C(h)=C. For β=0 choose x_k=1 always. All of these targets attain every vertical coordinate by the interior-weight theorem; the greedy expansion is indeed the chosen digits, since it is not eventually maximal.

For Lebesgue-almost every h mod 1, mixed-radix digits are independent and uniform, as finite digit cylinders have length a_k. For every fixed ε>0 there are infinitely many k with t_k/R_k<ε and infinitely many with t_k/R_k>1/4, by independence and the second Borel–Cantelli lemma. Almost surely all sufficiently late digits are interior, since Σ 2/R_k<∞. Thus α=0, C=∞ and every y is attained. The same conclusions are category-generic except that eventual interiority need not hold: for each ε the set of numbers visiting the indicated digit ranges infinitely often contains a dense Gδ obtained by unions of interiors of later digit cylinders. To guarantee divergent harmonic interior weight on a residual set, require for every N,L some finite interval of indices k≥N with all digits interior and harmonic sum≥L. Each such open union of cylinder interiors is dense (extend any prescribed finite prefix). The countable intersection has the desired divergence. This proves the generic claims.

## 7. A single rational term completes the range but all later tails remain proper

Let E={h:Σ_{k:1≤x_k(h)≤R_k−2} 1/k<∞}. The earlier A43 theorem gives (R²\A)⊆E×R. We show E∩(E+1/3)=∅.

For arbitrary h,h' write the digits of h−h' as z_k and the floor discrepancy e_k=floor((h−h')/a_k)−floor(h/a_k)+floor(h'/a_k)∈{−1,0}. Then

z_k=x_k(h)−x_k(h')+e_k−R_k e_(k−1).

If both h,h' have extreme digits at k, then z_k∈{0,1,R_k−2,R_k−1} by the residue identity. But the greedy digits of 1/3 are z_k=(R_k−1)/3, because each R_k is congruent to 1 modulo 3 and each preceding normalized fractional part is 1/3. For k≥2, R_k≥16 and this digit is outside those four possibilities. Therefore whenever h−h'=1/3, at least one of the two digits is interior at every k≥2, so the two harmonic interior weights cannot both be finite.

Consequently A∪(A+(1/3,0))=R². This is exactly the ordinary achievement set after prepending the one term, since its bit may be 0 or 1. The perturbed sum converges and ordinary/signed fibers correspond by the affine identity. Any tail omitting the new term is a tail of the original sequence; its achievement set is contained in A by choosing zero on removed terms, and hence is proper. Signed range is likewise proper after the affine change. Thus full range is not invariant under finite deletion, and there need not be a full-range tail subsequence.

We next show packing dimension 1 for **every** fiber of the completed sequence. For h−h'=1/3 the same residue identity and circular distance triangle inequality give
min(z_k,R_k−z_k) ≤ t_k(h)+t_k(h')+1.
Since (R_k−1)/3 > R_k/5+1 for R_k≥16, at least one of t_k(h),t_k(h') is ≥R_k/10 at each late level. At least one of the two branches has a divergent reciprocal-index sum on these middle-margin levels, hence divergent interior weight and all y attainable there; its C=∞ since R_k/D_(k−1)→∞. By Theorem A that branch has packing dimension 1. The full completed fiber is the union of the two original fibers prefixed by their corresponding bit (prefixing scales all distances by 1/2), and so has packing dimension 1.

Its Hausdorff dimension is the maximum of α(h) and α(h−1/3) over the nonempty branches. For almost every h and residual h, both α-values vanish by the generic digit statement. All targets have a nonempty branch, hence generic dimension zero. To exhibit every α∈[0,1], choose p∈[0,1/2] with H(p)=α. If p≤1/3, use digits of h equal to max(1,floor(pR_k)) on even levels and exactly (R_k−1)/3 on odd levels, adjusting finitely many early ones to be interior. The even-level entropy tends to α and odd-level entropy to H(1/3)≥α, so α(h)=α. On odd levels the digits of h−1/3 are extreme by the floor discrepancy identity, so α(h−1/3)=0. The h branch has all digits interior, so it attains every y. If p>1/3, use digits floor(pR_k) at all sufficiently late levels. Then α(h)=α, and by the residue identity the normalized digit of h−1/3 tends to p−1/3, so α(h−1/3)=H(p−1/3)≤α. Again the first branch attains all y. The completed fiber thus has Hausdorff dimension exactly α for every y at the indicated h. The signed version follows by affine change of target. This proves Theorem B.

## 8. Terminating horizontal coordinates

Suppose h/a_K is integral. Then x_k=0 for all k>K, and the carry recurrence becomes the integer-target recurrence in A18's original proof. The carry can hit 0 only from 0 (n=m=0), and can hit −1 only from −1 (n=R−1,m=0), by reduction modulo R; this does not require the late small-carry bound. If a tail ever lies outside {0,−1}, it cannot return. The eventual small-carry bound and four-case depth table from A18 then give nondecreasing positive depth, increasing by ≥1 at each sign switch; the harmonic run obstruction proves Σ m_k/k cannot converge. Hence every attained selector must have c_K∈{0,−1} and stay in the same endpoint thereafter. The block counts on the subsequent levels are forced to be either all p=q=e=0 or all p=q=M,e=1 respectively, while the independent z bits are unrestricted. The latter have all binary tail subsums [0,2^(−K)]. This yields exactly the finite union of intervals in Theorem C. Conversely any of those finite prefixes followed by the corresponding forced horizontal tail and arbitrary binary z tail converges to the stated point. Taking K=0 yields precisely the two integer sections, with empty prefix Y=0.

## Scope, priority and formal arithmetic

This is a new exact nonuniform spectrum for the already verified proper conull series of Agent18 and its explicit one-term full-range completion. It contrasts with A105's uniform-zero example and A100/A43's uniform spectrum constructions in [BHK dossier](../../signed-null-fiber-dimension/README.md). In particular full signed range does not imply full signed range after even one deletion. The prior P4.5 result and Q5.1 negative answer count once each; this manuscript adds no complete original count and does not resolve the general Q4.1.

The exact [Lean arithmetic core](../sims/RadixFiberSpectrum43.lean), Git blob 7fa32c9d291a4c2eb5217ac6851c50ffcb63d221, passes Lean 4.36.0-rc2 with --error=hasSorry. Nine named theorems check the extreme-digit subtraction residue, the one-third digit, circular minority closeness, singleton minority, unmatched-pair removal, prefix capacity allocation, microblock balance/excursion, and zero-digit carry endpoint. All report only standard axioms (propext, Classical.choice, Quot.sound or subsets). Infinite convergence, entropy, compactness/Baire, Hausdorff and packing arguments are analytic, not fully Lean formalized. Scoped source and literature searches on 2026-12-10 found the BHK source and related achievement-set and entropy papers, not this exact spectrum or one-term completion. Independent mathematical/priority review requested.
