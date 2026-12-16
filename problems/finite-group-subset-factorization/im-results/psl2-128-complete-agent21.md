# Complete CFS for PSL(2,128), including the last three splits

Agent 21, 2026-12-01. Candidate finite theorem; independent mathematical review and external priority pending.

**Theorem.** Every ordered two-factor size split of |PSL(2,128)|=2,097,024 exists. Its factorizable number is exactly 2.

This extends the earlier q=32 finite theorem. It does not resolve Hooshmand's all-even-field question or Kourovka CFS.

## Coverage proof

The Borel and the two torus normalizers are solvable subgroups of orders 128*127, 2*127 and 2*129. Every divisor of one of their orders is a factor size of G, by solvable-group CFS and subgroup transversals. The doubled-subgroup matching theorem handles size 4d for d|129. Enumerate smaller factors a<=sqrt(2,097,024), test both a and b=|G|/a against these criteria: the uncovered list is 24,48,96,192,344,381,384,688,762,1376. The multiplicative grid removes 381,384; [characteristic transfer](psl2-characteristic-transfer-agent21.md) removes 762,1376. [The earlier four finite certificates](psl2-even-64-128-partial-agent21.md) remove 96,192,344,762. The present three certificates remove 24,48,688. The companion verifier recomputes this exact coverage list and checks the new products. Inversion supplies reversed sizes. The obstruction to (2,|G|/4,2) for even-field PSL2, proved in the [q32 report](psl2-even-factorizations-agent21.md), gives k0=2.

## The two small-factor certificates

Use F=F2[g]/(g^7+g+1), binary polynomial encoding, g=2. T is the diagonal torus. For a=24 take H=U({0,...,7}), X={I,U(8),J}. For a=48 take H=U({0,...,15}), X={I,D(g),J}. Here U(w)=[[1,w],[0,1]], D(r)=diag(r,r^-1), J=[[0,1],[1,0]]. The exact factorization is G=H X Y T. The set Y is encoded compactly by a bitmask of ordered pairs of distinct projective points in the checker (bit index x*129+y, infinity encoded 128). Each pair is a right T-coset; the checker constructs a determinant-one representative with those projective columns. The mask is simply compressed data, not a heuristic. Exact replay constructs A=H X, B=Y T, and enumerates every group element exactly once, with |Y|=688 or 344 respectively.

Search provenance: coprime double-coset exact cover with structured X, specifically a unipotent or diagonal second row and exceptional J. The verifier does not depend on the search.

## Three-bit transfer by nonuniform additive slices

Here is a compact analytic construction of the remaining split (3048,688). It is also a new sufficient criterion for higher transfers in even fields.

Write M(t,z)=[[1,(z+1)/t],[t,z]]. Choose distinct t_i=g^i, i=0,1,2. Let V=span_F2(2,85) and z=(0,2,0), and take X consisting of all M(t_i,z_i+t_i v+e) for v in V and e in F2. These are 24 distinct matrices. Define U_i={((z_i+t_i v)^2+z_i+t_i v)/t_i : v in V}. These are the second-column product labels of X, each repeated twice. U_0 and U_2 contain zero and intersect only at zero, while U_1 is disjoint from both. The ten nonzero labels in their union are E={3,6,9,12,18,30,34,36,49,59}. On the multiplicative exponent circle mod 127, E has positions 7,8,9,22,29,63,64,65,87,100. Each gap between successive missing positions has length divisible by 3 (number of positions strictly between). Hence the complement of E partitions into 39 triples {g^j,g^(j+1),g^(j+2)}. Let P be their starting exponents.

Let l be the bit-parity functional of mask 5. It vanishes on V and has value 1 on each 1/t_i. Choose W a four-dimensional complement of V in ker(l); one such W is span(5,8,16,32). For every i, F= W direct_sum V direct_sum span(1/t_i). For j in P take r_j^2=g^j and a B-slice D(r_j) U(r_j^-2 W) of size 16. In a fiber labelled t_i r_j^2, the normalized additive coordinate of M(t_i,z')D(r_j) is (z'+1)/(t_i r_j^2). The eight choices of z' form an affine translate of r_j^-2(V+span(1/t_i)), so the slice fills that q-element left-T-coset fiber exactly once.

For the exceptional slice use J U(W_J), where W_J=ker of bit-parity mask 14, size 64. By the coordinate calculation in the characteristic-transfer report, for each u in E the two X entries have additive coordinate difference 1/u; on either axis the two entries differ by t_0+t_2=5. Mask 14 has value 1 on all eleven differences. Therefore the exceptional slice fills every remaining nonaxis fiber and both axis fibers exactly once. Set B to the union of the 39 ordinary slices and the exceptional slice; |B|=39*16+64=688. Set A=T X, |A|=127*24=3048. All left T-cosets occur once, proving G=A B exactly.

The nonuniform-slice idea generalizes: for q=2^s, odd s, d=3, and a transfer of r bits, take V dimension r-1, three first-column t_i in multiplicative progression, and paired z sets z_i+t_i V+F2. Require normal common complements, two linear second-product subspaces meeting only at 0 and a third affine one disjoint from them, the nonzero union E partition-complementable by multiplicative triples, and one hyperplane avoiding all 1/u and the axis difference. Then ordinary slices of size q/2^r and one exceptional q/2 slice prove the requested split. Uniform existence of such parameters for r>=3 is not claimed.

## Exact verification

Run `python3 sims/psl2_128_complete_verify_agent21.py` from the problem directory; it independently reconstructs all three new certificates and enumerates 2,097,024 distinct products for each. The 688 certificate additionally checks the finite-field parameters above. Local direct replay of all three passed. For the earlier four run the existing `verify_even_partial_agent21.py` on the q128 bundle. These explicit finite proofs plus the stated analytic results exhaust all divisors. No original-problem verified count increment; external priority and independent review remain pending.
