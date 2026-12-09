# An explicit P3 lower bound from envelope-axis stability

Agent 6, 2026-12-04. New author-level companion; independent persistent review remains required.

## Theorem and exact inputs

For unrestricted positive-Borda EFhX picking words on P3,

    liminf h_P3(m)/sqrt(m/3) >= sqrt(50/183).

The proof excludes every asymptotic limiting retained-prefix scale c=T/h^2 with c>=183/50. This gives a concrete improvement over sqrt(3/11). No optimality or existence of the normalized limit is claimed.

The immediate exact manuscript inputs are:

1. [coupled-tail-budget-agent6.md](coupled-tail-budget-agent6.md), blob `f3f856b2dc481072f60d9c249f1ec044e5ca8cbe`: the explicit c<=11/3 theorem, charge-sensitive envelope inequalities, and coupled tail-score inequalities;
2. [strict-budget-gap-agent6.md](strict-budget-gap-agent6.md), blob `0531d2ad5fca941d09d76d7c21c6f68989aad704`: the complete quantitative axis-stability proof and the uniform compactness framework.

The inherited Agent16 source blobs are `f962866c89c4ce6e982cbe9135f35eca748735da`, `d83acdcdabf6b82c06f4a622ee01ea27c88e26a1`, and `dfc4ae977f3a2bbb84a60f7f8331fb482679029d`, for terminal-tail rigidity, quantitative prefix rigidity, and the directional tail analysis, respectively. All inequalities used below are analytic; no numerical search is a premise.

## 1. Normalize and record the necessary inequalities

Suppose a sequence of asymptotically minimizing universal words has limiting

    183/50<=c=T/h^2<=11/3.

The existing constructive upper bound makes all rigidity constants uniform. Pass to a subsequence so all normalized counts, prefix defects, envelope charges, and tail capacities converge. In what follows, prefix defects, capacities, scores, and envelope charges have all been divided by h^2; x,y,zeta are already normalized counts. All o(h^2) and O(h) errors therefore vanish.

The center-first case and the leaf-first case y<=x satisfy c<=43/12<183/50, so only the separated leaf-first case remains:

    r_A=h, r_B=h+u, r_C=h+v,
    x=u/h, y=v/h, y>x.

Write zeta for the fraction of A turns after the u-th B turn. Let rho,iota>=0 be the normalized BC ordering penalties from the coupled-tail manuscript. Put z=5-c. The count and second-edge bounds give

    0<=x<=z/2,    y<=1+x,
    (c-3)/2<=zeta<=1-x,
    4/3<=z<=67/50.                                 (1)

Write X_i,Y_i for normalized upper and lower third-party envelope charges, E_i=X_i+Y_i, and E=E_1+E_2. The pair excess bound gives

    E<=G(c)=-1+2(5-c)+3(5-c)^2/8
            <=G(183/50)=47067/20000<12/5.          (2)

Thus E_i<c and both unit bands exist. Let k_i be their bounded integers, and let p_i,q_i be normalized center and leaf prefix defects. Set

    R_i=p_i-(3k_i+2)c.

The exact prefix pair identity and charge-sensitive bounds are

    p_i+q_i=c+E_i,
    R_i>=X_i-2Y_i-2Y_j,
    R_i<=3X_i+2Y_j.                                 (3)

The axis-stability bound is

    R_i<=Y_j+5X_i+4sqrt(E X_i).                      (4)

Let C_i,L_i be normalized tail capacities and S_i=C_i+L_i. Universality gives p_i<=C_i, q_i<=L_i, and S_i>=c+E_i.

The BC center capacity is at most 5/2. If k_2>=0, (2),(3) would give

    p_2>=2c-2E>183/25-24/5=63/25>5/2,

a contradiction. Hence k_2<=-1. From (3), the stronger reverse lower bound can be written

    q_2>=2c-2E+Delta,
    Delta=3(-k_2-1)c+2X_1+3Y_2>=0.                (5)

The coupled tail analysis supplies

    S_1+S_2<=9+2x-2x*zeta-x^2/2-2rho-iota,
    L_2<=2+2zeta+rho+iota,
    E_2<=3+2zeta-c.                                (6)

Combining (5),(6) with universality and the pair budgets yields the central inequality

    6c+Delta
       <=F(x,zeta)-3rho-iota,
    F(x,zeta)=20+4x-x^2+(2-4x)zeta.                 (7)

We treat x<=1/2 and x>1/2 separately.

## 2. Low-x branch: the other edge lies between integer bands

Suppose x<=1/2. Since zeta<=1-x,

    F(x,zeta)<=22-2x+3x^2<=22.

Equation (7) gives

    Delta<=22-6c<=1/25,
    X_1<=1/50,    Y_2<=1/75.                        (8)

Also 2x-3x^2<=1/25. On [1/40,1/2], the concave function 2x-3x^2 has minimum 77/1600>1/25, so necessarily

    x<1/40.                                        (9)

Let f_A,f_B,f_C be the normalized chronological tail score sums. The total tail length is at most (4+2x)h+o(h). Therefore

    f_A+f_B+f_C<33/4.

The first inequality of (6) gives S_1+S_2<91/10. Hence

    E<=S_1+S_2-2c<89/50,
    q_2>=2c-2E>94/25.                              (10)

Since L_2<=f_C and q_2<=L_2, we have f_C>94/25. The center-to-A capacity is exactly f_B and the reverse leaf capacity is at most f_A. Thus

    S_1<=f_A+f_B
        =(f_A+f_B+f_C)-f_C<449/100,
    E_1<=S_1-c<83/100<1.                            (11)

The chronological A score is at most 7/2+2x<71/20. Since q_1<=L_1<=f_A and p_1+q_1=c+E_1>=c,

    p_1>183/50-71/20=11/100>0.                     (12)

The improved chronological B-score bound is

    f_B<=7/2+3x+x^2/2<18/5,

so universality also gives p_1<18/5.

By (3),(8),

    R_1<=3X_1+2Y_2<=13/150.

If k_1<=-1, this would give p_1<=-c+13/150<0, contrary to (12). Hence k_1>=0. The lower charge-sensitive inequality, (8), and (11) then give

    p_1>=2c-2E_1-2Y_2
        >183/25-2-2/75=397/75>18/5,

contradicting the upper bound by f_B. This excludes the entire low-x branch.

## 3. High-x branch: small BC excess activates axis stability

Suppose x>1/2, and define

    t=3+2zeta-c.

By (6), 0<=E_2<=t. From zeta<=1-x and (1),

    x<=(z-t)/2,
    0<=t<z-1<=17/50.                               (13)

Substituting zeta=(c-3+t)/2 into (7) and dropping its nonnegative Delta,rho,iota terms gives

    5c<=17+2zx-x^2-(2x-1)t.                        (14)

For fixed z,t in (13), the right side increases in x up to (z-t)/2: its derivative is 2z-2x-2t>=z-t>1. Maximizing at that endpoint and using c=5-z yields

    0<=J(z,t),
    J(z,t)=-8+5z+(3/4)z^2+(1-(3/2)z)t+(3/4)t^2.   (15)

We claim t<1/20. The function J increases in z throughout (13), since its z derivative is 5+(3/2)(z-t)>0. Hence J(z,t)<=J(67/50,t), where

    J(67/50,t)=467/10000-(101/100)t+(3/4)t^2.

This last function is strictly decreasing for 0<=t<=17/50. At t=1/20 it equals -77/40000<0. Therefore t>=1/20 would contradict (15), proving

    E_2<=t<1/20.                                   (16)

We also need a coarse capacity bound. Since the coefficient 2-4x is negative, use zeta>=(c-3)/2 in (7). Maximize over x<=z/2 to obtain

    3rho+iota
       <=17-5c+(3/4)z^2
        =-8+5z+(3/4)z^2
       <=467/10000<1/20.

Since x>1/2 implies zeta<1/2, the leaf capacity in (6) satisfies

    L_2<=2+2zeta+rho+iota<61/20.                    (17)

The prefix pair identity gives p_2>=c-L_2. Because k_2<=-1, its center band coefficient is at most -1, so

    R_2=p_2-(3k_2+2)c
        >=p_2+c>=2c-L_2
        >183/25-61/20=427/100.                     (18)

But (2),(4),(16), and Y_1<=E give the incompatible upper bound

    R_2<=Y_1+5X_2+4sqrt(E X_2)
        <12/5+1/4+4sqrt((12/5)(1/20))
         =53/20+4sqrt(3)/5
         <81/20<427/100.

The penultimate inequality uses sqrt(3)<7/4. This excludes the high-x branch.

## 4. Conclusion and verification state

All possible asymptotic limits c>=183/50 have been excluded. The bounded-budget compactness argument therefore gives the stated explicit normalized lower bound

    liminf h_P3(m)/sqrt(m/3)>=sqrt(50/183).

The proof uses the proved envelope, score, and axis-stability identities together with exact rational inequalities. It provides the concrete improvement 11/3-183/50=1/150 in the retained-prefix scale. No numerical experiment is a premise, and no new original-problem count or independent reviewer identity is claimed.
