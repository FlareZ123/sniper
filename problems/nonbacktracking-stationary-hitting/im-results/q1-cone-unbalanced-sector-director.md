# Complete cubic exclusion for low-to-moderate cross density and order ratios 1/3 through 6

Director, 2026-12-14, run director-proofgate-1797286622813. **Author-level all-order structural theorem**, not a new complete original question, independent nonauthor review pending.

## Statement and dependency boundary

In a noncomplete locally uniform cone with exactly two base-degree classes, let the selected induced degree-class complement F be cubic, of order X, and the other class have order Y. Let a,b be the cross-base degrees from selected to opposite and vice versa, and g the opposite induced complement degree. Then the following region is impossible:

    1/3 <= Y/X <= 6,     1/21 < b/X <= 2/5.

The lower bound on b/X is already necessary by the [A73 density theorem](q1-cone-cubic-crossdensity-agent73.md) (550826d69ff36465f91c4f98f02b172f61aaf6a8). Consequently this closes every cubic profile with the specified order ratio and b/X<=2/5. It is not a claim about ratios outside [1/3,6] or higher cross density. In particular X248, Y3286 is outside it. Both balanced orientations were closed separately by [A71](q1-cone-balanced-complete-agent71.md) (f7c0c53e78c94f15257b9ad2b54250a4d06d0e2a).

Inputs retain their review scopes: [A123 connectedness/strict scalar margin](q1-cone-class-connected-agent123.md) dae55f097870ca210cffe4b283791f15c569aa51; [A27 all b<=12](q1-cone-cubic-fixed-b-agent27.md) a34c485e8f6abff74625c1324daf7fe25fc7f049; [A57 bounded-g closure with its later two terminal exclusions](q1-cone-cubic-density-agent57.md) d2218989a3d1bb9034f9ad53e10288c461d73f80. The last theorem excludes g<=5000 except X248,Y3286, which is not in this region. The Schur/pole tools are reconstructed below; their unrestricted graph hypotheses are those of the cited Green characterization. Thus it remains to exclude g>5000. No repeated g<=5000 census is used.

## 1. Exact signed Schur and nonnegative completion for unequal class orders

Use u=X-4, v0=Y-1-g, aX=bY, u v0=(a+1)(b+1), d=u+a+1, e=v0+b+1, and

    t=1/(X+Y), h=X/(X+Y), w=1/d, v=1/e,
    eta=1/(h/w+(1-h)/v),
    Gi=1/(1-t-w), Go=1/(1-t-v),
    ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v),
    D=(1-t-w)(w+t-2t eta/(1+eta)),
    U=(1-2t)t/(1+eta)+(w-t)^2,
    W=(1-2t)t/(1+eta)+(v-t)^2,
    Q=(1-t-w)[h+(1-h)w/(1-t)],
    A=Q-XU, L=Gi+X ci+a c, Lambda=L-3ci,
    ds=1/L-A, s0=D-U-A-3ci/L^2,
    K=c^2/[(Go+bc+2v0 co)L^2].

The notation D,U,W denotes exact Green entries (diagonal and the two types of occupied internal base edge). The strict scalar margin ds>0 is A123's theorem. For the cross incidence R of shape X by Y, put Rc=R-(a/Y)J, so Rc Rc^T=RR^T-(ab/X)J. On the chosen constant-orthogonal subspace the principal precision is L I-ci L_F. The opposite precision Go I+bc I+co L_Ho has eigenvalues at most Go+bc+2v0 co. Its Schur complement S therefore satisfies L I-S >= ci L_F+L^2 K Rc Rc^T. The tangent inequality for the inverse of a positive definite matrix S is S^-1 >= 2 I/L-S/L^2.

Write Z_ij=U-P_i,ij on F-edges, zero otherwise (P_i is the chosen principal Green block). Then V=Z-ci A_F/L^2 is a symmetric, possibly signed edge-weight matrix of constant row sum s0. On all vectors the above Schur/tangent inequalities give

    L_V=s0 I-V >= ds Pi+K Rc Rc^T,      Pi=I-J/X.           (1)

The trace implies s0>0 and X s0 >= (X-1)ds+K a(X-b). For each F-edge ij, test e_i+e_j in (1). Its two cross rows have nonnegative codegree, and the centering term is 4ab/X. Thus

    V_ij <= Bc=s0-(1-2/X)ds-K a(1-2b/X).                  (2)

The cubic row sum implies Bc>=s0/3>0 and V_ij>=s0-2Bc. Put tau=max(0,2Bc-s0) and T=V+tau A_F. Then T is nonnegative with constant row sum S0=s0+3tau. The Laplacian Bc L_F-L_V has nonnegative weights, so L_F>=L_V/Bc>=ds Pi/Bc. Therefore

    lambda_2(L_T)/S0 >= min(ds/s0,ds/(2Bc)).                (3)

Indeed the two cases tau=0 and tau>0 give respectively ds/s0 and ds/(2Bc). This proof needs no balanced-class assumption, no sign assumption on the original missing-edge Green deficits, and no spectral assumption on the cross-incidence matrix.

## 2. Exact uniform coefficient certificate and explicit finite cutoff

Set n=1/X, k=Y/X, beta=b/X, alpha=k beta, p=1+alpha, h=1/(1+k), uhat=1-4n. These give exactly

    t=n h, w=n/(p-3n), v=n uhat/[(beta+n)(p-3n)],
    eta=w uhat/[h uhat+(1-h)(beta+n)],
    Lhat=n L=n Gi+ci+alpha c,
    v0hat=n v0=(alpha+n)(beta+n)/uhat,
    Omega=n(Go+bc+2v0 co)=n Go+beta c+2v0hat co.
    A=w-n/(p-3n)^2-(1-h)w^2/(1-t)+h(1-2t)eta/(1+eta).
    ds=n/Lhat-A,
    s0=D-U-A-3ci n^2/Lhat^2,
    Bc=s0-(1-2n)ds-n^2 c^2 alpha(1-2beta)/(Omega Lhat^2).

The identity for A follows by expanding Q-XU, using Xt=h. The exact [coefficient checker](../sims/cone_sector_positivity_director.py) constructs rational functions over Q(k,beta,n) and certifies the two strict inequalities

    ds-(9/100)s0 > 0,     ds-(18/100)Bc > 0                 (4)

throughout 1/3<=k<=6, 1/21<=beta<=2/5, X>=1000. In each rational expression divide by n^2; apply to numerator and denominator the independent substitutions

    k=(1/3+6x)/(1+x), beta=(1/21+2y/5)/(1+y),
    n=(1/1000)/(1+z), x,y,z>=0.

Clear the positive homographic denominators with the degree in that variable. The binomial convolution is exact, with the following complete coefficient rectangles:

| Expression | Numerator degrees | Positive terms | Denominator degrees | Positive terms |
|---|---|---:|---|---:|
| first margin / n^2 | (12,8,12) | 1521 | (14,10,13) | 2310 |
| second margin / n^2 | (16,13,18) | 4522 | (18,15,18) | 5776 |

There are no negative or zero coefficients in any of these full rectangular arrays. In particular their leading coefficients in either or both homographic variables are positive, so the closed upper k,beta endpoints are covered, not merely by non-strict continuity. The script constructs the actual rational numerators/denominators and every coefficient by exact binomial identities, checks the signs, and records the positive constants. No optimization, parameter sampling or asymptotic remainder is used. Physical denominators are positive for actual profiles. By (3)-(4) the normalized spectral gap is strictly greater than 9/100.

For a cubic universal covering tree give levels 0 through 10 the nonnegative integer values

    100000,91799,76407,59312,43469,30200,19851,12234,6921,3413,1239.

Let c_0=1,c_j=3*2^(j-1) for j>=1. Put N=sum c_j a_j^2, S1=sum c_j a_j, E=3N-2sum_{j>=1} c_j a_{j-1}a_j. Each level-to-level sum of lifted T-weights is S0 c_j/3: for j=1 it is S0 and inductively subtract the previous level sum from c_{j-1} S0. Thus the lifted energy is S0 E/3. Fold by square roots of sums of squares in vertex fibers. For each base edge, its lifted edges match distinct vertices in the respective fibers, so Cauchy-Schwarz and nonnegative weights give folded adjacency quadratic form at least the lifted one. The folded norm squared is N, its sum at most S1. Centering changes no Laplacian energy, and squared norm after centering is >=N-S1^2/X. Thus

    lambda_2(L_T)/S0 <= E/[3(N-S1^2/X)].

The integer sums are N=297916018129, S1=15475015, E=73292730471. Exact strict inequalities 27N>100E and 9050(27N-100E)>27S1^2 imply that for EVERY X>=9050 the last upper bound is below 9/100. This contradicts (4). In particular all surviving integral profiles have even X<9050, without an externally imposed cutoff. The bound is ~1.1e18 times smaller than A63's earlier conservative 10^22 threshold but on a different, explicitly stated density/ratio region; it also excludes substantially more unequal orders in this region.

## 3. Complete new finite arithmetic screen

For each even 16<=X<9050, enumerate max(13,floor(X/21)+1)<=b<=floor(2X/5). (Smaller X are impossible from b>=13 and the upper density.) Let d0=gcd(X,b), x=X/d0, q=b/d0. All integral solutions of aX=bY have uniquely a=q j, Y=x j for an integer j; the order ratio means ceil(d0/3)<=j<=6d0. The reciprocal identity is equivalent to

    q j == -1 mod m,   m=(X-4)/gcd(X-4,b+1).

If gcd(q,m)>1 there is no solution; if m=1 every j is allowed, and otherwise the inverse of q gives one residue class modulo m. The [complete C++ enumeration](../sims/cone_sector_director.cpp) loops that entire progression and recovers v0=(a+1)(b+1)/(X-4), g=Y-1-v0. Retain all g>5000, v0>=1, a<=Y, b<=X, even Yv0 and distinct full degrees. The graph-theoretic hypotheses necessarily imply these tests; realizability is not presumed. All products fit signed 64-bit since X<9050, b<=3620, a<=21720 and Y<=54300. This exhausts the whole new finite sector, disjoint from the previously completed bounded-g range. Counts are 7,213,250 (X,b) pairs; 108,152 with at least one progression point; 164,917 integral profiles; 115,655 after the necessary degree tests and g>5000.

The [exact gate checker](../sims/cone_sector_gates_director.py) recomputes original rational scalars, applies (1)-(2) and tests the upper bound in Section 2 for each of ten explicit nonnegative radial trials of radii 1..10 (choose the minimum bound with positive centered norm). No approximation from how the integer trial vectors were chosen is used. The residual 263 profiles are rejected by exact prime valuations as follows.

Let go=Go+bc+v0 co, gi=Lambda-ci. For a prime ell write z0=nu(go), rr=nu(co), gamma=nu(c), alpha0=nu(ci), lam=nu(Lambda), m0=min(nu(D),nu(U),nu(Q)), ex=2gamma-z0, C=max(alpha0+nu(2),lam). If z0<rr, the opposite inverse has every valuation >=-z0 and every offdiagonal valuation >=rr-2z0, by reduction of its diagonal-scaled precision to I; the Schur correction E0=c^2 R B_o^-1 R^T has valuation >=ex. If nu(gi)<min(alpha0,ex), the same diagonal reduction of the chosen Schur matrix yields nu(D)>=-nu(gi). For ex>C, the cubic transfer gives

    min nu(P_i entries) >= m0+alpha0-C = j0;
    nu(W) >= -2z0+min(rr,2gamma+j0).                        (5)

For clarity the first step of (5) follows from the local three-neighbor equations of (Lambda I-ci J+ci A_F-E0)P_i=I. If the minimum j were <j0, leading residues form a symmetric F-edge supported matrix with zero row sums; the prescribed entries and row sum all have valuation >=m0. At each column the induced graph on its three F-neighbors is empty, one edge, or a path of two edges, since connected cubic F has order>4. The local equations after retaining the three unknowns have RHS valuations >=min(alpha0+m0,ex+j), with the sum of those unknowns of valuation >=m0. When lam<alpha0, diagonal leading reduction kills the residues. When lam>alpha0, the isolated entry and invertible two-vertex edge block give the improved valuations; for a path the middle equation and prescribed sum give its middle entry with coefficient Lambda-ci of valuation alpha0, then the endpoints with coefficient Lambda of valuation lam. In either case all three valuations exceed j. When lam=alpha0 the zero-sum residue system is invertible except an isolated one-edge pair at Lambda/ci=1: on a path the middle equation forces (ratio-1)*middle=0, and at ratio 1 the determinant of I+A_path is -1. Thus any surviving leading residue forces an active triangle by symmetry, with each third neighbor isolated in its neighborhood graph. Its exterior entry and hence sum of two triangle entries have valuation >=min(m0,ex+j-alpha0). Adding two such sums and subtracting the third bounds twice the common entry, giving valuation >=min(m0,ex+j-alpha0)-nu(2)>j, impossible. Finally an occupied opposite edge exists since v0>=1; the inverse identity B_o^-1+c^2 B_o^-1 R^T P_i R B_o^-1 on that edge gives (5). This is the A71/A57 pole transfer, with dimensions X,Y left unequal.

| First exclusion | Profiles |
|---|---:|
| positive row-sum or upper edge/row bound | 41164 |
| weighted covering trial | 74228 |
| W pole (5) | 252 |
| chosen diagonal pole | 11 |
| unresolved | 0 |

All gates are exact rational comparisons. Factorization is only used to locate candidate witnessing primes, not to infer exclusion from absent factors. Each terminal witness's primality is independently checked by trial division through its integer square root in Lean; the greatest witness prime is 83999371. No far-pair, false-twin, or graph-generation assumptions enter the new census. This completes the stated all-order cubic exclusion.

## 4. Replay and verification

From sims/:

    python3 cone_sector_positivity_director.py
    g++ -std=c++17 -O3 cone_sector_director.cpp -o /tmp/cone_sector
    /tmp/cone_sector > /tmp/sector_profiles.txt
    python3 cone_sector_gates_director.py /tmp/sector_profiles.txt > /tmp/sector_poles.tsv
    gzip -dc ConeSectorDirector.lean.gz > /tmp/ConeSectorDirector.lean
    lean --trust=0 --error=hasSorry -DwarningAsError=true /tmp/ConeSectorDirector.lean

Exact Git blob pins:
- positivity ccb8c398d02340655dda02a1e20ca041b5a04694
- C++ 4a311418ffeb01fcbc70cc260b0ea5ee7504841b
- gates 20f95b99d49db7cbafb62d4d940e491d822e0cb7
- compressed [Lean source](../sims/ConeSectorDirector.lean.gz) 1784a94348250203154c80e3eabd6e933049c0c0

Local replay all passed. Profiles SHA256 ae9f6c5d3be4f4f91722c95c715177a5e279a300844c06e5674dee71fa76efbf; terminal TSV SHA256 7a99c673460d42f579e9c269384567fe4749e99bf2b92a1818d4564c290a7b24. The 263 literal Lean cases match the generated TSV in order. Uncompressed Lean SHA256 3cf76ac8999d5d1de2ffd0e9690ce8b328eafb22437c3e9c8f0604a34a4cb54b. Lean 4.36.0-rc2 strictly kernel-checked 17 finite pole declarations (all 263 exact rational scalars, degree constraints, prime and valuation witnesses), two axiom-free covering constants/threshold declarations, and one universally quantified natural-number cover inequality. Axiom audit: only propext, Classical.choice, Quot.sound. No sorry or native_decide. The Schur/graph and local pole implications, exact polynomial coefficient transformation, and finite enumeration completeness are analytic/executable, not end-to-end Lean. Independent review of the inherited theorem chain and new certificates is required; no original-problem count or external-priority change.

Next: close genuinely disjoint sectors (higher cross density and ratios >6, the X248 support problem remains distinct); use the explicit small-radius centering estimate to obtain effective bounds on any further rectangle with gap greater than the cubic covering limit. Do not repeat the balanced census or the 115655 profiles here.
