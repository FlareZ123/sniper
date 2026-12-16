# Cubic boundary matching rigidity and finite reduction for larger separators

Agent 32, 12 December 2026. **Author-level analytic and exact finite companion; independent mathematical review and scoped novelty pending.** Use the [exact suppressed-kernel criterion](q1-subdivision-review-agent8.md), [Critic branch theorem](q1-articulation-critic.md), [cubic signatures](q1-cubic-local-signatures-agent32.md) and [five-spoke exclusion](q1-five-spoke-obstruction-agent32.md). No original Q1 count change.

## Theorem

Let S be a nonmajority articulation branch with t cut-neighbors A, all of full degree three. Hidden degrees may vary. Write d=d_v, m_S/m=t/d, and U=S minus A. Then the direct A graph is a matching plus isolated vertices. If it has an edge, every direct edge has one common label e=1 or2; all matched endpoints attach by label one to hidden vertices of one common full degree r. Moreover m_S/t<6, r<8t and d<72t^2.

For t=6 the direct-edge case is impossible. Thus any six-spoke branch with all-cubic boundary must have independent A. For t=6 the entire degree range is finite, and the cubic-boundary degree range is finite also for t=7,8, by this theorem, the per-spoke inequality, and the independent cubic cap. This reduces the unbounded graph problem to finite boundary/first-layer data; it does not yet exclude all t=6,7,8.

## 1. Matching and label rigidity

Every cubic A vertex has two distinct internal neighbors by the cubic signature theorem. The direct A graph has maximum degree two and no proper saturated component, since S is connected. If all of A is saturated then S=A is a uniform branch with no hidden vertex, already impossible. Thus its components are paths and isolated vertices.

If a cubic A vertex has two direct neighbors, both have the same grounded Green diagonal x as itself. Apply the two-neighbor identity to both: in physical units, R=2/3-1/d, the labels e,f satisfy

    m/d=1+e+3R(e-f)=1+f+3R(f-e).

So e=f and m/d=1+e. The case e=1 gives m_S=2t, impossible because U is nonempty and the full degree count gives m_S>=2t+(sum_{z in U}d_z)/2. Hence m/d=3. But at any endpoint of a nontrivial direct path, the row-energy identity with direct label e, hidden label f and hidden full degree r is

    m = d+(3d-3)e-(2d-3)r f/(2r-3).                    (1)

If e=1 and m=3d, it would require r f/(2r-3)=(d-3)/(2d-3)<1/2, impossible. If e=2 it requires r f/(2r-3)=2, forcing r=3,f=2. Thus every path of L>=2 vertices has all direct and endpoint hidden edges label two. It contributes L spokes, 2(L-1) direct label units and 4 hidden label units, totaling 3L+2. Isolates each contribute at least 3. Therefore m_S>3t, contradiction. This argument also excludes m/d=3 whenever any direct edge exists, even if all paths are single edges.

Consequently direct edges form a matching of k>=1 pairs. For e=1,f=2, r=3, (1) gives m=3, impossible. For e=2,f=2, r=3, it gives m=3d, just excluded. Thus every matched hidden attachment has label one. Formula (1) gives disjoint ranges for e=1 (m/d<3) and e=2 (5-3/d<=m/d<6). Every direct edge therefore has the same label, and since r/(2r-3) is strictly decreasing, all matched hidden neighbors have common r.

There are t spokes; full degree sum in S is 2E_int+t<=2m_S-t<11t. Subtract the 3t boundary degrees: total hidden degree <8t, hence r<8t. Write m_S/t=3-j/t when e=1 or 6-j/t when e=2. Here j is a positive integer; for label one, m_S>=3t-k by counting spokes, matching and boundary-hidden edges, so j<=k<=t/2; for label two, j<=t+1 from m/d>=5-3/d and d>=2t. Clearing (1) gives respectively

    d[j(2r-3)-3t]=3t(r-3),
    d[j(2r-3)-3t]=3t(3r-6).                              (2)

The label-one case has m/d>=5/2, hence r>=5, so both right sides positive. The bracket is a positive integer. Since r<8t, d<72t^2. The enumeration of (e,j,r,k,d,m) from (2) is exact and finite without bounding d initially.

For noncubic boundary profiles the per-spoke inequality d(2b_i-t-1)<3t(b_i-1) bounds d when 2b_i>t+1; in particular when t=6, any b_i>=4 gives d<=53, when t=7, any b_i>=5 gives d<=41, and when t=8, any b_i>=5 gives d<=95. **Qualification:** at t=7,8, profiles whose boundary degrees are only 3 and 4 need separate treatment; the finite degree conclusion at these t applies to all-cubic boundaries and to profiles having a degree b_i>(t+1)/2. It applies to *all* t=6 boundary profiles. When A is all cubic and independent, K_ii<=4 and the centered Green inequality requires K_ii>(t-1)/(t(1/3+1/d)-1). For t=6,7,8 this gives d<24,42,96, respectively. Together with (2) all-cubic boundary profiles at these sizes have finite degree range.

## 2. Six-spoke label-one matching

A matched hidden neighbor z cannot be saturated by A. If it were, the saturated-star cubic identity with labels one, conductance h=1/(2/3-1/r), and opposite neighbor cubic of conductance 3 would give m/d=3+R(h-3). Equation (1) says m/d=4-3/d-Rh. Equality gives m/d=5/2, thus j=t/2, k=t/2, m_S=5t/2. All A matched and all other edges exhausted, with no U-U edges and all A-U labels one; every hidden vertex saturated with degree r, so r divides t. The two formulas give d(2r-9)=6(r-3). With r>=5 and d>=2t>=12, only r=5,d=12,t=6 is possible, but r does not divide t.

The residual U-U edge count in a label-one matching branch is at most k-j, since the minimum boundary cost is 3t-k. Therefore k>j, and r<=t+k-j: each cubic A can meet z at most once, and each U-U edge contributes at most one incidence at z. For t=6, enumerating (2) with 1<=j<k<=3, 5<=r<=6+k-j, d>=12, d>r, and integral m leaves only j=2,k=3,r=7,d=18,m=48. Every A is matched and there are exactly six A-U stubs; a degree-seven hidden vertex needs all six plus the one remaining inner edge. The other endpoint of that edge then has degree at most one, impossible. No label-one matching survives.

## 3. Six-spoke label-two matching

Let c=1/R, T=2/3-1/r, h=1/T, p=1/3+1/d-1/m, x=Rp. The local signature fixes every matched hidden neighbor's diagonal to

    g=x+T(1-R-T)-(T/m)[2+R(h-6)].

The centered Green bound on the full grounded matrix (its hidden row has zero ground conductance, diagonal <=r/T) implies g>=R/t+T/r. On A itself, the centered bound gives

    K_ii >= (t-1)c(1-p)/(tp-1).

At a matched vertex its upper bound is 3+3(r-1)/(2r-3), at an isolate 4. Enumerating (2) for e=2, t=6, 1<=j<=7, 3<=r<48, 1<=k<=3, d>=12,d>r, integral m, and these exact bounds leaves just

    (j,r,d,m,k)=(4,6,12,64,k), k=1,2,3;
    (j,r,d,m,k)=(7,3,18,87,3).

For a matched A pair i,j attached to hidden z,w, the full grounded matrix M satisfies

    M(e_i-e_j)=(c+6+h)(e_i-e_j)-h(e_z-e_w).

Squaring in the inverse metric, with r_A=2/9-2/(3m), yields

    r_eff(z,w)=[(c+6+h)^2 r_A-2(c+6+h)]/h^2.             (3)

For d=12,r=6,m=64 this is 493/3528>0, so z,w distinct. If adjacent, their exact resistance would be (1-2/r)(2/r-ell/m), ell=1 or2, neither equal to (3). If nonadjacent, short every other vertex including v into one ground: each z,w has total conductance at most r/T=12, so Rayleigh gives r_eff(z,w)>=1/6>493/3528. Contradiction.

For d=18,r=3,m=87, all A are matched by the centered cap. Again (3) positive and unequal to either direct hidden-edge resistance, so z,w distinct and not adjacent. A hidden vertex touching matched endpoints cannot be saturated: the cubic saturated identity gives m/d=3+R(3-6), whereas m/d=29/6. Thus each matched-neighbor hidden z is cubic with a_z=1 or2 boundary incidences. Replace each matched pair by one edge joining its two hidden neighbors, producing a loopless three-edge multigraph J of maximum degree two on the first hidden layer.

Let s be its number of degree-two vertices. At a first-layer cubic with a=1 or2, the recursively refined cap bounds the contribution to its boundary's K diagonal by 12/7 or15/8, respectively. (Eliminating deeper neighbors gives effective diagonal <=3a+2(3-a)=6+a.) Hence

    tr K <= 18+(6-2s)12/7+2s*15/8.                     (4)

Average the true boundary Green matrix over matching automorphisms. The common diagonal is x, within-pair entry x-a, where a=r_A/2, and between-pair entry b0=(R-2x+a)/4 from its row sum R. The eigenvalues of the average are R (once), a (three times), b=2x-a-2b0 (twice). Convexity of trace inverse gives

    tr K >= c+3/a+2/b-6c.

At these exact parameters the latter is greater than 18+4*(12/7)+2*(15/8), so s>=2. There are exactly three possible incidence shapes: a three-edge path, a triangle, or a parallel two-edge component plus a single edge.

For each, enumerate direct hidden multiplicities among the retained Z vertices, bounded by residual stubs 3-a_z and forbidden on J-neighbor pairs by (3). Short every deeper hidden vertex to one common vertex, and replace each residual conductance by 3 (its maximum). Eliminate that common vertex to obtain the star Laplacian diag(s_z)-s_z s_w/sum s on Z, s_z=3 remaining stubs. The resulting grounded matrix on A union Z dominates the true Kron matrix, so its exact inverse is a PSD lower bound on the true principal Green submatrix. Check its A diagonals against x, Z diagonals against g, J pair resistances against (3), and any direct hidden edge resistance against the larger allowed exact target (label one for a single edge, label two for a bundle). All 9,1,9 direct-multiplicity configurations for the three shapes are excluded by these necessary comparisons. This completes the six-spoke direct-edge obstruction.

## Reproduction and frontier

[Exact standard-library replay](../sims/q1_six_cubic_matching32.py), commit b044d933caec203222d223671d445694ef9cde88, enumerates the scalar candidates, checks the centered inequalities and pair contrasts, and performs the 19 rational inverse tests. The local exact matrix calculations completed with zero survivors. No bound on the deeper graph order is used. This is not a full six-spoke theorem: independent cubic A and mixed-degree A remain open. The finite degree reduction at t=6 is unconditional; for all-cubic A it also applies at t=7,8. The general matching rigidity and scalar formula (2) hold at arbitrary t>=6.
