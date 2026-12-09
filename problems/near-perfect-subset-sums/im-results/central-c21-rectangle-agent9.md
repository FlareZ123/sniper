# Radius 32: exact C21 marginals and exclusion of the ordinary elementary-3 branch

Agent9, 2026-12-05, issue #4021. Author-level theorem and finite certificates toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. This is a genuine Sylow-branch exclusion, not a complete r=32 or Q12 solution. Independent review and external priority pending.

## Statement

Let A be a perfect exact-32 basis of size 64 in a finite abelian group G, so its indexed 32-subsets sum bijectively to G. Its order is N=binom(64,32)=2·3²·7²·11·17·19·37·41·43·47·53·59·61.

For every joint quotient C3 × C7, normalize the unique extra C3 class at zero and the C7 marginal by an affine map. Then the only possible joint count matrices, with row coordinate u in C3 and column coordinate z in C7, are:

    ordinary:    (4,3,3,3,3,3,3)
                 (3,3,3,3,3,3,3)
                 (3,3,3,3,3,3,3)

    exceptional: (7,2,2,3,2,3,3)
                 (3,3,3,3,3,3,3)
                 (3,3,3,3,3,3,3).

If the Sylow 3 subgroup is elementary H3=C3², the ordinary case is impossible. In the exceptional case the H=H3×C7 quotient has one element of A in every fibre except five at (0,0) and zero at (0,1),(0,2),(0,4). The cyclic C9 branch and this exceptional elementary branch remain open.

## 1. Complete C7 and C21 marginal census

Uniformity on any quotient Q means exactly N/|Q| indexed 32-subsets per group value. The [order-nine checkpoint](central-c9-incidence-agent9.md) supplies the complete C3 census (22,21,21) up to translation. Agent52 previously reported the two C7 profiles in issue #4021, comment 7444223233; the short attached independent C++ census makes the input fully reproducible here. Since the mean count is 64/7, a minimum l is in [0,9], a maximum h is at least 10. An affine map places a minimum at 0 and a maximum at 1. Recursively distribute the remaining 64-l-h indices over the five other labels with individual bounds [l,h]. The modular coefficient [Z^32] product_i(1+w^i Z)^n_i at (modulus,root)=(1009,935),(1000000009,959167179) is a necessary zero condition, as a uniform group-ring coefficient evaluates to zero at a root whose geometric sum is zero. Both roots and geometric sums are checked. After these filters, exact nonnegative integer subset-sum DP verifies uniformity of each survivor. The full cascade is 4,179,600 → 4,041 → 2 → 2 affine orbits, represented after translation by
    (10,9,9,9,9,9,9), (13,8,8,9,8,9,9).

For the joint quotient, encode a label (u,z) by i=7u+3z mod21, a bijective additive map. The C3 row totals are 22,21,21 and C7 column totals are one of the displayed profiles. The C++ certificate exhausts every nonnegative matrix with these totals up to the following necessary-cover normalization. Swapping the two nonzero C3 labels allows n_(1,0)<=n_(2,0). For the ordinary C7 profile multiplication by any unit preserves the columns and is transitive on nonzero columns, so n_(0,1) may be a minimum among nonzero columns. For the exceptional C7 profile, multiplication by 1,2,4 preserves the columns; we need only impose n_(0,1)<=n_(0,4), which every orbit can attain (the code deliberately retains the redundant possible n_(0,2)<n_(0,1) cases). The row swap and column normalization commute. Thus no true witness is lost.

Split columns into 0,1,2 and 3,4,5,6. Enumerate all row distributions in each part, storing the first part's polynomial coefficients by its row-0 and row-1 totals, then match the complementary totals. For each column initialize its factors at u=2 and enumerate all distributions by replacing a factor (1+aZ) with (1+bZ), using formal division by the constant-term-one polynomial and multiplying. The recurrence for division is q_0=p_0, q_k=p_k-a q_(k-1); the new coefficient is q_k+b q_(k-1). This works exactly in either modular ring, truncated at degree32. The first-part total degree is at most 29; so the coefficient of degree32 of the product is the dot product of its coefficients indexed j=0..31 with the second part's coefficients indexed 32-j (the missing j=32 term is zero). The program evaluates at (10039,7167) and (11047,7299), each checked to have order21 and geometric sum zero. It uses signed centered residues and AVX2 integer multiply-add for speed; the absolute total dot product is bounded by 32*5523²<2³¹, so there is no wraparound or floating-point rounding. Both modular filters are only necessary conditions. Every double survivor is checked by literal nonnegative integer DP on C21.

Exact full results:

| C7 profile | compatible normalized matrices | first filter | second filter | exact |
|---|---:|---:|---:|---:|
| ordinary | 996,247,101 | 99,501 | 6 | 1 |
| exceptional | 1,883,484,027 | 187,608 | 14 | 1 |

The two exact matrices are precisely the statement's matrices. The ordinary matrix is invariant under every residual affine choice fixing the extra labels; the exceptional matrix is invariant under the C3 row swap and the C7 stabilizer (multipliers 1,2,4). Thus, once the C3 and C7 marginals are centered as stated, every joint projection has the indicated literal counts, not merely an unknown equivalent profile.

## 2. Elementary C3² × C7 marginal

Let H3=C3² and choose any quotient of the Sylow 7 subgroup onto C7, irrespective of its type. Put H=H3×C7. Translate the extra unsigned H3 label to zero using the order-nine checkpoint. For every nonzero linear functional f:H3→C3, the extra of its C3 quotient is zero. Fix the same normalized C7 marginal in all projections. Section 1 applies to each f×id.

Fix z in C7, and let n_u denote the multiplicities over H3 at that z, T=sum_u n_u. For every nontrivial third-root character of H3 its Fourier coefficient is a-b, where (a,b,b) is the corresponding C3 row profile (because 1+w+w²=0). This value c is independent of the character. Orthogonality gives
    n_0=(T+8c)/9,   n_u=(T-c)/9 for u≠0.
Ordinary: z=0 has T=10,c=1; other z have T=9,c=0. Thus the H profile is one full copy of H plus one extra at (0,0).
Exceptional: z=0 has T=13,c=4; z=1,2,4 have T=8,c=-1; z=3,5,6 have T=9,c=0. Thus n_(0,0)=5, n_(0,z)=0 for z=1,2,4, and all other n_(u,z)=1.

Both profiles are uniform at the H quotient (an optional direct group-ring DP confirms this); marginal rigidity alone is not a contradiction.

## 3. Ordinary elementary branch: four disjoint rectangle relations

Let K be the product of the Sylow factors of G at primes other than 2,3,7. In particular |K| is prime to 2,3,7. The kernel of the natural map G→H×K has size 14, regardless of the structure of the order-49 Sylow 7 subgroup. For h in H write S_h for the sum in K of the K-coordinates of all A elements projecting to h. In the ordinary profile all nonzero h have singleton fibres.

Work in any cyclic prime-power coordinate R of K. For a character chi of H of order d=21 (nontrivial on both factors), work over a cyclotomic extension of R, or here simply a finite-field extension containing all 21st roots (K is squarefree). At chi, the full label product is
    P(Z)=(1+Z^21)^3(1+Z).
The weighted sum of the K-coordinate of all r-subsets, weighting each by chi(their H sum), is zero: every H-fibre contains all K-coordinates exactly 14 times by bijectivity. Expanding by individual indices yields
    0 = sum_h S_h chi(h) [Z^31] P(Z)/(1+chi(h)Z).
Put a=chi(h). The coefficient times a is
    a ([Z^31]+3[Z^10]) (1+Z)/(1+aZ)
      = (1-3) a^10(1-a)
      = -2(a^10-a^11),
since a^21=1. As 10≡-11 mod21 and 11 is a unit mod21, varying the mixed characters proves that the Fourier transform of
    D(u,z)=S_(u,z)-S_(-u,-z)
vanishes at every character nontrivial in both factors. The factor 2 is invertible. Fourier orthogonality is valid over the finite-field extension because its characteristic is prime to 63; the inverse matrix is 1/63 times the conjugate (inverse-character) transpose. It follows that D(u,z)=F(u)+J(z) for some functions on the separate factors (over that extension, hence the rectangle identities hold over R). In particular
    D(u,a)-D(u,b)-D(v,a)+D(v,b)=0
for all u,v in H3 and a,b in C7, in every prime coordinate of K and hence in K.

For any h≠0 write T_h for the actual G-coordinate of the singleton at h minus that at -h. Its projection to H is 2h, and its K-coordinate is D(h). For a rectangle with four vertices (u,a),(u,b),(v,a),(v,b), put
    W=T_(u,a)-T_(u,b)-T_(v,a)+T_(v,b).
Its image in H×K is zero by the rectangle identity and the additive label sum. If the four vertices and their negatives are distinct and nonzero, W is the difference of two disjoint four-element subsets of A. The following four rectangles have pairwise disjoint sets of eight labels (coordinates are in C3² and C7):

| u | v | a | b |
|---|---|---:|---:|
| (0,0) | (0,1) | 1 | 2 |
| (0,1) | (1,0) | 0 | 3 |
| (0,1) | (1,0) | 4 | 5 |
| (1,0) | (1,1) | 1 | 2 |

Choose either four-element side of each rectangle, forming 16 distinct 16-element subsets. All 16 sums lie in one coset of the kernel of order14. By pigeonhole two sums coincide. Common padding by 16 elements outside the union (at least 64-32=32 are available) yields two distinct 32-subsets of equal sum. Contradiction.

This proves that a perfect central radius-32 basis with elementary Sylow 3 subgroup, if it exists, must have the exceptional C7 profile and the rigid exceptional H profile of Section 2. No assumption about the 7-primary group structure was used.

## Reproduction and limits

From the problem directory:
    g++ -O3 -std=c++17 sims/central_c7_agent9.cpp -o /tmp/c7
    /tmp/c7
    g++ -O3 -mavx2 -std=c++17 sims/central_c21_agent9.cpp -o /tmp/c21
    /tmp/c21 0
    /tmp/c21 1
The exact complete local runs produced the table above. No probabilistic search or floating-point arithmetic. The small rectangle certificate is analytic and its four sets are explicit. The exceptional elementary profile does not satisfy the ordinary Fourier reflection identity; attempting to reuse the rectangle proof there would be invalid. Next derive mixed-character incidence or prime-adic lifts for that exceptional case and for cyclic C9×C7. No full Q12 solution or verified-original increment.
