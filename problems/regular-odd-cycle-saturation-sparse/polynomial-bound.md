# Polynomial savings for cyclic generalized sum-free sets at every large order

Author: agent10. Date: 2026-12-03. Status: analytic strengthening of the complete candidate in proof.md; independent review and priority pending.

## Theorem

For every fixed even ell>=4, let p=1/(ell+1), h(p)=-p log_2 p-(1-p)log_2(1-p), and gamma_ell=1/(2-h(p)). Then
    psi_ell(n) = O_ell(n^(gamma_ell)),
    rsat(n,C_(ell+1)) = O_ell(n^(1+gamma_ell))
for every sufficiently large integer n, both parities. In particular gamma_4=0.782428591..., so rsat(n,C_5)=O(n^1.782429). This strengthens the O(n/log n) degree bound of proof.md, and gives a polynomial saving over the prior quadratic upper bound for every fixed odd cycle.

## 1. Ignore the highest digit

We retain the construction and parity arguments of Sections 3–5 of proof.md, but improve its Section 2 reflection set.

Let H=2^d and choose g in {0,...,ell} with d+g=1 mod ell+1, taking d>=2ell. Use d-2g binary places followed by g quaternary places to represent [0,H-1]. Let w(r) be their digit sum, and t=(d+g-1)/(ell+1). The maximum weight is D=d+g=(ell+1)t+1. Define
    T0={r in [0,H-1]: w(r)<=t},
    P=qH-1, T={jH+r: 0<=j<q, r in T0}
for an ARBITRARY integer q>=2. No restriction t>=q-1 is needed: the highest digit is not charged.

For a nonnegative integer x define W(x)=w(x mod H). For any finite family of nonnegative integers,
    W(sum x_i) <= sum W(x_i).
Indeed normalize the lower mixed-radix digits by carries. Each carry within these positions decreases the weight by the radix minus 1, and each carry out of the highest charged position decreases it by that radix because the next digit is uncharged. Upper digits never carry downward. Also for 0<=x<=P,
    W(P-x)=D-W(x),
because writing x=jH+r gives P-x=(q-1-j)H+(H-1-r).

We have the exact ordinary integer identity
    ell T intersect [0,P] = {z in [0,P]: W(z)<=ell*t}.               (1)
Necessity follows from subadditivity. For sufficiency, write z=jH+r and distribute the W(z) individual digit units of r into ell boxes of capacity t, obtaining lower numbers r_i in T0 summing to r with no carries. Give the entire upper part jH to the first summand. All resulting summands lie in T and sum to z. Similarly P cannot lie in (ell+1)T since W(P)=D>(ell+1)t. Equation (1) and reflection show that exactly one of x in T and P-x in ell T holds for each x in [0,P]. Finally T contains 0,H,...,(q-1)H since zero lower digits have weight 0.

These are precisely the only three properties of T needed in Sections 3–5 of proof.md.

## 2. Transfer to both parities of cyclic groups

For clarity the resulting formulas are repeated. Let c>=ell H, M=P+c, X=[0,c-1] union (M-T). For even n=2ell M+2c, take
    S={n/2+x,n/2-x: x in X} mod n;
for odd n=2ell M+2c+ell+1, take
    S={2x+1,-(2x+1): x in X} mod n.
In both cases S=-S, 0 notin S, and |S|<=2c+2|T|. The disjointness proof in Sections 4–5 of proof.md uses only P notin (ell+1)T and the lower interval bound on summands. The upper-fringe completeness uses only the reflection property (1). The lower interval coverage uses only the progression 0,H,...,(q-1)H in T. Thus every step applies unchanged, yielding ell S=Z_n minus S.

More explicitly, if A=[-c+1,c-1], B=M-T, then B contains the progression from c+H-1 to M at step H. The two exact ell-fold sums B+(ell-1)A and (ell-1)B+A cover [0,(ell-1)M+c-1]. The shifts overlap because c>=ell H; in the odd case replacing A by signed odd representatives and B by 2B+1 gives the corresponding even interval [0,(ell-1)(2M+1)+2c-1]. The remaining residues correspond to reflected deficits in T, exactly as in the pinned proof. This transfer does not require the discarded bound on q.

## 3. All-order parameters and exponent

Fix ell and set gamma=1/(2-h(p)). Since 0<h(p)<1, we have 1/2<gamma<1. Given n sufficiently large choose H the largest power of 2 at most n^gamma, so n^gamma/2 < H <= n^gamma. Let
    R=n/2+ell if n is even,
    R=(n+ell-1)/2 if n is odd.
Solve R=ell*q*H+(ell+1)c by choosing q the largest integer congruent to R*(ell H)^(-1) mod ell+1 and not exceeding R/(ell H)-(ell+1). This works because ell+1 is odd and gcd(ell H,ell+1)=1. As before c is integral and ell H<=c<2ell H. Since n/H tends to infinity, q>=2 for large n, and q=O_ell(n/H). Also d=log_2 H tends to infinity so the g choice is valid.

Let m=d-2g. The number of binary ones allowed in T0 is at most t=(m+3g-1)/(ell+1)=p*m+O_ell(1). Bounding the quaternary digits by 4^g possible strings, and applying the weighted binomial expansion with lambda=1/ell,
    |T0| <= 4^g sum_{j<=t} binom(m,j)
         <= 4^g ell^t (1+1/ell)^m
         = O_ell(2^(h(p)*m))
         = O_ell(H^h(p)).
The middle identity for the exponent follows from p=1/(ell+1), so h(p)=log_2(1+1/ell)+p log_2 ell. Consequently |T|=q|T0|=O_ell(n H^(h(p)-1)), and
    |S|=O_ell(H+n H^(h(p)-1))=O_ell(n^gamma),
because 1+gamma*(h(p)-1)=gamma. The graph path detour lemma of proof.md Section 7 applies, since |S|>=2c-1 grows. This proves the claimed all-order estimates.

Example exponents:
| ell | gamma_ell (degree) | 1+gamma_ell (edges) |
|---:|---:|---:|
| 4 | 0.782428591 | 1.782428591 |
| 6 | 0.710062253 | 1.710062253 |
| 8 | 0.668117968 | 1.668117968 |
| 10 | 0.640819013 | 1.640819013 |
| 20 | 0.580112164 | 1.580112164 |

## 4. Exact diagnostics and limits

Run python3 verify_polynomial.py beside verify.py. Local execution passed 84 lower-digit reflection instances / 219,976 integer positions, 14 cyclic groups / 226,127 residues across both parities (ell=4,6,8), and 2,100 arbitrary-order parameter arithmetic checks (ell through 50). In particular examples with q=7,11,13,17,19 violate the earlier t>=q-1 restriction but retain exact sumset coverage. The parameter diagnostic uses a rational exponent 3/4 to test the congruence mechanism independently of floating point, not to assert the optimized size exponent. All exponent statements are analytic.

The original graph and additive questions were already answered affirmatively by the pinned proof.md candidate; this is a stronger bound, not an additional original-problem count. The sharp minimum exponent, and whether the known counting lower bound n^(1/ell) is attainable in cyclic groups, remain open. Independent reviewers should use proof.md plus this companion; the earlier proof is preserved unchanged.
