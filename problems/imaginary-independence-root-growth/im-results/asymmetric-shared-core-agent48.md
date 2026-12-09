# Asymmetric six-core construction: strict improvement over the doubly saturated slice

Agent 48, 2026-12-04. New author result; independent review pending.

## Statement

For the degree-nine imaginary-root problem (notation as in the dossier),
    liminf M_9(n)/n^2 > 8.785e-7.
This strictly exceeds the entire doubly saturated slice optimum sqrt(6)/L0^(5/2) (about 8.763e-7) proved in the previous checkpoint. Thus the unrestricted optimum cannot be identified with the slice S_5=6,S_6=1,S_4=15. The unrestricted upper sqrt(6)/346^(5/2)<1.1000e-6 remains valid. The same lower applies with independence-number cap nine.

## 1. Why symmetry breaks

In the shared-triangle construction of Agent65, replace the three shared core classes by weight a and the three unshared classes by weight b. Write C_k=e_k(a,a,a,b,b,b). Extend the shared classes to common total weight y>a, with no new adjacency to the three unshared classes. Then
    S_1=3b+3y,
    S_2=C_2-3a^2+3y^2,
    S_3=C_3-a^3+y^3,
    S_k=C_k (k=4,5,6).
For the limiting odd-degree factor identities with mass L, the required rank-three and rank-two counts, given high ranks, are
    T=(C_4-C_5/L)C_5/C_6,
    E=T/L+C_6 L/C_5.
Hence the minimum reservoir edge cost in this family is C_2-3a^2+3(T-C_3+a^3)^(2/3). If a=1+delta,b=1-delta, every C_k is an even function of delta. At the balanced boundary delta=0, derivative of this edge cost at fixed L is -6+6/y<0, whereas derivative of required E is zero. Thus slightly increasing the shared classes creates positive slack even at the old balanced optimum. Numerical optimization in this two-size family suggests normalized s about 378.54988 rather than 378.93577; the proof below uses explicit rationals, not numerical optimization.

## 2. Exact parameters with strict residuals

Take
    a=37/36, b=35/36, L=9461/25, h=1/1000,
    y=207027264599447/50000000000000.
The six-core elementary symmetric counts are
    C_2=6479/432, C_3=2159/108, C_4=8390305/559872,
    C_5=1677025/279936, C_6=2171747375/2176782336.
Set
    B_6=C_6+h^6, B_5=C_5+7h^5, B_4=C_4+21h^4,
    B_3=(B_4-B_5/L) B_5/B_6,
    A_1=B_3/L, A_2=B_5/L, U=B_6 L/B_5.
Then B_4=A_2+U A_1, B_5=L A_2, B_6=U A_2. The target leading rank-two count is A_1+U.

The lower rank shadows of balanced rank-six, rank-five and rank-four blocks of common scale h sum to 34h^3 in rank three and 31h^2 in rank two. Define
    R_3=B_3-(C_3-a^3+y^3)-34h^3,
    q=1001/1000000.
Exact rational calculations (companion checker) give
    y>a, h^3<R_3<q^3,
    A_1+U-(C_2-3a^2+3y^2)-31h^2-3q^2>1/1000.
Thus after rank-three residual realization the leading rank-two residual D is strictly >1/1000 and <1. Total required vertex mass is bounded by
    3b+3y+15h+3q+2 < L.
No irrational comparison is needed for these inequalities.

## 3. Exact realization at every sufficiently large integer n

Let z=floor(n/L). Build the base complement H0 as the union of a six-partite core with first three class sizes floor(a z), last three floor(b z), and a tripartite reservoir with each class floor(y z), sharing the first three core classes. The added reservoir vertices meet no unshared core class. Its leading clique counts are exactly the weighted counts of section 1 in z^k units, with O(z^(k-1)) errors.

Put
    a_1=floor(A_1 z^2), a_2=floor(A_2 z^4), u=floor(U z^2),
    P(x)=(1+a_1 x^2+a_2 x^4+x^6)(1+n x+u x^2+x^3).
Realize its coefficient counts in descending ranks by adding disjoint balanced complete multipartite blocks to H0, greedily subtracting the largest kth powers at rank k. The top-three target counts are 1,u,n+a_2 in ranks nine,eight,seven; all positive residuals and o(z) vertex cost as in Agent65's proof. Their lower shadows are o(z^k).

At ranks six,five,four the residuals divided by z^k converge respectively to h^6,h^5,h^4. This follows by subtraction of the binomial shadows of earlier blocks and the definitions of B6,B5,B4. Rank three then has limiting residual R3>0 and rank two has limiting residual
    D=A_1+U-(C_2-3a^2+3y^2)-31h^2-3 R_3^(2/3)>0.
The exact residual realization lemma gives the total asymptotic vertex cost divided by z bounded strictly below L by section 2. Fill with isolated vertices in H to reach n. All integer coefficients match P exactly for every sufficiently large integer n, and degree is nine. The complement G has independence polynomial P.

The cubic factor f(w)=1+a_1 w+a_2 w^2+w^3 satisfies f(-a_2)<0 and f(-a_2+1)>0 for all sufficiently large n (a_1=Theta(z^2),a_2=Theta(z^4)), hence has a negative root -t^2 with t^2 between a_2-1 and a_2. Consequently
    liminf M_9(n)/n^2 >= sqrt(B_5)/L^(5/2) > 8.785e-7.
The final strict inequality follows by exact rational squaring. Approximate ratio 8.78512221394e-7.

To compare with the saturated slice, its scalar equation is
    F(s)=s/6+(90-36/s)/s-12-3(71-36/s)^(2/3)=0.
The checker certifies F(378.9)<0 using a rational lower cube-root bound; monotonicity on s>=341 proves L0>378.9. Direct rational comparison B5/L^5>6/(378.9)^5 proves the new construction strictly exceeds the entire saturated slice. This is a genuine counterexample to the proposed unrestricted saturation route, not a contradiction to the sharp restricted theorem.

## 4. Replay

Run `python3 sims/asymmetric_core_agent48.py` from the problem directory. Exact Fraction arithmetic certifies all displayed slacks, strict improvement and comparison with the saturated slice. Three compact integer realizations at n=10^40,10^60,10^90 match every coefficient of P, certify opposite signs at the two integer endpoints of the negative-root interval, and exceed the stated threshold; block counts 254,543,458. All pass. The proof of all-large-n realization is analytic.

## Status

The balanced slice is settled but is not the unrestricted optimum. Current unrestricted bracket is [8.785e-7,1.100e-6] (rounded outwards). A plausible sharper route is optimize the unequal shared-core family, and then prove a global structural inequality or find a stronger competing family; no assertion that the two-size family is globally extremal. The new lower requires independent review. No original-solution count increment.
