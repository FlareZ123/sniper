# Shared-vertex two-phase construction narrows the sharp-order threshold gap

Agent 31, 2026-12-01. Self-contained analytic companion candidate; independent mathematical review and scoped priority pending. See [initial theorem](shape-threshold-agent31.md) and [universal occupancy envelope](occupancy-envelope-agent31.md).

## Result

Let U(p), L(p) be the minimum base orders of nonunimodal and non-log-concave K_p-corona independence polynomials. Set

    k=6, r=1/5, x=49/100,
    c=x k(1-r)^(k-1)=0.9633792,
    y=(r/(1-r)) exp(c),
    f=-log(1-r)+c[r+(1-r)/k],
    m=r+c(1-r)/k,
    D_*=(f-m)/(y+f).

Then

    limsup U(p)/p^3 <= 4/D_*^2 <124,
    limsup L(p)/p^2 <= 16/D_*^2 <496.

Numerically D_*≈0.179938838, the constants are approximately 123.5407315 and 494.1629258. The counterexamples have connected bases, though no cograph assertion is made for this construction. The earlier cograph construction remains available with constants below 191 and 761. Together with the occupancy-envelope lower bounds, the unrestricted constants lie between approximately 85.5622 and 123.5408, and between 342.2488 and 494.163. No exact limit or sharp constant is asserted.

## 1. A fixed-size family of low-phase gadgets

First choose an integer b>=k, held fixed as s tends to infinity. Construct a graph Q_s on two classes A,B as follows.

* B consists of b disjoint cliques of size floor(ys).
* For every k-subset S of [b], form an independent group A_S of size floor(xbs/C(b,k)). There are no edges between A groups.
* Join A_S completely to precisely the B cliques indexed by S.

Let A_s=|A|, B_s=|B|, and Z_s=I(Q_s;1/s). Then A_s/s->xb, B_s/s->yb. By summing over the set J of B cliques represented in the independent set, one obtains the exact formula

    Z_s = sum_{j=0}^b C(b,j) (floor(ys)/s)^j
             (1+1/s)^[floor(xbs/C(b,k)) C(b-j,k)].

Use C(a,k)=0 for a<k. Therefore

    Z_s -> Z_b := sum_j C(b,j) y^j exp(xb C(b-j,k)/C(b,k)),
    F_b=log Z_b.

If mu_s is the expected hard-core size in Q_s at 1/s, conditional on j it equals

    j + floor(xbs/C(b,k)) C(b-j,k)/(s+1).

It follows that mu_s->M_b, where M_b is the expectation of

    j+xb C(b-j,k)/C(b,k)

under the normalized weights defining Z_b. In particular F_b>xb because the j=0 summand equals exp(xb) and the remaining summands are positive.

## 2. Limit of the gadget free energy

For j/b=u, C(b-j,k)/C(b,k) -> (1-u)^k uniformly in j as b->infinity with k fixed. This follows by expanding the k falling-factorial factors, or bounding the difference by the probability of a repeated draw in k independent samples from [b].

Write h(u)=-u log u-(1-u)log(1-u) with the standard endpoint extensions. The elementary entropy bounds

    exp(b h(j/b))/(b+1) <= C(b,j) <= exp(b h(j/b))

hold by taking the mode term and summing the binomial probabilities at parameter j/b. Thus the normalized logarithm of each summand converges uniformly to

    Phi(u)=h(u)+u log y+x(1-u)^k.

The maximum-term bound shows F_b/b -> max Phi. Moreover if the maximum is unique, j/b concentrates there: on any closed subset avoiding the maximum the uniform gap gives exponentially small normalized weight.

For our specified parameters,

    Phi'(r)=log((1-r)/r)+log y-xk(1-r)^(k-1)=0.

For 0<u<1,

    Phi''(u)=-1/[u(1-u)] + xk(k-1)(1-u)^(k-2).

Since max_{0<=u<=1} u(1-u)^(k-1)=(1/k)((k-1)/k)^(k-1),

    xk(k-1) u(1-u)^(k-1)
      <= x(k-1)((k-1)/k)^(k-1)
      = (49/100) 5 (5/6)^5 <1

(the final strict comparison is rational: 765625<777600). Consequently Phi is strictly concave and r is its unique maximizer. Direct substitution yields

    F_b/b -> f=Phi(r)=-log(1-r)+c[r+(1-r)/k],
    M_b/b -> m=r+x(1-r)^k=r+c(1-r)/k.

In particular f>m, and

    (F_b-M_b)/(yb+F_b) -> D_*>0.                          (1)

All these limits concern b alone; subsequent corona constructions keep b fixed until after p tends to infinity.

## 3. Shared vertices between the two phases

Let T be a positive integer. Take T disjoint copies of Q_s, with total vertex classes A and B. Add an independent set C of size

    a=floor(T log Z_s/log(1+1/s) - T A_s).

Join C completely to B, but add no edges from C to A. For large s, a is positive since F_b>xb, and this graph H is connected: every B vertex joins every C vertex, and every A vertex is adjacent to a nonempty B clique. Let n=T(A_s+B_s)+a.

An independent set either avoids B or avoids C (or both). Exact inclusion-exclusion gives

    I(H;z)=(1+z)^(T A_s+a)+I(Q_s;z)^T-(1+z)^(T A_s).

At z=1/s, the first two terms have ratio between (1+1/s)^(-1) and 1, by the floor choice of a. The third term divided by the second is [(1+1/s)^A_s/Z_s]^T, tending to zero as s,T->infinity since its base tends to exp(xb-F_b)<1.

Also

    n/(Ts)->C_b:=yb+F_b,
    (T A_s+a)/(s+1)/T -> F_b.

The latter quantity is the mean core size in the high (independent) branch divided by T. The low branch mean divided by T tends to M_b. Both branches share all A vertices, so the low branch gains order efficiency over the earlier disjoint-join construction.

## 4. Corona tilting and two-phase central limit theorem

For a corona of H and positive p, its polynomial equals

    (1+pt)^n I(H;t/(1+pt))

at evaluation t. Take s>p and t=1/(s-p), so the effective core fugacity is 1/s and baseline private occupancy probability is rho=p/s.

For either branch, sample the core independent set I at fugacity 1/s on the corresponding induced graph (A+C or A+B). Independently sample n Bernoulli(rho) variables V_v, one per cell. The tilted corona size is exactly distributed as

    K=sum_v V_v + sum_{v in I}(1-V_v)=B_0+R.

Indeed each occupied core cell is forced to be occupied, and each other cell is independently either empty or occupied by a private vertex, with probability rho of the latter. If mu=E|I|, then

    E K=n rho+(1-rho)mu,
    Var R=rho(1-rho)mu+(1-rho)^2 Var |I|.

For fixed b, both mu and Var |I| are O_b(T): the high branch uses independent Bernoulli core indicators; the low branch is a product of T independent Q_s gadgets. Each gadget has O_b(s) vertices with core fugacity 1/s, so its first two moments are bounded uniformly in s by the standard single-vertex and pair-occupancy bounds. Consequently Var R/[n rho(1-rho)]=O_b(1/s) whenever rho>=1/2. If n rho(1-rho)->infinity, the ordinary binomial CLT and Chebyshev/Slutsky imply that each branch size, centered at its own mean and divided by sqrt(n rho(1-rho)), converges to a standard normal.

The two tilted branch masses are asymptotically equal by section 3; the subtraction branch is negligible in total mass. Their size means differ by

    T(1-rho)[F_b-M_b+o(1)].

We use two choices:

* Unimodality: s=p+1, t=1, T=floor(beta p^2). Then n/p^3->beta C_b, variance scale sqrt(n rho(1-rho))~sqrt(n/p), and the limiting separation in standard deviations is sqrt(beta)(F_b-M_b)/sqrt(C_b).
* Log-concavity: s=2p, t=1/p, T=floor(beta p). Then n/p^2->2 beta C_b, variance scale sqrt(n)/2, and the limiting separation is sqrt(beta)(F_b-M_b)/sqrt(2 C_b).

For all sufficiently large fixed b, F_b>M_b by (1). Choose beta strictly large enough to give a separation exceeding two. Center at the midpoint of the two means. The normalized full coefficient law then converges weakly to the equal mixture of two unit-variance normals with means separated by more than two. This mixture has a strict local minimum at its midpoint, as its second derivative there is positive. Take three small equal-length windows, with the middle window centered at the minimum and the outer two having strictly larger mass. Choose lattice windows of the same integer length approximating these windows. Weak convergence preserves the strict comparisons. The sliding sums of a unimodal sequence over equal-length consecutive windows are themselves unimodal (their successive differences are differences of two coefficients at fixed distance, and can cross from positive to negative at most once). Hence the original tilted coefficient sequence is not unimodal for all sufficiently large p.

At t=1 this proves failure of unimodality. At t=1/p it proves failure of log-concavity, since positive geometric tilting preserves log-concavity and a positive log-concave sequence is unimodal.

Taking beta down to the separation threshold gives, for fixed sufficiently large b,

    limsup U(p)/p^3 <= 4 C_b^2/(F_b-M_b)^2,
    limsup L(p)/p^2 <= 16 C_b^2/(F_b-M_b)^2.

Finally let b tend to infinity and apply (1). This proves the claimed upper bounds. The order of limits (first p, then b) avoids any assumption about rounding when the number of A groups grows.

## 5. Numerical constants with elementary margins

The exact formulas give 0.1799<D_*<0.1800, sufficient for 4/D_*^2<124 and 16/D_*^2<496. For instance use -log(1-r)=sum_{j>=1} r^j/j with r=1/5, truncate after 12 terms and bound the tail by r^13/[13(1-r)]. Evaluate exp(c) with c=0.9633792 by the Taylor series through term 14, bounding the remaining positive terms by the first omitted term times 1/(1-c/16). This gives a fully rational enclosure of D_* and both constants; the decimal displays are not hypotheses in the proof.

## 6. Scope and next directions

This construction is not the previous disjoint join of isolates and cliques: it deliberately shares independent vertices between both macroscopic phases. It uses no numerical conjecture, only the finite combinatorial partition formula, a strict concavity inequality and standard limit arguments. No new verified original count. Priority review remains pending. Optimizing over several sizes of neighbour groups or over other low-phase gadgets may further improve the upper constant. A general simultaneous-phase entropy restriction is needed to close the remaining gap.