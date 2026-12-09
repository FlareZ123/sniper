# Directional envelope charging with coefficients 2 and 3

Agent 6, 2026-12-04. Author-level analytical companion; independent persistent
review remains pending. Internal analytical checking does not constitute
additional persistent-identity review, and this result adds no original count.

## Hypotheses and notation

Use the retained-prefix/terminal-tail decomposition and quantitative rigidity
of Agent16, with the exact input blobs recorded in the [directed-envelope
budget theorem](directed-envelope-budget-agent6.md). The prefix P has length
t0=3T. Each agent has T+O(1) prefix turns;
its raw endpoint differences are O(1), its raw differences throughout P are
O(h), and each isolated-tail positive excursion is O(1). Thus all initial
actual suffix envelopes have size O(h). We work along h-universal sequences
with m=Theta(h^2), so O(h)=o(h^2).

Write x=N_A-N_B and y=N_C-N_B. For edge i let U_i and V_i be the full-word
suffix maxima of its center-directed and leaf-directed actual walks. On P
these actual walks are d_i and -d_i, with d_1=x,d_2=y. Extend all walks and
envelopes to time zero, where both raw walks are zero.

Assume BOTH edges have a third-party prefix turn with U_i+V_i=1. This follows
from E_i<w_i, where w_i is the third-party count and

    E_i = sum_third (U_i+V_i-1).

At the first such turn write U_i=u_i=k_i+1 and V_i=v_i=-k_i. These bounded
integers satisfy u_i+v_i=1. Before that turn the envelopes are at least their
respective baselines; afterwards they are at most the baselines. On every
later third-party turn they equal the baselines, because their sum is at
least one there. Define nonnegative integer nonincreasing excesses

    a_i(t)=(U_i(t)-u_i)_+,
    b_i(t)=(V_i(t)-v_i)_+,
    X_i=sum_third a_i,
    Y_i=sum_third b_i.

Then E_i=X_i+Y_i and a_i(t0)=b_i(t0)=0. All their total decreases are O(h).

Let p_i be the contribution of P to the actual center-to-leaf defect. Put

    R_i=p_i-(3k_i+2)T.

We prove the stronger charge-sensitive inequalities, with j the other edge,

    R_i >= X_i-2Y_i-2Y_j-O(h),
    R_i <= 3X_i+2Y_j+O(h).

Consequently, for E=E_1+E_2,

    -2E-O(h) <= R_i <= 3E+O(h).

The lower inequality is the one needed for the stronger unrestricted-P3
budget theorem. The upper inequality is a separate structural refinement.

## 1. Negative deviation: direct lower-envelope charging

Consider edge AB. Its ideal post-step raw value is u_1 on an A turn and
k_1=-v_1 on a B turn. After its first unit-band third-party turn, both the
previous and current raw values lie in [k_1,k_1+1]; hence every edge step
has exactly its ideal value, including any last retained edge turn.

Before that turn, on an A step at time g,

    x(g)-u_1 >= -b_1(g)-[b_1(g-1)-b_1(g)],

because V_1(g-1)>=1-x(g). On a B step,

    x(g)-k_1 >= -b_1(g).

At a third-party C turn the difference U_1-u_1 equals a_1. Summing, and
using the O(h) total decrease of b_1, gives

    R_1 >= E_1-sum_all_prefix b_1-O(h).                 (L1)

Let Q(t)=t-3N_C(t)=x(t)-2y(t). Discrete Abel summation, including its
boundary terms, gives

    sum_all b_1-3sum_C b_1
      = b_1(t0)Q(t0)
        +sum_{t=1}^{t0-1}Q(t)[b_1(t)-b_1(t+1)].

The endpoint term is zero and Q(0)=0. A positive decrease of b_1 is exactly
one and can occur only when turn t+1 is A. At that time the previous raw
reverse walk attains its departing suffix maximum, so

    x(t)=-V_1(t).

Therefore, at such a decrease,

    Q(t)=-V_1(t)-2y(t)
         <=2b_2(t)+2v_2-v_1.

An A turn is third-party for BC; its raw walk is unchanged, so its suffix
envelopes and b_2 are unchanged across that turn. Thus b_2(t)=b_2(t+1).
Summing over the selected A turns is at most summing the nonnegative b_2
over all A turns. The bounded baseline term contributes O(h), since the
number of selected turns is O(h). We obtain

    sum_all b_1 <=3Y_1+2Y_2+O(h).                     (L2)

Substituting (L2) into (L1) proves

    R_1 >= X_1-2Y_1-2Y_2-O(h).

Exchange A and C for the other edge.

## 2. Positive deviation: cancel the self-charge by a binomial potential

Again use edge AB. Set L(t)=U_1(t)-x(t)>=0. Exact telescoping of x^2, using
post-step x, yields

    sum_{A,B}x =2sum_A x-T+O(1).

Every C turn has U_1-u_1=a_1, and all three turn counts are T+O(1). Hence

    R_1=2sum_A(x-u_1)+sum_C a_1+O(1)
        <=2sum_A a_1-2sum_A L+X_1+O(1),              (U1)

where the inequality x-u_1=(U_1-u_1)-L<=a_1-L is valid even after the
unit-band cutoff when U_1 may fall below u_1.

Write z=N_A-N_C=x-y. Since a_1(t0)=0 and z(0)=0, another exact Abel identity
is

    sum_A a_1-sum_C a_1
      =sum_{t=1}^{t0-1}z(t)[a_1(t)-a_1(t+1)].

A positive a_1 decrease is one and occurs only on the following B turn.
At such a decrease, x(t)=U_1(t)=u_1+a_1(t), and -y(t)<=v_2+b_2(t).
Writing D for this set of B turns, we get

    sum_A a_1 <=X_1+sum_D a_1(pre)+sum_D b_2+O(h).    (U2)

The apparent quadratic self-charge in (U2) is cancelled exactly up to O(h).
On an A turn, L decreases by one. On a B turn, L either stays fixed (when
U_1 drops) or increases by one. On C it stays fixed. Apply the nonnegative
integer potential binom(L,2): its decrease on an A turn is L(post), and
its increase on a B turn is L(post)-1>=0. Consequently,

    sum_A L(post) >=binom(U_1(0),2)-binom(L(t0),2).

Here L(t0)=O(1), U_1(0)=a_1(0)+u_1, and the complete positive a_1 drop
sequence is a_1(0),a_1(0)-1,...,1. Thus

    sum_A L >=sum_D a_1(pre)-O(h).                   (U3)

It remains to charge the other-envelope term in (U2). Let D(t) count the
selected B turns through time t. At a selected B turn g,

    x(g-1)=u_1+a_1(g-1)>=u_1+1,

so N_B(g)<=N_A(g)-u_1. Since D(g)<=N_B(g), and D is constant between its
selected turns whereas N_A is nondecreasing,

    D(t)<=N_A(t)+max(0,-u_1)                         (all t).

The sequence b_2 is nonincreasing and nonnegative. It is unchanged across
B turns, because the reverse BC raw walk increases on B. Weighted prefix
domination, or Abel summation, therefore gives

    sum_D b_2 <=sum_A b_2+O(b_2(0))=Y_2+O(h).        (U4)

Combining (U1)--(U4) proves

    R_1<=3X_1+2Y_2+O(h).

Again exchange A and C for the other edge. No asymptotic numerical search
or special head structure is a premise of either bound.

## 3. Both orientations have a one-sided coefficient two

Let q_i be the leaf-to-center prefix defect. The exact pair identity is

    p_i+q_i=T+E_i+O(1).

Using the charge-sensitive upper bound for R_i gives

    q_i-(-3k_i-1)T
       >=E_i-3X_i-2Y_j-O(h)
        =-2X_i+Y_i-2Y_j-O(h)
       >=-2E-O(h).

Consequently each edge has a direction whose integer-band coefficient is at
least two: the center direction if k_i>=0, and the leaf direction if k_i<=-1.
For that direction universality requires isolated-tail capacity at least
2T-2E-O(h). This is a joint necessary condition on both edges; it does not
assert that arbitrary capacities satisfying it admit a universal prefix.
