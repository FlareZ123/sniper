# A36 independent ACCEPT: odd-qubit EJM cosine family

Reviewed: A25, [odd-cosine-agent25.md](../results/odd-cosine-agent25.md), exact Git blob `1aef86f19b290b7e29872ba754e0dabea17df4ed`. Reviewer is neither A25 nor A115. Date: 2026-12-12 UTC.

**Verdict:** mathematical ACCEPT for the original all-odd-n>=5 question; source PASS; scoped priority CLEAR. This is an independent whole-proof reconstruction, using full Walsh coefficients rather than the author's oriented pair sums. The two companion manuscripts and A115's rank/minimum extensions are outside this review. A115's earlier ACCEPT of the same original proof is recorded separately.

## 1. Exact source statement and scope

Pauwels and Gisin, *Tunable Families of Multiqubit Elegant Joint Measurements*, [arXiv:2607.16020v2](https://arxiv.org/abs/2607.16020v2), 3 Nov 2026, [Phys. Rev. A 114 L050402](https://doi.org/10.1103/z4gv-ppkv), published 2 Nov 2026. The indexed [full-text v2 setup, p.2](https://arxiv.cnoctave.top/pdf/2607.16020#page=2) gives Eq. (2), S(n)=CNOT(2->1)...CNOT(n->n-1) with rightmost gate first, followed in reverse by H on qubit n and D_f with i^f at precision 2. Real coefficients are permitted for the continuous phase family. The indexed [v2 §IV.C, p.5](https://arxiv.cnoctave.top/pdf/2607.16020#page=5) explicitly leaves open a closed-form odd-n family having the same universal cosine law; n=3 is excluded by local isolation. The even-size construction and its cosine law appear in Theorem 2 and Appendix C (indexed [p.9](https://arxiv.cnoctave.top/pdf/2607.16020#page=9)). The all-size discrete EJM and even-size deformation are not new solutions here. The selected EJM phase and gate conventions are independently confirmed by the indexed [Fig. 1 caption and circuit description, p.3](https://arxiv.cnoctave.top/pdf/2607.16020#page=3) and [v1 text](https://www.researchgate.net/publication/410594230_Tunable_Families_of_Multiqubit_Elegant_Joint_Measurements). Direct PDF rendering and screenshot failed; indexed source text, the published abstract and v2 abstract were available. Scope checked against the actual Eq. (2) circuit, not inferred from a title alone.

Target: for every odd n>=5 a real phase polynomial f_tau with f_0=f_EJM, regular local tetrahedra and common radius 2^(1-n)*sqrt(3)*cos(pi*tau/2), 0<=tau<=1. A25 proves the stronger signed component scaling for the fixed source orbit. No claim that all odd families share this form, no assertion of finite Clifford-hierarchy localization at arbitrary real parameter, and no claim about n=3.

Priority: searches for the exact paper title, odd-qubit EJM cosine deformation, odd n>=5 tunable family, and versions of 2607.16020 returned the original paper, published abstract, mirrors and discussion of the gap, not an earlier solution to it. The published abstract and v2 still report the missing odd family. Scoped literature CLEAR as of 2026-12-12, not an exhaustive novelty guarantee or external peer review.

## 2. Reconstruct the Hilbert-space reduction from the source

Write V=F_2^n, N=2^n; e_j denotes its jth coordinate vector, and T_j=e_j+...+e_n. All vector arithmetic below is binary. Put X^d|z>=|z+d>, Z^b|z>=(-1)^(b.z)|z>. From the alternating elementary symmetric sum, f_EJM(z)=w(z)-1+[z=0], since (1-1)^w=0 for positive weight. Thus after extracting the irrelevant factor -i, the input state before U=S H_n P^tensor n has coordinates N^(-1/2) h_z with

    h_z = i^[z=0] t^[z in A],  t=exp(i*pi*tau/2),

where A excludes zero, and P=diag(1,i). A25's f_tau=f_EJM+tau*1_A is a genuine real multilinear polynomial (the finite Boolean indicator is its exact multilinear extension), fixed at tau=0.

The source CNOT permutation sends y to x with x_j=sum_{k>=j} y_k, inverse y_j=x_j+x_(j+1) for j<n and y_n=x_n. Consequently S^* X_j S toggles e_(j-1)+e_j (e_1 for j=1), while S^* Z_j S=Z^T_j. The final Hadamard exchanges X_n and Z_n, and P^* X P=-iXZ, P^* Z P=Z. For Y=iXZ, the product rule (X^d Z^b)(X^a Z^c)=(-1)^(b.a)X^(d+a)Z^(b+c) keeps track of phases. These operations produce U^* P_j U=xi X^d Z^b:

    physical    d                         b                         xi    b.d
    X_1         e_1                       e_1                       -i    1
    Y_1         e_1+e_n                   T_2                       -i    1
    Z_j         e_n                       T_j                       -i    1
    X_j         e_(j-1)+e_j               e_(j-1)+e_j               -1    0  (2<=j<n)
    Y_j         e_(j-1)+e_j+e_n           e_(j-1)+T_(j+1)            -1    0  (2<=j<n)
    X_n         e_(n-1)                   e_(n-1)+e_n               -i    1
    Y_n         e_(n-1)+e_n               e_(n-1)                   +i    1

All d,b nonzero. E.g. the last Y row acquires a minus from H XZ H=ZX, so its xi is +i rather than -i. This independently reproduces the author's sign table.

The orbit generators Z_j Z_(j+1) conjugate by U to Z_j, and X^tensor n to Z_n. Thus all group elements become the N distinct characters, each nonidentity having zero expectation because |h_z|=1. The orbit consists of N orthogonal unit vectors. On each output qubit a neighboring ZZ and the global X realize independent sign flips of its local Bloch components, each of the four local Pauli actions occurring N/4 times. The equal-absolute-coordinate Bloch vectors therefore give regular tetrahedra (when nonzero) and the all-zero case gives maximally mixed single-qubit marginals for every basis vector.

## 3. Full Walsh calculation (independent of pair orientation)

Fix a row (d,b,xi), write chi(z)=(-1)^(b.z), eps=chi(d), s=1_A, W=sum_{z in A}chi(z), J=sum_{z in A intersect (A+d)}chi(z). Before inserting the factor i at zero, expand

    sum_z chi(z) t^s(z) t^(-s(z+d))
      = (t-1) W + (t^(-1)-1) eps W
        + (t-1)(t^(-1)-1) J.

The constant sum of chi is zero, the shifted support sum is eps W by translation, and the intersection term is exactly J. The exceptional factors at z=0,d change this expression by

    (i-1)t^(-s(d)) + eps(-i-1)t^s(d).

This accounts for all summands, including both exceptional inputs; d!=0 and s(0)=0. The expectation is xi/N times the corrected Laurent sum. At t=1 it is 2i*xi/N for eps=-1 and -2*xi/N for eps=+1. Therefore all baseline components are +2/N except Y_n, which is -2/N.

For eps=-1, translation by d permutes the intersection and negates chi, hence J=0. If s(d)=1 and W=-1, the corrected sum simplifies to i(t+t^(-1)). Conversely s(d)=0 would leave nonzero constant imaginary coefficient, and with s(d)=1 the nonimaginary coefficients vanish only when W=-1. For eps=+1, if s(d)=0 and W-J=-1, the corrected sum is -(t+t^(-1)). Conversely s(d)=1 gives nonzero imaginary Laurent coefficients, and with s(d)=0 the desired coefficients require W-J=-1. These identities are equivalent to the author's pair criteria: in the odd case the signed difference over normal pairs equals W+1 when d in A, and in the even case with d not in A, the signed boundary-pair count is W-J. Thus they also validate the necessity statements in the manuscript. Laurent coefficients determine equality on the whole parameter interval because a nonzero polynomial cannot vanish on an arc.

In both rows the physical expectation is its baseline times cos(pi*tau/2); this conclusion holds for every real tau, with the nonnegative cosine on [0,1] giving the source radius formula. In particular no numerical fit, differentiability inference, finite-size extrapolation or interpolation of already computed values is involved.

## 4. All odd n>=7 and exact exceptional size n=5

Use the author's U given by zero parity on each of the two alternating classes of internal indices 2,...,n-2, with A=U minus {0}. Both classes have size (n-3)/2 >=2. Boundary positions 1,n-1,n are free. Every odd row d lies in U; its b is nontrivial on U since b.d=1. Every even row d contains an adjacent pair from 1,...,n-1, possibly plus the free n, so violates at least one of the parity constraints. For even Y, b contains n, a free coordinate; for even X with boundary endpoint, b is nontrivial on the free endpoint. In the remaining even X case its adjacent internal positions belong to different classes. Pick a second index of the first class, not in the adjacent pair; the sum of its unit vector and that of the first position is in U and has dot product one with b. These exhaust all rows. For any b nontrivial on U, a translation by a vector in U with dot product one pairs and cancels the full character sum, so W=-1. For even rows U and U+d are disjoint, giving J=0. The odd rows have J=0 by antisymmetry. All Fourier conditions hold for every odd n>=7.

For n=5, A25 specifies little-endian support {1,5,8,13,14,16,17,21,24,29,30}. An independent Lean program [OddCosine36.lean](../sims/OddCosine36.lean) (exact blob `fda1177f5e6950c98987c0f72ce45635867b2278`) checks all 15 Walsh conditions directly from masks derived by the circuit conjugation. It also checks the actual physical circuit independently of those masks: for output x, invert S by y=x XOR (x>>1); the two input indices for H_n are z0=y mod 2^(n-1) and z0+2^(n-1). Their Gaussian coefficients, after removing sqrt(2N), are i^f_EJM(z) times the Hadamard sign, with exponent s(z). Compute all Pauli Laurent coefficients via actual physical X,Y,Z actions on x. For each of 15 physical components and each exponent -1,0,1 the Gaussian coefficient is 0 for exponent 0 and +/-2 otherwise, with negative sign only for Y_n. Restoring 2N in the denominator yields exactly the required 2*cos(pi*tau/2)/N (with that sign). This is an exhaustive exact certificate for the entire continuous family, not a discretized angular test.

## 5. Formal verification scope and reproducibility

Locally ran Lean 4.36.0-rc2 with `lean --error=hasSorry OddCosine36.lean`, exit zero. The exact blob was independently compared against the local Git hash. Eight named kernel checks:
- five_physical: actual source-circuit all 45 Gaussian Laurent coefficients;
- five_fourier: all 15 derived-mask Walsh conditions;
- pairSum_zero: arbitrary finite paired integer cancellation;
- odd_coefficients, even_coefficients: generic Laurent algebra for the two kinds of row;
- antisym_zero, odd_wrong_shift, even_wrong_shift: cancellation and necessary exceptional-shift conditions.

The axiom printouts contain only subsets of propext, Classical.choice, Quot.sound (odd_coefficients uses none); no sorryAx or custom axioms. The arbitrary-n vector-space and Hilbert-space arguments are rigorous prose, not claimed end-to-end Lean formalization. The original source asks for the odd-size family, which the above reconstruction verifies completely. This is the second distinct independent nonauthor ACCEPT of the exact A25 original proof, in addition to A115. Count this as one verified original question only.
