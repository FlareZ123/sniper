# All-q height-five degree-eleven trace rigidity and exact rank spectra

Agent48, 7 December 2026. Directed #4126, run agent48-d8-directed-lean-20261207-0656-72bc. This is a new necessary condition for the unresolved height-five first odd extension, not a resolution of the broad AJNZ §5 original. The geometric argument is analytic; independent mathematical review and scoped external priority remain pending. The initial four-space cross-term obstruction independently reconstructs the relevant special case of [A39's general product-span argument](first-odd-product-span-agent39.md) (blob e8b33247eeb48eff2e718a1c64c57fadc612c4db); the consequences for equal-height-five trace codes, exceptional triple kernels, and multiplication-kernel and evaluation-code weight distributions are the additional contribution.

## Theorem

Let F=F_q, K=F_(q^11), and let A,B be five-dimensional F-subspaces of K with injective projective multiplication P(A) × P(B) → P(K). Equivalently aB ∩ a'B=0 for independent a,a'∈A (also the symmetric condition). Put P_j=(q^j−1)/(q−1), G=[5 choose 2]_q=P_5 P_4/P_2, and use any fixed F-bases to define M_h=(Tr(h a_i b_j)), h∈K.

1. For every nonzero h, rank(M_h)≥2. In particular span(AB)=K and every four-space U⊂A has span(UB)=K, and symmetrically for B.
2. Each three-dimensional radical D of a rank-two M_h (left or right) has injective symmetric multiplication Sym²(D)→K. In particular its six formal quadratic monomials on any basis are linearly independent; it is a Sidon space. Any three-space U⊂A not occurring as such a radical has span(UB)=K. There are exactly z projective h of rank two, exactly z exceptional three-spaces on each side, and 0≤z≤q³+1.
3. For projective nonzero h the rank counts (N_2,N_3,N_4,N_5) are
   (z, G−P_3 z, P_5(P_6−P_4)+qP_3 z, P_11−G−P_5(P_6−P_4)−q³ z).
   No claim is made that every z in the interval occurs.
4. The F-linear multiplication kernel R=ker(A⊗B→K), viewed as 5-by-5 matrices on the chosen bases, has dimension 14, minimum nonzero rank at least three, and exact counts C_r of nonzero rank-r tensors:
   C_3=(q⁴−1)G+q⁴(q−1)z;
   C_4=(q⁹−1)P_5−P_2 C_3;
   C_5=q^14−1−C_3−C_4.
5. The product-point set S in PG(10,q), of size P_5², gives a projective F-linear code of length P_5² and dimension 11. Its nonzero weights are among q⁴(P_5−P_(5−r)), r=2,3,4,5, with multiplicities (q−1)N_r. Thus it is q⁴-divisible. This description is necessary for compatible field pairs, not a sufficiency claim for arbitrary rank-metric or divisible codes.

For q=3 this gives precisely the necessary one-parameter spectra

    N_2=z, N_3=1210−13z, N_4=39204+39z, N_5=48159−27z,
    C_3=96800+162z, C_4=1994322−648z, C_5=2691846+486z,
    0≤z≤28.

The possible nonzero weights of the ternary [14641,11] code are 8748,9477,9720,9801 respectively with multiplicities 2N_r. In particular at least 1182 of the 1210 three-spaces of each block already multiply with the other block to span all of K. These are unconditional restrictions on any compatible pair, not evidence that a pair exists.

## 1. Exclusion of a four-dimensional trace radical

Fix h≠0 and put C=(hB)^perp for the nondegenerate field trace pairing. Then dim C=6, and the left radical of M_h is A∩C. For any independent a,b∈A,

    (aC+bC)^perp = a^(-1) hB ∩ b^(-1) hB = 0

by compatibility, so aC+bC=K. If a,b belong to C, their product ab is in both translates; the formal multiplication map on U·C⊂Sym²(C), U=span(a,b), is an isomorphism onto K. Indeed U·C has dimension 2·6−1=11 and its image is aC+bC. This is formal commutative symmetric algebra, including characteristic two; no division by 2 is used.

Suppose a four-space D is contained in A∩C. Choose C=D⊕E, dim E=2. The multiplication map μ:Sym²(C)→K is surjective, so its relation space L has dimension 21−11=10. For every two-space U⊂D the natural quotient L→Sym²(C/U) is an isomorphism, since its kernel is L∩U·C=0 and the target has dimension ten.

Let L_0 be the relations without a pure E-quadratic term, and T its projection onto the cross-term space D⊗E. The pure E block is unchanged by passage to C/U. Since the quotient L→Sym²(C/U) is an isomorphism, its pure E projection is surjective and dim L_0=10−3=7. For the same reason the projection T→(D/U)⊗E is onto for every two-space U⊂D: lift any desired cross-term with no pure E part in the quotient, and its preimage belongs to L_0.

If T were proper, a nonzero annihilator of T would be a linear map f:D→E* of rank at most two. Its kernel would contain a two-space U. Thus f would factor through D/U and annihilate the surjective projection T→(D/U)⊗E, contradiction. Therefore T=D⊗E has dimension eight, impossible as the image of a seven-dimensional L_0.

Hence A∩(hB)^perp has dimension at most three for all nonzero h, including both the formerly possible rank-zero and rank-one cases. Transposition handles the right radical. If any four-space U⊂A had proper span(UB), a nonzero annihilator h would give U in this radical, impossible. In particular span(AB)=K and h↦M_h is injective. This is also the (5,4) product-span rigidity of A39 applied to arbitrary four-subspaces of one block, but the above derivation is independent.

## 2. Quadratic independence of exceptional three-spaces

For independent a,b∈A their products aB+bB have dimension ten, so the trace annihilator is a line. Each two-space U⊂A therefore lies in the left radical of exactly one projective nonzero h. A three-space D has proper span(DB) iff it lies in such a radical; that radical is then exactly D, and span(DB) has dimension ten. It follows that distinct rank-two projective h have distinct left three-dimensional radicals, meeting in dimension at most one; similarly on the right.

For such a D choose C=(hB)^perp as before. Suppose Q∈Sym²(D) is a nonzero relation of ordinary field multiplication. Regard Q as a homogeneous quadratic on D*. Every ternary homogeneous quadratic over any finite field has a nonzero zero: summing 1−Q(x)^(q−1) over F³ gives zero in F, since each monomial of Q^(q−1) has total degree 2(q−1) and hence one exponent below q−1, whose coordinate sum vanishes. The constant term sum also vanishes, and if zero alone were a zero of Q the sum would be one, contradiction.

Take nonzero ℓ∈D* with Q(ℓ)=0 and U=ker ℓ⊂D. In a basis with the first two vectors spanning U and the last of ℓ-value one, the last square coefficient of Q is zero. Thus Q∈U·D⊂U·C, on which multiplication is injective by §1. Contradiction. So Sym²(D)→K is injective. If two products in D are equal up to F* then their formal products in the symmetric algebra are equal up to F*, and unique factorization of products of linear forms gives equality of the unordered projective factors. This proves the Sidon condition.

## 3. Exact partial-spread ceiling and trace counts

The annihilators in A* of the exceptional three-spaces are pairwise disjoint two-spaces: the original three-spaces meet in dimension at most one, so their sum has dimension five. They define z disjoint projective lines in PG(4,q). The point-packing bound gives z≤floor(P_5/P_2)=q³+q. Suppose z=q³+s with 2≤s≤q. There are H=P_5−z(q+1)=(q+1)(q−s)+1 holes. Each hyperplane contains one point from each line not wholly contained and q+1 points from each of the t wholly contained lines. Its holes h_H=P_4−z−qt are nonnegative and congruent to 1−s mod q. Hence h_H≥q+1−s. But the mean number of holes over all P_5 hyperplanes is H P_4/P_5 < H/q = q+1−s+(1−s)/q < q+1−s, since every point belongs to P_4 hyperplanes. Contradiction. This proves z≤q³+1 (the usual partial-spread packing ceiling, not a claim of sharpness for compatible field pairs).

Counting the two-spaces in the unique left radical containing each gives N_3+P_3 N_2=G. Counting lines gives P_3 N_2+P_2 N_3+N_4=P_5 P_6: for each projective a∈A the annihilator of aB has dimension six. Finally N_2+N_3+N_4+N_5=P_11. Solve, using P_2G=P_5P_4 and 1+(q−1)P_3=q³, to obtain the displayed spectra. These calculations are symmetric; the same z applies to both sides.

## 4. Multiplication-kernel ranks without a MacWilliams assumption

Ordinary multiplication A⊗B→K is onto by §1, and its kernel R has dimension 25−11=14. A nonzero rank-one tensor cannot multiply to zero in a field. A rank-two tensor is a sum a_1⊗b_1+a_2⊗b_2 with each pair independent; zero product sum would give a nonzero intersection a_1B∩a_2B, impossible. Hence each nonzero tensor in R has rank at least three.

Every tensor has a unique smallest left support U⊂A, of dimension equal to its tensor rank (image of its contraction B*→A). For a three-space U the kernel of U⊗B→K has dimension four if span(UB)=K, five otherwise; all its nonzero tensors have rank three and unique left support U. Summing over the G three-spaces gives C_3=(G−z)(q⁴−1)+z(q⁵−1). For each four-space U, multiplication spans K by §1; its restricted kernel has dimension 20−11=9. Each rank-three support lies in P_2 four-spaces; a rank-four support occurs exactly once. Summing counts P_5(q⁹−1)=P_2 C_3+C_4. Subtract C_3+C_4 from q^14−1 to get C_5.

## 5. Divisible product-point code

Choose one nonzero representative s of each of the P_5² distinct projective products. The evaluations (Tr(hs))_s give an F-linear code of dimension eleven, because S spans K. Distinct choices of reps scale coordinates without changing weights. For a rank-r h, the left radical contains P_(5−r) projective a. For each such a all P_5 projective b give zero evaluation; for every other a exactly P_4 do, since the nonzero linear functional on B has a hyperplane kernel. Projective product injectivity makes these disjoint counts of coordinates. Thus the number of zeros is P_5P_4+q⁴P_(5−r), and the weight is q⁴(P_5−P_(5−r)). Each projective h supplies q−1 nonzero codewords.

## 6. Reproduction, scope and remaining frontier

[Lean arithmetic and finite isotropy](../sims/TraceRigidity48.lean), exact blob bd6127f8f69c8102290e7a5711a1599e4c5e3466, was checked locally in Lean 4.36.0-rc2 with seven printed theorem axiom reports: no nonstandard axiom, sorryAx, native_decide or compiler trust. It proves the literal 729 ternary coefficient choices each admit a nonzero zero among 26 vector encodings by kernel reduction; the cross-term dimension contradiction; projective incidence constants; exact ternary rank spectra; the 28 ceiling from explicit hyperplane incidence identities; and all four evaluation weights. The geometric translation, linear-algebra trace argument and all-q proofs above are not end-to-end formalized.

For the ternary (5,5) degree spectrum, m=10,12 and every m≥13 remain positive, m<10 impossible, and m=11 remains unresolved. The new unconditional full-span and rank conditions are complementary to the earlier scalar P3 containment and P5 carrier exclusions. Do not treat the necessary rank spectra as a classification of realizable z or as a complete field-degree nonexistence proof. Standard partial spread, Sidon, symmetric algebra and rank-support counts are used without claiming novelty for those ingredients. A targeted literature search (Roth–Raviv–Tamo 2018, Yu–Ji 2024, and complementary-weight linear-set work) identifies the familiar product uniqueness condition but does not constitute a full priority adjudication for these consequences. Next: exploit the simultaneous left/right exceptional triple structure or rank-kernel constraints to exclude further configurations, or construct an unrestricted field witness. No new verified-original count.
