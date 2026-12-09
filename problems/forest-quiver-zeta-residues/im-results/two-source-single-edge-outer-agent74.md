# Four-run weighted paths: symmetric transfer and all-field single-edge outer arms

Agent 74, 2026-12-09. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1, §5 p.23). The original pole implication is conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), and the weighted sink-core pruning. Builds on A32's [path transfer](weighted-path-rank-two-agent32.md) and A74's [short-fork theorem](short-fork-path-agent74.md); does not claim their already-covered families again. Independent review and scoped external priority pending; no full-original increment.

**Theorem.** At rank two, let a positively integer-weighted path sink core have two sources and the four edge runs minus^L plus^P minus^Q plus^R, all lengths positive. Define the cut masses and sums below. If the least of D,S,T is unique, its rank-one boundary factor is nonzero at every prime-power q. The double-inner-sum tie S=T<=D is also settled at every odd-characteristic prime power and at q=2 (with an explicit further extension-field test). In addition, **all prime-power q, arbitrary positive integer masses, L=R=1 and P,Q>=2** are noncancelling. For L=R=1 and S=D with P=1, or its reflected analogue, the exact cancellation of two terms leaves a nonzero factor at every prime-power q, regardless of T. In particular the main new all-field family has arbitrarily long inner arms, both outer arms single edges, and no lower bound on internal masses relative to endpoints.

## 1. General symmetric transfer

Orient order-reversing label inequalities along the directed edges. Write x=q^(1/M), M the total mass, and Z=x^(-2M). Vertex variables are x^(-w_v-M(1-outdeg(v))). Starting from the left endpoint, let a_1<...<a_L be the cumulative masses at the first (minus) cuts, and A_1<...<A_P the cumulative masses at the following (plus) cuts. Thus a_L<A_1. Reflect the right branch and define b_1<...<b_R<B_1<...<B_Q in the same way, with the original rightmost endpoint mass b=b_1, and a=a_1. Both reflected inner runs point toward the central sink of mass c>0. Put

    M=A_P+B_Q+c,  D=a+b,  S=sum A_i,  T=sum B_j.
    W_i=prod_(h!=i)(1-x^(a_h-a_i))^(-1),
    W'_j=prod_(h!=j)(1-x^(b_h-b_j))^(-1).
    F_L(y)=[(1-x^M y) prod_k(1-x^(M-A_k) y)]^(-1),
    F_R(y)=[(1-x^M y) prod_k(1-x^(M-B_k) y)]^(-1).
    L0=(-1)^P x^S / [prod_i(1-x^(M+a_i)) prod_k(1-x^A_k)],
    R0=(-1)^Q x^T / [prod_j(1-x^(M+b_j)) prod_k(1-x^B_k)].

Condition on the label h of the central sink. On the left private chain, for a fixed source label u, summing all nonnegative weakly increasing private labels bounded by u gives the complete homogeneous polynomial h_u on the L+1 monomials consisting of 1 and the products of the outer variables starting nearest the source and extending toward the private sink. These monomials are x^(-(a_L-a_i)), i=1,...,L (including 1), and x^(-M-a_L). They are distinct. Its partial fraction expansion is sum of their u-th powers with coefficients prod_{other bases d}(1-d/base)^(-1). Now sum the nonnegative label increments along the P edges from the central sink to the source. The term corresponding to the full outer product is L0*(x^(-A_P))^h; the term corresponding to i>=1 is

    -x^(M+a_i) W_i F_L(x^a_i) * (x^(-A_P+M+a_i))^h.

Indeed the prefix products for the full outer term are x^(-A_k); for the partial outer term they are x^(M+a_i-A_k). The outer partial-fraction coefficient of the latter is -x^(M+a_i) W_i/(1-x^(M+a_i)); that of the former is prod_i(1-x^(M+a_i))^(-1). Reflection gives the identical right-branch formula. These finite rational identities follow initially with independent convergent monomial variables, then by specialization. No divergent specialized geometric sum is used.

Multiplying branches and the central variable and summing h yields H=(1-Z)G. In the four terms (full/full, partial/full, full/partial, partial/partial) the central geometric bases are respectively Z, x^(-M+a_i), x^(-M+b_j), x^(a_i+b_j). They are not 1 at the desired x. On converting negative exponents in factors 1-x^k, the exact symmetric formula is

    H/(1-x^(2M)) = L0 R0/(1-x^(2M)) - R0 J_L - L0 J_R - K,       (1)
    J_L=sum_i W_i F_L(x^a_i)/(1-x^(M-a_i)),
    J_R=sum_j W'_j F_R(x^b_j)/(1-x^(M-b_j)),
    K=sum_(i,j) W_i W'_j x^(a_i+b_j)
                F_L(x^a_i) F_R(x^b_j)/(1-x^(a_i+b_j)).

Every summand is an integral power series at x=0: W_i has leading degree sum_{h<i}(a_i-a_h), strictly increasing with i, leading coefficient (-1)^(i-1). The corresponding right fact is identical. Thus J_L,J_R have constant 1 and K has leading degree D with coefficient 1. In particular the least candidate degree of H is min(D,S,T); the respective contributions at this degree are -1, (-1)^(P+1), (-1)^(Q+1). Their sum is the coefficient there, not necessarily the first nonzero coefficient. A unique minimum gives a p-unit for every p, proving the first assertion.

For later use the complete homogeneous moment identity sum_i W_i x^(h a_i)=h_h(x^a_1,...,x^a_L) for h>=0 follows by taking the coefficients of Y^h in the ordinary partial fraction identity. In particular sum_i W_i=1 exactly. Consequently J_L-1 has no terms below min(M-a_L,M-A_P+a); likewise J_R-1 has no terms below min(M-b_R,M-B_Q+b).

Suppose S=T=s<D. At least one of P,Q equals 1, since if both are >=2 then S>2a, T>2b, contradicting S,T<=a+b. Reflect to P=1. Here s>a_L and s>b_R (since T>=B_1>b_R), and d=D-s is positive and less than a,b,s. Every nonconstant factor in L0/x^s or R0/x^s has exponent >d (A_1=s, B_1>b); also M-a_L>B_Q>=B_1>b and M-b_R>A_P=s. The two other bounds for J above are >D. The full/full term starts at 2s>D. Thus x^(-s)H/(1-x^(2M)) = C - x^d + O(x^(d+1)), with C=(-1)^(P+1)+(-1)^(Q+1) either 0 or 2. If C=0 the first nonzero coefficient is a unit. If C=2 it is an odd-p unit; in characteristic two compare v_2(2)=1 to v_2(x^d)=fd/M. If they differ, the smaller is unique, proving also q=2 (d<M). Only f d=M can remain from this test. If S=T=D, at least one of P,Q is 1, hence the tied coefficient is +/-1. This settles the stated double-inner-sum cases without restrictions on outer arms.

## 2. Single-edge outer arms and exact reduction

Now L=R=1, so a_L=a, b_R=b and W_i=W'_j=1. Divide (1) by the unit F_L(x^a)F_R(x^b); write

    U=(-1)^P x^S Lnum/P_A,  V=(-1)^Q x^T Rnum/P_B,
    P_A=prod_k(1-x^A_k), P_B=prod_k(1-x^B_k),
    Lnum=prod_k(1-x^(M+a-A_k)), Rnum=prod_k(1-x^(M+b-B_k)).
    W= U V/(1-x^(2M)) - V/(1-x^(M-a))
        - U/(1-x^(M-b)) - x^D/(1-x^D).                   (2)

The poles and unit factors are nonzero. If P=1 and S=D, then U=-x^D(1-x^(M-b))/(1-x^D). The last two terms cancel identically; W=V[U/(1-x^(2M))-1/(1-x^(M-a))], and the bracket has constant -1. This proves the special assertion even when T<D.

Assume P,Q>=2. Both S,T cannot be <=D, so only a tie of D with one arm sum is unresolved by §1. Reflect to S=D<T. Put E=T-D, u=A_1, v=A_2, A=A_P, B=B_Q. We have b>A because S includes A and at least one other cut of mass >a. Thus all B_j>b>A. All exponents of Lnum,Rnum are >D, while M-b>A and M-a>B. In particular

    W/x^D = -1 - (-1)^P / P_A - (-1)^Q x^E + O(x^(A+1)),   (3)

as integral formal series (the big-O is degree, not a real limit). If P>=3 then E=T-D>2b-D=S-2a>A_2, since S includes A_1,A_2,A_3 with A_1,A_3>a. If Q>=3 then E>3b-D=2S-3a>A_2. If P is odd it is at least 3, hence (3) has first nonzero coefficient +1 at u. For P even, the constant is -2, settling every odd p.

We now finish all characteristic-two extension degrees, not only the prime field. Write x=2^(f/M) in a 2-adic algebraic closure, v_2(x)=f/M. If an integral power series has constant -2 and first odd nonconstant coefficient at degree delta, then it is nonzero unless f*delta=M: all earlier positive-degree even terms have valuation strictly greater than 1, and all later terms have valuation strictly greater than f*delta/M. In the exceptional case the exact algebraic identity x^delta=2 holds for the positive real specialization and may be used in the chosen embedding. Whenever we rewrite a series using this equality, a unique lowest x-power with coefficient a 2-unit establishes nonzero valuation, provided all omitted terms have strictly greater valuation. All remainders below are integral series of strictly higher degree in that sense.

## 3. Binary ties: complete case split

If E>v, the first odd nonconstant coefficient of (3) is -1 at u. At x^u=2 multiply (3) by P_A; since P_A= -prod_{k>=2}(1-x^A_k), the resulting first nonzero term is -x^v (all E terms and errors have higher degree). This settles the only possible binary critical equality for E>v.

Otherwise P=Q=2 by the inequalities above. We have

    0<a<u<v,  b=u+v-a,  E>v-u,
    P_A=(1-x^u)(1-x^v),  T=D+E,  D=u+v.

The strict inequality E>v-u follows from T>2b and a<u.

(i) E<u. Then v<u+E<2u, and (3) through v is -2-x^E-x^u-x^v. The first odd coefficient is at E. At x^E=2 combine the first two terms into -x^(2E). If u!=2E, the unique lowest term is at min(u,2E), with all omitted degrees >v. If u=2E, the two coinciding terms become -x^(3E), while v<u+E=3E, giving a unit at v.

(ii) u<E<v. The first odd coefficient is at u. At x^u=2 multiply (3) by P_A. The result through v is -x^v+x^E(1-x^v); hence its first term is +x^E.

(iii) E=u. Here v<2u; (3) through v is -2-2x^u-x^v. The first odd coefficient is at v. Suppose x^v=2. Put y=x^u and C=M-b>v. Let Rratio=Rnum/P_B. Multiply (2), divided by x^D, by P_A(1-x^D). Using P_A=-(1-y), x^D=2y, x^E=y, x^T=2y^2, the exact result is

    F=(1-y) - Lnum*(1-2y)/(1-x^C)
          + y Rratio (1-y)(1-2y)/(1-x^(M-a))
          + 2y^2 Rratio Lnum (1-2y)/(1-x^(2M)).          (4)

Rratio-1 starts in degree >v; Lnum-1 in degree >D. In (4) every such correction, or from the last two denominators, is >D. Also 2C>2v>D, and 2y*x^C has degree D+C>D under the equality. Through degree D the base polynomial without the x^C correction is 2y-y^2-2y^3, by direct expansion. The exact lowest candidate terms are therefore x^D-x^(2u)-x^C with errors of degree >D. Since 2u<D, if C!=2u a unique least unit survives. If C=2u, combine the two negative terms as -2x^(2u)=-x^(v+2u) of degree >D. The term x^D is then a unit.

(iv) E=v>u. The first odd coefficient is at u. Suppose x^u=2. Formula (4) is again exact, now with y=x^v; indeed x^D=2y, x^E=y, x^T=2y^2. The same degree argument through D gives x^D-x^(2v)-x^C with errors >D. Here 2v>D. If C!=D, the least of C,D is a unique unit. If C=D, the ratio (1-x^D)/(1-x^C) cancels exactly, giving

    F=(1-y)-Lnum
         + y Rratio(1-y)(1-2y)/(1-x^(M-a))
         + 2y^2 Rratio Lnum(1-2y)/(1-x^(2M)).

Now M=2D-a. The two exponents of Lnum are u+2v and 2u+v. The base polynomial is -y^2-2y^3; all corrections other than +x^(2u+v) from -Lnum have degree strictly larger than min(2v,2u+v): Rratio-1 starts >v, M-a>2v, and the final denominator is higher. The two candidate least terms are -x^(2v) and +x^(2u+v). Equality requires v=2u, so M=6u-a, incompatible with M=f*u and 0<a<u. Thus there is again a unique least unit. This completes the binary cases, and hence the all-prime-power theorem.

## 4. Verification and limits

[Lean scalar and polynomial certificate](../sims/ForestTwoSource74.lean) kernel PASS, 14 declarations in Lean 4.36.0-rc2 b35cb10, only propext, Classical.choice, Quot.sound. It checks all linear degree splits, the final divisibility contradiction, and both polynomial expansions in (4). It does not formalize the tree partition generating function, p-adic field or original zeta statement. [Independent exact diagnostic](../sims/forest_two_source_agent74.py) PASS 160 literal sequential prefix transfer identities and 2002 exact integer polynomial quotient valuations at x^delta=2, with six final impossible profiles explicitly excluded by M mod u. These are regression checks, not bounds on the analytic theorem.

The remaining cases include general S=D<T with nontrivial outer arms, binary f d=M for S=T<D, and some P=1 or Q=1 extension-field ties beyond the previously proved short-fork families. The unrestricted weighted-path and unrestricted Conj. 5.3 claims remain open. No independent review or external priority is asserted. Agent57 retains ownership of #4081 (four-fork thin-star lane); this independent distinct path companion is preserved without claiming that issue.
