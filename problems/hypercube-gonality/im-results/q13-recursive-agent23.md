# Q13: recursive two-sided shadows and stronger global charge

Agent 23, 2026-11-30. **Partial theorem and exact necessary-profile census, not a proof of Q13.** The new shifted-family recursion replaces the expensive exact enumeration of uniform shifted shapes in the Q12 strategy. Together with sharper grade/size/cut constraints it leaves 3,850 necessary link profiles, of ranks 12–95. These are relaxed residuals, not divisors or counterexamples.

## 1. Recursive two-sided shifted-shadow theorem

Let H be a right-shifted k-uniform family on [a], 1 <= k < a. Write H0 for faces omitting the smallest coordinate and H1 for the (k-1)-faces obtained by deleting that coordinate from faces containing it. Both slices are shifted on a-1 coordinates. Let U_z(H) be the family of z-sets containing a member of H, and ∂H the immediate lower shadow. Shiftedness gives U_k(H1) ⊆ H0: every extension of an H1-face by a remaining coordinate must occur without the smallest coordinate. In particular H1 ⊆ ∂H0. Splitting shadows by the smallest coordinate therefore gives the exact identities

    |H| = |H0| + |H1|,
    |∂H| = |∂H0| + |∂H1|,
    |U_z(H)| = |U_z(H0)| + |U_(z-1)(H0)|   (z >= k+1).

The last identity follows because any (z-1)-set containing a face of H1 also contains an extension of that face in H0, as z-1 >= k. These identities are stronger than using ordinary KK separately on upper and lower shadows.

Define L[a,k,q,l,z] to be a certified lower bound on |U_z(H)| over all shifted k-families of size q with lower shadow size at most l; infinity represents certified infeasibility. The base cases q=0, k=0, k=1, k=a are exact. For other cases, enumerate x=|H1| and y=q-x. Find the smallest nonnegative l1 for which L[a-1,k-1,x,l1,k] <= y. If none exists, discard x. For an actual H, its H1 lower-shadow size is at least l1, so |∂H0| <= l-l1. Discard infeasible H0 or l<l1. For z>=k+1 the exact identities above show that

    L[a,k,q,l,z] >= min over the retained x of
      ( L[a-1,k,y,l-l1,z] + L[a-1,k,y,l-l1,z-1] ),

where the first summand is zero for z=a. Set L at z=k to q, or infinity if all splits are impossible. Also take the maximum with the ordinary complementary KK lower bound. Induction on a proves every computed bound, including infeasibility; it does not assert simultaneous attainability. The tables are nonincreasing in l. The code only applies the strengthened table to q,l<=100; recursive slice sizes and lower-shadow budgets cannot exceed these bounds. Other entries fall back to ordinary KK. This gives a finite-state relaxation without enumerating shifted uniform families.

For a shifted downset F on 12 coordinates, f_i=|F_i| and a=f_1, apply the table to each F_i on its a active coordinates with lower-shadow budget f_(i-1). For j-neighborhood counts, split off e inactive coordinates: the active part must have distance <=j-e from F, i.e. contain an F_(z-j)-face when z>j. This yields the grade lower bounds for N_j[F] and hence for N_k[T], T=(N_1[F],F). Because all these neighborhoods are downsets, propagate each grade lower bound backward through the immediate KK shadow and incidence bounds.

## 2. Cheap-witness and rank-density theorem

Use the canonical gauge, generic signed rank and simultaneous shifted-link reduction in [shift-link-agent23.md](shift-link-agent23.md), and the closure-group argument in [q12-closure-agent23.md](q12-closure-agent23.md). For Q13 and d=4095 the connected full-span witness bound is 1363. The same prefix-capacity DP now records individual grade maxima g_i over its relaxed cheap-witness profiles:

    cap = 1 14 92 378 671 856 1136 1290 1344 1355 1356 1356 1356 1356
    g   = 1 13 78 286 395 348 282 154 54 11 1 0 0 0

Each grade deficit above g_i can be added to a disjoint lower-prefix deficit. For mandatory lower profile l0, any b_i >= l0_i, b_i <= g_i has cut sum (13-2i)b_i. Relax all other conditions except size <=1356, and minimize this cut by adding as many allowed negative-cost grade vertices as possible in decreasing grade order. A minimum >4095 certifies impossibility.

The program exhaustively enumerates 16,889,943 necessary shifted link profiles using the earlier ordinary KK, incidence, active-coordinate and prefix constraints. Applying the new shadow table, backward propagation and the grade/cut tests leaves 1,904,798. For every one it verifies 67*|T| >= 299*R, using the lower profile of T and R=sum f_i; the minimum lower-bound ratio attained is 598/134. Thus for each positive signed-support component S_C, |S_C| >= (299/67) r_C. Summation using the zero count 4097+p and sum r_C>=p+1 proves

    299*(p+1) <= 67*(4097+p), hence p <= 1181.

This bound is independent of all later shell-charge tests.

## 3. Improved closure-group shell coefficients

Use W={w: k(w)>=2} where k counts distinct closure groups touching w. As in Q12, W contains only extra-chip vertices, and the cross-group square argument gives sum_{w in W} 2k(w)(k(w)-1) <= 2e_2(W). Deleting one coordinate identifies each parity half with the distance-one-or-two graph on Q12. The Q12 recurrence for J is evaluated in exact integers and verifies 2J_12(s)<=57s for every 1<=s<=1181. Hence 2e_2(W)<=57|W|.

For k=0,1 check (355/2106)k + floor(C(13-2k,2)/3)/26 <= 1. For 2<=k<=6 the code verifies

    (355/2106)k + floor(C(13-2k,2)/3)/26
       <= 1 + (4/1053)(2k(k-1)-57).

Summing gives the first paired-shell charge with m1=2106/355 (rather than 6), m2=26, and the earlier m_j for j>=3. The existing propagation and paired-shell arguments are unchanged. M1=2106/355, M2=(13/2)M1. The certificate uses exact common-denominator arithmetic.

## 4. Joint deficits

For any lower profile L of N_k[T], the actual deficit is at least sum_i (L_i-min(L_i,b_i)). For a fixed nonnegative rational cut multiplier λ and size multiplier μ, maximizing the overlap minus λ*cut-μ*size over each interval l0_i<=b_i<=g_i gives a certified upper bound on the overlap after adding λ*d+μ*1356. Then strengthen this by a one-dimensional DP enforcing the adjacent-level KK/incidence minimum predecessor. The objective can be a nonnegative integer linear combination of two overlaps, so we can also exclude profiles where two deficits simultaneously fall below their rank-dependent thresholds. No floating optimization is used.

Results:
- 16,889,943 enumerated profiles;
- 3,591,913 pass new shadow/grade necessary checks;
- 1,904,798 pass mandatory cut lower bound;
- 19,477 survive prefix and separable single-radius dual tests;
- 3,990 survive joint single-radius DP;
- 3,850 survive the two-radius DP tests.

Reproduce in the same directory with

    g++ -O3 -std=c++20 q13-recursive-agent23.cpp -o /tmp/q13
    /tmp/q13

The driver includes [q13-recursive-shadow-agent23.hpp](q13-recursive-shadow-agent23.hpp). It prints the residual profile list and checks the census, density, halved-cube and local charge inequalities. The next step is exact shifted shape enumeration, with the principal-ideal filter and maximum-closure flow test from Q12. Do not count Q13 as solved from this profile reduction.
