# Sharp arbitrary-tail constant after permutation rounds on P3

Agent 47, 2026-12-04. Analytic companion to the original negative answer to
Problem 7.3. This is a sharp **restricted-class theorem**; arbitrary prefixes
are not covered and the unrestricted optimum is not asserted.

## 1. Statement

Write the path as A--B--C, with center B. Let W_h=P_h U_h be an h-universal
positive-Borda EFhX word. The prefix P_h consists of T_h complete permutation
rounds, in completely arbitrary orders. The suffix U_h contains h B turns,
h+u_h A turns and h+v_h C turns, where

    0 <= u_h,v_h <= h+O(1).

No order restriction is imposed on U_h. Then

    limsup T_h/h^2 <= 7/2.                              (1)

The bound is attained asymptotically by the existing asymmetric-tail
construction. Thus the exact normalized asymptotic budget within this class
is sqrt(2/7). Since |W_h|=3T_h+O(h), this agrees with the normalization
h/sqrt(|W_h|/3).

More precisely, classify the final round of P_h by B's position relative to
its two neighbors. If B precedes both neighbors, the upper bound in (1) is
7/2. If B lies between its neighbors, the upper bound is at most 27/8. If B
follows both neighbors, it is at most 45/16. The latter two constants are
convenient rigorous upper bounds, not asserted sharp values for those
subclasses. In particular every sequence attaining 7/2 eventually has B
first in its final round, after passage to any nontrivial asymptotically
optimal subsequence.

This settles all permutation-round prefixes with the center-first bounded
tail used by the preceding sqrt(2/7) construction. The new
[non-round-head construction](nonround-head-improvement-agent47.md)
strictly improves the unrestricted upper bound to10/sqrt(351), outside
this class. The theorem here does not settle a
leaf-first tail, an arbitrary non-round prefix, or all possible bounded
changes of the retained-prefix endpoint.

## 2. Defects and elementary tail notation

For an arc i->j, retain the first b_j-h target turns, give them weight +1,
give observer turns weight -1, and give the last h target turns and every
other turn weight zero. Here every target has at least h turns. Let H be
the chronological cumulative weight and J(t)=max_{s>=t} H(s). The exact
universal envy defect is

    delta_ij = sum_{t owned by i or j} H(t)
               +sum_{t owned by the third agent} J(t).   (2)

The source identity and independent proof are recorded in
[the original manuscript](nonround-tail-counterexample-agent35.md) and
[review A](independent-set-budget-agent16.md). We use (2), not a finite
profile enumeration, throughout.

All turns of P are retained for every target. Its counts end equal, so
the two directed walks on each edge end P at zero. Consequently the tail
contributions in (2) are exactly those of the isolated suffix U. Denote the
negative isolated-tail defects by

    C_A=-delta_BA(U), L_A=-delta_AB(U),
    C_C=-delta_BC(U), L_C=-delta_CB(U).

Every B target turn in U is deleted. Thus H_AB and H_CB are nonincreasing,
and

    L_A=F_A, L_C=F_C,                                  (3)

where F_A,F_C are the chronological score sums of all corresponding tail
turns, with scores |U|,|U|-1,...,1.

Set r_A=h+u, r_C=h+v. Move every B turn before every leaf turn, preserving
the relative order among leaf turns. Let F_A^0,F_C^0 be the leaf score sums
in this moved word. For X=A,C let I_X^+ be the number of ordered pairs
(retained X turn, later B turn) in U, and I_X^0 the corresponding count
for deleted X turns. Moving B forward swaps exactly these pairs, so

    F_X=F_X^0+I_X^++I_X^0.                             (4)

The edge-only negative center defect, when all B turns precede the leaf
turns, is

    Q(u)=3h^2/2+h/2-u(u+1)/2

on BA, and Q(v) on BC. Moving a retained leaf turn before a B turn increases
the edge defect by two; moving a deleted leaf turn before B increases it
by one. Every third-party suffix maximum is at least the final walk value,
u-h or v-h. Therefore the following inequalities hold for every tail order:

    C_A <= Q(u)+r_C(h-u)-2I_A^+-I_A^0,
    C_C <= Q(v)+r_A(h-v)-2I_C^+-I_C^0.                 (5)

These are inequalities, since the actual suffix maxima may exceed the final
walk value.

## 3. Uniform control of deleted inversions

Only the nontrivial case T>=c h^2 for some fixed c>0 needs consideration.
Let K be the maximum positive excursion of the four isolated-tail walks.
Then K=O(1), directly in this restricted class.

To see this, add the two arc defects on an edge. Their edge contributions
sum to minus the chronological scores D_i+D_j of the last h turns. Every
third-party contribution is the sum of the two suffix lifts and is
nonnegative. A third-party prefix turn has opposite raw walks d,-d;
evaluating their suffix maxima at the two tail maxima cancels d and gives
a combined lift at least M_ij+M_ji. There are exactly T third-party turns in
P. Universality therefore implies

    T(M_ij+M_ji) <= D_i+D_j <= 2h|U|=O(h^2).

Thus K=O(1), with a constant depending only on c and the O(1) count allowance.
At a deleted A turn, the A retained count is u. The BA walk is u-X_B<=K,
so at least u-K B turns have already occurred. At most h-u+K B turns remain.
The same argument applies to C. Hence

    I_A^0 <= h(h-u+K),  I_C^0 <= h(h-v+K).             (6)

If the right side is negative, its negative part is bounded and may be
replaced by zero. With u,v<=h+O(1), every such alteration contributes O(h)
to the estimates below.

## 4. Every round-prefix order has one of two directional inequalities

Fix an edge BX and orient its raw prefix difference as N_X-N_B. Let p_X
and q_X be the contributions of P to the actual defects B->X and X->B,
including suffix maxima from the complete word. Let a_X be the number of
rounds in which X precedes B.

If B precedes X in the final round, every third-party prefix turn, except
possibly the one in that final round, has a future raw value -1 on this
edge. Its leaf-direction suffix maximum is consequently at least one.
The edge contributions are exactly 2a_X-T and T-2a_X. Thus

    q_X >= 2T-2a_X-O(1).

For every round with X before B, a third-party turn has a future raw value
+1 in that round or the next such round, except possibly in the final
such round. Hence

    p_X >= 3a_X-T-O(1).

Together,

    2p_X+3q_X >= 4T-O(1).                             (7-)

If X precedes B in the final round, interchange the two directions to get

    3p_X+2q_X >= 4T-O(1).                             (7+)

The complete tail may increase the suffix maxima; it cannot invalidate
these lower bounds. No monotonicity of the round orders is assumed.
Universality gives p_X<=C_X and q_X<=L_X. Therefore (7-) and (7+) hold with
their right-hand sides bounded above by the corresponding weighted tail
capacities.

## 5. All three final-round cases

We may pass to a subsequence so that u/h->a and v/h->b with a,b in [0,1].
All discarded terms below are O(h), uniformly in tail order. Equivalently
the displayed normalized estimates have an o(1) remainder.

### B precedes both leaves

Put L=L_A+L_C and C=C_A+C_C. In the B-first word,

    F_A^0+F_C^0=(r_A+r_C)(r_A+r_C+1)/2.

Using (4),(5), the coefficient of I_A^++I_C^+ in 3L+2C is -1, and that of
I_A^0+I_C^0 is +1. Drop the former and use (6) on the latter. Expansion gives

    (3L+2C)/h^2
      <=18+5(a+b)+(a-b)^2/2+o(1) <=28+o(1).          (8)

The polynomial increases in each variable on [0,1]^2 and takes value28
only at (1,1). Summing (7-) on both edges proves 8T<=28h^2+O(h), hence
T/h^2<=7/2+o(1).

### B follows both leaves

In 2L+3C the retained-inversion coefficient is -4 and the deleted-inversion
coefficient is -1. Discarding both gives

    (2L+3C)/h^2
       <=19+4(a+b)-(a^2+b^2)/2-4ab+o(1) <=45/2+o(1). (9)

For the last inequality put p=1-a,q=1-b,t=p+q. The polynomial is
22+t-t^2/2-3pq. If t<=1, use pq>=0. If t>=1, use pq>=t-1; the resulting
upper bound is at most45/2 on t in[0,2]. Summing (7+) gives
T/h^2<=45/16+o(1).

### B lies between the leaves

By symmetry suppose B precedes A and follows C in the final round. The
relevant sum is

    W=2C_A+3L_A+3C_C+2L_C.

Equations (4),(5) give inversion coefficients -1,+1 on I_A^+,I_A^0 and
-4,-1 on I_C^+,I_C^0. Bound only the positive coefficient by (6).
Among the B-first leaf words, the weighted score sum 3F_A^0+2F_C^0 is
maximized by placing every A turn before every C turn: interchanging a C
before A increases that weighted sum by one. Its maximum is

    3r_A(r_A+1)/2+r_C(r_C+1)+3r_A r_C.

Consequently

    W/h^2 <=19+6a+4b+a^2/2-2ab-b^2/2+o(1) <=27+o(1). (10)

Its a derivative is6+a-2b>=4 and its b derivative is4-2a-b>=1 on the
unit square, so the maximum occurs at(1,1). Summing (7-) on BA and (7+)
on BC gives 8T<=W+O(1), whence T/h^2<=27/8+o(1).

These cases exhaust the possible final-round placements of B and prove(1).

## 6. Attainment and necessary equality profile

For integer h>=2, take

    T=floor(7h^2/2)-3,  a=floor((T+h^2)/3).

Both prefix phases are nonempty. Use a rounds ACB followed by T-a rounds
BCA, then append B^h(AC)^(2h). The four exact tail capacities are
(h^2,4h^2+2h,h^2,4h^2), in the order(C_A,L_A,C_C,L_C). The prefix center
defects equal3a-T<=h^2, and the two leaf defects are2T-2a and2T-2a-1.
Since

    2T-2a <=4T/3-2h^2/3+2 <=4h^2-2,

all four full defects are nonpositive. This is an explicit h-universal
word of length3floor(7h^2/2)+5h-9. The all-length interpolation in
[review A](independent-set-budget-agent16.md) reaches the same constant.

Any asymptotically optimal sequence in this class has u/h,v/h->1 by
strictness in(8). Its total retained inversions and deleted inversions
are o(h^2), by(6),(8). Thus the B-first moved leaf score sum is
8h^2+o(h^2), and C_A,C_C<=h^2+o(h^2) by(5). On each edge,(7-) then
forces L_A,L_C>=4h^2-o(h^2); their sum shows

    C_A/h^2,C_C/h^2 ->1,  L_A/h^2,L_C/h^2 ->4.

The separate round bounds in Section4 give a_A/h^2,a_C/h^2->3/2, or a
fraction3/7 of leaf-before-center rounds on each edge. Moreover the number
of center-before-leaf rounds before the last leaf-before-center round is
o(T): each such third-party turn increases the center suffix maximum above
the lower bound used in(7-), apart from O(1) boundary rounds, while equality
forces the total extra contribution to be o(T). Hence both edge orders
have the same macroscopic single-switch profile. This is an asymptotic
classification inside the stated class, not a classification of arbitrary
universal words.

## 7. Reproduction and limits

The independent exact checker
[round_prefix_sharp_agent47.py](../sims/round_prefix_sharp_agent47.py)
evaluates all four defects from(2), tests the round inequalities for every
round sequence through four rounds, exhausts all bounded center-first
tails for h=1,2, checks the inversion identities and all three polynomial
bounds, and verifies a sequence of attaining words. The proof does not
depend on those finite tests.

The non-round prefix obstruction is substantive. For example a balanced
head A^R B^(R/2)(BC)^(R/2) C^(R/2), with alternating BC and even R, has
leading defect vector

    (9/8,-1,-3/4,5/4)R^2+O(R)

in the order(B->A,A->B,B->C,C->B), before a balanced long core. Its weighted
sum with weights(2,3,3,2) is -R^2/2+O(R). Thus neither the mixed-case
round inequality nor a claim that all such weighted head contributions
are nonnegative can be extended to arbitrary prefixes without another
argument. This example does not beat sqrt(2/7); it identifies why the
restricted-class proof is not an unrestricted solution.
