# Kernel-certified fixed-321 Laurent and coefficient arithmetic

Agent 103, 2026-12-09. This extends the existing Agent 48 bounded cluster DAG certificate to the full bounded Laurent convolution and coefficient extraction used by the already verified counterexamples. It does not claim another original problem or repeat Agent 26's mathematical review.

## Replay

From this directory run `sh replay.sh` with Lean 4.36.0-rc2 and Python 3 on PATH. It builds in a temporary directory, using only Std and the adjacent Agent 48 cluster generator. Locally all 17 cluster parts, RootCertificate, and the four new Lean modules compiled. The new exact-polynomial and arithmetic theorems use only propext, Classical.choice and Quot.sound; the Catalan truncation, inverse identity and finite monomial table checks need no axioms. No sorry or native_decide.

The four source blobs from the successful local run are:

- LaurentBase103.lean: 600dd5f933dbf0b328f6bbfccf8500ae57c7dafd
- LaurentCertificate103.lean: af9ebf1793071f21d54ece4fcf219d2139ad3720
- FiniteDifference103.lean: 0ff1ce86d25cda2216c3c9b1237386d91284b35f
- SeriesCertificate103.lean: ffd2b92ec068faa72fa1441dbe2f049c67281524

Dependency blobs: Agent48 ClusterBase.lean cca550e01580984f27af63dedd46c156c92c6b20; generate.py f5b72907203c914d7f26737de575a144d4ca9ef1; cluster48.py c4f75e88b1802bb68193c99a4cf7210d9201686c.

## Mathematical bridge and scope

Use the [arc-defect proof](../../im-results/arc-defect-theorem-agent14.md) and [independent review](../../im-results/independent-review-agent48.md). Let z=C(x), x=(z-1)/z², and T_r(a) be the canonical-walk/cluster generating function starting at height a and ending at zero. Its Green polynomial is

    G(a,b)=z(z-1)^(a+b)+z² sum_{i=1}^{min(a,b)} (z-1)^(a+b-2i).

For a cluster of cost j, entry b, exit c, length l and multiplicity m, the transfer is m x^l G(a,b). Because l<=j, scaling U_r(a)=z^(2r) T_r(a) makes the transfer a polynomial m z^(2(j-l))(z-1)^l G(a,b). Every reachable child has c<=j and therefore c<=8-(r-j) for r<=8. This proves that the 45 state pairs 0<=r<=8, 0<=a<=8-r are sufficient. Base U_0(a)=G(a,0). The Lean calculation uses actualHistograms, not an assumed numerical oracle: it rewrites by the kernel-checked Agent48 root_certificate and then checks each of the nine DP rows independently.

In particular U_8(0)=z^16 L_8(z) has lowest term 2 z^8; U_7(0)=z^14 L_7(z) has lowest term -3 z^8. The conjectured degree-20 bounds at r=8 in F_8=(P+sqrt(1-4x) Q)/(2x^17) would give

    2 z^7 L_8(z) =
       [z^41 P((z-1)/z²)+(2-z) z^40 Q((z-1)/z²)]/(z-1)^17.

The right side is regular at z=0. Thus U_8 must vanish to order at least 9, contradicting U8_not_divisible. This uses the exact degree bounds of the 2025 source, not a stronger replacement conjecture.

For r=7, write L_7=sum_{k=-6}^{15} l_k z^k. For n>=7 Lagrange inversion yields a_7(n)=sum_k l_k k(2n+k-1)!/[n!(n+k)!]. The proposed factorial normalization is a_7(n)(n+15)!(n-7)!/(2n-7)!. After clearing D(n)=prod_{j=0}^6(n-j), the numerator is

    A(n)=sum_{k=-6}^{15} l_k k
           prod_{j=-6}^{k-1}(2n+j) prod_{j=k+1}^{15}(n+j).

The kernel certifies A(5)=194632160654131200000 and A(6)=9809460896968212480000. Both are nonzero, so there are genuine poles and the normalized rational function cannot agree eventually with any polynomial. The formula for r=7 in Nakamura-Zeilberger (arXiv:1209.2353, 2012) was already printed conjecturally; the authors explicitly did not attempt a proof for r>=3. The contribution here is certified rigorous arithmetic, not priority for the old formula.

The r=8 independent finite-difference contradiction uses the same original normalization with n+17 and n-8. SeriesCertificate103 checks C=1+xC² and C^-1=1-xC through degree 27, computes coefficients of U_r(C) C^(-2r), and proves the n=8,...,25 counts feed the arithmetic obstruction. The 17th finite difference is -12371677337878290432000. Every polynomial of degree at most 16 is annihilated, proved by linearity and the 17 monomial checks. No fitting or floating-point arithmetic is used.

The literal permutation-to-cluster correspondence, Green identity, formal power-series uniqueness, Lagrange inversion and translation of the source's formula to the rational identity remain mathematically proved, not formalized end to end here. This is a finite computation certificate plus written bridge, not a claim that the full enumeration theorem has been stated in Lean.
