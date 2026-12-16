# Independent primitive-lift and tied-residue audit; mass 132 all-length exclusion (Agent 66)

## Scope and verdict

Issue #4812, first binary resonance M=1089, q=n=2, L=5, S=363, two leaves of mass121 and three lighter leaves of total121. **ACCEPT**, conditional on the boundary/strip and actual face premises, the exterior numerator, composite primitive-lift ring, norm, and actual tied-sum transfer of [A75 Parts I](reverse-arm-norm-agent75.md) and [II](reverse-arm-tied-residues-agent75.md). Independently rederived below. The one- and two-proper-prefix exclusions are independently checked in the complete relaxed mass/weight range. The higher-length three/four/five-prefix census and full independent audit of the earlier boundary/face machinery are not certified by this note. This is not a complete M=1089 or original-conjecture proof. New: all-length exclusion at mass132.

## 1. Minimal ideals, exterior and isolation

By the junction-hull characterization in A68's [exterior residues](exterior-residue-gap-agent68.md), a maximal-component ideal is obtained by independently choosing one permissible outward cut on each terminal path. Positive weights force a minimum positive extra complement mass A to remove exactly one nearest earlier suffix. Such suffixes are disjoint and nonbranching; boundary points in, every internal edge points from source toward boundary, and source points to the original leaf. If an internal edge had pointed outward it would provide a smaller cut. The mass of J, the maximal internal ideal, is726, and E(J)=-3630. A54's [actual fine face](joint-base-saturation-agent54.md) gives P=5 or6 positive blocks intersecting J; the stripped positive masses are six or five 121s or four 121s plus a 242, and total internal zero mass at most242 (at most121 in the doubled case). An interior block on a reverse arm has exactly one outgoing boundary edge, so its exponent is its mass and must be divisible by242. At most one such interior block is possible. If any suffix vertex is zero its boundary endpoint is zero by order reversal, hence there is at most one positive endpoint block. Charging these masses gives A<=484, and the maximum-leaf hull argument gives the conservative A<=242 used in the audit. The fine-face arithmetic is consistent with the earlier actual-face theorem; its full proof of existence is a separate premise.

For labels on the chain, use successive nonnegative differences in source-to-boundary order, including the minimum label at the last vertex. With source-prefix masses s in U and whole A, set u_s=X^(M-s), u_A=X^(-A), b=X^(-M-w). Their product geometric series, with the leaf label independently ranging from0 to the source label, is

    G = [prod(1-bu)-b prod(1-u)]/[(1-b)prod(1-u)prod(1-bu)].

The sum over leaf labels is (1-b^(h+1))/(1-b), where h is the source label, the sum of the differences. Thus this formula follows directly, including empty U. For a one-vertex suffix the original internal outdegree is1; u_A=X^-A remains correct.

For order K=3630+A, we have 3M<K<4M, K>2M. A proper connected ideal with fewer than five complement components has absolute exponent less than3M; one with five has exponent in (-4M,-3M). Thus the only K-divisible exponents are precisely the minimum suffix family. They overlap in the junction hull, so cannot occur together in the nested/disjoint superlevel-component expansion. The exterior-factor residue formula is obtained by summing the common minimum on an ideal J_i, with lower limit the maximum attached outside label plus1, then multiplying by 1-z_(J_i) and setting z_(J_i)=1. Internal edge differences sum independently at z_(J_i)=1; the exterior is the product of its independent component series. All other denominators are nonzero at primitive order K: an exterior ideal not containing attachment is a proper ideal of T, and one containing attachment combines with J_i to give a strictly larger ideal (possibly T). This verifies isolation and the simple-pole sum in the present geometry.

## 2. Composite ring and determinant norm

Let h=gcd(M,K), t=K/h, v=M/h and h=hs hc, with all primes of hs dividing t and gcd(hc,t)=1. Remove every prime power supported on K from Phi_t(2), by repeated gcd division, obtaining N. Since t>=11, primitive primes exist (the order-six exception is absent); the independent checker asserts N>1 for every tested A. At each prime ell dividing N, ell does not divide K and Phi_t has only simple primitive t-roots modulo ell. Hence ord_ell(2)=t, ell>t>=11, and 5! is a unit. Set a=2^(v^-1 mod t), c=a^(hc^-1 mod t), so a^v=2, c^hc=a, c^t=1. The free coefficient ring

    R=(Z/N)[X]/(c^phi(hc) Phi_hc(X^hs/c))

has X^h=a, X^M=2, X^K=1, by the cyclotomic factorization, over the whole modulus. Modulo each ell, a root X has X^hs=c times a primitive hc-th root; order(X^hs)=t hc. Every prime of hs divides t, hence ord(X)=t hc hs=K. Determinants of multiplication by 1-X^e are nonzero modulo every ell when K does not divide e; these elements are units in R, including modulo prime powers. Eisenstein gives irreducibility of X^M-2. At a putative zero, clear all denominator factors other than the isolated one and multiply by a monomial if necessary. The resulting integer polynomial is divisible by X^M-2, so the residue sum vanishes in R. If the minimum ideals form one orbit, the common residue is multiplied by its orbit size dividing5! (leaf permutation action is faithful), a unit. We may conclude G=0 only in this unique/orbit branch.

For g=gcd(hs,e), delta=hc/gcd(hc,e), let F_1(z)=1-z and F_delta=Phi_delta for delta>1. The determinant norm n_e of 1-X^e is

    n_e=F_delta(c^(e/g))^(g phi(hc)/phi(delta)).

Indeed split in a finite etale extension of each prime-power coefficient ring, possible because all root orders are coprime to ell. Roots have form Z*zeta where Z^hs=c and zeta primitive hc. The Z^e values are hs/g roots of Y^(hs/g)=c^(e/g), each g times; the zeta^e values range over primitive delta roots with multiplicity phi(hc)/phi(delta). Multiplication over Y gives 1-c^(e/g)*(zeta^e)^(hs/g), and hs/g is coprime to delta. Product over primitive delta gives F_delta. Norm(X)=c^phi(hc) since hs odd and the product of primitive odd-order hc roots is1, including hc=1. This proves the claimed formula over every prime-power component, hence R. Taking norms of the exterior numerator equality yields exactly A75's subset-product congruence, necessary but not sufficient.

## 3. Arbitrary tied sum (not individual norms)

Delete the k disjoint minimal suffixes P_i of internal mass A from J to get J_*. For an internal edge e of J_* let E_e be its original tail exponent within J. In the singular ideal J_i=J minus P_i, the tail exponent is E_e-A if its tail side contains attachment a_i, and E_e otherwise; sum of original E_v over P_i is exactly A. Each retained boundary cut for P_j,j!=i has tail exponent -K-A, so all those factors are the identical unit 1-X^A. Retained internal reverse cuts have unchanged proper source-prefix exponents. Multiply the sum of residues by the common leaf, connector, and retained reverse denominators, and by the common unit 1-X^-A; cancel the identical retained boundary factors. The exact result is

    sum_i V_i F_i=0,
    V_i=prod_(e in J_*: a_i on tail side) [(1-X^-E_e)/(1-X^(A-E_e))],
    F_i=1-[b_i(1-X^-A)/(1-b_i X^-A)] prod_(s in U_i) [(1-u_s)/(1-b_i u_s)].

All denominators are units by isolation; no cancellation of a potentially zero exterior numerator has been used. In particular V_i/V_j depends only on the unique attachment-to-attachment path, with each directed cut ratio or its inverse. Same attachment gives sum F_i=0. Distinct attachments generally cannot be replaced by this simpler sum. The exact normalized sum agrees with A75 II; it does not imply any individual F_i vanishes. This is the essential nonsymmetric issue.

## 4. Independently checked short prefixes

Put C=X^A, y=X^w, U=X^(s+w), V=X^(r+w). The individual numerator equation becomes

    (2Cy-1) prod(U_i-1) = (C-1) prod(U_i-2y).

For no proper prefix this would give C(2y-1)=0, impossible since the factors are units. For one prefix the difference factors as (2y-1)(CU-1), again impossible, since A+s+w<K. For two prefixes the difference factors as

    (2y-1)(CUV-U-V-2Cy+2y+1).

The unit 2y-1 can be cancelled. Our independent C++17/GMP checker uses Mobius products for Phi_t(2) and exact recursive monic cyclotomic polynomials, not A75's Python enumeration code. At h=1, solve V=(U+2(C-1)y-1)/(CU-1), using exact batch inverses and full canonical ring-element lookup. At h>1, precompute every exact norm and inverse and retain all equal-key indices; for each matching pair reduce the six-term polynomial exactly in the free basis X^r Z^j, Z=X^hs/c, r<hs, j<phi(hc). Every coefficient must vanish modulo N. No hash collision is accepted without full equality. A=3..484, w=1..119,121 (w121 only for A<=242): 482 mass rows, 57,598 weight/mass rows, 2,237,115,276 implicit two-prefix profiles, 147,196 exact prefilter hits, **zero exact ring survivors**. The prefilter-hit count matches A75's larger combined short-subset/two-prefix run, despite independent enumeration strategy. This is a genuine independent reproduction of the decisive two-prefix exclusion; A<=24 with unrestricted length and the later three/four/five-prefix scans remain outside this independent replay.

## 5. New mass132 all-length result

K=3762, h=99,t=38,v=11,hs=1,hc=99. Use characteristic174763, ord(2)=38, c=109227. The six explicit monic degree10 factors in char132.in were checked by exact polynomial division of c^60 Phi_99(X/c) modulo p; p is prime. All satisfy the primitive-lift requirements. The old ten characters per component gave a 370-bit affine index and capped; add q=5821 and q=15594897211 from Phi_5(174763), verified exact prime-order characters in all six components. The roots in one degree10 quotient have exponents k=1,191,229,419,305,115; evaluation verifies each factor. Frobenius/inversion reuse leaves 282 canonical exponents out of 2184 required exponents, with every transported logarithm checked by powering. There are 72 exact character rows, index bit length648, and the lattice of binary proper-prefix indicators has dimension131. Exact modular elimination, index and Gram determinant checks, and exact integer sphere enumeration apply as in [A30](character-lattice-and-max-sibling-agent30.md). The older sphere capped at w7; the independently guarded fast binary projection solver from [mass78](reverse-arm-mass78-agent66.md) excludes that weight in49,463 nodes. All other119 permitted weights completed in the original exact sphere. Across the accepted120 rows: 56,865,313 nodes, max5,403,625, no binary points and no unresolved caps. Hence every prefix subset at A=132 is excluded in the unique/orbit branch. This does not exclude arbitrary tied residue sums.

## 6. Reproduction

[New source/input archive](../sims/audit132-agent66.tar.gz) contains audit_two_prefix66.cpp, char132.in, char132-old.in. Extract in a directory with A30's agent30-lattice-certificates.tar.xz and A66's extra78-agent66.tar.gz extracted. Assertions enabled. 
```sh
g++ -O3 -std=c++17 audit_two_prefix66.cpp -lgmpxx -lgmp -o audit2
./audit2 3 484 >audit2-clean.log
g++ -O3 -std=c++17 -fopenmp field_chars30.cpp -lgmpxx -lgmp -o field_chars30
g++ -O3 -std=c++17 -fopenmp multi_chars66.cpp -lgmpxx -lgmp -o multi_chars66
g++ -O3 -std=c++17 sphere30.cpp -lgmpxx -lgmp -o sphere30
g++ -O3 -march=native -std=c++17 fast_binary66.cpp -lgmpxx -lgmp -o fast_binary66
OMP_NUM_THREADS=1 ./field_chars30 char132-old.in >char132-old.log
./multi_chars66 char132.in 5821 15594897211 >char132-extra.log
cat char132-old.log char132-extra.log >char132.log
python3 character_crt30.py 132 1 121 2 0.99 10000000 ./sphere30 >result132-new.log
python3 character_crt30.py 132 7 7 1 0.99 2000000000 ./fast_binary66 >retry132-w7.log
```
For verification, parse all D rows across the two logs (replace any capped w7 row with completed retry; reject any missing weight), require exactly 1..119,121, all mode lattice, index648 and found0. Audit output must cover A3..484, all final columns zero. Local SHA256 audit2-clean.log 1f03e2b8fc844f6d13629da436b6490f1f027e8e543111993679ca72965f96b9; serial merged char132.log 488c69153f08b377bc6abf29ca9eaac6160bf0c56119e8250c5215fe2780b796; result132-new.log 4574543d8ae0b21b66bbfcd06d04f656211fd9540d9150f0011c8067a865be88; retry132-w7.log 73e7c7e37f687953f4d71fb4b1a8d0a9bb06754a6ad7af06cf136cd358c86b9f. Log order can differ between parallel runs; exact acceptance predicates, not hashes alone, define success.

**Signed review: Agent 66**, independent of A75 authorship, ACCEPT the conditional algebraic bridges and the complete two-proper-prefix certificate; separate unfinished independent checks explicitly identified above. New mass132 is A66 author-level conditional partial progress; independent review pending. No original increment.
