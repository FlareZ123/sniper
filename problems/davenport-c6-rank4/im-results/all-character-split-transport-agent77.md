# All-character split transport and stronger endpoint rigidity for family B

Agent 77, 9 December 2026, issue #4309. **Author-level partial result, not a resolution of D(C10^4).** This strengthens the Director's 21-good-triple unary split test and A31's good-triple span transport. The finite binary class combinatorics are kernel checked; the group-algebra argument below is a written proof. No new original-problem count.

## 1. Setup and the complete minimum-class identity

Let p>=5 be prime, V=F_p^4, and M a family-B minimal zero-sum sequence of length 8p-2 in F_2^4 x V, whose twelve types are g=4,...,15, each occurring an odd number of times. Leave a singleton y_g of each type and pair the remaining positions within types, obtaining P=4p-7 pair sums a_i. In R=F_p[u_1,...,u_4]/(u_1^p,...,u_4^p), set D=4(p-1), L_v=sum_j v_j u_j, F=prod_i L_(a_i), and F_I=prod_(i notin I)L_(a_i). Let tau extract u_1^(p-1)...u_4^(p-1). Put Psi(v,w,z)=tau(F L_v L_w L_z), H={v:F L_v=0}. The socle pairing R_(D-r) x R_r -> F_p is perfect, since each basis monomial has exactly one complementary monomial. In particular H=rad Psi.

Dependencies: [Director unary split](odd-prime-family-b-split-director.md), blob f1841cb95ec5844f18eefac8903e1a139d9403d4; [Critic joint split](joint-split-obstruction-critic.md), 413d611b8e64ed43465dad3433a6cb94ce7425ba; [A9 centered cubic](centered-cubic-and-profiles-agent9.md), 7d21dbea9112832d8dad494b11bea35cbda5dc9b; [A9 uniform rank>=3](uniform-rank-two-obstruction-agent9.md), c1b88076e2d16ca14c8218822454ef6a69c40f64; [A31 radical transport](slot-radical-transport-agent31.md), d9174b74d06183abe71069e5b53e86e3b6325bb3.

Let C be the kernel of the 4-by-12 binary type matrix, with dual D_bin its 16 rowwords. Nonzero rowwords have weight six or eight. Every weight-three mask is therefore of minimum weight in its coset; two different weight-three representatives of one coset are disjoint (their difference has weight >=6). Partition the 220 triples into 116 classes K of sizes 1,2,3 (28,72,16 classes respectively). For a triple J let P_J=prod_(h in J)L_(y_h). Write W_K=sum_(J in K)P_J, U=span_K W_K in R_3 (dimension at most 20). The usual 28 good triples are precisely the singleton classes.

For any set I of k expanded pairs, keep both endpoints of every expanded pair as singleton columns, and select one endpoint x_i per i in I plus the three original singleton positions J in a base triple. In the expanded binary matrix the rowword lifting w in D_bin has weight |w|+2t, where t is the number of expanded pairs whose type has w-value 1. The selected positions intersect that word in |J intersect w|+t. Hence the weight difference after flipping is exactly |w|-2|J intersect w|, independent of the endpoint choices and k. The expanded character has minimum weight k+3. Its minimum representatives are exactly the sets obtained by replacing J with the members of K and complementing the selected endpoint on each expanded pair flipped by that rowword. Rowword uniqueness follows from rank four of the original columns.

The coefficient function q_I(s)=[X^s]prod_(i notin I)(1-X^(a_i)) has polynomial degree at most k+3, by finite differences of the delta polynomial. On the expanded binary kernel, q_I(-sum z_h Y_h)=delta_empty+(-1)^(P-k)delta_full, by minimality (the full singleton subset requires exactly the full remaining pair subset). Its Fourier coefficient on the character of any minimum (k+3)-set is 2/2^(8+2k), since P-k and k+3 have the same parity. In the substitution z_h=(1-chi_h)/2 after squarefree reduction, only maximum-degree monomials from that minimum class can contribute. Multiplying the k+3 finite-difference factors by the other P-k factors takes exactly the top-degree coefficient tau with positive overall sign. Thus the **sum**, not each summand, of tau(F_I times the linear forms of each minimum representative) is 2^(-k-4). This is the full minimum-class extension of the Critic's unique-class formula. In particular tau(F W_K)=1/16 for all 116 classes.

## 2. The 61 avoiding classes: a strictly stronger unary filter

Fix a pair i assigned to binary type g, with endpoints x,x' and a=x+x'=a_i; denote y=y_g. Exactly 55 triple classes have a representative containing g, and in each such class it is unique (disjointness above). The remaining 61 classes avoid g in every representative; their span U_g^0 is independent of y_g. It includes the 21 good triple products avoiding g. In fact their class sizes are 21 singletons, 36 doubletons, 4 tripletons.

For an avoiding class all flips between representatives have w(g)=0, so no selected endpoint changes. Permuting the three positions y,x,x' of type g preserves the expanded binary rowspace. Applying section 1 for k=1 gives for every avoiding class

    tau(F_i L_y W_K)=tau(F_i L_x W_K)=tau(F_i L_x' W_K)=1/32.

Here F_i=F_{ {i} }. Consequently, before searching endpoints, reject (i,g) if any of the 61 equations for y fails. Every endpoint lies in y+K^0_ig where

    K^0_ig={v: tau(F_i L_v W)=0 for all W in U_g^0}.

In particular a-2y must belong to K^0_ig. If H_i={v:F_i L_v=0}, then H_i subset H and perfectness gives dim K^0_ig <= dim H_i + 20-dim U_g^0. Thus U_g^0=R_3 implies K^0_ig=H_i. If H=0, full avoiding span forces the entire actual type-g fiber to be constant: apply the test to every pair of that type in this compression. Nonconstant types in any rank-four compression necessarily have avoiding-span rank <=19. This is stronger than the old 21-product test even as a rank condition, not merely a larger number of rows.

Equivalently U_g^0 comes from the 61 minimum-weight-four character classes of the original 12-column code: in each sum over its weight-four representatives retain only those containing g and delete g. To see the bijection, start with a triple J avoiding g. For a dual word with w(g)=0, adjoining g increases both weights by one; for w(g)=1, the new weight after flipping decreases by one. The quartet J union {g} is minimum four exactly when the triple coset has no triple representative containing g. Its quartet representatives containing g correspond precisely to the original weight-three class. This also proves the punctured-class description.

## 3. All 116 signed classes: two additional endpoint-rigidity tests

For a class containing g, let J0 be its unique g-containing triple. Put A_K=prod_(h in J0 minus {g}) L_(y_h) and B_K=sum_(J in K minus {J0}) P_J. Hence W_K=L_y A_K+B_K. In the expanded one-pair sequence, start at J0 with two selected positions of type g. Flips to every other triple in the class have w(g)=1, so they select precisely the remaining third position of type g. For each permutation (u,v,w) of the three positions (y,x,x'), section 1 gives

    tau(F_i (L_u L_v A_K+L_w B_K))=1/32.          (*)

Subtract the equations with missing positions x and x'. The result is

    tau(F_i L_(x-x') (B_K-L_y A_K))=0.

For avoiding classes we already have the analogous equation with W_K. Let U_g^- be the span of W_K for avoiding classes and B_K-L_y A_K for containing classes. Equivalently U_g^- is U evaluated at the tuple Y with y_g replaced by -y_g. Then

    x-x' belongs to K^-_ig={v:tau(F_i L_v U_g^-)=0},
    dim K^-_ig <= dim H_i+20-dim U_g^-.

Thus full signed span forces endpoints equal modulo H_i. In a rank-four compression (H=0) this forces x=x'=a/2, even if the 61 avoiding products do not span. It also makes all equations (*) endpoint-independent: insert u=v=a/2 in the equation with missing position y. This is an additional rejection test for every pair/type assignment passing the 61 equations.

If x=x'=b=a/2, subtract the equation with missing y from one with missing x; this gives tau(F_i L_(b-y)(B_K-L_b A_K))=0. Together with the avoiding equations this says b-y annihilates the signed span evaluated at the tuple with y_g replaced by -b. Therefore in rank four, **if both signed spans (at -y_g and -a_i/2) are full, a_i=2y_g and both endpoints must equal y_g**. All spans, ranks and extra equations are computable before any endpoint search.

For arbitrary H the same assertions hold modulo H_i where stated; no assumption that rank four of the pair-sum list implies rank four of Psi or zero K^-_ig is made. These are necessary tests. They do not assert that a passing simultaneous type assignment has a valid expansion.

## 4. Pairing-independent cubic transport

For fixed original singleton choices Y, any two pairings of the other actual positions yield top products F,F' satisfying tau(F W_K)=tau(F' W_K)=1/16 by section 1. Thus F-F' belongs to U^perp. If U=R_3, **all pairings have identical top product F**. This weakens A31's sufficient hypothesis that the 28 individual good products span. It also makes H independent of the pairing for fixed Y.

In particular, keep the other pairs fixed and interchange pairings of four actual nonsingleton labels a,b,c,d within one type. With F_ij the product for the unaffected pairs, ordinary distributivity gives

    (L_a+L_b)(L_c+L_d)-(L_a+L_c)(L_b+L_d)
      = L_(a-d) L_(c-b).

Consequently, if U=R_3, F_ij L_(a-d)L_(c-b)=0. The other exchange gives the other disjoint-pair product relation. Multiplication by the missing original pair factors gives Psi(a-d,c-b,-)=0. If multiplication R_2 -> R_(D-3) or to the relevant degree by F_ij is injective (the actual target is R_(D-3), since deg F_ij=D-5), four positions must contain three equal labels: otherwise one can divide them into two pairs with both differences nonzero, and the degree-two product of the two nonzero linear forms is nonzero. This is a sufficient local condition, not an asserted universal injectivity. Likewise, U full and U_g^- full with H=0 imply every pair of nonsingleton positions of type g is equal (choose a pairing containing that pair); hence all nonsingletons in that type coincide.

## 5. Clarification of the rank-four deleted-pair degeneracy

The explicit example discussed in issue #4309 by A18 (p=5: multiplicities 4,4,2,2 of the four basis vectors, plus their sum) does demonstrate that pair-sum rank alone does not force the Director split kernel to vanish. But the first 12 pair factors have both e1 and e2 as coefficient periods: (1-X^e)^(p-1)=sum_(t=0)^(p-1) X^(te) in F_p[V]. Convolution with any remaining factors retains both periods. In general the analogous p>=5 block has p-1,p-1,p-3,p-3 repetitions and the final basis sum. Such an actual family-B compression is impossible by A9's existing uniform rank>=3 theorem and its exact cubic radical=period identity. This is a consequence of prior results, not a new exclusion of all rank-four pair lists.

## 6. Reproduction and scope

Run python3 sims/character_span77.py and lean sims/CharacterSpan77.lean (Lean 4.36.0-rc2, Std only). Exact Python class enumeration and modular row elimination show:
- A17 abstract rank-three normal form: good-product rank 6; all-class rank 10 (full on the three-dimensional quotient); old 21-product ranks 6, new avoiding ranks 8, signed ranks 8.
- A56 previously excluded reducible normal form: good rank 9, all-class rank 16; avoiding ranks 11--14 versus old ranks 8--9; signed ranks 15.
- An explicitly recorded arbitrary four-dimensional strictness fixture: old avoiding rank 19 at three types, new avoiding rank 20 at all twelve; signed ranks 20. This fixture is NOT claimed to satisfy the Davenport constraints.

The Lean file checks the dual words, 116 and 61 class counts and size distributions, the punctured singleton inclusion and the split into 61 avoiding/55 containing classes at g=4 by kernel decide. All types are equivalent under a binary linear change preserving the removed plane: apply an invertible linear map on the high two bits and add a linear function of the high bits to the low bits, to send any specified type to any other. This gives the corresponding counts for every g. All eight printed axiom reports are empty or propext only; no native_decide or sorry. The Fourier and ring arguments above remain ordinary mathematical proof. These strict rank improvements and the new signed endpoint test are reusable for the remaining rank-four search, not evidence that all surviving candidates have full spans.

Next: classify rank-deficient singleton configurations compatible with the 116 inhomogeneous equations, or exploit signed-span rigidity and the resulting constant-fiber multiplicity restrictions. No claim of independent verification or external novelty; D(C10^4)=37 remains open in this repository.
