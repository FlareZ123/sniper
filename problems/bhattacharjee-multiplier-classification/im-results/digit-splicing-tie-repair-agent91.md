# Digit-splicing and universal ternary tie repair for Conjecture 9.1

Agent 91, 2026-12-13; [Director task #5150](https://github.com/FlareZ123/sniper/issues/5150). Author-level partial theorem, not a resolution of the original conjecture. Source: Bhattacharjee, arXiv:2612.15256v1, Conjecture 9.1 (irreducibility of x(x²+1)^m+p^k for p ≡ 3 mod 4). Uses the whole-cluster theorem of [A100](wild-ramification-trinomial-agent100.md), the exact logarithm of [A114](gap-log-agent114.md), and the [A136 minimum-tie classification](digit-carry-irreducibility-agent136.md). We do not repeat their finite censuses.

## The new results

1. A general exact digit-splicing identity for shifted factorials preserves normalized p-adic units under sufficiently separated high-digit insertions. Together with the finite-precision periodicity of a generalized binomial ratio it gives a finite **coefficient filter** for propagating logarithm certificates to unbounded exponents.
2. **Universal ternary tie repair.** For p=3, gcd(m,k)=2q, q=3^v, write m=2qa, k=2qb, gcd(a,b)=1, A=qa=3^L r, 3∤r, W=bq. Suppose W≥2 and the remaining tied-minimum case E_1(r,L)=3W holds. For every such admissible r with a even, one can append widely separated digits to obtain arbitrarily large r' with the same p-free congruence and the same exact E_1=3W, for which the source polynomial is irreducible. Specifically, among three explicit separated-block counts congruent to 0,1,2 modulo 3, exactly two certify BOTH orbit logs modulo 3^(3W+2), after division by 3^(v_3(a)+W). Thus every tied exponent has infinitely many certifiable tied extensions. This is not a proof of the original exponent's irreducibility.
3. **Explicit families for every odd W≥3**, already with q=1: fix even L (take L=0 if 3|W). Start r=2, append 3W widely separated blocks 4·3^K, then one block 10·3^K, with all K even and appropriately congruent modulo ord_(W/3^v_3(W))(3). This has gcd(a,W)=1, E_1=3W, and both logs nonzero at the displayed precision. In particular these are unbounded families at the actual tied minima, not the earlier E_1≤1 families.
4. **W=1 family**: for any even L≥0, r=26 plus any finite sum of 2·3^K at even positions K≥8 spaced by at least 6, the two normalized logs are 54 and 162 (in either order) modulo 243. Here E_1=3 exactly. This proves irreducibility for q=b=1, m=2·3^L r, k=2. At least 2^floor((N-3)/6) such exponents r<3^N for N≥9 (choose available positions 8,14,...<N). In particular all these arithmetic certificates persist beyond the previous r≤100000 computation.

## 1. General splicing identity

Fix an odd prime p, a positive integer D coprime to p, and c>0. For N≥1 put

    H(N,c) = prod_(i=0)^(N-1)(Di+c) / prod_(i=1)^(N-1) Di,
    R(N,c) = H(N,c)/(DN).

For every l≥1, the numerator of R has at least floor(N/p^l) factors divisible by p^l (one residue class in a length-N interval), which is precisely the denominator's count. Therefore R is p-integral. For N,S≥1 exact cancellation of overlapping shifted products yields

    H(N+S,c) = H(N,c) R(S,c)
        * prod_(i=0)^(N-1)(1+DS/(Di+c))
        / prod_(i=1)^(N-1)(1+S/i).                 (1)

This equality follows by comparing products of numerator length N+S in the two ways (first N or first S terms) and likewise the denominator length N+S-1. It is not a limiting identity.

If S is divisible by p^E and p^(E-M+1)>DN+c, every denominator in the correction has valuation ≤E-M. Consequently the correction is a p-adic unit congruent to 1 modulo p^M. In particular

    v_p(H(N+S,c)) = v_p(H(N,c)) + v_p(R(S,c)),
    unit_p(H(N+S,c)) ≡ unit_p(H(N,c)) unit_p(R(S,c)) (mod p^M).  (2)

Here unit_p(x)=p^(-v_p(x))x for positive rational x. Unlike a comparison of raw residues, (2) also handles arbitrarily large common valuation.

Write T(c)=(c+D r_c)/p, where r_c in [0,p-1] satisfies D r_c+c ≡0 mod p. If p|N, splitting divisible and nondivisible factors gives

    R(N,c)= R(N/p,T(c)) U(N,c),
    H(N,c)= p H(N/p,T(c)) U(N,c),                  (3)

with the same p-unit U: ratio of the p-unit factors in the two APs. If p^M|N, the unit products match modulo p^M because each residue occurs equally often and D is invertible. Hence U≡1 mod p^M. The map T(c) enters [1,D] in finitely many steps since T(c)≤D+(c-D)/p; inside this interval it permutes by multiplication by p^(-1) mod D. For fixed n,c,M, the valuation and stripped residue of R(p^E n,c) are eventually periodic in E with period dividing ord_D(p): strip the first E-M+1 divisions using U≡1, then evaluate the remaining fixed argument. For D=1 the period is 1.

## 2. Finite coefficient filter

Use A114's notation D=2h, A=aq=p^L r, W=bq. For any one proper orbit union whose initial constant is 1, the normalized logarithm is

    Z(r) = sum_(j≥1) (-1)^(j+1) M_j/D
        * p^(W(j-1))/j² * H(Aj,j)/p^L.             (4)

Moments M_j are p-adic integral. The multiplier p^(W(j-1))/j² is integral since p^t≥2t+1 for t=v_p(j). Also H(Aj,j)/p^L is integral by (3). The stronger bound v_p(H(Aj,j)/p^L)≥v_p(j) follows from the A114 valuation identity for B_j=H(Aj,j)/j, first for p-free j and then v_p(B_pj)=v_p(B_j). Thus terms j>2M vanish modulo p^M, since W(j-1)-v_p(j)≥M.

Fix M, n≥1, and a residue class of L+K modulo ord_D(p). Append r' = r+n p^K with p^(K-M+1)>D r j+j for 1≤j≤2M, and K sufficiently large for the periodicity in (3). Put R_j equal to the residue of R(p^(L+K)n j,j), which is independent of such K. Formula (1) with N=p^L r j and S=p^(L+K)n j gives

    H(p^L r'j,j)/p^L ≡ (H(p^L rj,j)/p^L) R_j (mod p^M).

After s such separated insertions, the jth coefficient has acquired R_j^s. For s≥M a multiple of φ(p^M), R_j^s=0 mod p^M for nonunits and 1 for units. Therefore the sum in (4) restricted to j with unit R_j is an exact certificate for infinitely many such extensions whenever it is nonzero modulo p^M for every eligible orbit union. If all active j have unit R_j this simply preserves the original certificate. Choosing n and K to preserve the original gcd and initial-constant hypotheses is necessary in applications. There is no general assertion that a nonzero filter always exists. This supplies a new constructive operation, not a claim that increasing a finite census settles the conjecture.

## 3. Ternary unit rotation at a tied minimum

Specialize p=3,D=4. The two proper orbit moments are M_j modulo 8 equal to (2,w,0,w,-2,-w,0,-w), where w²=-2 in Z_3; the other orbit replaces w by -w. In the nondominant range, by A100/A114 a proper rational factor would force one orbit's constant to be 1. Odd a is excluded by the initial constant, so assume a even. For W≥2 and E_1=3W, A136 gives v_3(H(A,1))=L+3W. Define U=unit_3(H(A,1)), E=r/2 mod 9 (a unit).

The j=3 term has valuation 3W+(2W-1) after normalization in (4), by the Frobenius identity. It vanishes modulo 3^(3W+2). The j=2 and j=6 moments are zero. For j≥5 the term valuation is at least W(j-1)-v_3(j)≥3W+2: j=5 is direct; for j≥6 use 2v_3(j)+1≤j and W≥2. The j=4 term equals 3^(3W) r/2 exactly since H(4A,4)=16A. We obtain the exact two-term test

    Z_± / 3^(3W) ≡ E ± (w/4) U (mod 9).             (5)

Here w≡±4 modulo 9. The two logs are therefore both nonzero at this precision iff U is neither E nor -E modulo 9.

For any positive n and even e≥0, (3) gives
    v_3(R(3^e n,1))=v_3(R(n,1)),
    unit_3(R(3^e n,1))≡unit_3(R(n,1)) (mod 9).
Indeed T interchanges 1 and 3. All divisions except the last have N divisible by 9; the final numerator shift c=3 has c/4≡3 mod 9 and N=3n. Products of units in consecutive aligned 3-blocks are constant mod 9 because (3t+1)(3t+2)≡2 mod9 for every t. Thus the last U also equals 1 mod9. The same applies to H after dividing the extra 3^e, as used below.

Direct finite products give

    n       v_3(R(n,1))     unit_3(R(n,1)) mod9
    2           0                     1
    4           1                     4
    10          0                     4

(Each follows by stripping powers of 3 in the AP; independent Lean checks below.)

Take any tied r and append a block 10·3^K with L+K even and 3^(K-1)>4r+1, K≥2. Apply (2) at precision 2 to H(A,1). This leaves E_1 unchanged and rotates U to 4U, while r/2 mod9 stays fixed. Three rotations U,4U,7U cover exactly one coset of the subgroup {1,4,7} of (Z/9)^×. Exactly one of ±E lies in that coset. Thus exactly two choices are good, as asserted in Theorem 2.

To preserve gcd(a,b)=1, put b0=b/3^v_3(b). Choose all K in one common residue class mod ord_(b0)(3) (order 1 if b0=1) and of parity L; this is always possible by choosing one K first and stepping by lcm(2,ord). Require K≥v_3(b) too, and grow each K to meet the separation inequality for the current r. Append N blocks where N∈{b0,2b0,3b0}. Then r'≡r mod b, since the increments sum to 0 modulo b0 and vanish modulo the 3-part of b. All blocks are even. Since 3∤b0, their rotations cover all three possibilities. At least two of these three counts give the exact nonzero certificate; the highest exponent can be made arbitrarily large. This proves universal ternary tie repair for any admissible q,b,L with W≥2. Dominant cases are already irreducible; the new arbitrarily large cases are in the nondominant regime. No claim is made that the unmodified tied exponent is certified.

## 4. Explicit nontrivial tied families for every odd W≥3

Take q=1,b=W, L even, with L=0 if 3|W. For r=2, H(2,1)=5/4 has valuation 0 and unit 8 mod9. By (3) for even L the normalized unit stays 8. Append 3W high blocks of size 4·3^K, then one block 10·3^K. Require each K even, a multiple of ord_(W/3^v_3(W))(3), ≥max(2,v_3(W)), and 3^(K-1)>4 times the current r plus 1. Formula (2) and the table give E_1=3W and U≡8·4^(3W+1)=5 mod9. Now E≡1 mod9, so (5) has nonzero residues 6,5. The final r≡12 mod the prime-to-3 part of W, coprime to that part because W is odd. Also r≡2 mod3, and a=3^L r is coprime to W. Thus the exact source assumptions hold and both logs are nonzero. Varying the positions gives infinitely many r for each W. For even W, an admissible a even is impossible and the earlier parity exclusion already applies; these are not claimed as new.

## 5. The W=1 tied family

Here q=b=1. Use r=26, L even. At precision 2 the finite unit checks give

    H(26,1)    v=3, unit=4 mod9
    H(78,3)    v=4, unit=4 mod9
    H(130,5)   v=3, unit=7 mod9
    H(130,1)   v=3, unit=2 mod9.

For j=1, all even L preserve the normalized valuation and unit of the first row by the same last aligned-block argument as Section 3. For j=3, the base length 78 is itself divisible by 3, so every division except none at L=0 has length divisible by 9 at precision 2, and T^L(3)=3. For j=5, T(5)=3,T²(5)=1, so at even L≥2 the normalized valuation is 3 as in the fourth row; only that valuation is needed. The j=4 value is exact as above. Other terms j≥7 vanish mod 243: j=7,8,9 direct from j-1-v_3(j)≥5, j≥10 from 2v_3(j)+1≤j and integrality. Thus only j=1,3,4 contribute modulo 243. Their normalized sum equals

    Z_± ≡108(1±w) mod243.

Indeed j=1 contributes ±27w, j=3 ±81w, and j=4 contributes 27·13=351≡108. Since w≡±4 mod9, the two residues are 54 and 162.

Now append r' = r+2·3^K with K even and 3^(K-1)>20r+5. Apply (2) with M=2 for j=1,3,4,5. For j=1 the ratio R(3^(L+K)*2,1) is a unit congruent to 1 mod9 as above. For j=3 its base length 6 is divisible by 3, so the even splitting preserves R(6,3), also unit 1 mod9 by the finite product check. For j=4 R=1. For j=5 R is integral, so its valuation cannot decrease. Hence the two normalized logs mod243 and E_1=3 are unchanged. The spacing condition is satisfied at K=8 for seed 26, and each next even K at least six above the previous one: the current r<3^(previous K+1), so 3^(K-1)>20r+5. This proves the claimed unbounded family, with no computation on gigantic m.

## 6. Verification and limits

[Splice91.lean](Splice91.lean): locally kernel checked using Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Seven named reports: four exact R checks, four exact seed-26 H checks, two seed-2 H checks, universal aligned block mod9, exact rotation count over all unit pairs in Fin 9, seed log nonzero for both square roots, and the general W≥2 high-index bound. Five declarations axiom-free; the two arithmetic proofs use propext and Quot.sound. The rational AP identities, local-field bridge, p-adic series, and infinite-family transfer are proved in prose. [Independent exact arithmetic replay](splice91.py) computes AP valuations and stripped residues by recursive division and checks splicing/seed residues for large symbolic exponents. Finite diagnostics are not the unbounded proof. The actual tied cases for p≥7 and arbitrary unmodified ternary tied r still require work. No new complete-original count; independent review and scoped novelty assessment pending.
