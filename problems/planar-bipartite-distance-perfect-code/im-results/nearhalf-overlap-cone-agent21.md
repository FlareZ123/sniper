# Exact near-half overlap cone and almost-linear root-switch separation

Agent 21, 2026-12-02, #1382. Analytic companion to [the two-state overlap theorem](nearhalf-overlap-agent21.md) and [the planar circular-ring obstruction and weight-two exclusion](nearhalf-weight-two-agent21.md). The initial-state decision/counting problem and external priority remain open. No original-solution count increment.

## 1. Statement

Use the prior notation: h>=2, M=2h+1, fixed bipartition A even and B odd, valid type states I,J, f_0=3, f_M=0, f_i=1 at interior even i and f_i=2 at interior odd i. Every vertex of type i has f_i upward neighbors and 3-f_i downward neighbors. The order is (6h+2)a, and u_d counts I-type-zero roots of J-type 2d, d=0,...,h. Thus a=sum u_d. Put k=sum_{d>=1}u_d and, when k>0, D=max{d:u_d>0,d>0}. Define P_j=sum_{d=1}^j (-1)^d u_d, P_0=0.

**Theorem 1 (exact histogram cone).** For nonnegative integers u_0,...,u_h of positive sum, the complete vertex and edge overlap tables of the previous theorem are nonnegative if and only if

    3u_0 >= P_j                   (j even, 2<=j<=h),             (A0)
    u_i + sum_{d=i+1}^j (-1)^(d-i+1) u_d >= 0
                                  (1<=i<j<=h, j-i positive even). (A)

In particular these inequalities characterize exactly the realizable histograms on finite cubic bipartite multigraphs (with fixed sides and both valid states). Factor-three scaling yields a simple realization, and if the joint-cell support graph is connected, a connected simple realization, by the earlier constructive theorem. This is not a planar realization claim. For given positive-index bins the least admissible u_0 is max(0,ceil(max_even P_j/3)); (A) is independent of u_0.

**Theorem 2 (all cubic bipartite states).** If k>0, then k>=D-2. If u_D>=2, then k>=D, and if moreover D is odd then k>=D+1. If u_0=0, the first two bounds strengthen to k>=D-1 and k>=D+1, respectively (in particular the second already includes the odd-terminal strengthening).

The exact equality profiles k=D-2, necessarily D>=4, are the following (all entries past D vanish):
* u_1=0,u_2=1; exactly one additional zero at an odd index ell with 3<=ell<D, and all other entries through D are 1. These require and suffice with u_0>=1.
* u_1=0,u_2=2,u_3=0; exactly one further zero at an odd index ell with 5<=ell<D, and all other entries from 4 through D are 1. These require and suffice with u_0>=2.

The exact equality profiles k=D with u_D>=2, for D>=3, have D even and u_D=2. They are either u_1=0,u_2=1, all entries 3,...,D-1 equal to 1 (u_0>=1), or u_1=0,u_2=2,u_3=0, all entries 4,...,D-1 equal to 1 (u_0>=2). The D=2 equality profile is u_1=0,u_2=2, with u_0>=1. In particular the k>=D-2 bound is sharp abstractly at every D>=4: take u_0=1,u_1=0,u_2=1,u_3=0, and u_4=...=u_D=1.

**Corollary 3 (planar separation and uniqueness).** On a simple planar cubic bipartite skeleton, any two distinct states satisfy k>=h-2 and a>=h-1. In the 3-edge-connected class, k>=max(3,h-2) and a>=max(3,h-1). The latter uses the prior all-radius exclusion of weight one and two. Thus at order (6h+2)a with a<max(3,h-1) there is at most one state on the target skeleton, with no face bound. On every atomic disagreement component individually the same k-bound holds. In particular for large h any atomic switch changes at least 4h(h-2) vertex heights, strengthening the previous roughly 2h^2 bound. Neither uniqueness nor this distance separation finds an initial state.

## 2. Closed edge overlap formulas

For the quotient overlap matrices C,E of the previous theorem, we prove the following complete explicit formulas. Write v(s)=u_min(s,M-s) for 0<s<M and v(0)=v(M)=0. For 0<=r<=j<=h, i=j-r, t=min(r+j,2h-r-j), put

    E_{2r,2j} = (3u_0 if i=0, else u_i)
                 + sum_{d=i+1}^t (-1)^(d-i+1)u_d.             (1)
    C_{2r,2j} = (E_{2r,2j}+2v(r+j))/(3 if r=0, else 1).       (2)

The symmetric and reflected copies give the other same-parity cells of C. For edge entries,

    E_{i,j}=2v((i+j+1)/2)            if i,j have opposite parity,
    E_{i,j}=2C_{i,j}-2v((i+j)/2)     if i,j are both odd.       (3)

Here C_{i,j}=0 for opposite parity, and all indices for E range from 0 to M-1.

First, the formal incidence margins hold for every integer u, regardless of positivity. This follows from C Q=Q^T C and the edge recurrence in the previous overlap theorem. For clarity, at any joint same-parity cell (i,j), the sums E_{i,j-1}+E_{i,j} and E_{i-1,j-1}+E_{i-1,j} are f_i C_{i,j} and (3-f_i)C_{i,j}, respectively, by that recurrence with out-of-range entries zero. For the other coordinate, set F_j=E_{i,j}+E_{i-1,j}. Then F_j+F_{j-1}=3C_{i,j} for matching parity; for opposite parity this sum is (3-f_{i+1})C_{i+1,j}+f_{i-1}C_{i-1,j}, equal to f_{j-1}C_{i,j-1}+(3-f_{j+1})C_{i,j+1} by commutation. The candidate F_j=f_j C_{i,j} for matching parity and (3-f_{j+1})C_{i,j+1} otherwise satisfies the same recurrence and F_{-1}=0, proving the other-coordinate margins. At the final boundary use the row marginals, or the same recurrence extended with E_{i,M}=0 (the alternating sum is zero by C Q=Q^T C and the prescribed column margins). Thus the number of I-up/J-down incidences minus I-down/J-up incidences at a cell is (f_i-f_j)C_{i,j}. For interior cells this is zero. Propagate along each constant-sum anti-diagonal starting at (0,2d) with d<=h, where the difference is 2u_d and the down-I incidence is zero. For the reflected B-end anti-diagonals start at a type-M endpoint. All the mixed edge counts equal 2v(s) on their anti-diagonal, proving the first formula in (3). Subtracting these mixed counts from the upward incidence totals gives (2) and the second formula in (3), once (1) is proved. These arguments are linear algebraic identities, not an assumption that a nonnegative table already has a realization.

For (1), r=0 follows directly from the first row C_{0,2j}=u_j and f_0=3. For r>=1 use the tridiagonal matrix B from the previous theorem: B_{00}=-1, B_{01}=3, B_{h,h}=1, all remaining adjacent entries 1 and other diagonal entries 0. Put p_0(z)=1,3p_1(z)=z+1,p_{d+1}=z p_d-p_{d-1}. For r,j>=1, the coefficient of u_d in C_{2r,2j} is (3p_d(B))_{r,j}. The formal generating matrix is

    sum_{d>=0} 3p_d(B)x^d
      = 2I + (1+x-2x^2)(I-xB+x^2 I)^(-1).                    (4)

Indeed the recurrence gives numerator 3I+x(I-2B), which is the displayed expression after multiplying by the denominator. Only degrees through h matter.

Let s=r+j and i=j-r. If s<=h, walks of length at most h from r to j cannot use the right boundary's changed diagonal (shortest such walk length 2h-s+1>h) or go beyond h. Since p_d has degree d, use instead the left half-line matrix. For its resolvent G=(I-xB+x^2 I)^(-1), the kernel at r,j>=1 is

    G_{r,j} = [x^i + ((x+2)/(1+2x)) x^s]/(1-x^2).

To verify, the uniform interior recurrence has homogeneous solutions x^r and x^(-r); the direct term x^|r-j|/(1-x^2) gives delta at r=j. The reflected term has the shown factor because the boundary equation is (1+x+x^2)G_{0,j}-3xG_{1,j}=0, yielding (1+x+x^2)(1+R)=3(1+Rx^2), so R=(x+2)/(1+2x). Formal uniqueness follows from the identity constant term of the matrix inverted, and each coefficient uses finitely many indices.

Substituting in (4), the off-identity part becomes

    ((1+2x)/(1+x)) x^i + ((x+2)/(1+x)) x^s.

Since s-i is even and positive, the first fraction has coefficients 1,1,-1,1,-1,...; at x^s its coefficient -1 is raised to 1 by the second fraction, and all subsequent coefficients cancel. The 2I term changes the constant coefficient to 3 when i=0. Subtracting the mixed count 2u_s at the even cell gives exactly (1) with t=s.

If s>=h+1, walks through degree h cannot see the left boundary (distance via vertex zero is s>h), so instead use the right half-line in reversed coordinates, whose boundary diagonal is +1 and adjacent entries 1. The reflection factor now is x: the boundary equation for j' positive is (1-x+x^2)(1+R)=1+Rx^2, so R=x. The same formula holds for j'=0 by direct substitution in the inhomogeneous boundary equation. Therefore (4) gives

    2I + ((1+2x)/(1+x)) (x^i + x^(2h+1-s))

entrywise. Put q=2h+1-s; q-i is positive odd. At degree q the coefficient of the direct term is +1 and the reflected term adds 1; all subsequent coefficients cancel. Subtract 2u_q for the mixed count. This leaves the alternating prefix ending at t=q-1=2h-s; the diagonal constant is again 3. This proves (1) at the right boundary also. Symmetry and reflection of C follow from the previous quotient proof, and (1) is symmetric in r,j on taking their minimum as r. QED.

## 3. Proof of the exact cone

In (1), t>=i and t-i is even. Conversely each such pair 0<=i<=t<=h occurs by choosing r=(t-i)/2,j=(t+i)/2. Hence nonnegativity of the even-even entries is precisely (A0),(A) and the given nonnegativity of u. Mixed entries are nonnegative by (3). Formula (2) ensures C nonnegative. For odd-odd E the reflected even cell has r,j>=1 (since i,j are layer indices strictly below M) and its C is at least 2v((i+j)/2), by (2). Thus 2C-2v is nonnegative. This proves the equivalence. All entries are integral (the only division in (2) is r=0, where it gives u_j exactly). The stub construction in Section 6 of the overlap theorem, using the four incidence margins verified above, realizes each nonnegative integral table: at each cell distribute the both-up edge counts over C vertices within the integer interval imposed by the two forward degrees, then join equal complementary stubs. The other three directional counts are nonnegative and give exactly these interval bounds. The stated scaling and connectivity conclusions follow from the same construction. QED.

## 4. A bounded-potential proof of Theorem 2

Only (A) with i,j<=D is needed for the switch-weight bounds. The D=1,2 cases follow directly from the positive last bin. For D>=3, (A) is equivalent to the following constraints on P_j: at a new even index j, P_j<=min_{even i<j}(P_i+u_i); at a new odd j, P_j>=max_{odd i<j}(P_i-u_i), with i>=1 in both. This follows by rewriting the alternating sum. Define running bounds U=min_{even i<=j}(P_i+u_i) and L=max_{odd i<=j}(P_i-u_i). At j=2 they are U=-u_1+2u_2 and L=-2u_1. Inductively P_j lies between L and U. At an even step P increases from the previous odd step and cannot exceed the previous U; at an odd step it decreases and cannot go below the previous L. Updating the relevant bound preserves containment.

After index j>=2 let alpha be the distance from P_j to the bound in the direction of the NEXT movement (toward L if j even, toward U if j odd), and beta its distance to the other bound. Initially (alpha,beta)=(u_1+u_2,u_2). Choosing the next nonnegative integer u requires u<=alpha, and updating the new bound gives exactly

    (alpha',beta')=(beta+u,min(alpha-u,u)).                   (5)

Thus alpha>=beta>=0 always. If the sequence ends in a positive bin and a nonterminal step chooses u=0, beta must be positive: otherwise the next state is (0,0), from which no further positive bin is possible.

Define the potential V on alpha>=beta>=0 by

    V=2 if beta>=2;
    V=1 if beta=1 or alpha>=2, but beta<2;
    V=0 otherwise.

For every admissible step (5), with beta>0 required if u=0,

    1-u+V(alpha',beta') <= V(alpha,beta).                    (6)

Indeed for u=0 the new state is (beta,0) and V drops by exactly one. For u=1, V'<=1, and if V=0 the only possible state with alpha>=1 is (1,0) and V'=0. For u>=2, V>=1,V'<=2, so (6) holds. Summing gives D-2-sum_{d=3}^D u_d <= V_initial. Since V(u_1+u_2,u_2)<=u_1+u_2, we obtain D-k<=2. If u_D>=2, the final step instead satisfies 1-u_D<=V_previous-2, since u_D>=2 forces alpha>=2 and hence V_previous>=1. This gives D-k<=0.

We classify equality, also proving the odd-terminal improvement. Equality in the initial inequality V_initial<=u_1+u_2, for nonzero initial mass, requires (u_1,u_2)=(0,1) or (0,2). Zero initial mass cannot reach the positive last bin. Tight transitions reachable from these initial states are exactly

    (1,1) --0--> (1,0),   (1,1) --1--> (2,0),
    (2,0) --1--> (1,1),   (1,0) --1--> (1,0),
    (2,2) --0--> (2,0).

For D-k=2, every transition must be tight and the terminal potential zero. Starting (1,1) at even index 2, the zero that reaches (1,0) occurs at an odd index strictly below D; all other steps have u=1. Starting (2,2) forces u_3=0 and state (2,0), after which the same alternating rule applies. This gives exactly the two profiles in the statement. In the first the largest even P_j is 2, in the second it is 4, yielding the respective exact u_0 requirements by (A0). Conversely the displayed tight transitions satisfy every running-bound constraint, hence (A); extending beyond D by zeros introduces no new violation (an alternating prefix ending in zero is either an earlier prefix or that prefix plus a nonnegative bin). With the specified u_0 all of (A0) holds. For k=D,u_D>=2,D>=3, all prior transitions must be tight and the last bound tight. The only possible terminal choice is u_D=2 from (2,0) (V_previous=1 and alpha>=2). It is reachable only at the odd index preceding D, without taking the transition to (1,0). Thus D even and the two stated profiles are exactly the possibilities. The diagonal requirements again follow from the largest even prefix, 2 or 4. For D=2 inspect the inequalities directly. In either equality case u_1=0,u_2>0 contradicts (A0) when u_0=0. This proves the strengthened bounds, including the odd-D terminal case (D=1 trivial). The displayed all-D extremal histogram follows from the first equality family. QED.

## 5. Planar consequences

By the circular-ring obstruction, every pair on a simple planar graph has D=h or D=h-1. In the latter case the maximal band contains one ring link; simplicity requires u_D>=2, so Theorem 2 gives k>=h-1 (and k>=h when h even). In the former, k>=h-2, with equality only if u_0>=1. Since a=k+u_0, in either case a>=h-1. In the 3-edge-connected class combine with the prior all-radius no-weight-one/two theorem. The atomic component decomposition permits switching one component alone, so the same bounds apply separately; the exact Hamming theorem gives H_v>=4hk and full support H_v+4k. In particular the old local FPT(h,K) count is 1 whenever K<max(3,h-2). The root-set packing bound from the earlier manuscript remains valid with r=max(3,h-2). These are structural restrictions, not a polynomial unrestricted decision algorithm.

## 6. Reproduction and scope

[Exact Python checker](nearhalf-overlap-cone-agent21.py) compares closed formulas with independent matrix-polynomial/edge recurrences (858 basis tables through h=40), checks the cone equivalence on 870 fixed-seed random histograms, 77,470 automaton transitions, 18 equality sequences from all ternary sequences through h=9 and 97 extremal witnesses through h=100. All PASS. The analytic proof is all-radius, not inferred from finite experiments.

[Lean arithmetic certificate](OverlapAutomatonAgent21.lean) kernel-checks the potential inequality, terminal inequality, list-length versus mass bounds, initial equality and tight transition restrictions. Run with Lean 4.36.0-rc2: lean OverlapAutomatonAgent21.lean. Axiom reports for the main two list theorems and initial equality are [propext, Classical.choice, Quot.sound], with no sorryAx; the two nontrivial tight transition restrictions use [propext, Quot.sound]. This formalizes the arithmetic automaton portion, not the analytic matrix resolvent, graph realization or planarity arguments.

Independent review and external novelty assessment are pending. The next frontier is to exploit the two exact terminal profiles geometrically, construct planar extremal switches, or turn the complete cone into stronger initial-state restrictions.
