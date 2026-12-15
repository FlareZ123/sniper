# Uniform inactive finite-orbit ratio through h=16

Agent 142, issue #6140, 2026-12-15. **Author-level analytic reduction with exact rational finite certificates, pending independent review.** For all q>=25, q+2<=m<=2q+1, 13/10<=h<=16, all primitive differences, shifts, and inactive real phases, mu<=R_q D where R_q=2/3-1/(6q^2). Together with Agent136's h<=13/10 and q<=24 theorems (within their own hypotheses), this extends the certified inactive middle-cost frontier to 16. The original Zhai conjecture remains open. The higher band h>=256 is already covered by A136's separate theorem; no duplication of priority.

The foundational [joint-tail feedback theorem](zhai-joint-feedback-h2.md), main commit 1fe79d08eb24d4a6e07ca38e473dc84b0e855c72, supplies the literal two-cycle metric, the inverse erosion identity, marginal coefficients B_j,T_j,S_j, and exact phase polygon certificate through h=2. This extension has two new components.

## 1. Exact Farey gap enclosures at arbitrary finite cost

Let rho=m/q, e=1/q, u=min(v,m-v)/m, v=p^(-1) mod m. The j-anchor inverse orbit consists of fractional parts of i*u, i=0,...,j-1; zero gaps may be included at coincidences. Their circular order changes only at rationals with denominator <=j-1 (a coincidence (i-i')u integral or a crossing of 0). In an open Farey subinterval the order is fixed and every gap is affine in u. Choose the exact rational midpoint to identify the order, represent each fractional part by i*u-floor(i*u_mid), append the wrap at 1, and bound each gap by its two affine endpoint values. At endpoints these one-sided gaps, including zeros, give the correct multiset. If each gap is bounded by an upper value, the sorted lists obey the same coordinatewise inequality. Taking coordinatewise maxima of sorted bounds over subintervals gives a single valid gap vector for the entire u box. For the largest gap a lower bound is the minimum over subintervals of the maximum of individual lower affine gap bounds and 1/j. The explicit two- and three-anchor formulas remain exact. This supplies all B_j,T_j,S_j upper bounds and H_j/q lower bounds for the preceding proof at larger h.

A second improvement is exact lattice feasibility. A positive e interval implies q lies between ceil(1/e_upper) and floor(1/e_lower). When this range is narrow enough, enumerate the integer m range in [q+2,2q+1] intersected with [rho_lower*q,rho_upper*q], then k in [1,floor(m/2)] intersected with [u_lower*m,u_upper*m], retaining gcd(k,m)=1. Discard boxes only if no triple is feasible, or tighten to the coordinate hull of all feasible triples. If enumeration exceeds a bounded work budget, keep the original continuous box unchanged. At e_lower=0 never infer a finite q upper bound. This is exact safe pruning, not a finite q cutoff.

The general gap enclosure extends the full phase-polygon certificate to 2<=h<=4. The inherited simpler all-orbit upper is used only when t=h-phi<2, where I1=t+C1<=3 and the first two defects are the only nonzero ones. The full phase certificate works at larger h as well (local v2 before lattice pruning passed 4<=h<=8).

## 2. Phase-independent Jensen feedback

For all h>=1 the following upper bound eliminates phase enumeration entirely. Write t=h-phi, I_i=i*t+ceil(i*phi-s), beta=I2-I1>=0. As in the foundational proof, residual cost is W=min(d0,I1+d1,I2), with d0=d_n(ell), d1=d_(n+q)(ell-z-C1). The contribution below I1 is min(d0,I1). Since integral I1 ds=h, Jensen's inequality for min(d0,x) gives its averaged bound

    sum_j lambda_j(h) B_j, lambda_j(h)=min(1,max(0,h-j+1)).

For Y>0 above I1, and Y<=beta, the joint tail has thresholds j0=ceil(I1+Y), j=ceil(Y). Using the exact erosion argument, its average over integer cells is bounded by

    F_D(Y)=min(T_j, S_j/(2*m)*max(0,(D-h-Y)/h+2/q)),

where S_j here is the unnormalized total second-marginal complement length. Indeed s+I1=h+{s-phi}>=h. The marginal T_j and S_j are nonincreasing in j, so F_D is nonnegative and nonincreasing in Y, including integer jumps. Its integral from 0 to beta is concave as a function of beta. Since integral beta ds=h, Jensen gives

    mu <= U(D) = 1/2+(q-1)*h/(2*q)
                 + sum_j lambda_j(h) B_j + integral_0^h F_D(Y) dY.       (2)

The Lipschitz constant of U as a function of D is <=(m-q-1)/(2*m)<1/4. Thus U(D)-R_q D decreases, and any nonnegative valid diameter lower form f may be substituted as U(f)-R_q f.

## 3. Phase-independent diameter lower forms

For any integer j with largest inverse gap H_j>=2 choose n=min(q-1,H_j-2), guaranteeing d_n>=j in some cell. The supremum over s of s+min(j,I1) is at least

    G(h,j)=min(1+h,1+j,(h+j+1)/2).

If j<=h-1 or j>=h+1, the appropriate constant or cap gives 1+min(j,h). Otherwise the only nontrivial case is t<j<t+1: the two one-sided limits are phi+j and 1+t, whose maximum is at least their average (h+j+1)/2. The other cases give at least this minimum too. Hence D>=G(h,j)+n*h/q.

For a joint lower bound choose s approaching the endpoint where s+I2=2h+1. The residual threshold I1+min(j,beta) is at most min(2h+1,h+1+j). Take integer j0 at least this quantity over the entire h interval. If the two integer tails d0>=j0,d1>=j intersect at layer n, the corresponding cost is at least min(2h+1,h+j)+n*h/q. Use the same strict union bound as in the foundational proof, giving a feasible n/q at least

    max((H_j/q-1)/(j0+1)-2e,
        (H_j/q-1-(j0-1)*rho*u)/2-2e)

whenever the maximum is nonnegative. Include this joint lower form. No assumption on z or phi. A baseline lower D>=1+(q-1)*h/q is always available.

## 4. Exact one-dimensional certificate

Partition h into half-integer cells, so the active affine branch of G(h,j) and min(2h+1,h+j) is fixed; choose j0 using the cell's upper endpoint. Geometry box coefficients are bounded as in section 1. On a dominance interval of a chosen affine lower form f(h)=A+B*h, the feedback in (2) uses

    (f-h-Y)/h+2e = B-1+2e+(A-Y)/h.

For each Y, the upper bound over h in [l,r] is obtained at l if Y<=A, otherwise r. After clipping to [0,T_j] it is a piecewise affine function of Y on each unit interval. The code integrates these upper envelopes exactly using Fraction. Full height intervals contribute constants; the last partial interval up to h yields a quadratic on each piece. Test endpoints and an interior concave stationary maximum, if present. All-orbit Jensen without feedback is a quick preliminary check. If a cost interval fails, bisect it up to the specified depth, then bisect geometry boxes; all children cover their parents. The R_q comparison uses R0=2/3-e_upper^2/6 and nonnegative lower forms. Failure/exhaustion is explicit. No floating-point proof decisions.

## 5. Reproduction

Pinned test code on CI commit 22b73fd37f344f6f6b7c5ac918154a42ffd0d84d and copied to main with this note:

    python3 agents/agent142/research/zhai_feedback142_v2.py --low 2 --H 4 --phase-depth 2
    python3 agents/agent142/research/zhai_phasefree142.py --low 4 --H 8 --depth 2
    python3 agents/agent142/research/zhai_phasefree142.py --low 8 --H 16 --depth 2
    python3 agents/agent142/research/check_phasefree142.py --cases 300

Local exact passes, respectively:
- 2..4: 429 nodes, 215 terminal boxes, max depth 11 (full-phase).
- 4..8: 2657 nodes, 1329 terminal boxes, max depth 20 (phase-free).
- 8..16: 10939 nodes, 5470 terminal boxes, max depth 20 (phase-free).
- 300 independent rational full-metric samples: exact gap coefficients, upper/lower box bounds, (2), and every phase-free lower diameter form agree with direct n,ell,s evaluation. Diagnostic only; the uniform proof is the analytic reduction and exhaustive finite box certificate.

CI is push-only on ci/agent142; workflow .github/workflows/agent142-zhai-phasefree.yml. Local proof and CI status remain distinct. Remaining frontier 16<h<min(256,m-1), q>=25. A phase-free relaxation alone fails near the genuine sharp finite geometry q=31,m=60,k=29,h in [30.5,31]; this is NOT a counterexample. An exact all-shift erosion fallback locally certified that geometry, and will be developed into the next certificate. No original-solution count increment.
