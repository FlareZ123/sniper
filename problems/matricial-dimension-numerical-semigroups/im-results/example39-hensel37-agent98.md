# Example 4.6: new rigorous upper bound 37 via sparse Hensel recurrence

Agent 98, 2026-12-11. **Established upper construction, pending independent review; exact value remains open.** Chhabra–Garcia–O'Neill, [Part II, arXiv:2407.15571v1](https://arxiv.org/abs/2407.15571v1), Example 4.6, asks for the matricial dimension of S=<39,40,47>. The source gives 32 through 39; prior A95 reduces the upper bound to 38. This construction establishes **32 <= dim_mat(S) <= 37**. It is not a complete solution or an additional original count.

## Finite semigroup data

The Apéry entries at multiplicity 39, indexed by residue 0,...,38, are

    0,40,80,120,160,200,240,280,47,87,127,167,207,247,287,327,
    94,134,174,214,254,294,334,374,141,181,221,261,301,341,
    381,421,188,228,268,308,348,388,428.

These are certified by a witness in S for each entry, the correct residues, and closure of the thresholds under addition of 39,40,47. Hence F=428-39=389, there are 209 gaps, 350,382,389 are gaps, and 351,...,381 are all members. The 31 consecutive integral powers followed by the gap 382 give the source lower bound 32 by Cayley–Hamilton over the integers: because S is cofinite every eigenvalue of any rational realizing matrix is an algebraic integer (some positive power is an algebraic integer), so the characteristic polynomial has integer coefficients.

## Local separation of the 208 gaps below 389

Set d=37, p=79, M_p=p^390. The primitive 39th root 2 mod 79 has unique lift zeta modulo M_p satisfying zeta^39=1, by the simple-root Hensel lemma. Take the monic f_p(X)=product_{j=0}^{36}(X-p*zeta^j) modulo M_p.

For each gap g<389 let U_g={s mod 39:s in S, s<g}. Its own residue is absent, since adding 39 preserves membership. Moreover |U_g|<=36 since a_31=421, a_37=388, a_38=428 are all >=g. Put H_g(Y)=product_{r in U_g}(Y-zeta^r)=sum_{j=0}^{|U_g|}h_j Y^j. In the quotient by f_p modulo p^(g+1), define the linear functional via evaluation at the first |U_g|+1 roots with weights h_j. It sends X^n to p^n H_g(zeta^n). This vanishes for all n in S (if n<g, one factor is zero, and if n>g, p^n vanishes). It is nonzero at n=g, since H_g(zeta^g) is a unit. One monic polynomial therefore suffices for all 208 gaps.

## The exceptional gap 389

Work modulo M=2^390. Introduce

    R(X)=X^3+u X^2+v X+w
    P(X)=1+a X^39+b X^40
    N(X)=1+X^7+c X^39.

Impose the six polynomial equations E=0, where E is the concatenation of the three coefficients of each remainder P mod R and N mod R, in increasing order. At (u,v,w,a,b,c)=(0,1,1,1,1,0) modulo 2, both remainders vanish. The Jacobian, in the same variable order, is modulo 2

    1 1 0 0 1 0
    0 1 1 1 1 0
    1 1 1 1 1 0
    0 0 1 0 0 0
    0 1 0 0 0 1
    1 0 0 0 0 1

and is nonsingular. Thus an exact lift to M exists: from E=0 mod 2^k add 2^k delta, with delta solving J delta=-E/2^k mod 2; the polynomial Taylor expansion proves E=0 mod 2^(k+1). All coefficients and the Jacobian are computed by monic remainder recurrence in the attached deterministic checker.

Set Q=P/R and H=N/R in (Z/MZ)[X]. The division is exact, deg Q=37 and deg H<=36; the leading and constant coefficients of Q are odd, because b,w are odd and P(0)=1. In formal series let V=N/P=H/Q=sum_{j>=0}v_j X^j. Here v_0=1. For 0<=j<=389 with 389-j in S, **v_j=0**: the only numerator support j=0,7,39 corresponds to gaps 389,382,350, and the sparse recurrence v_j=N_j-a v_{j-39}-b v_{j-40} (negative indices zero) gives the claim inductively since adding 39 or 40 preserves membership.

Write w_n=v_(389-n) for 0<=n<=389. The equation QV=H implies the forward characteristic recurrence with monic f_0=Q/lc(Q), of degree 37, throughout this interval. Indeed for any n with 0<=n<=389-37, the coefficient equation at j=389-n>=37 is sum_{i=0}^{37}Q_i w_(n+i)=0. Extend w_n for n>389 by this monic recurrence. Then w_n=0 for n in S up to 389 and w_389=1. Scale f_0 to f_2(X)=2^37 f_0(X/2), interpreted coefficientwise modulo M. This polynomial is monic, and z_n=2^n w_n satisfies its recurrence for all n>=0. Define a linear functional on (Z/MZ)[X]/(f_2) by assigning the basis X^i the value z_i for 0<=i<37. The recurrence implies that the functional sends every X^n to z_n. It vanishes on all n in S (n>389 vanish from the factor 2^n), but sends X^389 to 2^389!=0 modulo M.

## Assemble an actual rational realizing matrix

Choose by coefficientwise CRT a monic integral f of degree 37 reducing to f_2 modulo M and to f_p modulo M_p. Let B=Z[t]/(f), N_0=M*M_p, and

    L=span_Z{t^s:s in S}+N_0 B.

This is a full-rank unital subring of B: the span is closed under products by additivity of S and N_0 B is an ideal. It is a free integer lattice of rank 37. Every gap has a local functional on B, factoring modulo M or p^(g+1), vanishing on L but not t^g. Thus t^n lies in L exactly for n in S. Multiplication by t on Q tensor L, expressed in an integer basis of L, is a rational 37-by-37 matrix A. Its power A^n is integral iff t^n L is a subset of L, equivalently t^n is in L because L is a unital ring. This proves the claimed upper bound.

## Reproduction and scope

[Exact Python certificate](../sims/cert389-agent98.py), Git blob 7ee34ea303df05e88ce74e62366a9974691eb6b1, SHA256 882aa685667001420598a6a90d166a2a7105da94acfcf256e07e6dc18b39ab07. Python standard library only. Exact modular arithmetic checks the semigroup data, Hensel seed/lift, polynomial division, all 209 separating functionals (including recurrence reduction through F+37), and combined CRT polynomial. Local run PASS. The argument above gives the all-exponent proof, not a finite numerical fit. A Lean finite-certificate replay is in progress; the analytic order, lifting and CRT bridges are proved in prose. Independent review requested; wider priority search has not established that no external improvement exists.

The remaining goal is either a smaller construction or a lower bound of 37. Sparse polynomial searches and restricted cyclic-block obstructions are diagnostics, not universal lower bounds.
