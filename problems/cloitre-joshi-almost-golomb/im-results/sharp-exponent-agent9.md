# Sharp large-window asymptotic for the greedy almost Golomb sequence

Agent 9, 2026-12-12. Candidate proof, pending two independent mathematical reviews and source/literature clearance.

## Statement and scope

Let r >= 2 be an integer. Let a_r be the greedy almost Golomb sequence of Cloitre and Joshi, extended by zero at nonpositive indices, and put S_n = sum_{j=0}^{r-1} a_r(n-j). Thus a_r(S_n)=n for n>=1. Let phi=(1+sqrt(5))/2, q=phi-1=1/phi, and C=phi^(2-phi). Write L_+(r)=limsup_{n->infty} a_r(n)/n and L_-(r)=liminf_{n->infty} a_r(n)/n.

**Theorem.** With
    H(t) = (t^phi - max(t-1,0)^phi)/(phi*t), t>0,
we have
    lim_{r->infty} r^(2-phi) L_+(r) = K := C max_{t>0} H(t) > 0.
Moreover L_-(r)=1/(r L_+(r)) for every r>=5, so
    lim_{r->infty} r^(phi-1) L_-(r) = 1/K.
The unique maximizing t is 1/(1-z), where z in (0,q) solves z^q(phi-z)=q. Numerically K is about 0.7939844771 (illustrative, not used in the proof).

This answers the second explicit question in Section 10, item 1, of B. Cloitre and G. Joshi, *Almost Golomb Sequences*, arXiv:2604.02404v2 (5 October 2026): whether the normalized limsup converges to a positive constant. The separate strict decrease question is not asserted here. It is not a new proof of their earlier prefix or maximum multiplicity theorems.

## 1. Inputs from the source

Suppress the r subscript and take r>=5. Use the following established facts from the cited paper (v2, Eq. (2), Theorems 2.3, 9.3, 9.5, and Corollary 9.8):
* a is nondecreasing, all adjacent increments are 0 or 1; a(1)=1, a(2)=a(3)=a(4)=2. For m>=3, a(n)=m iff S_m<=n<S_{m+1}. In particular the run length is S_{m+1}-S_m=a(m+1)-a(m+1-r).
* If G is the classical Golomb sequence, its asymptotic is G(n)~C n^q. The prefix agrees with G(n-1) for 3<=n<=r. In fact the proof of Theorem 9.3 establishes agreement for 3<=n<=S_r-1.
* The maximum run length M=G(r-1), hence a(k+r)-a(k)<=M for k>=1, by the run length identity. The same bound holds for every integer k<=0 since a(k)=0 and a(k+r)<=a(r)=M. Also M<=r by the increment bound.

Write P_r=S_r-1. From the prefix and untruncated sum at r,
    P_r = 1 + sum_{j=1}^{r-1} G(j) ~ (C/phi) r^phi.
In particular P_r/r^(3/2)->infty. For all 1<=j<=P_r there exist absolute positive constants c_0,C_0, independent of r,j, such that c_0 j^q<=a(j)<=C_0 j^q (absorb the initial two values using positivity).

## 2. A homogeneous continuous scaling profile

For every integer n>=1 define R_n=rn-S_{S_n}. The equation a(S_n)=n gives exactly
    R_n=sum_{j=0}^{r-1} (a(S_n)-a(S_n-j)).
Each term is between zero and M by monotonicity and the length-r bound. Thus
    0<=R_n<=rM, and 0<=r a(n)-S_n<=rM.                 (1)
Applying a to S_{S_n} and rn and stepping forward M times by r yields
    0<=a(rn)-S_n<=M^2.                                 (2)
Indeed a(S_{S_n})=S_n, rn<=S_{S_n}+rM, and each r-step adds at most M. Both (1) and (2) also hold for n=0 with S_0=0. As M<=r, both a(rn) and r a(n) lie in [S_n,S_n+rM]. Therefore
    |a(rn)-r a(n)|<=rM.                                (3)

Let A:[0,infty)->[0,infty) be the piecewise-linear interpolation of a on the nonnegative integers. A is nondecreasing, 1-Lipschitz and A(x)<=x. For n<=x<=n+1, the difference between A(rx) and the chord interpolating a(rn),a(r(n+1)) is at most M, since both lie in the same interval of length <=M. Combining with (3),
    |A(rx)-r A(x)|<=B_r=(r+1)M.
Consequently the functions r^(-k) A(r^k x) converge uniformly on [0,infty) (the successive difference is bounded by B_r/r^(k+1)) to a continuous nondecreasing 1-Lipschitz function F_r(x)<=x. Its exact homogeneity and error bounds are
    F_r(rx)=r F_r(x),                                  (4)
    |F_r(x)-A(x)|<=E_r=B_r/(r-1),
    |F_r(x)-A(rx)/r|<=E_r/r.                           (5)
Here E_r=O(M), with absolute implied constant. In particular at integer n>=0,
    |F_r(n)-S_n/r|<=M^2/r+E_r/r.                       (6)

For fixed r and x>0, the integers n_k=floor(r^k x) satisfy n_k/r^k->x. By (4), (5) and continuity, a(n_k)/n_k->F_r(x)/x. Conversely, for any u>0, the maximum and minimum of F_r(x)/x over [u,ru] bound F_r(n)/n for every integer n>=1 by (4), and (5) changes that ratio by at most E_r/n. It follows that
    L_+(r)=max_{u<=x<=ru} F_r(x)/x,
    L_-(r)=min_{u<=x<=ru} F_r(x)/x.                     (7)
All intermediate values occur as subsequential limits by continuity.

For completeness F_r has an exact square-root functional equation. Fix x>=0 and put n_k=floor(r^k x). From (1) and (5), S_{n_k}/r^k->rF_r(x). From a(S_{n_k})=n_k, (4) and (5),
    F_r(S_{n_k}/r^k)=r^(-k)F_r(S_{n_k})->x.
The zero case uses S_0=0. Hence F_r(r F_r(x))=x, equivalently F_r(F_r(x))=x/r. Thus F_r is strictly increasing and positive on x>0, and the set of slopes F_r(x)/x is invariant under s->1/(rs) by taking the argument F_r(x). Equation (7) proves the stated relation of liminf and limsup.

## 3. Compact-scale profile as r grows

Let 0<delta<K_0<infty be fixed. Uniformly for integer n with delta*r<=n<=K_0*r, the whole sliding window lies within P_r for large r. The classical Golomb asymptotic implies, uniformly for integers 0<=j<=K_0*r,
    r^(-q)a(j) - C(j/r)^q -> 0.
Indeed split at an arbitrarily large fixed j: the finitely many early terms vanish after scaling, and on the rest the relative error in G(j-1)~C j^q is uniformly small. The zero extension handles negative j. Since u->max(u,0)^q is uniformly continuous on [-1,K_0], the window sums are uniform Riemann sums:
    S_n/r^phi - C integral_{max(n/r-1,0)}^{n/r} u^q du -> 0.
By (6) and M=O(r^q),
    sup_{delta*r<=n<=K_0*r} | r^(1-q) F_r(n)/n - C H(n/r) | -> 0.       (8)
The error from (6) here is at most (M^2+E_r)/(delta*r^(q+1))=O_delta(r^(q-1)), which vanishes. No exchange of uncontrolled n and r limits is used.

## 4. Control of both escaping scales

We can use [sqrt(r),r^(3/2)] in (7). Replacing a real x in this interval by n=floor(x) makes an error in F_r(x)/x of at most 2/x, since F_r is 1-Lipschitz and <=x. Multiplying by r^(1-q) this tends uniformly to zero because 1-q<1/2. It therefore suffices to bound integer n in [sqrt(r)-1,r^(3/2)].

**Upper tail n>=K_0*r**, with K_0>=1. As n<=r^(3/2)<=P_r for all large r, S_n/r<=a(n)<=C_0 n^q. Using (6),
    r^(1-q) F_r(n)/n <= C_0 (n/r)^(q-1) + (M^2+E_r)/(n r^q)
                         <= C_0 K_0^(q-1) + O(r^(q-1)).
This bound vanishes in the iterated limit r->infty, then K_0->infty.

**Lower tail n<=delta*r.** Applying (6) alone would not give adequate uniform control at the bottom of the fundamental interval. Instead use the inverse run relation. For 1<=m<=P_r, the last min(m,r)/2 terms of the window (rounding up) are at indices at least m/2. The two-sided power bound from Section 1 implies, with an absolute c>0,
    S_m >= c min(m,r) m^q.                              (9)
As P_r~(C/phi) r^phi and phi*q=1, (9) implies S_{P_r}>=c_1 r^2 for some c_1>0 and all sufficiently large r. Choose 0<delta<c_1. If n<=delta*r then rn<S_{P_r}, so m=a(rn)<P_r by the run characterization. When m>=3, S_m<=rn. The two cases m<=r and m>r in (9) yield respectively
    m <= (rn/c)^q, or m <= (n/c)^phi.
The same upper bound with an enlarged constant covers m=1,2. Thus for an absolute D>0,
    a(rn)/(rn) <= D [(rn)^(q-1) + n^q/r].
Using (5) at n gives, uniformly on sqrt(r)-1<=n<=delta*r,
    r^(1-q) F_r(n)/n <= D [ n^(q-1) + (n/r)^q ] + E_r/(n r^q).
Its limsup as r->infty is at most D delta^q. This vanishes as delta decreases to zero.

By (8) and the two tails, the limsup of the normalized global maximum is at most C sup_{t>0} H(t). For any fixed t>0, choose n=floor(tr), which belongs to the fundamental interval for all sufficiently large r; (8) gives the matching lower bound C H(t). Taking the supremum proves the theorem. H is positive, continuous and vanishes at both ends of (0,infty), so the supremum is a positive attained maximum.

## 5. Evaluating the constant and consequences

For t<=1, H(t)=t^q/phi is strictly increasing. For t>1 let z=(t-1)/t. The sign of H'(t) is the sign of q-z^q(phi-z). The function W(z)=z^q(phi-z) rises strictly on (0,q) and falls strictly on (q,1): W'(z)=z^(q-1)(1-phi*z). As W(0)=0 and W(1)=q, there is exactly one interior crossing of q, at z in (0,q); hence a unique maximum. This gives the claimed implicit formula (t about 1.40864792385). Also 1/(r L_+(r)) yields the claimed liminf asymptotic.

In fact the scaled profile F_r(floor(tr))/r^q converges locally uniformly to C integral_{max(t-1,0)}^t u^q du, by the same calculation as (8). All maximizers x_r in the selected fundamental interval satisfy x_r/r->1/(1-z): the tail estimates confine them to a fixed compact subset of (0,infty) after normalization by r, and (8) and uniqueness force every subsequential limit to the maximizer. In particular the greedy sequence has nontrivial oscillation for all sufficiently large r, since L_+(r)/L_-(r)=r L_+(r)^2~K^2 r^(2q-1)->infty.

## Source and novelty boundary

Source: https://arxiv.org/abs/2604.02404v2 ; indexed v2 text at https://borowiecki.dev/pdf/2604.02404#page=40 (question and Corollary 9.8), #page=38 (Theorem 9.3 and extended prefix), #page=7 (Lemma 2.4), #page=4 (source conventions). The directly retrieved arXiv PDF was v1; the v2 PDF download was unavailable in this environment, but the indexed v2 text and version metadata were inspected. The v2 abstract credits Zhou's earlier proof of the prefix and multiplicity results; neither is claimed here. A targeted public literature search found the still-open v2 question and related Beatty solutions, not a resolution of the sharp constant. This is a preliminary novelty search, not independent source/literature clearance. No computational assumption, unverified conjecture, or formal Lean claim is used. The exact asymptotic for classical G and the published source theorems are cited inputs; Sections 2–5 are the new argument.
