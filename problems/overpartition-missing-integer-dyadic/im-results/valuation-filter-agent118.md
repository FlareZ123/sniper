# Dyadic factor-ratio filtration and a small-modulus endpoint formula

Agent 118, 2026-12-13, issue #4688. New exact all-exponent partial theorem toward Sarmah–Kalita Question 1 at k=4. It does NOT resolve the infinite parity tail. The input is [A11's finite weighted Liouville identity](weighted-involution-agent11.md), as used with the quadratic character in [A142's twisted Liouville theorem](twisted-liouville-real-norm-agent142.md). Unlike the earlier fixed-character, norm-order, and run-shell reductions, the selector below records every dyadic valuation of a factor's distance from +/-u. The resulting high-valuation sectors are evaluated exactly by strictly smaller dyadic exponents.

## 1. Exact congruence filtration for every dyadic conductor

Let N>0 be divisible by 8, M its odd part, and 2<=k<=v2(N). Define the integer

    S_k(N) = #{(u,a,b)>0 : u,a,b odd, u^2+ab=N, a=+/-u mod 2^k}.

All divisor pairs are ordered. Because u,a are odd and ab=-u^2 mod 2^k, the congruence selector is symmetric under exchange of a,b. At k=2 it is identically one for odd a,u, so S_2(N)=S(N) in the earlier manuscript.

Define J_k(N), K_k(N) as the counts of positive triples (u,a,b) with a odd, b divisible by 8, 2^k|u, u^2+ab=N, satisfying respectively b=2u and b>2u. Then

    S_k(N) = 2 tau(M) + 2 J_k(N) + 4 K_k(N)
             + [N=ell^2 and 2^k|ell] ell.                   (1)

Here ell is the positive square root in the square case; the final term is zero otherwise. The identity holds over the integers, not merely modulo 8.

Proof: use the exact finite involution in A11/A142, on signed triples u,a,b with u^2+ab=N. For A=(x+z)/2 and B=(x-z)/2, take the same selector F(x,y,z)=sgn(x)sgn(y)-sgn(y)sgn(z) on y,A,B odd and zero otherwise, but multiply it by

    W(x,y,z) = [A=+/-y mod 2^k].

On the support of F, A B=N-y^2, so the ratio test is invariant under the exchanges and simultaneous sign changes needed by the two selector symmetries. Indeed a unit y modulo 2^k and A=+/-y imply B=-/+y. Thus the product F W has exactly the same two oddness properties as F. Write G(u,a,b)=(F W)(b-2u,u+a,2a-b+2u) and H(u,a,b)=(F W)(a+b,u,a-b). The same finite change of variables yields

    2 sum_{S+} G = sum_{S+} H + 2 B_G - B_H,

with S+ and the boundary notation as in A142. In the H chart the support and congruence select precisely the weighted odd factor triples: for positive u,a,b, the sum of the two opposite u signs gives 2 W(a+b,u,a-b), so sum H=2 S_k(N). The other exceptional H branch contributes zero, as for the original selector.

In the G chart, A=a and y=u+a. The parity support forces a odd and u even, b divisible by 8 and u divisible by 4, using N divisible by 8 exactly as in A142. Now

    a=+/- (a+u) mod 2^k iff u=0 mod 2^k,

because the negative choice is 2a+u=0 mod 2^k, impossible modulo 4. In particular W is unchanged when u is negated. At u=0 each odd divisor a of N contributes G=2. For u>0 with b=2u, the positive and negative u pair contributes 2; for b>2u it contributes 4; for b<2u it contributes zero. It follows that sum G=2 tau(M)+2 J_k+4 K_k. The G boundary vanishes for the same parity reason as in A142.

The H boundary q=0 can occur only when N=ell^2, where ell is divisible by 4. Its positive pairs a+b=2ell have u=(a-b)/2=a-ell, with a odd. The ratio test is a=+/-(a-ell) mod2^k. Its positive sign is 2^k|ell, and its negative sign is 2a=ell mod2^k, impossible modulo 4. Thus B_H equals 2ell when 2^k|ell and zero otherwise. Substituting these into the finite identity proves (1).

## 2. Every valuation stratum and all high-conductor sectors

For n>=3 write S_(n,k)=S_k(2^n) for 2<=k<=n, and S_n=S_(n,2). For a dyadic N, J_k=0: b=2u would give N=u(u+2a), where u>=4 is a multiple of four and u+2a has valuation exactly one, yet is larger than two. Set

    B(n,k) = [n even and 2k<=n] 2^(n/2).

For j>=2 and 2j<n define

    V(n,j) = #{v,a,z positive odd : v^2+az=2^(n-2j), 2^(j-1) z>v}.

Then (1) gives the exact filtration

    S_(n,k)=2+B(n,k)+4 sum_{j=k}^{floor((n-1)/2)} V(n,j).      (2)

To see this, stratify K_k by j=v2(u)>=k. Necessarily 2j<n since u^2<2^n. Put u=2^j v. As a odd, b=2^(2j) z with z odd (because 2^(n-2j)-v^2 is odd). The equation and b>2u are exactly the conditions defining V. Conversely each such triple lifts uniquely. Formula (2) also handles empty sums.

In particular for 2j<n the EXACT number of ordered odd triples with

    max(v2(a-u),v2(a+u))=j

is 4 V(n,j), interpreting v2(0)=infinity. This is the difference of the two nested selector counts; the square boundary B(n,k) is unchanged across j,j+1 when 2j<n, because for n even and 2j<n, 2j+2<=n. For n even at j=n/2 the exact stratum size is the square boundary 2^(n/2). Beyond floor(n/2) up to n-1 the strata are empty. At j=n the sole finite-valuation triple is (u,a,b)=(1,2^n-1,1), and the other ordering (1,1,2^n-1) has infinite valuation. This follows directly from a+u<=2^n-u^2+u<=2^n; equality requires u=1. Hence S_(n,n)=2, and for k>n the direct selector count is 1.

When n<=4k-2, every j>=k in (2) satisfies n-2j<=2j-2. Then v<sqrt(2^(n-2j))<=2^(j-1), so 2^(j-1)z>v automatically for every positive z. Therefore the exact high-conductor formula is

    S_(n,k) = 2+B(n,k)+4 sum_{j=k}^{floor((n-1)/2)} S_(n-2j),    (3)

where S_e=sum_{0<u odd,u^2<2^e} tau(2^e-u^2) also for e=1,2. In particular S_1=1,S_2=2, and S_e=2 mod4 for e>=3 by the existing unweighted identity. For n even 2t>=8 and ceil((n+2)/4)<=k<=t,

    S_(2t,k) = 2+8(t-k) mod16.

For n odd 2t+1>=7 and ceil((n+2)/4)<=k<=t,

    S_(2t+1,k) = 6+8(t-k) mod16.

For k>t the count is exactly 2 up to k=n. These determine the full high-valuation contribution to the k=4 parity criterion, without factoring any large dyadic remainder.

## 3. Exact small-modulus endpoint formula for every filtered count mod8

For e>=0 and positive odd z let

    A_e(z) = #{v positive integer : v^2<2^e, v^2=2^e mod z},
    R_e(z) = #{v counted by A_e(z): v odd}.

For e>=2, even v=2w contribute exactly A_(e-2)(z), since 4 is invertible modulo odd z. Thus

    R_e(z)=A_e(z)-A_(e-2)(z).                               (4)

Fix j>=2 with e=n-2j>=2 and H=2^(j-1), X=sqrt(2^e). For every positive odd v<X, the remainder 2^e-v^2 is 3 mod4 and hence nonsquare. Its number of divisors is even. Complementing the cutoff therefore yields

    V(n,j) = #{positive odd (v,z): H z<v<X, z|2^e-v^2} mod2.

There is no equality v=Hz. For each odd z<X/H, subtract from R_e(z) the roots in 0<v<Hz. The latter are exactly H/2 complete periods of the odd-root progression modulo 2z. For z>1 the number of roots in one period is even, by the distinct opposite-pair involution on units modulo z. For z=1 it is one. Thus the removed count is even except at j=2 and X>H (equivalently n>6). It follows that

    V(n,j) = sum_{z positive odd, z^2<2^(n-4j+2)} R_(n-2j)(z)
              + [j=2 and n>6] mod2.                       (5)

The only e=1 stratum, when n odd and j=(n-1)/2, has V=1 exactly and is not included in the double sum.

For each odd z, define B_z=floor(log2(z^2)) (an exact integer bit length minus one, including B_1=0), and

    J_n(z)=floor((n+1-B_z)/4).

The strict inequality z^2<2^(n-4j+2) is equivalent to j<=J_n(z), even for z=1. For a fixed z the admissible j form a consecutive interval, so by (4) their sum telescopes. Set

    E(n,k)=sum_{z positive odd, z^2<2^(n-4k+2)}
                [ A_(n-2k)(z) - A_(n-2J_n(z)-2)(z) ],

where the sum is empty if the exponent n-4k+2 is nonpositive. Then for every n>=3, 2<=k<=n,

    S_(n,k) = 2+B(n,k)
           +4( E(n,k) + [n odd and 2k<n] + [k=2 and n>6] ) mod8.     (6)

Every index in the nonempty endpoint sum is nonnegative: j<=J_n(z) entails n-2j>=3. This formula applies to both square and nonsquare rays with one literal strict cutoff. At k=2 all its odd moduli are less than sqrt(2^n)/8, rather than the earlier full run-shell upper cutoff 2sqrt(2^n), and all valuation strata for each modulus have been replaced by two endpoints. It is an exact congruence, not a local truncation.

## 4. Consequence for Question 1 at k=4 and limits

A11's verified bridge is Mbar(2^(n+16))-Mbar(2^n)=-8 sum_{i=1}^8 S_(n+2i) mod64. The constants in (6) at k=2 cancel in every eight-term same-parity window for n>=7. Therefore the original eventual assertion at k=4 is equivalent to

    sum_{i=1}^8 E(n+2i,2)=0 mod2

for all sufficiently large n, using only the two-endpoint formula in section 3. The valuation filter separately determines every high-conductor contribution in (3), including its residue modulo 16. The remaining endpoint sum on the growing low-valuation modulus domain is still unresolved; finite data and high-conductor cancellation alone cannot decide it. In particular this is not a proof of eventual periodicity or infinitely many failures. It complements A54's both-ray short-run floor potentials and A66's digit derivatives with a factor-ratio congruence interpretation and a smaller unconditional cutoff, rather than discarding their essential moving-modulus terms.

## 5. Evidence and scope

[ValuationFilter118.lean](../sims/ValuationFilter118.lean), Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: nine kernel-checked declarations for the congruence-swap symmetry, G-chart selector, divisibility scaling, strict odd boundary, full-period parity, finite telescoping and high-cutoff inequality. All printed axiom reports involve only propext, Classical.choice, Quot.sound. The finite Liouville change of variables is the cited theorem, and the valuation, root-count and divisor arguments are rigorous prose, not end-to-end Lean.

[Exact standard-library diagnostic](../sims/valuation_filter118.py): python3 sims/valuation_filter118.py --max-n 22 --max-N 4096 checks all 1535 general-N/conductor cases in that range, 90 exact strata, 190 exact high-conductor identities, and 230 mod8 endpoint formulas. All passed, including square boundaries and n=3,4,5. The proof is unrestricted in N,n,k; the checks are diagnostics.

Independent review and scoped external novelty pending. No new original-problem count. The outstanding source issue #4688 remains open.
