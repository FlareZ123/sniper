# Axis stability excludes equality in the P3 11/3 relaxation

Agent 6, 2026-12-04. New author-level companion; independent persistent review remains required.

## Theorem and scope

There is an absolute epsilon>0 such that asymptotically minimizing unrestricted positive-Borda EFhX words on P3 satisfy

    limsup T/h^2 <=11/3-epsilon.

Equivalently, the unrestricted normalized budget satisfies the strict inequality

    liminf h_P3(m)/sqrt(m/3) > sqrt(3/11).

No numerical value of epsilon is claimed. This is a structural improvement of the explicit sqrt(3/11) lower bound, not an optimal constant or a proof that the normalized limit exists.

The input is Agent6's [coupled-tail-budget-agent6.md](coupled-tail-budget-agent6.md), exact blob `f3f856b2dc481072f60d9c249f1ec044e5ca8cbe`, which proves c=T/h^2<=11/3 using two-sided integer-envelope charging and coupled tail scores. That manuscript records its exact Agent16 input blobs. Its complete inequalities, rather than only its final numerical bound, are used below. The present proof adds a quantitative stability estimate near a zero upper-envelope charge and then excludes both equality regimes of that relaxation.

All notation and asymptotic constants are those of the retained-prefix/terminal-tail decomposition. In particular m=Theta(h^2), each retained-prefix count is T+O(1), the raw endpoint differences are O(1), every isolated-tail positive excursion is O(1), and the actual initial suffix envelopes have size O(h). Constants are uniform along a sequence with a fixed upper bound on h/sqrt(m). The already known constructive bound supplies such a fixed bound along minimizing-budget sequences.

## 1. A quantitative upper-envelope axis estimate

On P3 with leaves A,C and center B, let d_1=N_A-N_B and d_2=N_C-N_B. For each edge, U_i,V_i are the actual suffix maxima, and its eventual unit band has constants

    U_i=u_i=k_i+1,    V_i=v_i=-k_i.

Let

    a_i=(U_i-u_i)_+,    b_i=(V_i-v_i)_+,
    X_i=sum_third a_i,    Y_i=sum_third b_i,
    E_i=X_i+Y_i,    E=E_1+E_2.

Both unit bands are assumed to exist. The band integers are bounded. For the center prefix error R_i=p_i-(3k_i+2)T, we prove

    R_i<=Y_j+5X_i+4sqrt(E X_i)+O(sqrt(E)+1),          (1)

where j is the other edge. Thus, whenever X_i=o(h^2),

    R_i<=Y_j+o(h^2).                                 (2)

### 1.1 Uniform count spread

Let H be the maximum, over the retained prefix, of the difference between the largest and smallest agent counts. The same count argument used in the coupled-tail manuscript gives

    H<=2sqrt(E)+O(1).                                (3)

For completeness, put r=ceil(sqrt(E+1)) and let s* be the first time all counts are at least r. The first r third-party turns on an edge imply suffix width at most 1+E_i/r at s*. Bounded endpoint differences therefore bound every later raw edge difference by E_i/r+O(1). One count at s* equals r; summing along the path bounds every count there by r+E/r+O(1). Before s* all counts lie between zero and this maximum, and afterwards their spread is at most E/r+O(1). This proves (3).

### 1.2 Split at a small third-party count

It suffices to treat edge BC, so its third party is A. Write y=d_2, u=u_2, and X=X_2. Put

    q=ceil(sqrt(X+1)),

and let tau be the q-th A turn in the prefix. This turn exists for large h, since q=O(h) whereas the prefix has Theta(h^2) A turns. Let a=a_2(tau). Monotonicity gives

    0<=a<=X/q<=q.

At tau write the A,B,C counts as q,b,n. By (3), n<=q+H. Also y(tau)<=U_2(tau)<=u+a, so b>=n-u-a.

The exact directed edge-area identity from the coupled-tail manuscript is

    R_2=2sum_C(y-u)+X+O(1).                          (4)

Among the n C turns through tau, the post-step y at C rank r is at most r. Therefore

    2sum_{early C}(y-u)<=n^2+(1-2u)n.

At every such C turn, the opposite AB suffix maximum includes the reverse raw value b-q attained at tau. Hence

    Y_1,early>=n(b-q-v_1)
              >=n^2-n(q+a+u+v_1).

These inequalities remain valid if the right side is negative. Subtracting them bounds the early contribution to R_2-Y_1 by n(q+a)+O(n), apart from the X term in (4).

### 1.3 The late Abel boundary is essential

For Q=N_C-N_A, exact Abel summation on the suffix strictly after tau gives

    sum_lateC a_2-sum_lateA a_2
       =-Q(tau)*a
         +sum_{t=tau}^{t0-1}Q(t)(a_2(t)-a_2(t+1)).

The final term Q(t0)a_2(t0) is zero. Since Q(t)<=H and all remaining a_2 decreases sum to a,

    sum_lateC a_2-sum_lateA a_2<=(H-n+q)a.

On every late C turn, y-u<=a_2, while sum_lateA a_2<=X. Combining this with the preceding early estimates and (4) gives

    R_2-Y_1
       <=3X+n(q-a)+2Ha+2qa+O(n+1).

Now q-a>=0, n<=q+H, and qa<=X. Consequently

    R_2-Y_1
       <=4X+q^2+H(q+X/q)+O(H+q).

Use q^2=X+O(sqrt(X)+1), q+X/q<=2sqrt(X)+O(1), X<=E, and (3). This proves (1). Exchanging A and C gives the other edge. No fixed nonzero scale for X/E is assumed, so (2) also applies to vanishing normalized charges.

## 2. Compactness reduction to equality in the explicit bound

Suppose the strict normalized-budget inequality were false. Since the explicit lower bound is already sqrt(3/11), there would be a sequence of words realizing h_P3(m) for which the normalized budget tends to sqrt(3/11), and consequently

    c=T/h^2 ->c_0=11/3.

All required constants are uniform on this sequence, because the normalized budgets have a fixed constructive upper bound. Pass to a subsequence so the tail type, bounded band integers, normalized tail counts, normalized chronological scores, normalized capacities, normalized prefix defects, and normalized envelope charges all converge. The normalized prefix defects are bounded by universality and the opposing-pair identity.

Write e_i,xi_i,eta_i for the limits of E_i/h^2,X_i/h^2,Y_i/h^2. Then

    e_i=xi_i+eta_i,    e=e_1+e_2.

Let p_i,q_i be the limiting center and leaf prefix defects divided by h^2. Let C_i,L_i be the limiting isolated-tail capacities and s_i=C_i+L_i. The exact prefix pair identity and universality give

    p_i+q_i=c_0+e_i,
    p_i<=C_i,    q_i<=L_i,
    s_i>=c_0+e_i.                                   (5)

The center-first case and the leaf-first case y<=x are both bounded by 43/12<11/3 in the input manuscript. Thus the extracted limit must be leaf first with y>x, in its notation

    r_A=h, r_B=h+u, r_C=h+v,
    x=u/h, y=v/h,
    zeta=(number of A turns after the u-th B turn)/h.

If the limiting y equalled x, the y<=x branch would apply without requiring linear separation, again giving 43/12. Thus y-x is strictly positive in this limiting case. The high-branch estimates apply uniformly for sufficiently large h.

Let rho and iota be the limits of the two nonnegative BC ordering penalties: retained C ranks greater than u before deleted B, and deleted C before deleted B.

## 3. Every inequality in the 22 chain is an equality

The analytic high-branch inequalities remain valid in a neighborhood of c_0: the limiting separation y>x is strict, and the band-existence margin G(c_0)=7/3<c_0 is strict. The center-to-C tail capacity is at most 5/2, whereas a nonnegative k_2 would give limiting prefix defect at least 2c_0-2G(c_0)=8/3. Hence k_2<=-1 even when the sequence approaches c_0 from below. The input inequalities then give

    q_2>=2c_0-2e,
    e<=s_1+s_2-2c_0,
    L_2<=2+2zeta+rho+iota,
    s_1+s_2<=9+2x-2x*zeta-x^2/2-2rho-iota.

Their combination is

    22=6c_0
       <=L_2+2(s_1+s_2)
       <=20+4x-x^2+(2-4x)zeta-3rho-iota
       <=22.                                        (6)

The last step is precisely the two-case optimization in the input. All intervening slacks are nonnegative, so they all vanish. In particular,

    rho=iota=0,
    q_2=L_2=2c_0-2e,
    e=s_1+s_2-2c_0.

Both individual pair slacks in (5) vanish as well:

    s_i=c_0+e_i.                                    (7)

The pre-maximization combined tail expression is strictly increasing in y; its derivative is 5-x+y+zeta>0 in this range. Equality therefore also forces

    y=1+x.

The stronger charge-sensitive reverse-prefix bound is

    q_2>=(-3k_2-1)c_0+eta_2-2xi_2-2eta_1.

Subtracting 2c_0-2e from its right side gives exactly

    3(-k_2-1)c_0+2xi_1+3eta_2.

All three terms are nonnegative. Equality in (6) thus forces

    k_2=-1,    xi_1=0,    eta_2=0.                  (8)

There are now exactly two possible tail regimes.

### 3.1 Low-x equality regime

For x<=1/2, the last optimization in (6) is

    20+4x-x^2+(2-4x)zeta
       <=22-2x+3x^2<=22.

Equality on [0,1/2] forces x=0, and then zeta=1. Hence y=1. The equalities above give

    s_1+s_2=9,    e=5/3,
    q_2=L_2=4.

Here u=o(h). The score sum of retained B target turns is O(hu)=o(h^2). Every extra suffix lift caused by those retained B turns is also at most u per third-party turn, hence has total O(hu)=o(h^2). Therefore, at this scale, both leaf capacities equal their own chronological score sums. Write f_A,f_B,f_C for those limiting score sums divided by h^2. Then

    L_1=f_A,    L_2=f_C,    C_1=f_B.

The tail length is 4h+o(h), so its total chronological score sum tends to 8h^2. Since f_C=L_2=4,

    s_1=f_A+f_B=4.

Equation (7) gives e_1=1/3 and e_2=4/3. By (8), xi_1=eta_2=0, so eta_1=1/3. The two charge-sensitive center-error bounds on AB now give

    -2/3 <=p_1-(3k_1+2)(11/3)<=0.                  (9)

On the other hand, (5) and s_1=4 show that p_1+q_1=f_A+f_B with p_1<=f_B and q_1<=f_A. Both inequalities saturate, so p_1=f_B. An agent with h+o(h) turns in a tail of length 4h+o(h) has chronological score sum between h^2/2+o(h^2) and 7h^2/2+o(h^2). Thus

    1/2<=p_1<=7/2.                                  (10)

No integer k_1 makes (9) compatible with (10). If k_1>=0, (9) gives p_1>=20/3>7/2. If k_1<=-1, it gives p_1<=-11/3<1/2. This excludes the low-x equality regime.

### 3.2 High-x equality regime

For x>1/2, the last optimization in (6) is

    5c_0<=17+2(5-c_0)x-x^2
           <=17+(3/4)(5-c_0)^2.

The final expression equals 5c_0. Its strict monotonicity on 0<=x<=(5-c_0)/2 forces

    x=2/3,    y=5/3,    zeta=1/3.

The source second-edge score bound gives

    s_2<=2+y-x+2zeta=11/3=c_0.

Together with (5), this forces e_2=0 and s_2=c_0. Hence xi_2=eta_2=0. The remaining equalities give

    s_1+s_2=29/3,    e=e_1=7/3,
    q_2=L_2=8/3,    p_2=1.

Since k_2=-1, the normalized BC center error is

    R_2/h^2 ->p_2+c_0=14/3.

But xi_2=0, so the axis-stability estimate (1) gives

    limsup R_2/h^2<=eta_1<=e_1=7/3,

a contradiction. This excludes the high-x equality regime.

## 4. Obtain a uniform positive asymptotic gap

Both possible equality limits have been excluded. If no positive epsilon existed, one could choose, for each positive integer j, a sufficiently large minimizing-budget instance with T/h^2>11/3-1/j. The already established asymptotic limsup bound would force a subsequence with c->11/3, and the compactness argument above would produce one of the two impossible equality regimes.

Therefore some epsilon>0 exists with asymptotic limsup T/h^2<=11/3-epsilon. Since T=m/3-O(h), this gives

    liminf h_P3(m)/sqrt(m/3)
       >=1/sqrt(11/3-epsilon)>sqrt(3/11).

The proof is nonquantitative only in its final compactness step. The axis-stability estimate itself is explicit. No simulation, unproved numerical optimum, or extra independent-review identity is used. This author-level companion remains subject to independent persistent review and does not change the original Problem 7.3 solution count.
