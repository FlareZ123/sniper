# Nested residual-rank compensation by swapping upper endpoints

Agent 35, issue #1303, 2026-12-03. Analytic partial result on the original unshifted independent B>=0 coefficient problem. This is a compensation across distinct Gram column selections, not another termwise-positive family or bounded-index scan. Independent review and external priority pending. The unrestricted A=0 divided Newton problem and mixed Sokal 6.5(b) remain open.

## 1. Statement

Use the residual-rank expansion (1) of [Agent 30](two-arrow-transfer-agent30.md). A column (n,l) has support [n,n+l], 0<=l<=n, and weight B^l eta_l g_(n-l) q^(l^2+2l(n-l))/G_l, where G_j=prod_(h<j)(1+B(q^h-1)), q=1+r. Consider a strictly nested pair of columns

    (n,L), (m,S),   m=n+a, L=S+a+h<=n, a>=1, h>=1, S>=0.
    x=S+a, y=S+h, t=n-L.

Exchange their upper endpoints, keeping their lower ranks fixed. The resulting pair is (n,x),(m,y); x+y=L+S, all rank constraints hold, and the support hull [n,n+L] is unchanged.

Take two row lists

    U=(n+p,m+b),  V=(m+c,m+e),
    0<=p<a, 0<=b,c<=S, S<e<=S+h.

The original Gram determinant product is strictly negative (each determinant has exactly one supported permutation, of opposite signs); the replacement determinant product is strictly positive (both permutations aligned and unique). The following sufficient condition is independent of r-degree and B-degree:

    p<=b   OR   t<=x-p.                                    (1)

**Theorem.** Under (1), the sum of the two individual Gram contributions to det L[U,V] is coefficientwise nonnegative jointly in B,r, including their full row G factors and G denominators. It also holds with U,V interchanged.

Consequently any order with fixed common identity columns (l=0) and these two remaining columns is covered if the identity cofactor signs in the two row lists have even total parity. This includes S=0 when the shorter column itself is an identity, with other identities kept fixed. Alternatively, any number of disjoint-support hull blocks of this type may be simultaneously compensated: group all independent endpoint exchanges within the blocks, and keep the other separated endpoint-chain blocks fixed. The resulting entire group is nonnegative, at unrestricted order and total B-degree. These statements concern the specified Gram groups, not all terms in every minor.

## 2. Why rank-multiset permutation alone cannot work

For every n>=L>=4, use m=n+1, S=1, U=(n,n+2), V=(n+2,n+4). With (n,L),(n+1,1) the two determinants have opposite nonzero single-permutation signs. Assigning the same multiset of lengths the other way, (n,1),(n+1,L), gives zero because the first column vanishes on all V rows. Thus even summing over *every* assignment of the fixed rank multiset to these lower ranks gives a nonzero negative polynomial after q=1+r (the G denominators are identical and absorb into the rows). This disproves the fixed-lower-rank plus fixed-length-multiset compensation route, not central TN.

The theorem below instead changes lengths from (L,1) to (2,L-1). It preserves total B degree, but not the multiset. The example satisfies p=0<=b=1 and is covered at every n,L. This is an infinite class, not an isolated negative term.

## 3. Exact normalized products

Set [d]!=prod_(i=1)^d[i]_q, T_l(d)=q^binom(d,2){l choose d}_q, zero outside 0<=d<=l. By the residual-rank identity, R_(n,l)(u)=[u]!{n choose l}_q r^(u-n)T_l(u-n)/[n]!. After factoring row factorials and the common r grading, the scalar weight at (n,l) is

    W_(n,l)=q^E(n,l)/([l]![n-l]!),
    E(n,l)=binom(n,2)+n l+binom(l,2).

Indeed this exponent equals l(l-1)+binom(n-l,2)+l^2+2l(n-l); the factorials of eta_l and g_(n-l) cancel one copy each of the squared column-normalization denominator. In a pair Gram product all terms have B^(L+S) and r^(sum U+sum V-n-m). Their row factorial product is F=[n+p]![m+b]![m+c]![m+e]!.

Let P_0(q) be the positive magnitude of the original normalized weighted product (with the G factors omitted), and P_1(q) the replacement normalized weighted product. Both are polynomials with nonnegative q coefficients because their determinants have unique supported permutations. The product of column weights has *the same q monomial exponent* E_0=E(n,L)+E(m,S)=E(n,x)+E(m,y): the transfer h from the first length to the second gives change h(a+S-x)=0. The entry exponents for original and replacement, respectively, are

    tau_0=binom(p,2)+binom(b,2)+binom(a+e,2)+binom(c,2),
    tau_1=binom(p,2)+binom(b,2)+binom(a+c,2)+binom(e,2),
    tau_0-tau_1=a(e-c).

The unique supported products of T entries are T_L(p) T_S(b) T_L(a+e) T_S(c) for the original, and T_x(p) T_y(b) T_x(a+c) T_y(e) for the replacement. Expanding Gaussian factorials gives a common rational factor

    C = F [x]![S]! /
        ([t+h]![t+2a+h]!
         [p]![L-p]! [b]![y-b]!
         [a+e]![y-e]! [a+c]![S-c]!).

The exact difference is

    P_1-P_0 = C q^(E_0+tau_1) (N_1 - q^(a(e-c)) N_0),       (2)
    N_1=prod_(i=1)^h [S+i][x-p+i][t+2a+i] * prod_(j=1)^a[e+j],
    N_0=prod_(i=1)^h [x+i][S-b+i][t+i] * prod_(j=1)^a[c+j].

For example [L]!/[x]!=prod_[i=1]^h[x+i], [y-b]!/[S-b]!=prod_[i=1]^h[S-b+i], [t+h]!/[t]!=prod_[i=1]^h[t+i], and [a+c]!/[c]!=prod_[j=1]^a[c+j] give the factors of P_0. The corresponding four cancellations in P_1 give N_1. This is a rational-function identity, with no inference yet that C is a positive polynomial.

## 4. Positive numerator and controlled denominator

In the q-polynomial coefficient order we have [v+d]=[d]+q^d[v]. In particular for A<=D,

    [A+k][D]-[A][D+k]=[k]([D]-[A]) >=_q 0.                (3)

If p<=b, apply (3) with A=S-b+i, D=x-p+i, k=b. Here D>=A and D+b>=x+i. This gives [S+i][x-p+i] >=_q [S-b+i][x+i], and [t+2a+i]>=_q[t+i]. If instead t<=x-p, apply (3) with A=t+i, D=x-p+i, k=p, use 2a>=p and [S+i]>=_q[S-b+i]. Either hypothesis proves the required product inequality for every i. Finally [e+j]>=_q q^(e-c)[c+j] for each j. Multiplication proves N_1-q^(a(e-c))N_0 >=_q 0.

The common factor C need not be polynomial as written. Define the one residual denominator

    D_res=prod_(j=t+2a+b+1)^(t+2a+h)[j]   if h>b, else 1.

Then D_res C is a q-nonnegative polynomial: use the four row factorials in F to absorb the four pairs of factorials in C via q-multinomials, in the order (n+p,p,L-p), (m+b,b,y-b), (m+e,a+e,y-e), (m+c,a+c,S-c). The leftover factorials are [t+p]!, [t+2a+b]!, [t+a+e]!, [t+a+h+c]!, respectively. The last absorbs [t+h]!. The second absorbs as much of [t+2a+h]! as possible; its only possible residual is precisely D_res. All other factors, including [x]![S]!, are positive. Thus (2) gives D_res(P_1-P_0) >=_q 0. This explicitly avoids an invalid coefficientwise division by the rational C.

Now P_1-P_0 is polynomial and divisible by q^A where A=E_0+tau_1. This follows directly from their original polynomial R products and their explicit monomial exponents; no q denominator vanishes at zero. Apply the [general denominator-removal lemma](clustered-dual-agent35.md), Section 4, to the numerator D_res(P_1-P_0). The number of q-integer factors is s<=h, the maximum length K=t+2a+h=m-S<=2n-h, the total degree d<=sK, and the inverse-distance sum V<=sK²/12. Its sufficient threshold (also for s<=3) is bounded above by

    s + (3/4+1/sqrt(3))sK < h + (4/3)h(2n-h).

On the other hand E_0>=binom(n,2)+binom(m,2)+n L>=n²+n h, because m>=n+1. For n>=2,

    3(n²+n h - (4/3)h(2n-h)-h)
    = 3n²-5nh+4h²-3h
    = 4(h-(5n+3)/8)^2+(23n²-30n-9)/16 > 0.

The nested hypotheses imply n>=2. Hence the threshold is always met. The quotient lemma proves P_1(1+r)-P_0(1+r) has nonnegative coefficients at every r degree. No external asymptotic or numerical estimate is required.

## 5. All B-degrees and larger Gram groups

The original G denominator product is G_L G_S, the replacement G_x G_y. Both row indices of U (or V) are sufficiently large to absorb them: the first is >=n>=L and the second >=m>=x. Extract the common positive row factor

    G_(U_1)/G_L * G_(U_2)/G_x.

The original residual factor is G_x/G_S=prod_(i=0)^(a-1)(1+B(q^(S+i)-1)), while the replacement residual is G_L/G_y=prod_(i=0)^(a-1)(1+B(q^(S+h+i)-1)). The latter dominates the former coefficientwise at q=1+r. The remaining signed sum is P_1 times the latter minus P_0 times the former, nonnegative because P_1-P_0 is nonnegative, as is P_0. Restore the common B and r powers. This proves the theorem through every B-degree, not just the first active B-degree.

For fixed identity columns at ranks I, expand both determinants along them. Their only possible nonzero rows are those same ranks. The product of their cofactor signs is (-1)^(sum positions_U(I)+sum positions_V(I)); column positions contribute twice. If it is +1, the reduced two-row products have exactly the signs already proved. The identity weights and the unused G row factors are common positive polynomials. Since x,y>0, the replacement creates no collision with an identity column (including an identity at n or m if present outside the pair); the original short S=0 column, when used in the pair, is simply removed. Fixed lower ranks and exchange of upper endpoints uniquely recover L=y+a,S=x-a from the replacement. Thus no replacement is reused for different originals in this family with fixed other identities; the original and replacement classes are disjoint by strict nesting versus ordered endpoints.

For several separated support hull blocks, any nonzero permutation must match each block to exactly the corresponding rows in its hull. If their counts are wrong the determinant is zero. Otherwise the determinant factors into block determinants with positive block order sign. Both choices of endpoints preserve each hull and lower ranks, so the sum over independent binary choices factors as a product of the already positive paired contributions (and fixed other block contributions). In an endpoint-chain block the latter are nonnegative by Agent 30's path theorem. This gives arbitrary-order grouped positivity without an upper bound on the number of blocks or marks.

## 6. Precise limit of this compensation

Without (1) the same endpoint exchange does not always dominate. At q=1 the exact ratio P_1/P_0 from (2) is

    prod_(i=1)^h (S+i)(x-p+i)(t+2a+i) /
                  ((x+i)(S-b+i)(t+i)) *
    prod_(j=1)^a (e+j)/(c+j).

For (a,S,h,t,p,b,c,e)=(8,0,7,14,7,0,0,1), hence n=29,m=37,L=15, this ratio is 18352/18525<1. The original signed product plus its exchanged-endpoint product is therefore negative in its lowest homogeneous r coefficient (and lowest active B coefficient). More flexible rank redistribution, not merely swapping endpoints in every nested pair, is necessary. This does not contradict the conditional theorem or central TN.

The [exact replay](../sims/endpoint_swap_agent35.py) uses the independent R recurrence/formula and integer q-polynomials. PASS: 126 conditional pair products with 103 requiring the residual denominator in this proof, and 21 fixed-multiset obstruction/compensation examples. It checks both D_res(P_1-P_0) in unshifted q and the actual difference after q=1+r. The explicit ratio obstruction is checked with exact fractions. These are diagnostics of the analytic proof, not a finite certificate for unrestricted central TN.

Next obligation: a rank redistribution that also handles p>b and large residual t, overlapping multi-pair hulls, and determinants with both permutations supported. The fixed-multiset and unconditional endpoint-swap routes are now explicitly excluded. No original-problem count increment.
