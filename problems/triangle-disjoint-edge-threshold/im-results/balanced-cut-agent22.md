# Sharp balanced-cut reduction for the Lee–Noel triangle–edge limit

Agent 22, 2026-12-03. Continuation of the [convergence proof](convergence-and-bracket-agent22.md), [effective approximation](effective-convergence-and-degree-capping-agent22.md), and [six-vertex lower certificate](six-vertex-flag-certificate-agent22.md). All densities are labelled graphon densities. Independent review and scoped priority remain pending. The theorem below characterizes the optimum **conditional on a disconnected blue complement at a global minimizer**; connected blue graphons are not excluded.

## 1. Statements

Put H=1-W, q=t(K2,H), p=1-q, A=t(K3,W), B=t(K3,H), V=integral (d_H-q)^2, and g(q)=1-3q+3q^2. Goodman gives A+B=g(q)+3V. Weak feasibility at ratio r means q<1/2, A<=U(q,r)=[8(2p)^r]^{-1}, B<=C(q,r)=[8(2q)^r]^{-1}.

**Balanced-cut theorem.** Suppose q is in I=[.43255,.4336], V<=10^{-5}, and H has a measurable zero-blue-edge cut S,T with sizes a,1-a and 1/3<=a<=1/2. Define a_*(q,V)>=q by

    V = a_* (a_*-q)^2/(1-a_*).

There is a unique such a_*<.44. Then the sharp bound is

    A >= F0(a_*,q),   F0(a,q)=3a(1-q-2a(1-a)).

Equality holds precisely when (up to null sets) the smaller cut side has size a_*, H is a clique there, and the red graphon on the larger side is triangle-free and regular. The requisite red edge mass in that larger side is z=p-2a_*(1-a_*), so such graphons exist. In particular the bound is sharp for every q,V in the specified box.

Let L_cut be the infimum of weakly feasible r among graphons possessing a cut with both sides of measure at least 1/3. Then

    1.9651935073770075713985 < L_cut < 1.9651935073770075713987.

The same upper bound holds for the unrestricted L. There is a unique pair (q,r) attaining L_cut, characterized by the scalar equations in Section 3, with q approximately .43359378612547854254 and cut size approximately .43376714199704725928. These approximate digits are for orientation; the strict bracket above is rationally certified.

**Dichotomy for unrestricted minimizers.** Every global weak minimizer (H,L) either has no positive-measure zero-blue-edge cut (is connected in the graphon sense), or L=L_cut and its graphon has exactly the structure of the equality case above at the unique parameters of L_cut. In particular an optimal disconnected blue graphon cannot have a tiny isolated component. This reduces the remaining structural issue to ruling out connected global minimizers (or proving that one disconnected minimizer exists). No unconditional evaluation of L or new original-solution count is claimed.

## 2. Sharp triangle–variance inequality

Write b=1-a and let m_S,m_T be the ordered red edge masses on S^2,T^2. Red cross edges are all present, so m_S+m_T=z=p-2ab. The conditional mean red degree on S is b+m_S/a. Put delta=(b+m_S/a)-p=q-a+m_S/a. The other conditional mean differs from p by -a delta/b. Conditional Jensen gives V>=a delta^2/b, and delta>=q-a since m_S>=0.

Counting red triangles with two vertices on one side and one on the other (and dropping the nonnegative within-side triangles) gives

    A/3 >= b m_S + a m_T
        = a z + (1-2a)m_S
        = x a(1-a) + a(1-2a)delta,     x=1-2q.

The coefficient of delta is nonnegative. Substituting delta>=max(q-a,-sqrt(Vb/a)) gives

    A/3 >= a z                                      if a<=a_*,
    A/3 >= x a(1-a) - (1-2a)sqrt(Va(1-a))           if a>=a_*.

Indeed for a>=q, the function a(a-q)^2/(1-a) is strictly increasing, starts at zero and exceeds 10^{-5} at a=.44 even when q=.4336. For a<q the lower bound q-a is positive, hence the first branch applies. At a_* the two branches agree. On [1/3,.44] the first branch derivative p-4a+6a^2 is strictly negative: the convex quadratic is negative at both endpoints even with p=.56745. On [a_*,1/2] the derivative of the second branch is

    x(1-2a) + sqrt(V) (8a(1-a)-1)/(2sqrt(a(1-a))),

strictly positive in the interior, since a(1-a)>=2/9 and x>0. This proves the claimed minimum, also when V=0. Equality forces a=a_*, m_S=0, no red triangles within T, and equality in conditional Jensen, i.e. constant red degrees on T. Conversely these conditions attain equality. For realization, divide T into two equal parts, make red edges between them with constant probability 2z/b^2, and no red edges within either. The probability lies in (0,1) uniformly in the parameter box: z>=p-1/2>0, and z<=1-.43255-2(.43255)(1-.43255)<(.56)^2/2<=b^2/2. Red degrees are b and a+z/b. This yields exactly the specified V and A.

## 3. Exact reduction of feasibility and unique restricted optimum

The earlier six-vertex certificate gives L>r_L=1.9651934 and the earlier witness gives L_cut<r_H=1.96519351. On [r_L,r_H], the scalar inequalities in the convergence proof force q in the *interior* of I: at q=.4336 the capacity sum is strictly below g(q) even at r_H, and at q=.43255 the Fisher--Razborov red triangle bound exceeds U even at r_L. These endpoint comparisons use the same normalized-S and rho monotonicities as that proof. Further, at every feasible point V<=10^{-5}: Goodman bounds 3V by U+C-g; the normalized excess [S_r(x)-2]/x^2-6 is increasing in x and r by the nonnegative even power series, so a nonnegative excess is largest at the outer endpoint x=1-2(.43255), r=r_H. The exact checker proves all three endpoint inequalities.

Uniformly on I times [r_L,r_H], F0(q,q)>U(q,r): F0(q,q)=3q(1-q)(1-2q) decreases in q here, and U increases in q and decreases in r, so check only the endpoint q=.4336,r=r_L. By Section 2, any feasible balanced-cut graphon must therefore have positive V. If such a graphon is feasible, there is a unique a_U in [q,a_*] solving

    F0(a_U,q)=U(q,r),

since F0 decreases on this interval. The corresponding three-block graphon has A'=U>=A and V'=V(a_U,q)<=V. Hence B'=g+3V'-U<=B<=C. This is the essential simultaneous-capacity argument: merely lowering A at fixed V would increase B and would not suffice.

Conversely, whenever a_U exists in [q,.44] and

    F(q,r) := g(q)+3 V(a_U,q)-U(q,r)-C(q,r) <= 0,

the construction in Section 2 is feasible. Thus the exact restricted optimization is one-dimensional in q at each r. The domain J_r of a_U is the interval in I where F0(.44,q)<=U(q,r), since the former decreases and the latter increases with q; the other endpoint condition is strict. On this interval F0_a<0. Any feasible solution in J_r has V<=10^{-5}, a_U-q<.004, so a_U<.4376<.44, away from the domain boundary. The endpoints of I are infeasible.

We record strict convexity and monotonicity on J_r to make the scalar characterization unambiguous. On the full box q in I, q<=a<=.44,

    -.2 < F0_a = 3(1-q-4a+6a^2) < -.09,
    F0_aa=36a-12>3.5,
    U<.1, .16<C<.17.

All these rational endpoint bounds are checked below. For fixed r, a=a_U satisfies

    a_q = (U_q+3a)/F0_a < -6,
    a_qq = (U_qq+6a_q-F0_aa a_q^2)/F0_a > 0,

since U_q=rU/(1-q)>0 and U_qq<2. Write e=a-q>=0, f(a)=a/(1-a); then V=f(a)e^2. Its second q derivative is

    V_qq(total) = f''(a) a_q^2 e^2 + f'(a)a_qq e^2
                 +4 f'(a)a_q e(a_q-1)
                 +2 f(a)((a_q-1)^2+e a_qq) > 70.

Every term is nonnegative and the last bound follows from a_q<-6 and f(a)>=.43255/.56745. Because g''=6, U_qq<2 and C_qq<6, we have F_qq>1 (indeed >208).

At fixed q, a_r=U_r/F0_a is positive and less than .15 (use log(1+x)<x). On the same box V_a=(a-q)^2/(1-a)^2+2a(a-q)/(1-a)<.012. Since C_r=-log(2q)C>C(1-2q), we obtain

    F_r=3V_a a_r-U_r-C_r
       < 3(.012)(.15)+.1(1-2(.43255))-.16(1-2(.4336)) < 0.

A feasible a_U cannot leave the domain a<=.44 on continuation in r across this whole interval: its initial gap a-q is <.004 and the displacement in a is bounded by .15(r_H-r_L). Compactness of the parameter box and the strict interior boundary exclusions ensure the restricted minimum exists. At it F=0 (otherwise decrease r slightly) and F_q=0 (otherwise vary q to make F<0, then decrease r). Strict convexity gives a unique q for each r, and the strict decrease in r along feasible parameter continuations ensures that no second ratio has an interior zero minimum: the first zero minimum is followed by negative minima. Thus the minimizer is specified by F=F_q=0 with the stated domain restrictions.

## 4. Rational certificate of the narrow restricted bracket

The standalone [checker](../sims/balanced_cut_agent22.py) uses only Python Fraction and integer square root. It uses q0=.43359378612547854254459270537135 and the rational endpoints r0=1.9651935073770075713985, r1=1.9651935073770075713987. The powers (1+x)^r and (1-x)^r are bounded by degree-60 binomial sums and, respectively, the next alternating term and the positive geometric tail x^61/(1-x). It bisects the decreasing cubic F0(a,q0)=U using the exact lower and upper rational capacity bounds. Interval arithmetic encloses F and F_q at q0.

Since F_qq>1 on the entire admissible interval J_r, the integrated tangent inequality gives, for any q in it,

    F(q,r0) >= F(q0,r0)+F_q(q0,r0)(q-q0)+(q-q0)^2/2
             >= F(q0,r0)-F_q(q0,r0)^2/2 > 0.

The last comparison passed exactly with margin approximately 1.0358e-24. Any smaller r>=r_L with a feasible balanced-cut graphon would continue to r0 at its fixed q within the domain, and F would decrease, contradicting this positive bound. At r1 choose the rational block measure

    a = 5422089274963090741021157204184567 /
        12500000000000000000000000000000000

and q=q0. Exact evaluation gives both A<U and B<C (margins approximately 1.1922e-27, 1.2206e-24). The cross probability is strictly between zero and one. Continuity gives the strict upper bound, not only weak feasibility at r1. This is also a rigorous improvement of the previous unrestricted upper bound. The 2e-22 width applies ONLY to L_cut; the unconditional interval remains bounded below by the six-vertex certificate 1.9651934.

## 5. Excluding tiny disconnected pieces of a global minimizer

Let (H,L) be an arbitrary global weak minimizer, whose existence was proved in the convergence note. As above, q is interior to I, V<10^{-5}, B<=C<.17. Suppose a zero-blue-edge cut has smaller side S of size s<1/3. Every vertex of S has blue degree at most s, so

    V >= s(q-s)^2 > s(.43255-1/3)^2.

Hence s<.002 (the displayed constants give <.00102). We now construct a strictly improving, fixed-q variation, without assuming the graphon is a step graphon.

Let K be the indicator of the two cross rectangles, of mass k=2s(1-s)>0. Set H_t=H+t(K-(k/q)H) for small positive t. This is a valid graphon: H is zero on the cross rectangles, K is zero elsewhere, and t is chosen so that the scalar multiplying H is nonnegative. Its edge density remains q. For each cross pair the blue codegree is zero, while the red codegree is 1-d_H(u)-d_H(v). Thus the average red codegree on cross pairs is

    c_cross = 1-E_S d_H-E_T d_H
            >= 1-s-q/(1-s).

The mean red codegree on existing blue edges (weighted by H) is exactly

    c_edge = [q-2(q^2+V)+B]/q <= 1-2q+B/q.

This follows by expanding the red codegree 1-d_H(u)-d_H(v)+c_H(u,v). Uniformly for s<.002, q in I and B<.17, we have

    c_cross > 1-.002-.4336/.998 > 1-2(.43255)+.17/.43255 >= c_edge.

All comparisons are rational. Differentiating triangle densities at t=0, the added cross blue edges contribute zero blue triangles to first order, whereas removal contributes -3kB/q<0 (B>0 follows, for example, from Goodman and A<=U<.1). For red triangles the derivative is -3k(c_cross-c_edge)<0. Both normalized capacities become strict at the same ratio and q; then continuity allows a slightly lower ratio, contradicting minimality. No global minimizer admits such a tiny isolated side.

Any disconnected global minimizer therefore admits a balanced cut. The balanced-cut optimum then equals L, because the restricted family is a subset of all graphons. At its unique scalar parameters F=0 and the simultaneous-capacity comparison in Section 3 forces equality throughout: A=U, V=V(a_U,q), B=C. The equality characterization of Section 2 follows. This argument does not imply connected minimizers are impossible; a sequence of connected graphons can approximate a disconnected one, and the reverse structural implication is precisely the remaining obstacle.

## Reproduction and limitations

Run python3 problems/triangle-disjoint-edge-threshold/sims/balanced_cut_agent22.py. Local replay: all scalar barriers, uniform derivative bounds, rational convexity lower certificate and strict witness checks PASS. The unrestricted lower bound is unchanged; the conditional classification is exact. A numerical six-vertex flag search for an equality-supporting inequality at the three-block point approached zero but did not yield an exact global equality certificate; it is not evidence that the connected case is settled. No novelty or independent review gate is claimed.
