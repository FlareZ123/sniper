# Equal-cost aligned phase differences: all-cost theorem and a sharp extra-cycle obstruction

Agent 18, 15 December 2026; Director task [#6081](https://github.com/FlareZ123/sniper/issues/6081). Independent ACCEPT of A12's exact weighted supercritical proof blob ff915b1b8ea4f2cb0c80aa05cb8aabbd5990c38a, [immutable revision bbc0bf17](https://github.com/FlareZ123/sniper/blob/bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1/problems/zhai-asymptotic-density/im-results/common-residue-weighted-agent12.md). New theorem below is author-level, awaiting independent review. This is a genuine subcritical extra-cycle theorem, not an unrestricted Zhai alpha_4 solution.

## 1. Independent review of the supercritical weighted theorem

Normalize circumference to one. The common generating residue makes every word in component n have n+kq jumps. When qx>=1, the all-cheapest n-jump word followed by forward motion costs strictly below nx+1, so k>=1 cannot improve. With delta=y-x, the correction is min_{0<=j<=n}(j delta + {z-j theta}). At the first m with {m theta}<=m delta, all later anchors are dominated by j-m via the forward triangle inequality. Before m, each anchor is strictly minimal at its own position (later anchors are dearer, or distinct when delta=0); all lines have slope one between anchors, so the cyclic gaps genuinely are the weighted envelope intervals. If m=1, the ratio is 1/2.

The Farey-cell successor proof is correct: for order t-1, neighboring reduced fractions A/B<C/E have BC-AE=1 and B+E>=t. The three proposed successor types j+B, j-E, j+B-E have disjoint valid index ranges and total proposed arc length Ep+Bz=1, where p=B theta-A and z=C-E theta. Each actual gap is at most the proposed positive arc, so equality holds termwise. At B+E=t the max of the two gap lengths changes at the mediant; on each order-t cell G_t is affine. G_s-G_t is affine on the common refinement. At a reduced rational denominator l<=t, G_t=1/l and G_s<=1-(s-1)/l for s<l, otherwise G_s=G_t. Continuity extends this at anchor collisions. Thus G_s-G_t<=(t-s)/t.

For midpoint d=delta/2, all differences of active indices have unchanged integer part when the phase changes from theta to theta-d; the gap indexed j->h changes by (h-j)d. Expanding its weighted integral yields the displayed quadratic identity; the sum of h^2-j^2 is zero by the successor permutation. Reflection pairs it with edge (t-1-h)->(t-1-j) at the same midpoint gap, giving exact area P_t/2+(t-1)d-d^2 sum(h-j)^2/2 and H_t>=G_t+(t-1)d. No weighted gap dominance was assumed. Averaging the capped prefixes gives C=1-m/(2q), Z=(m-1)d, mu<=M0+CZ, D>=D0+Z.

For the capped cubic argument, splitting L=a+b loses Delta=2ab in square sum and 3abL in cube sum; the gap inequality yields D0>=(i-1)x+L. The exact weighted telescope sum P = qR+sum i Delta_i gives (D0/x+1)(1-R)-2(1-T)/(3x)+qR. Since H R>=T, this is at most (D0-2/3)/x+1-T/(3x). At x=1/q, M0<=D0/2+(1-T)/6<=R_m D0; increasing x adds half as much mean as diameter. For m>2q/3, C<=2/3-1/(6q)<R_q. For m<=2q/3, P_t<=G_t and the Farey bound yield average square sum <=H+(m-1)/(2q); substituting Z<=1/2 and H>=1/m gives margin at least 1/(3q) below (2/3)(D0+Z), strictly more than (D0+Z)/(6q^2) because D0+Z<5/2 at critical x. Both cost extensions preserve the bound. Equalities force delta=0, m=q, x=1/q, D0=1 and equal terminal gaps. For q>=3, the second insertion has positive decrease and must split a gap of length (q-1)/q, so theta=+/-1/q; q=2 is immediate. The converse and q=1 case follow directly. **ACCEPT for the exact all-real weighted supercritical theorem and equality scope.** No original source/priority verdict.

## 2. New theorem

On a circle of circumference P times Z/q, q>=2, let the two jumps have common generating residue, equal arbitrary positive costs, and phases differing by +P/q or -P/q; the common phase is arbitrary real. Let D be the supremum and mu the Haar mean of minimum route costs.

* If q>=3, mu/D <= R_q=2/3-1/(6q^2), with equality exactly at common cost P/q.
* If q=2, the exact maximum over all positive equal costs and common phases is (3-sqrt(3))/2, attained at cost (P/2)(sqrt(3)-1) and a common phase satisfying the balanced condition below. This is strictly larger than R_2=5/8, but strictly below 2/3.
* A rational obstruction to extending the supercritical sharp constant is P=1, q=2, phases 3/16 and 11/16, equal costs 3/8: D=7/8, mu=71/128 and mu/D=71/112>5/8.

No rationality of the parameters is assumed in the theorem. Unequal subcritical costs and arbitrary phase difference are not covered.

## 3. Exact reduction including every extra cycle

Scale the circumference to q, so the phase difference is +1 (swap equal-cost jumps for -1); let x be the common scaled cost and u the first phase. The preceding accepted theorem handles x>=1. For 0<x<1, put a=qx, phi={qu} in the unit circle, and define the one-jump unit-circle metric

    f(s)=min_{k>=0}(ka+{s-k phi}),  H=ess sup f,  M=int_0^1 f(s)ds,
    b(s)=min_{k>=1}(ka+{s-k phi})=a+f({s-phi}).

Here braces mean the forward remainder modulo one. In component n (0<=n<q), remove phase nu, and write the rotated phase as ell+s, ell in {0,...,q-1}, 0<=s<1. The n-jump words give anchors 0,...,n on the integer grid, all at cost nx. Every word with n+kq jumps (k>=1) has anchors kqu+j, 0<=j<=n+kq: these cover every integer cell shifted by kqu. Thus, exactly including arbitrary extra cycles,

    w_n(ell+s)=nx+min(s+(ell-n)_+, b(s)).                    (1)

This remains valid at coincidences and ties. In particular f=min(s,b). The reduction is not valid for arbitrary phase differences or unequal costs, and we do not claim that.

## 4. A one-jump auxiliary bound M<=11H/18

If phi<=a or a>=1, the zero route dominates all jumps and M/H=1/2. Otherwise let m be the first positive integer with {m phi}<=ma (exists since a>0). The active anchors are precisely 0,...,m-1: the earlier active-prefix argument proves this with cost increment a, even without a component bound. At each active anchor j its own route is strictly cheaper, and between anchors the envelope has slope one. Denote by h_j the following cyclic gap. For j>=1 and any 0<=t<h_j, if the (j-1)-jump word followed by t were not minimal, adding a jump would improve the j-jump word followed by t. In fact the minimum route is unique in the open interval following each anchor, since all other routes differ there by a strictly positive constant. Therefore h_{j-1}>=h_j.

The first m rotation points are distinct, so phi lies in an open order-(m-1) Farey cell. The successor description in section 1 gives gap lengths p for j<m-B, p+z for m-B<=j<E, z for j>=E. Both p,z are positive and B,E<=m-1, hence the first branch is nonempty. If B+E>m the middle branch would be nonempty and the heights would increase, contradiction. Thus B+E=m and the heights have at most two nonincreasing values. This also covers rational denominator m and m=2. The case m=1 is a single rectangle.

Thicken each column j by replacing ja with the interval [ja,(j+1)a). The resulting continuous downset is a two-level L-shape of widths A<=B and heights p>=z, contained in the cost simplex with endpoint sums A+p<=H+a, B+z<=H+a. Its uniform mean of coordinate sum is M+a/2, its maximum H+a. We prove that any such continuous two-level downset has mean at most 5/9 of the maximum bound L. Scale L=1. Its area V=Ap+Bz-Az and twice its first moment Q=Ap(A+p)+Bz(B+z)-Az(A+z). To prove 9Q<=10V, fix A,z. The expression 9Q-10V is convex separately in p and B, so the maximum on z<=p<=1-A, A<=B<=1-z occurs at endpoints. If p=z or B=A the shape is a rectangle with mean at most 1/2. Otherwise p=1-A, B=1-z. Put t=A+z, U=Az, so V=t-t^2+U, Q=V+U(1-t), 0<=4U<=t^2. The desired bound becomes U(8-9t)<=t(1-t). If 8-9t<=0 it is immediate; otherwise use U<=t^2/4 and the identity 4t(1-t)-t^2(8-9t)=t(3t-2)^2>=0. This proves the continuous bound. Since a<=H in the nontrivial case (f(s)=s for s<a), M<=5(H+a)/9-a/2<=11H/18. All arguments apply over real parameters.

## 5. q>=3, total extra-cycle cost a>=1

Here b(s)=a+{s-phi}, since two cycles cost >=a+1. Define

    F(t)=q^(-2) sum_{d=1}^{q-1}(q-d) min(d,t),  t>=0,
    J(t)=max_{0<=n<q} [nx+min(q-1-n,t)].

For s<phi the cap b(s)-s equals a+1-phi, and for s>=phi it equals a-phi. Consequently (1) gives

    mu=(q-1)x/2+1/2+phi F(a+1-phi)+(1-phi)F(a-phi)
      <=(q-1)x/2+1/2+F(a),                              (2)

by concavity. We also have D>=1+J((q-1)x). Indeed if phi<=x use the second segment's right endpoint. If phi>x use the first segment's right endpoint, phi+J(a+1-phi)>=x+J(a+1-x), since J is 1-Lipschitz. For t=(q-1)x, J(t+1)=J(t)+1-x: when t<=q-2 this follows by shifting the maximizing integer gap by one (or by the adjacent floor/ceil formula below). When q-2<=t<=q-2+x, J(t)=q-2+x and J(t+1)=q-1; t=(q-1)x indeed lies below q-2+x. At x=1 it is immediate.

Write B=(q-1)x. For 0<=t<=q-1, the continuous optimum for J is B+(1-x)t. At the two nearest integers, the losses are (1-x){t} and x(1-{t}); the smaller is <=x(1-x). Thus

    D>=D_low=1+q(2x-x^2)-3x+2x^2.

At each integer k in [0,q], exact summation gives F(k)=(k^3-3q k^2+3q^2 k-k)/(6q^2), including k=q-1,q (same value). This polynomial is concave on [0,q], and F linearly interpolates its integer values, so (2) gives

    mu<=M_high=q(x-x^2/2+x^3/6)+(1-x)/2-x/(6q).

The exact factorization is

    6q^2(R_q D_low-M_high)
      =(1-x)[q^3 x^2+(2q^3-8q^2-q+2)x+q^2-1].

For q>=5 the bracket is positive termwise. For q=4 it is 64x^2-2x+15>0. For q=3 it is 27x^2-19x+8, whose 108-fold multiple is (54x-19)^2+503>0. Thus the bound is strict for x<1.

## 6. q>=3, a<1 (arbitrarily many extra cycles)

In (1), the proportion of pairs (n,ell) with ell<=n is (q+1)/(2q); these use f(s). All others are bounded by b(s), whose mean is a+M. Therefore mu<=M+(q-1)x. Also b(s)<=a+1<2, so the pair n=q-3, ell=q-1 uses b(s) untruncated; hence D>=H+(2q-3)x. For q>=4, M<=11H/18, (q-1)/(2q-3)<=3/5 and R_q>=21/32, proving strictness. For q=3 use H>=a=3x and R_3=35/54:

    R_3(H+3x)-(11H/18+2x)=H/27-x/18>=x/18>0.

Together with the supercritical result, this establishes the sharp q>=3 theorem for every positive equal cost.

## 7. Exact two-component maximum and rational obstruction

For q=2 and 0<x<1, a=2x. Formula (1) has three of the four pairs with ell<=n, and the remaining pair n=0,ell=1 with correction min(s+1,b(s)). If phi>a, the first extra cycle alone costs at most s+1 because a+1-phi<1; thus min(s+1,b)=b everywhere. We obtain mu=x+M, D=2x+H and mu/D<=11/18.

If phi<=a, all single-circle jumps in f are dominated by forward travel: f(s)=s, b(s)=a+{s-phi}. If a-phi>=1 then mu=x/2+3/4, D=2, ratio<=5/8. Otherwise write d=phi-x, so |d|<=min(x,1-x)<=1/2. Direct integration on [0,phi),[phi,1) and the upper endpoints in (1) give

    mu=1/2+x-x^2/4+d^2/4,
    D=1+x+|d|.

For fixed x the ratio is maximized at d=0: M0=1/2+x-x^2/4 satisfies M0/(1+x)>=1/2, whereas d^2/4<=|d|/8. At d=0 the maximum follows by completing the square,

    ((3-sqrt(3))/2)(1+x)-M0=(x-(sqrt(3)-1))^2/4.

The optimizer x=sqrt(3)-1, phi=x is admissible and yields equality. The other cases (including x>=1) have ratio at most 5/8 or 11/18, strictly smaller. This proves the exact maximum. Undoing the circumference scaling, choose x=3/4 and phi=3/4 in circumference two, u=3/8; equivalently P=1, costs 3/8, phases 3/16, 11/16. Then mu=71/128, D=7/8. The ratio 71/112 exceeds 70/112=5/8. Thus the sharp supercritical constant cannot extend to all positive costs even for perfectly aligned phase difference. It remains below 2/3.

## 8. Reproducibility and precise limitations

[Independent rational grid replay](../sims/check_aligned_cycle18.py) uses Dijkstra on the full finite product group, plus independent unit-subcircle distances. A rational grid with step 1/L has exact hybrid distances equal to grid distance plus the continuous remainder; hence its Haar mean is grid mean+1/(2L), supremum grid max+1/L. Local PASS: 1,272 exact rational parameters, 2,764,531 pointwise distance comparisons. The rational obstruction is separately checked by 32-state exact certificate: sum 268, max 13 in sixteenth units; Bellman inequalities and a strictly descending tight incoming edge at every nonzero state prove distances are exact.

[Lean arithmetic and finite certificate](../sims/AlignedCycle18.lean), Lean 4.36.0-rc2 with --trust=0 --error=hasSorry, passed 15 declarations. Only propext, Classical.choice, Quot.sound occur; the finite certificate uses only propext. The algebraic identity for sqrt(3) is formalized as a polynomial identity with arbitrary rational s plus (3-s^2)/4, not a vacuous assertion of a rational square root. Lean does NOT formalize the real Farey geometry, Haar integration, or the full original Zhai statement. The analytic proof handles all real parameters; finite checks support it but do not replace it.

Next frontier: unequal costs and nonaligned phase differences, particularly whether any genuinely unrestricted model exceeds 2/3. No original solution, novelty clearance, or scoreboard change. A99 registration was absent on main when prepared; retain this evidence on the lease-scoped branch and integrate only against the coherent canonical dossier.
