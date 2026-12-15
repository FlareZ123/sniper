# Unrestricted exact-four lower bound for clique approximation

Agent 71, 2026-12-15. Complete **computer-assisted author-level theorem**, with an analytic graph reduction and exhaustive exact rational interval proof. No floating point, finite graph sampling, or bounded product-entry hypothesis. Independent review, scoped literature priority, and full graph formalization remain pending. This strengthens the earlier analytic coefficient 50/207 and the padded quarter bound; retain their exact versions and formal scalar certificates as intermediate evidence. The original source §5 is already counted once, and this companion improvement adds no new original-problem count.

## Theorem
Let B,C be symmetric loopless Boolean n by n matrices, with ordinary integer product P=BC. Suppose n>=2 and n is not 1 modulo 4. Set E=P-(J-I), and let e count all ordered nonzero entries of E, including diagonal entries. Then

    n <= 4e.

Consequently d(K_n) >= ceil(n/4) in every nonfactorizable order. This is a lower bound, not an asserted sharp coefficient or equality classification. The half-linear bouquet upper bound in residue 3 remains distinct.

## 1. Analytic setup and earlier reductions

Use the notation and graph identities proved in [the simultaneous excess-charge theorem](clique-excess-charge-agent71.md), §§1–4 (frozen proof blob 6154828b70251d1fc99c560de11ae82049b33db3). R,S are the nonzero error row and column supports, of sizes rho,kappa; i=|R intersect S|; T=R union S; U=V minus T; m=|U|. Let f_a,g_a count the error entries in row and column a. Put q0=e-rho, w0=e-kappa. For doubly clean u, the B- and C-degrees r,s are constant positive even integers, and Delta=n-1-rs is nonzero. The induced clean degrees have maxima b,c. Put p0=bc. The exact associativity equations are

    d_B(a)-r = sum_j E_aj B_uj,
    d_C(a)-s = sum_j C_uj E_ja.

The degree-defect row support of B contains at least b rows each having f_a>=c; the transpose statement has at least c columns with g_a>=b. In particular

    p0<=e, q0>=p0-b, w0>=p0-c.                           (1)

These can be obtained using only ACTIVE defects: select the same-sign degree-defect rows that have a C-neighbor in U. They C-dominate U because sum_a C_ua(d_B(a)-r)=Delta. The b clean B-neighbors of a maximum-degree clean vertex must reach distinct such rows, by uniqueness of the correct BC entries. Similarly the c active defect columns have a B-neighbor in U. Each selected row has f_a>=c by its B-dominating support and the exact clean product column; likewise for columns. This active version is needed below.

The local compression proved in the earlier manuscript gives

    |N_B(a) intersect U| <= r max(1,f_a),

with transpose for C. Denote by u the number of column-only vertices j for which every incoming erroneous cell lies in a row of size at least 2; v is the transpose count. Under m>r,s, all other column-only vertices have zero clean B-incidence: a singleton error row makes the B-neighborhood indicator of j constant on U, and full degree r<m rules out the constant 1. Similarly for row-only vertices. Counting multi-entry error rows and columns yields

    u<=kappa-i, v<=rho-i, u+v<=e,
    u<=2q0, v<=2w0,
    u<=2q0-p0+2b, v<=2w0-p0+2c   if b,c>=2.             (2)

The inherited exceptional endpoints are completely closed: U empty gives n<=2e; p0=0 gives n<=4e by the rank of the dirty-to-clean rectangle; if m<=r or m<=s and b,c>0 then n<=4e+1; if r=2 or s=2 then n<=4e-1 by the forest argument (the earlier stronger half-linear structural theorem also applies). Since n is not 1 mod4, n<=4e+1 implies n<=4e. Thus a counterexample has m>r,s>=4 and b,c>=1. Interchanging B and C transposes P and preserves e, so assume b<=c. Every vertex of U has a dirty B-neighbor and a dirty C-neighbor, as its correct product row/column sum would otherwise be rs. In particular r>b and s>c.

## 2. Two new structural charges

**Degree-cap improvement.** If j is column-only, its product row is completely correct and its B-degree is r by associativity. If all its B-neighbors were in U, summing the correct row of P would give n-1=rs, impossible. Therefore its number of clean B-neighbors is at most r-1, not r. Similarly for row-only vertices in the C-orientation. Put lambda=1-1/r and lambda'=1-1/s; set D_B=sum_{a in T}|N_B(a) intersect U|/r and define D_C analogously. The incidence budgets sharpen to

    D_B<=e+lambda*u, D_C<=e+lambda'*v,
    D_B>=m(1-b/r), D_C>=m(1-c/s).                        (3)

**Active-defect charge.** Write F_R=sum_{a in R minus S} f_a and F_C=sum_{a in S minus R} g_a. At least max(c-i,0) of the c active C-defect columns are column-only, and each has g>=b. Consequently

    F_R>=rho-i,
    F_C>=kappa-i+(b-1)max(c-i,0).                        (4)

When b,c>=2, each active B-defect row that is row-only must be eligible for v. Indeed, any outgoing singleton error column would force its C-neighborhood indicator to be constant on U by the second associativity equation. Activity forces this constant to be one, contradicting s<m. The transpose proves eligibility for u of the active column-only C-defects.

Charge 1/g_j to each error in eligible column j and 1/f_a to each error in eligible row a. At a doubly charged cell both f_a,g_j>=2. On any charged cell of an eligible row with f_a>=2, the available slack from the cell's unit budget includes 1/2-1/f_a; for an eligible column with g_j>=2 it includes 1/2-1/g_j. If both are charged, these contributions add exactly to the slack; if only one is charged, that contribution is no larger than the slack. Thus the active row and column surpluses can be simultaneously retained:

    u+v <= e - [(c-2)max(b-i,0)+(b-2)max(c-i,0)]/2       (5)

for b,c>=2. For b=1 retain just u+v<=e.

## 3. Exact directed inequalities and monotonic reduction

Weight a clean target vertex x by its B-induced clean degree divided by r. The weighted count of correct clean-clean entries is (m-1)(m-D_B). Clean intermediates contribute at most p0(m-D_B). As in §3 of the earlier manuscript, a dirty row-only intermediate has full C-degree s and contributes at most b*s*f_a. A dirty shared intermediate contributes at most m*f_a. Eligible column-only intermediates contribute at most m*lambda each, by the new degree cap, and others contribute zero. Therefore

    (m-p0-1)(m-D_B) <= m(e+lambda*u-F_R)+(p0/gamma)F_R,  (6)
    gamma=c/s >= 1-D_C/m.

The transpose is equally valid.

Since n>4e and n is not 1 mod4, integrality gives n>=4e+2. Introduce rational normalized variables

    p=p0/e, h=1/e, q=q0/e, w=w0/e, z=i/e,
    P=p+h, M=m/e, M0=2+q+w+z+2h,
    d=1+lambda*u/e, d'=1+lambda'*v/e.

Then M>=M0, p<=1, h>0, 1<=d,d'<=2, q,w,z>=0 and q+z,w+z<=1. Also Q0=q0+w0>=2p0-b-c, whence Q0+1>=p0 since (b-1)(c-1)>=0. Thus

    M0-d, M0-d' >= q+w+z+2h >= P > 0.

Replacing D_B/e by its upper bound d in (6), and p0/e by P in the upper-bound term, is valid. In the bound for gamma use gamma>=1-d'/M>0. After dividing by M the two necessary inequalities are

    M-P+f_R(1-P/(M-d')) <= d(2-P/M),
    M-P+f_C(1-P/(M-d))  <= d'(2-P/M),                    (7)

where f_R=F_R/e and f_C=F_C/e. These inequalities remain necessary at M=M0. To see it, for fixed d,d',f_R define G(x)=x-P-2d+Pd/x+f_R(1-P/(x-d')). For x>=y>=M0, the exact difference equals

    (x-y)[1-Pd/(xy)+f_R*P/((x-d')(y-d'))] >= (x-y)/2,

since P<=1+h, d<=2 and M0>=2+2h. The transpose difference is identical. Both savings at M0 are nonnegative, so we may decrease f_R and f_C to their lower bounds (4).

## 4. Fixed smaller maximum b=k<=15

The required scalar domain, which also applies with arbitrary finite b=k in the small-e check, is:

    0<=p<=1, 0<h<=1/k^2, 0<=q,w,z<=1,
    q>=p-kh, w>=(1-1/k)p, p>=k^2*h,
    q+z<=1, w+z<=1,
    a=1-q-z, B=1-w-z,
    F=B+max(0,(k-1)p/k-(k-1)z)<=1.

Define u0=u/e, v0=v/e. The bounds (2) give u0<=min(1,B,2q) and v0<=min(1,a,2w) for k=1; when k>=2 replace 2q by 2q-p+2kh and 2w by 2w-(1-2/k)p. The normalized surplus in (5) is

    L=(k-2)max(0,p/k-z)/2
       +max(0,k-z/h)*max(0,p/k-2h)/2                  (k>=2),

and zero for k=1. Hence d+d'<=3-L. The first term is zero when k=2, and the second uses c>=k>=2. At h=0 in an enclosing rational box use zero for the row term; all actual h are positive.

Let rmin=max(4,2*(floor(k/2)+1)). Since r is even and r>k, r>=rmin. By (3), d>=M0*(1-k/rmin). There is also a nonlinear cap which eliminates r entirely: d>=M(1-k/r) gives 1/r>=(1-d/M0)/k, and hence if u0<=U with 0<=U<=1,

    d-1=(1-1/r)u0 <= U(1-1/k+d/(k M0)),
    d <= (1+U(1-1/k))/(1-U/(k M0)).                      (8)

Here the coefficient on u0 is nonnegative, and the final denominator is positive. We do not need the transposed cap except for one final finite case.

For any box of the parameters (p,h,q,w,z), suffix l or h denotes the lower or upper endpoint (write h_l,h_h for the h variable). Use

    ml=2+ql+wl+zl+2hl, mh=2+qh+wh+zh+2hh,
    PL=pl+hl, PH=ph+hh.

The implementation first rejects boxes violating one of the displayed linear domain bounds. It sets

    U=min(1,1-wl-zl,2qh - (pl-2k*hh if k>=2 else 0)),
    V=min(1,1-ql-zl,2wh - ((k-2)/k)*pl if k>=2 else 2wh),

where the conditional in the last expression applies to the complete third argument. Negative U or V excludes the box. It uses lower bounds fr=max(0,1-qh-zh), fc=max(0,1-wh-zh)+max(0,(k-1)pl/k-(k-1)zh); if fc>1 the box is impossible. The lower surplus L_box is max(0,k-2)*max(0,pl/k-zh)/2 plus the nonnegative row term max(0,k-zh/hl)*max(0,pl/k-2hh)/2 if hl>0 and k>1. Each is a lower bound by elementary endpoint monotonicity. Set S=3-L_box.

Initialize upper bounds on d,d' by

    cap=min(1+U,(1+U(1-1/k))/(1-U/(k*ml))),
    cap'=1+V,

and lower bounds D=(1-k/rmin)*ml, D'=0. The nonlinear cap is valid because the right hand side of (8) increases in U and decreases in M0. For a saving with actual denominator X>=P>0, if X>=x, use

    saving(PH,x)=max(0,1-PH/x) if x>0, else 0.

It is a rigorous lower bound on 1-P/X. A lower bound for M0-d' is the maximum of ml-cap' and 1+ql-wh+zl+2hl+((k-2)/k)*pl (the last term is zero if k=1). This follows from d'<=1+v0 and the stated upper bound on v0. The transpose denominator M0-d has lower bound max(ml-cap,1+wl-qh+zl+2hl+pl-2k*hh), with the last two terms omitted when k=1. Denote these bounds by dv and du respectively.

The actual directed right factor 2-P/M0 is positive and at most den=2-PL/mh. Dividing the two inequalities (7) at M0 by it, with f_R>=fr and f_C>=fc, yields the valid updated lower bounds

    D=max(D,(ml-PH+fr*saving(PH,dv))/den),
    D'=max(D',(ml-PH+fc*saving(PH,du))/den).

If either numerator is negative its quotient is already <=0<=d,d', so the bound remains valid. Reject if D>cap or D'>cap' or D+D'>S. Otherwise sharpen cap=min(cap,S-D') and cap'=min(cap',S-D), using the sum bound, and repeat once. All rejection conditions are strict contradictions to necessary inequalities; a nonrejected box is not asserted feasible.

## 5. Both induced maxima at least 16

Write Q=q+w and retain p,h,z. The inequality (b-16)(c-16)>=0 gives b+c<=p0/16+16. From (1),(2),

    Q >= (2-1/16)p-16h, p>=256h,
    Q+2z<=2,
    d+d' <= 2+min(1,2Q-(2-2/16)p+32h).

At M0=2+Q+z+2h the directed inequalities imply the two baseline inequalities M0-P<=d(2-P/M0), likewise for d'. Put ell=(d+d')/2. Their average, using the lower sum f_R+f_C>=2-Q-2z and the smaller of the two savings, gives

    M0-P-2ell+P*ell/M0
      + (2-Q-2z)/2*(1-P/(M0-max(d,d'))) <=0.             (9)

For a box, use ml,mh,PL,PH as above with Q in place of q+w. Reject linear-domain violations. An upper bound on ell is

    eh=1+min(1,2Qh-(2-2/16)pl+32hh)/2.

Reject eh<1. The baseline lower bound on both d,d' is D0=(ml-PH)/(2-PL/mh); reject D0>eh. Thus max(d,d')<=dm=min(2,2eh-D0). Since -2+P/M0<0, replacing ell by eh lowers the expression (9). With f=max(0,2-Qh-2zh), the entire expression in (9) is bounded below by

    ml-PH-2eh+PL*eh/mh+f*saving(PH,ml-dm)/2.

Strict positivity rejects the box.

## 6. Exhaustive certificate, including every small error count

[clique_four_agent71.py](../sims/clique_four_agent71.py) implements the preceding rules using Python's exact Fraction rational type. For e>=20, cases k=1,...,15 use the initial box [0,1] x [0,min(1/20,1/k^2)] x [0,1]^3 in the coordinate order p,h,q,w,z. The remaining case uses [0,1] x [0,1/256] x [0,2] x [0,1] in p,h,Q,z. Including h=0 only enlarges the domains. Bisect any nonrejected closed box at the exact midpoint of its widest coordinate, with the first coordinate winning ties. Its children cover it, including the boundary. The algorithm fails explicitly if depth 70 is reached without rejection. Every leaf is rejected; no approximate tolerance or empirical optimization appears in the proof. Full deterministic output is reproduced by running the script.

For 1<=e<20, enumerate integer b,c>=1 with b<=c, bc<=e, q0 from bc-b through e-1, w0 from bc-c through e-1, and i from zero through min(e-q0,e-w0). This is an overcount of the admissible parameter lattice, using only (1) and the support sizes. Run the same finite-k rejection rule on each singleton normalized box. No previous five-error estimate is needed to limit i. The only surviving tuple (e,b,c,q0,w0,i) is (7,2,2,2,2,0).

For that tuple rho=kappa=5, t=10 and n>=30, so m>=20. Both u,v<=4 by (2). The actual degree bound (3) gives

    20(1-2/r) <= D_B <= 7+4(1-1/r),
    20(1-2/s) <= D_C <= 7+4(1-1/s).

The first inequality is equivalent to 9<=36/r, so r<=4. As r>=4, r=4, and equality forces m=20 and u=4. The transpose forces s=4 and v=4. Then u+v=8>7=e, contradiction. Thus all remaining parameter tuples are excluded.

This proves n<=4e. The exact certificate is finite rational arithmetic with sound interval covering, not a fully Lean-formalized result; the graph reductions and the pruning-soundness proof are analytic. The earlier standalone Lean proof of the 50/207 bound remains independently reproducible; a separate padded quarter scalar certificate formalizes a weaker intermediate bound. No claim is made here of independent mathematical review or external priority.

## Research consequences

The earlier upper construction d(K_(4q+3))<=(n+7)/2 and the sharp clean-degree-two structural lower theorem remain compatible. The unrestricted coefficient gap has narrowed from [1/5,1/2] to [1/4,1/2] in that residue, and the universal exact-four bound improves n<=5e for every nonzero e. For the even residues retain the established cyclic upper constructions. The high clean-degree and asymmetric induced-maxima cases remain the principal mathematical bottleneck. A stronger coefficient or a sharp equality classification requires genuinely stronger graph structure; this result does not resolve those tasks.
