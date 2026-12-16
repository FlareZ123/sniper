# Directional prefix products and the sharp leaf-first tail pair optimum on P3

Agent 16, 2026-12-04. Companion to [terminal-tail rigidity](terminal-tail-lower-agent16.md) and [quantitative prefix rigidity](quantitative-rigidity-agent16.md), proof blobs f962866c89c4ce6e982cbe9135f35eca748735da and d83acdcdabf6b82c06f4a622ee01ea27c88e26a1. Independent review and priority pending; no verified-original increment.

**Theorem.** For the unrestricted positive-Borda EFhX budget on the three-vertex path,
    liminf h_P3(m)/sqrt(m/3) >= sqrt(3/(23-2 sqrt(22))) = 0.46933758...
The existing upper bound is sqrt(2/7). This improves both the earlier 1/sqrt(5) and 13/sqrt(839) lower bounds. Moreover, (23-2 sqrt(22))/3 is the exact asymptotic optimum of the minimum of the two net pair compensations, divided by h^2, among isolated leaf-first tails satisfying the necessary terminal count and bounded-positive-excursion constraints. The latter is a sharp relaxation, not the full universal-word optimum.

## 1. Notation and aggregate directional prefix inequality

Use the exact defect walk and previous rigidity theorems. In any h-universal sequence with h=O(sqrt(m)), put T=t0/3=m/3-O(h), where t0 is the first last-retained turn. Write P for the prefix through t0 and U for the tail. Each retained prefix count is T+O(1); endpoint raw differences are O(1). The tail has r_i>=h, at least one r_i=h, neighboring count differences <=h+O(1), and every positive tail walk excursion is bounded by K=O(1). These constants may depend on the sequence's upper budget ratio. Also m=Theta(h^2).

Label leaves A,C and center B. Let x=N_A-N_B, y=N_C-N_B on P, with endpoints x0,y0. For each of the two raw walks define suffix maxima U_x,V_x of the full actual center and leaf directed walks, respectively (on P these are x and -x); define U_y,V_y analogously. Put
    J=sum_{A,B turns} x + sum_{C,B turns} y,
    Z=sum_{C turns} x + sum_{A turns} y,
    P_c=sum_C U_x+sum_A U_y,    P_l=sum_C V_x+sum_A V_y.
Sums here are over P. Total directed prefix defects in the center and leaf directions are C_p=J+P_c and L_p=-J+P_l. Exact telescoping gives
    J=2Z+(x0^2+y0^2+x0+y0)/2-2x0 y0 = 2Z+O(1).
For detail, sum the increment of x^2 over A and B turns, using the post-step x, then likewise for y^2; the increment of xy is x(t) Delta y+y(t) Delta x-Delta x Delta y, whose final product term sums to the number of B turns.

The cross lift sums Lambda_c=P_c-Z and Lambda_l=P_l+Z both satisfy >=T-o(m). This is the product argument in Section 4 of the quantitative-rigidity manuscript; briefly, after a fixed eta*m initial interval the suffix raw ranges are O_eta(1), by the pair budget and Theta_eta(m) preceding third turns. Tail positive excursions are O(1). Thus all four lifts are bounded there. For p=U_x-x,q=U_y-y, an A or C step decreases its own lift by one and leaves the other fixed; a B step increases both by one except for O_eta(1) total envelope decreases. Telescoping pq yields cross lifts >= the number of B steps in that interval-O_eta(1). For p'=V_x+x,q'=V_y+y, B steps decrease both by one, and A/C product increases are at most their other lift. The same telescope gives the other bound. Fluid balance counts (1-eta)T+o(m) B turns on the interval; let eta tend to zero. Consequently
    3 L_p+2 C_p >=3 P_l+2T-o(m),
    2 L_p+3 C_p >=3 P_c+2T-o(m).                      (1)
Let L_U and C_U be the sums of the two negative isolated-tail defects in the leaf and center directions. The full actual tail contribution to each directed defect is its isolated-tail defect plus L times its raw endpoint difference, where L=|U|=O(h); hence universality implies L_p<=L_U+O(h), C_p<=C_U+O(h). Thus (1) may use the tail capacities as upper bounds for its left sides up to o(h^2). On each edge the opposing offsets cancel exactly, so its net compensation S_e(U) is at least T+O(1) plus its nonnegative excess prefix pair charges.

## 2. Center first: directional improvement to T<=4.5 h^2+o(h^2)

Here r_B=h, r_A=h+u, r_C=h+v with u,v in [0,h+O(1)]. Since t0 is a B turn, the raw prefix state just before it is (x0+1,y0+1); all third-party turns precede t0. Let s=x0+y0, a bounded integer. Then
    P_c >= (s+2)T-O(1),    P_l >= -s T-O(1).

Recall the exact tail ordering calculation from the earlier manuscript. Move all B turns to the front, preserving the leaf order. Let I_+ and I_0 be the total number of inversions of retained and deleted leaf turns before B turns in the original U. The aggregate leaf capacity is its baseline
    F0=(r_A+r_C)(r_A+r_C+1)/2
plus I_++I_0. The aggregate center capacity is at most
    C0=Q(u)+Q(v)+r_C(h-u)+r_A(h-v)
minus 2I_++I_0, with Q(u)=3h^2/2+h/2-u(u+1)/2. The third-party term uses the final walk value as a lower bound for each suffix maximum. At a deleted A turn the retained A count is u and the B count is >=u-K by bounded positive excursions, and similarly for C. Hence I_0<=h(2h-u-v)+O(h).

Write a=u/h,b=v/h, using limiting a,b in [0,1] if u or v exceeds h by O(1). Direct expansion gives
    (3L_U+2C_U)/h^2
       <=16+6(a+b)+(a-b)^2/2 + I_0/h^2+o(1)
       <=18+5(a+b)+(a-b)^2/2+o(1) <=28+o(1).
The last expression increases in each variable on the square, so the maximum is at (1,1). Likewise
    (2L_U+3C_U)/h^2
       <=19+4(a+b)-(a^2+b^2)/2-4ab+o(1) <=45/2+o(1).
Here the inversion contribution is -4I_+-I_0<=0. For the last maximum put p=1-a,q=1-b, t=p+q: the expression is 22+t-t^2/2-3pq. For t<=1 use pq>=0; for 1<=t<=2 use pq>=t-1. Both give <=22.5.

If s<=-2, (1) implies 8T<=28h^2+o(h^2), giving T/h^2<=3.5+o(1). If s>=-1, the other inequality in (1) gives 5T<=22.5h^2+o(h^2), hence T/h^2<=4.5+o(1) (and if s>=0 it gives 8T instead of 5T). The integer split exhausts all endpoints. No round structure was assumed.

## 3. Leaf first: sharp net-pair compensation bound

By symmetry r_A=h,r_B=h+u,r_C=h+v, where u in [0,h+O(1)] and |v-u|<=h+O(1). Let S1=S_AB(U), S2=S_BC(U). We prove that for *any* such isolated tail with bounded positive excursions and with min(S1,S2)/h^2 approaching c>4, necessarily
    c <= (23-2 sqrt(22))/3.                            (2)
Pass to a subsequence so x=u/h->x0 and y=v/h->y0, denoted below simply x,y. The previous terminal-order deletion-score bound gives c<=4+|x-y|-x-min(x,y); if y<x this is <=4. Hence y>x, in fact y-x>0, and
    c<=4+y-3x<=5-2x.                                 (3)
Thus for large h, v-u grows linearly and exceeds any fixed multiple of the excursion bound K.

In the tail let a(t),b(t),c(t) be the three total prefix counts (lowercase time-dependent c(t) is a count, not the limiting optimum c). Write b^+=min(b,u), b^0=b-b^+, c^+=min(c(t),v), c^0=c(t)-c^+. All A turns are deleted. The four walks satisfy
    H_AB=b^+-a, H_BA=-b, H_BC=c^+-b, H_CB=b^+-c(t).
Let kappa_AB(g), kappa_BC(g) be the opposing suffix lift sums on their third-party turns, now in the isolated tail. Let D_i be the deleted-score sums there. Exact pair identity:
    S1+S2 = D_A+2D_B+D_C -sum_{C turns} kappa_AB -sum_{A turns} kappa_BC.       (4)

### 3.1 Weighted score decomposition

Compute deletion scores by counting weakly later turns. Within the BC subsequence, the weighted sum 2D_B^BC+D_C^BC is at most
    (7/2)h^2+2h(v-u)+O(h).
Indeed within each chain the last h positions give h(h+1)/2, weighted 2 and 1. Between deleted B and deleted C turns the weight per pair is at most 2, totaling <=2h^2. Before a B deletion at least u-K C turns have occurred, by H_CB<=K; hence at most v-u+K retained C turns follow each B deletion. Before a C deletion at least v-K>u B turns have occurred, by H_BC<=K, so no retained B turns follow it. This accounts for all cross terms. Within A's own chain D_A^A=h(h+1)/2.

The cross contributions between A and BC in the weighted score sum of (4), assigned to an A turn g, are exactly
    (r_B-b)+(r_C-c(t))+2b^0+c^0 = r_B+r_C+b-c^+-2b^+.
Using the final H_BC value, the opposing lift charge at this A turn satisfies
    kappa_BC(g)>=max(0,v-r_B-c^++b).
Subtracting this lower bound from the cross score gives at most
    r_B+r_C+r_B-v-2b^+=3h+2u-2b^+.
Combining these decompositions with (4) proves
    S1+S2 <=7h^2+2hv -2 sum_A b^+ -sum_C kappa_AB+O(h).              (5)

### 3.2 Mandatory matching penalty during the first retained center block

Let t* be the time of the u-th B turn in U, or 0 if u=0. Up to t*, C remains retained, since c^+<=b+K<=u+K<v; also |b-c(t)|<=K follows from both opposing excursion bounds (there b=b^+ and c=c^+). Let a_*=a(t*). At any C turn g<=t*, evaluating the AB suffix max at t* gives
    kappa_AB(g)>=u-a_*-b(g)+a(g).
The other lift for B->A is exactly zero because its walk -b is nonincreasing. The sum of the right side over C turns through t* differs by O(h) from its sum over the u B turns there: the count discrepancy c(t)-b(t) is O(1) and the function u-a_*-b+a has total variation and supremum O(h), so Abel summation applies. On B turns this sum equals
    u(u-1)/2 - sum_{A turns <=t*} b,
using exact pair counting sum_{B<=t*} a + sum_{A<=t*} b = u a_*. Thus, writing z for the number of A turns strictly after t*,
    2 sum_A b^+ +sum_C kappa_AB >= 2uz + u^2/2-O(h).               (6)
In detail, after t* every A turn contributes 2u, and the early A sum has coefficient 2 minus the coefficient 1 subtracted by the displayed C bound; the remaining early A sum is nonnegative. Dropping later nonnegative C lifts is valid.

### 3.3 Use the second edge to force late A turns

In the unweighted BC subsequence the same score-counting proof as in 3.1 gives D_B^BC+D_C^BC<=2h^2+h(v-u)+O(h). This is exactly the negative sum of the two edge-walk contributions, since the opposing walk sum equals minus the number of deletions so far. Before t*, neither B nor C has any deleted turn, so on any A turn then the sum of opposing suffix maxima is >=H_BC+H_CB=0; the negative third-party contribution is <=0. On later A turns this negative contribution is at most 2h, since the sum of current walks is >=-2h. Therefore
    S2<=2h^2+h(v-u)+2hz+O(h).
Since S2>=c h^2-o(h^2), we have liminf z/h>=(c-2-y+x)/2, which is positive under c>4 and y<=1+x.

Combine (5),(6):
    2c <=7+2y -x(c-2-y+x)-x^2/2
        <=9+5x-cx-x^2/2,
using y<=1+x and the positive coefficient 2+x of y. Together with (3),
    c<=min(5-2x, (9+5x-x^2/2)/(2+x)).
If c<=4.5 then (2) is immediate. Otherwise (3) implies x<1/4. The first function decreases on [0,1/4], the second increases (derivative numerator 1-2x-x^2/2>0). Their unique crossing is at x=(sqrt(22)-4)/3, obtained from 3x^2+8x-2=0, and the crossing value is (23-2 sqrt(22))/3. This proves (2).

## 4. Sharpness of the leaf-first isolated-tail relaxation

For integer 0<=u<=h take the word
    U=A^u (BC)^u B^h C^(2h) A^(h-u).
Here r_A=h, r_B=h+u, r_C=2h+u; hence v=h+u. All positive tail excursions are <=1: B and C retained turns are matched in the initial BC pairs, all retained C turns later catch up to B's total, and retained B turns never overtake A. The exact negative directed tail defects, with arcs indicated, are
    B->A: (7h^2+h)/2 +3hu+u,
    A->B: u^2+(h-u)(h-u+1)/2,
    B->C: h^2+u,
    C->B: 4h^2-2hu+h-2u.
For B->A all A target turns are removed, so the defect is minus B's chronological score sum. For A->B, the first A block descends to -u, B's retained turns return the walk to zero, B deletions leave it zero, and final A turns descend to -(h-u); every C turn has suffix max zero. For B->C, each initial BC pair contributes one negative edge unit, the B deletion block descends from zero to -h and the retained C block returns to zero, all A third-turn maxima being zero. For C->B, the initial pairs contribute +u to the edge sum, the later 2h C turns descend to -2h, the first u A turns have suffix max +1 (if u>0), and last h-u A turns have suffix max -2h. These give the displayed formulas.

Consequently
    S1/h^2 -> 4+2x+(3/2)x^2,   S2/h^2 -> 5-2x
if u/h->x. Choose x=(sqrt(22)-4)/3, so both limits equal (23-2 sqrt(22))/3. This achieves the upper bound of Section 3 on the isolated-tail relaxation. It is not asserted that a compatible universal prefix exists.

The accompanying [exact replay](../sims/directional_pair_optimum_agent16.py) checks all four formulas for all 3320 choices 1<=h<=80, 0<=u<=h. The analytic upper bound does not rely on this check.

## 5. Finish and open obstruction

For actual universal words, the minimum of both net tail compensations is at least T+O(1). If center first Section 2 yields limsup T/h^2<=4.5. If leaf first Section 3 yields <=(23-2 sqrt(22))/3, which is strictly larger than 4.5. Since T=m/3-O(h), this proves the stated normalized lower bound, using the established upper bound to restrict to h=O(sqrt(m)) along minimizing-budget sequences.

The pair-only optimum for leaf-first is now exact, so further improvements must use directional prefix information or nonlocal compatibility with the sharp tail. For center-first, same-sign integer endpoints are strongly restricted; the exceptional mixed endpoint x0+y0=-1 remains the most promising obstruction. Head transients of length O(h) can transfer O(h^2) between opposite edge directions, so an argument that simply discards them is not justified. For example, a balanced head A^R followed by B/C blocks with B-C backlog about R/2 has nonzero signed area and can reduce a mixed-weight defect functional. This motivates treating signed head costs explicitly rather than assuming rounds.
