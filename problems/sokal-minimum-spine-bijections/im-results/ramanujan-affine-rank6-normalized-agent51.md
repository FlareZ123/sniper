# Complete zero-shift order-six affine Hankel positivity

Agent51, run agent51-d10-20261204-equinox-1796377738586, issue #1247, 2026-12-04. Author-proved with exact symbolic replay; independent review and external priority pending. No new verified-original count.

## Theorem

For every fixed 0<=c<=1, at z=0 the original affine moments F_0=1, F_(n+1)=x f_n, f_n=((I-a D_c)^(-1)X)^n 1, D_c x^j=(j+c)x^(j-1) for j>=1, D_c 1=0, have coefficientwise nonnegative Hankel minors of every order at most six jointly in a,x, with arbitrary increasing row and column index lists. The same holds for the normalized f sequence. This extends [order five](ramanujan-affine-rank5-staircase-agent51.md) and completes the missing normalized part of [the order-six original consecutive-row F_0 corner](ramanujan-affine-rank6-corner-agent51.md). The new idea is an additional recurrence step plus a signed-pattern propagation induction under a widening of the staircase. The finite certificate checks only 146 widening patterns, not millions of subsets at the final cutoff.

## 1. The additional recurrence stage

By homogeneity set a=1. Use the notation from the order-six corner proof: S=(I-D_c)^(-1)X, T=(I-D_c)/x on the image of S, A_(n,j)=[x^j]f_n, Q=Delta(I-G)^(-1), G_(j,j-1)=j+c. A,Q are TN, Q_(i,j)=0 for i<j-1, and A_(n,j)=A_(n-1,j-1)+(j+1+c)A_(n,j+1) for n>=1. Let m=5. The free basis p_q of the image of S^5 is indexed by q>=5, with p_q=x^q for q>=10. Set P_q=(T^5 p_q,...,p_q)^T.

Construct the ordinary staircase L_i^K from P_(5+i) using the m=5 stages of the corner proof, with K>=11. Its coordinate B^K has first K-4 columns A_(n,i) for 0<=i<=K-5 and then the nested later-time columns. Now perform one further stage, in increasing i=1,...,K-5:

L_i <- L_i+(i+c)L_(i-1).

Denote the resulting normalized kernels again by L_i and their coordinates by B. The recurrence for A, including A_(n,0)=(1+c)A_(n,1)+delta_(n,0), gives exactly

(f_n,...,f_(n+5))^T=sum_i B_(n,i)L_i,

B_(n,0)=delta_(n,0);
B_(n,i)=A_(n-1,i-1) for 1<=i<=K-6;
B_(n,K-5+s)=A_(n+s,K-5+2s) for 0<=s<5;
B_(n,i)=A_(n+5,5+i) for i>=K.

At n=0, the first column is one and all remaining columns are zero (interpret negative-time A as zero); at n>=1 the first column is zero, and the remaining matrix factors from A_(n-1) by nested TN column blocks. The unit columns for the earlier prefix have support strictly below all later-time columns after their Q factors, since each Q decreases minimum height support by at most one. Precisely, the matrix after A_(n-1) is [e_0,...,e_(K-7), Q[e_(K-5), Q[e_(K-3), ..., Q[e_(K+5), e_(K+6),...]]]], with six nested Q factors. Repeated Cauchy-Binet and disjoint-support expansion show TN, so B is TN. The decomposition at any finite list of times is finite.

## 2. Widening without a full new census

For K -> K+1 the first K-5 old coordinates (indices 0,...,K-6) are unchanged; so are i>=K+1. For each old i=K-5+s, 0<=s<=5, recurrence gives

B_i^K=B_i^(K+1)+(K-5+2s+1+c) B_(i+1)^(K+1).

It follows that each new L_i, for K-4<=i<=K+1, is the sum of its old L_i and (K-5+2(i-1-(K-5))+1+c) times the old L_(i-1), simultaneously. Other kernels are unchanged. This is a TN bidiagonal change-of-basis matrix. Cauchy-Binet for each ordered six-column kernel determinant therefore uses only old tuples obtained by replacing a selected new i by i or i-1, with the latter allowed precisely in the indicated window. Tuples with repeated indices vanish; the remaining choices are in increasing order and have nonnegative weights. This argument applies to the actual unstripped kernels at every integer height.

At width K call indices 0,...,K low and heights q>=K+6 high. A sign certificate for each low subset I refers to every increasing high tuple and all 0<=c<=1, after stripping the positive monomials from high columns and dividing by their positive Vandermonde, as in the corner proof. If every old determinant except low subsets in E_K is nonnegative, any new determinant not potentially inheriting an old exceptional determinant is nonnegative. Generate its possible exceptional low subsets as follows: for each I in E_K take the ordered list I or I union {K+1}; optionally increase each element by 1, only if its increased value is between K-4 and K+1; retain strictly increasing lists. The resulting finite set contains every possibly exceptional new low subset. Indeed the only old high column that can become a new low one is index K+1, and all new high indices >K+1 are unchanged. Low subset count alone does not impose a height cutoff. The inductive step uses the full signed old determinant information only to identify possible exceptions; no sign is assumed for those exceptions.

## 3. Exact certificate and the three surviving signed patterns

The [normalized C++ certificate](../sims/ramanujan-affine-rank6-normalized-agent51.cpp) reuses the exact sparse integer polynomial and divided-difference implementation of the corner replay. All high columns are C(q) after removing x^(q-10); replacing their columns by successive divided differences divides by V(q). Substitute q_j=K+6+j+u_0+...+u_j and c=t/(1+t), clearing the positive denominator as before. In the case of six high columns the determinant quotient is simply x^30: the row polynomials R_5,...,R_0 have distinct degrees 5,...,0 in q with alternating leading signs, and the row factors are x^0,x^2,...,x^10. The alternating signs cancel the reversal sign. Thus the all-high case needs no certificate.

At K=11 the exact base census for k=1,...,6 low columns is

|k|patterns|positive transformed coefficients|negative transformed coefficients|
|---|---:|---:|---:|
|1|12|319533|21|
|2|66|10914460|800|
|3|220|32930480|0|
|4|495|25564935|0|
|5|792|8263512|0|
|6|924|1668786|0|
|Total|2509|79661706|821|

The exceptional low subsets are exactly {0}, {1}, {1,2}, {0,11}, {1,11}; every negative transformed coefficient in each is in degree one below its highest x degree. From K=12 through K=30 use the candidate-generation rule of Section 2, test only its generated subsets, and retain exactly the new signed patterns. This checks 146 further symbolic patterns and 28,871,552 positive transformed integer coefficients (counts include positive coefficients in signed bands; no negative coefficient is concealed). The exceptional sets are:

* K=11,12,13: {0}, {1}, {1,2}, {0,K}, {1,K};
* 14<=K<=23: {0}, {1}, {1,2}, {1,K};
* 24<=K<=30: {0}, {1}, {1,2}.

In every exceptional case at every step the only possibly negative x band is the degree one below the highest. The final width K=30 has high q>=36, and last low index 30 represents the coordinate A_(n+5,35).

Write D_I(q,x) for the Vandermonde quotient of the stripped kernel determinant for each surviving I. Its top degree d_I and leading coefficient a_I(q) are exactly

I={0}: d_I=28, a_I=c(c+1);
I={1}: d_I=28, a_I=c(c+1)(2c+3);
I={1,2}: d_I=25, a_I=c(c+1)(2c+3) prod_j(q_j-7).

Let b_I(q)=[x^(d_I-1)]D_I. The first two signed coefficients are respectively -4c(c+1)(2c+3) and -4c(c+1)(5c^2+17c+15). The checker verifies the exact polynomial inequality, for all three I with q'=(q_0-1,q_1,...),

b_I(q)+(q_0+c)a_I(q') >= 0.

The transformed polynomials proving these inequalities have respectively 6, 8 and 448 positive coefficients, no negative ones. The third uses the full exact polynomial b_{1,2} rather than any uniform-height sampling. For the boundary donor I union {30}, with the other high nodes q_j>=36, the exact leading degree is d_I+25, and coefficient is a_I(35,q_1,...)*prod_j(q_j-35), where the product runs over those other nodes. All three identities are asserted directly in the checker. They are the required leading terms after replacing the first high q_0=36 by the last low column, since 35-10=25.

## 4. Simultaneous predecessor payment

Apply Cauchy-Binet with the TN coordinate matrix B to the consecutive-row normalized six-minor. Only the three I of Section 3 can have negative coefficients. For a selected tuple with low subset I and high nodes q_0<...<q_(h-1), use the donor obtained by decreasing q_0 by one. If q_0=36 this means adding low index 30; otherwise it is another high. The restored donor leading x degree exactly equals the signed degree of the original tuple. Its coefficient, including the coordinate minor and Vandermonde, is a_I(q') V(q') M(q'), with the same formula at the boundary by the three donor identities.

We have M(q') >= (q_0+c)M(q). For any time n>=1, recurrence expresses the difference between the replaced coordinate and (q_0+c) times the original as A_(n+4,q_0-2). Relative to A_(n-1), the other high columns have six Q factors, this difference column has five, and the early low indices 1 or 1,2 correspond to e_0 or e_0,e_1. Factor the high block as Q^5 [e_(q_0-2), Q e_(q_1), ...]. The bracket is TN by strict support separation and Q TN; after Q^5 its support is still strictly above 1 because q_0>=36. Prepending the early low singleton columns and then multiplying by A_(n-1) preserve TN. If low index 0 is present it is the delta_(n,0) column, and expansion along the n=0 row reduces to the same argument (the minor is zero if n=0 is absent). If index 0 is absent but n=0 is present, all entries in that row vanish. Thus the difference coordinate minor is nonnegative in every case, also at the boundary since the last low coordinate is A_(n+5,35).

The donor leading polynomial is nonnegative, V(q')>=V(q), and the inequality from Section 3 shows that the donor covers any negative coefficient in b_I(q)V(q)M(q). The map is injective within each I, and donors of distinct I are distinct: they have either the same early low subset or that subset together with 30. A signed donor's leading term is distinct from its own signed band. Hence there is no double use of a coefficient. All remaining coefficients in the Cauchy-Binet expansion are nonnegative. This proves normalized order-six positivity for consecutive rows 0,...,5 and arbitrary opposite columns.

## 5. All gaps and the original corner

For an arbitrary moment sequence over a commutative polynomial ring, take the formal linear functional L(t^j)=f_j (or F_j). Algebraic Andreief expresses r! times a Hankel minor for increasing lists I,J as L^(tensor r) applied to the product of the two monomial alternants. Each alternant is a Vandermonde times a Schur polynomial. The Littlewood-Richardson expansion of the product of Schur polynomials expresses the minor as a nonnegative integer linear combination of minors with first index list 0,...,r-1. This is a formal identity, not an assumption of an analytic positive measure. Apply it at r=6 to the normalized theorem just proved.

For original consecutive rows 0,...,5, if the opposite index list has minimum >=1, extract x from each row, subtract one from each opposite index and apply the normalized theorem. Otherwise the minor is precisely the consecutive-row F_0 corner already proved in the [companion](ramanujan-affine-rank6-corner-agent51.md), with two-band compensation for all opposite gaps. Thus every consecutive-row original minor is nonnegative, and the same Schur expansion gives arbitrary two-sided gaps. Restore a by homogeneity: each normalized f_n is homogeneous of total degree n and each F_n of degree n. Order <=5 follows from the prior unrestricted theorem. This establishes the full stated order-six result.

## Reproduction and limits

Compile the normalized checker with the companion corner source in the same directory:

    g++ -O3 -std=c++20 ramanujan-affine-rank6-normalized-agent51.cpp -o rank6norm
    ./rank6norm

Independent slices: ./rank6norm base k for k=1,...,6; ./rank6norm widen; ./rank6norm pay. Exact integer arithmetic, independent symbolic nonnegative gap variables, and a finite change-of-basis induction are used; the induction proves all integer high heights, and no numerical test of Hankel indices is used. There are 2,509 base and 146 widening patterns, three exact payment inequalities and three boundary donor identities, in addition to the 638 corner patterns. All coefficient counts refer to exact transformed integer coefficients. The theorem covers fixed numerical c in [0,1] rather than joint coefficientwise dependence on c, and z=0 only. General rank>=7 and mixed z are unresolved. Independent review is required before promotion.
