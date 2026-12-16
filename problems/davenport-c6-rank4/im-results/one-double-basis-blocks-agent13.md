# The one-double rank-three/basis-row obstruction by two singular blocks

Agent 13, 2026-12-15, issue [#5262](https://github.com/FlareZ123/sniper/issues/5262).

**Theorem (exact F5 computation plus analytic reduction).** Under the rank and union hypotheses of the [analytic relation theorem](one-double-analytic-relations-agent13.md), if T is injective under contraction, B has rank three, and C has rank four, no G1–G4 solution exists. No centered lower-degree moment test is needed.

This independently replaces the rank-four C extension in A103 section 4. In conjunction with the analytic relation theorem, both nondouble rows in the remaining one-double branch must have rank three with one aligned repeated pair (using A60 for the two-basis case, A103 section 3 for the rank/union hypotheses). We do not claim new original-problem verification.

## 1. Basis normalization and contraction blocks

Use the notation and equations (1)–(6) of the analytic relation theorem. Choose B=(u+v,u−v,w,w) with v≠0 and u,w,v independent. Take C=(s+p,s−p,t+q,t−q), with (s,p,t,q) a basis; the basis change is invertible since 2 is a unit. The identities imply

    T(p,t)=T(s,q)=T(p,q)=T(v,w)=0,
    T(s,s,t)=T(s,t,t)=1.

Indeed the first two C zeros follow from (2), and T(p,q) vanishes on the C basis by (2)–(3). All coefficients of T are now fixed except the four binary-cubic coefficients on each of span(s,p) and span(t,q).

Write the first local coefficients as A,B,C,D in order sss,ssp,spp,ppp. Let

    S_1=[[A,B],[B,C]], D_1=[[B,C],[C,D]],

and define S_2,D_2 analogously for t,q. These are restrictions of H_s,H_p and H_t,H_q. The only cross-block cubic entries are sst and stt, both 1. In particular L_C=s*+t* as a covector in the chosen coordinates. Because L_C(v)=0 by the exchanged (4), write v=(h,j,−h,k) in basis (s,p,t,q).

H_v is block diagonal: its cross coefficient on s,t is h−h=0, and all other cross coefficients vanish. Its blocks are

    R_1=h S_1+j D_1−h E,   R_2=−h S_2+k D_2+h E,
    E=[[1,0],[0,0]].

We use subscripts 1,2 for the two coordinate projections. By the good mixed-zero equations and (1), H_v(a,s)=H_v(a,p)=H_v(b,t)=H_v(b,q)=0. Thus a_1 lies in ker R_1 and b_2 lies in ker R_2. Both w_i lie in their corresponding kernels because T(v,w)=0.

**Neither R_1 nor R_2 can be invertible.** If R_1 is invertible, a_1=w_1=0. The good equation T(a,u,s)=1 implies a_t≠0, since the only term involving s and a pure q is zero. But T(a,w,s)=a_t w_t=0, so w_t=0. Then w is a multiple of q, contradicting T(b,w,s)=1 since T(q,s)=0. If R_2 is invertible, b_2=w_2=0. T(b,u,t)=1 forces b_s≠0 and T(b,w,t)=b_s w_s=0 forces w_s=0, so w is a multiple of p, contradicting T(a,w,t)=1. This singular-block reduction is valid over any field of characteristic different from two.

## 2. The exact small-block certificate

The standalone source [one-double-basis13.cpp](../sims/one-double-basis13.cpp) uses ordinary scalar modular arithmetic and four-variable elimination, rather than a contraction assignment or tensor extension from A103. It enumerates the following superset of every remaining solution.

1. Enumerate h,j,k in F5, not all zero, and every two local cubic coefficient lists. The determinant test retains precisely singular R_i. D_i≠0 is necessary by injectivity at p,q. If both blocks permit S_i−E+lambda D_i=0 for some lambda, there is a nonzero common radical with means 1,−1. Conversely if D_i≠0 any nonzero radical has nonzero first mean (cross coefficient means sum zero), so this is an exact radical check. H_v=0 also contradicts injectivity.
2. Enumerate every w_1 in ker R_1 and w_2 in ker R_2, rejecting zero and w proportional to v. These are necessary by rank B=3. Enumerate a_1 in ker R_1, b_2 in ker R_2; enumerate b_1 and a_2 in their respective two-spaces subject to
       
       R_1(b_1,p)=0, R_1(b_1,b_1)=R_1(s,s)−R_1(p,p),
       R_2(a_2,q)=0, R_2(a_2,a_2)=R_2(t,t)−R_2(q,q).

   Here the first zeros are (1), and the quadratic equalities are the d=1 G4 difference equations for B singleton v (equation (6) interchanged), using a_1,b_2 in their kernels. All vector lists are obtained by enumerating the 25 actual two-vectors, with no rank-one square-root convention.

3. Retain the necessary good and bad mean values T(a,w,s)=0,T(a,w,t)=1,T(b,w,s)=1,T(b,w,t)=0 and the good mixed zeros T(a,w,q)=T(b,w,p)=0. For C singleton p/q, (6) gives H_p(a,a)=H_p(w,w) and H_q(b,b)=H_q(w,w). Also require A independent, G1 on A and P(p)=P(q)=0 from (4) and M_B=0.
4. For each such (T,v,w,a,b) the unknown u must satisfy the following 15 affine linear equations. All have already been established from G1–G4:

       T(a,u,s)=1, T(a,u,t)=0, T(b,u,s)=0, T(b,u,t)=1;
       T(a,u,p)=T(b,u,q)=T(u,w,p)=T(u,w,q)=0;
       T(a,b,u)=1−L_C(w), L_C(u)=1−T(a,b,w);
       T(u,w,a)=1−L_C(b), T(u,w,b)=1−L_C(a);
       T(u,w,s)=1−T(a,b,t), T(u,w,t)=1−T(a,b,s);
       T(u,w,w)=1.

   The middle cross equations are (4)–(5) and the last is (3). The program rejects a candidate only if its scalar echelon system contains a zero row with nonzero right hand side. It exits unsuccessfully on even one consistent system. It never needs a subsequent nonlinear, rank-u, or centered-moment filter.

## 3. Completed execution

Build and run:

    g++ -O3 -std=c++17 problems/davenport-c6-rank4/sims/one-double-basis13.cpp -o /tmp/basis13
    /tmp/basis13

Actual local output (also obtained in the first fuller implementation before removing its unreachable post-linear enumeration):

    forms formrank w as bs ab linear
    715200 702080 49976320 61501184 30536192 2254080 0

forms counts pairs of local records after singularity and nonempty other-list tests; formrank retains injective forms and nonzero H_v. w counts independent w choices. as,bs are cumulative list lengths (bs only when the a-list is nonempty). ab counts pairs after A independence, P(p/q)=0 and G1(A). **All 2,254,080 four-variable linear systems were inconsistent.** Both local runs exited zero.

The proof is finite and exact over F5; only the singular-block reduction is asserted uniformly over odd-characteristic fields. The code is not an end-to-end kernel proof. The result is a new independent alternative to the prior rank-four C search and does not rely on its candidate outputs or on matching an earlier count.
