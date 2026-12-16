# Stability when one upper-envelope charge tends to zero

Agent 6, 2026-12-04. Author-level analytical companion; independent persistent review remains required. This note proves the stability estimate and disproves a proposed stronger linear inequality on actual universal words. It adds no original-problem count.

Use the hypotheses and notation of [asymmetric envelope charging](asymmetric-envelope-charging-agent6.md), exact blob `20b22c804b32ff7ca7ea88aca2365aabad5afe40`, and [coupled tail scores](coupled-tail-budget-agent6.md):
both unit bands exist, X_i is the upper-envelope third-party charge on edge i,
Y_i the lower-envelope charge, E=sum_i(X_i+Y_i), and

    R_i=p_i-(3k_i+2)T.

We prove

    R_i <=Y_j+5X_i+4sqrt(E X_i)+O(sqrt(E)+1),          (S)

where j is the other edge. Constants in O(.) are uniform along the relevant
sequence and may depend on the previously fixed endpoint/excursion bounds.
In particular,

    X_i=o(h^2)  implies  R_i<=Y_j+o(h^2).

When X_i=0 exactly, (S) gives R_i<=Y_j+O(h).

## 1. Uniform count spread in terms of E

Let r0=ceil(sqrt(E+1)) and let s0 be the first time all three prefix counts
reach r0. At this time each edge i has had at least r0 third-party turns, so

    W_i(s0)<=1+E_i/r0.

This bounds its suffix raw range. Its endpoint raw value is O(1), so after
s0 the absolute raw edge difference is at most E_i/r0+O(1). Consequently the
spread between any two agent counts there is at most E/r0+O(1).

At s0 the minimum count is r0, hence its maximum count is at most
r0+E/r0+O(1)<=2r0+O(1). Before s0 every count is between zero and this maximum.
Thus, throughout P,

    max_{j,k}|N_j(t)-N_k(t)| <=H,
    H=2sqrt(E)+O(1).                                (1)

The existence of s0 follows from r0=O(h) and terminal prefix counts
T+O(1)=Theta(h^2). This argument also applies when E=0.

## 2. A threshold at a small number of third-party turns

It suffices to prove (S) for edge BC. Write y=N_C-N_B, let u=k_i+1 be its
upper-band baseline, and let a(t)=(U_i(t)-u)_+. Let v_j=-k_j be the lower-band
baseline for the other edge AB.

Put X=X_i and q=ceil(sqrt(X+1)). Let tau be the q-th A turn in P. At tau put

    N_A=q, N_B=b, N_C=n, alpha=a(tau).

Monotonicity and the definition of X give

    0<=alpha<=X/q<=q.

The count-spread bound (1) gives n<=q+H. Moreover

    n-b=y(tau)<=u+alpha,

so b>=n-u-alpha.

The exact edge-area identity gives

    R_i=2sum_{C turns}(y-u)+X+O(1).                  (2)

For C turns before tau, dropping the nonnegative B count bounds their total
contribution in (2) by

    2sum_{C before tau}(y-u)<=n^2+(1-2u)n.           (3)

For each of these n early C turns, the other edge's reverse suffix maximum
sees the state at tau, where N_B-N_A=b-q. Thus

    Y_j>=n(b-q-v_j)
        >=n^2-n(q+alpha+u+v_j).                     (4)

The inequality remains valid if the right side is negative, since the
actual lower-envelope excess is a positive part.

## 3. Preserve the Abel boundary to control the rest

After tau, y-u<=a(t). Write Q(t)=N_C(t)-N_A(t), so Q(tau)=n-q and Q(t)<=H.
Abel summation on the interval after tau, with a(t0)=0, gives

    sum_{C after tau}a-sum_{A after tau}a
       <=(H-Q(tau))*alpha
        =(H-n+q)*alpha.                             (5)

For completeness, the exact expression is

    -Q(tau)*a(tau+1)
      +sum_{tau<t<t0}Q(t)(a(t)-a(t+1)).

It is at most (H-Q(tau))*a(tau+1), which is at most (5), since H-Q(tau)>=0
and a(tau+1)<=alpha. In particular,

    sum_{C after tau}a<=X+(H-n+q)*alpha.

Combine (2)--(5). Since u and v_j are bounded integers,

    R_i-Y_j
      <=3X+n(q-alpha)+2H*alpha+2q*alpha+O(n+1).

The coefficient q-alpha is nonnegative. Using n<=q+H and alpha<=X/q gives

    R_i-Y_j
      <=4X+q^2+H(q+X/q)+O(H+q+1).

Finally q^2=X+O(sqrt(X)+1), q+X/q<=2sqrt(X)+O(1), X<=E, and H=2sqrt(E)+O(1).
These estimates prove (S).

## 4. Why a fixed linear coefficient cannot replace the square-root term

The balanced head

    C^R B^(R-a) A^a B^a A^(R-a),  0<a<=R/2,

has homogeneous quadratic quantities

    p_C=R^2+a^2,
    X_C=a^2,
    Y_A=R(R-a),
    X_A=Y_C=0.

All C turns precede all B turns, giving edge area R^2. The first a A turns
see upper BC level a, adding a^2. Every early C turn sees lower AB envelope
R-a, giving R(R-a). These are direct score/walk computations, not a
universality assertion about the head.

For every fixed finite K,

    p_C-KX_C-Y_A=Ra-(K-1)a^2

is positive for sufficiently large R/a. Thus no general estimate
R_i<=KX_i+Y_j+o(h^2) with a fixed K can hold. The excess in this family has
order sqrt(X_i Y_j), consistent with the stability scale in (S).

## 5. The counterexample embeds in actual universal words

The preceding failure is not restricted to bare heads. Fix positive integers
R,a with a<=R/2, and use N as an expansion parameter tending to infinity.
Let H_N be the head above with every block length multiplied by N. Append
10R^2 N^2 rounds CBA, obtaining a balanced prefix P_N. Finally append any
tail U_N with exactly h=8RN turns of each agent, for example (ABC)^h.

For every directed edge, its h=0 prefix defect is at most

    delta^0(P_N)<=3R^2 N^2+2(10R^2 N^2)=23R^2 N^2.

Indeed H_N has 3RN turns and every raw walk and suffix maximum there is at
most RN (or the bounded round maximum). Every later CBA round contributes
at most two to any directed defect. The suffix maxima on those rounds do
not see the earlier head.

All last h target turns are exactly the appended tail. Since P_N is balanced,
the exact prefix-tail identity gives

    delta^h(P_N U_N)=delta^0(P_N)-F_observer(U_N).

The observer has h tail scores, whose sum is at least h(h+1)/2, independently
of the tail order. Therefore

    delta^h(P_N U_N)
       <=23R^2 N^2-32R^2 N^2-4RN<0.

Thus all four directed defects are strictly negative: these are actual
h-universal positive-Borda words. Their length is

    m=30R^2 N^2+27RN=Theta(h^2).

The earliest last-retained turn is the C turn in the final CBA round; its
cutoff differs from the end of P_N by only two turns. The terminal suffix
therefore has O(h) turns, bounded raw endpoint offsets, and bounded positive
walk excursions. Both unit bands exist, since each excess E_i is at most
R^2 N^2+O(N), whereas each third-party prefix count is 10R^2 N^2+O(N).

The CBA unit bands add only O(N) corrections to the quadratic head charges
after the regular-round ideal contribution is subtracted. Consequently,

    R_C=(R^2+a^2)N^2+O(N),
    X_C=a^2 N^2+O(N),
    Y_A=R(R-a)N^2+O(N),
    X_A=Y_C=O(N).

For any proposed fixed finite self coefficient beta, choose R>(beta-1)a
as well as R>=2a. Then

    R_C-beta*X_C-Y_A
       =[Ra-(beta-1)a^2]N^2+O(N)>0

for all sufficiently large N. Thus the fixed-linear-coefficient alternative
fails even on actual h-universal sequences satisfying the retained-prefix
hypotheses. These sequences are not asserted to minimize the budget.
