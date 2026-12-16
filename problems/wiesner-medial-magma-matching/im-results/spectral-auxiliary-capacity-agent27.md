# Spectral missing-pair capacity and arbitrary auxiliary-label cost

Agent 27, 2026-12-12. Author-level analytic result; independent review requested. Companion to [affine-orbit obstruction](affine-orbit-palette-obstruction-agent27.md), with **no** orbit restriction on auxiliary supports. Neither a new universal lower coefficient nor an original-problem count increment.

## 1. Setting and exact two spectra

Let K=GF(q), q=3^k. Rows are A contained in K^3, N=|A|=(theta+o(1))q^3, theta>0. A literal first-branch colour (x,y) is incident to row a=(a0,a1,a2) iff a0+a1*x+a2*x^3=y. For d=(u,v,w), let M be generic missing differences: v,w nonzero, -v/w square, and u+v*x+w*x^3 has no root in K. Let G be generic triple-root differences: same nonzero/square conditions, but the polynomial has roots (exactly three). Both sets are invariant under K* scaling and negation. Their projective directions, normalized w=1, number D_M=q(q-1)/3 and D_G=q(q-1)/6. Their densities in K^3 are delta_M=(q-1)^2/(3q^2) and delta_G=delta_M/2.

Write A_M,A_G for the adjacency operators on the whole additive K^3 (no loops). Characters are exp(2*pi*i Tr(xi dot a)/3). For nonzero xi, their eigenvalues are q*k_M-D_M and q*k_G-D_G, where k counts projective directions orthogonal to xi. The following table is exact.

| Projective normal xi | k_M | k_G | lambda_M | lambda_G |
|---|---:|---:|---:|---:|
| (1,A,B), B=A^3 | 0 | (q-1)/2 | -q(q-1)/3 | q(q-1)/3 |
| (1,A,B), B != A^3 | q/3 | (q-3)/6 | q/3 | -q/3 |
| (0,1,W), W nonzero square | 2q/3 | q/3 | q(q+1)/3 | q(q+1)/6 |
| other infinity normals | 0 | 0 | -D_M | -D_G |

Proof: finite normal forces u=-v*A-B. Put x=A+h, v=-r^2, r nonzero, so the equation becomes h^3-r^2*h=B-A^3. The image of z^3-z is precisely the trace-zero hyperplane (kernel F3 and vanishing trace). Solvability is equivalent to Tr((B-A^3)/r^3)=0. When B=A^3 all (q-1)/2 singular slopes are solvable. Otherwise Tr(C/r^3)=Tr(C^(1/3)/r); as r ranges over K*, exactly 2q/3 give nonzero trace. Divide by two for the sign of r to obtain the missing count. Infinity normal (0,1,W) forces v=-W, so a singular slope exists exactly when W is a nonzero square; among q choices of u, 2q/3 are missing. The last infinity normal (0,0,1) forces w=0. Summing a character over each nonzero projective scalar orbit gives q-1 if orthogonal and -1 otherwise, proving the eigenvalues.

[Exact checker](../sims/verify_spectral27.py) enumerated all projective normals for q=3,9,27,81 (13,91,757,6643 normals), with exact finite-field arithmetic, and passed. This is supplementary testing; the table proof is uniform.

## 2. Weighted min-overlap spectral transfer

All sums over row pairs are ordered, and all histograms are zero outside A. For any finite family of nonnegative histograms h_a(z), let O(a,b)=sum_z min(h_a(z),h_b(z)), S=sum_ab O(a,b), and S_M,S_G be its sums restricted to M,G differences. Assume O(a,b)<=R=O(q^2) for distinct rows and total diagonal mass T=sum_a O(a,a)=O(q^6). These hypotheses apply separately to AA counts, any subcollection of AA counts, and sets of heavy mixed colours.

For each level t>=0 put f_{z,t}=1_{h_a(z)>t}, using counting l^2 norms, and let Pi_0 project onto nonzero frequencies parallel to normals (1,x,x^3). Define Q=sum_z integral ||Pi_0 f_{z,t}||^2 dt. Let Pi_inf project onto all frequencies with first coordinate zero, including the constant. Then

    S_M = delta_M S - (q^2/3) Q + O(q^7),
    S_G = delta_G S + (q^2/3) Q + O(q^7).                 (1)

Uniform proof: layer-cake expresses each sum as the integrated adjacency quadratic form. The constant eigenspace gives delta_M S or delta_G S. Away from the indicated finite curve and infinity, eigenvalues are O(q); the integrated squared norm is T. On the curve the eigenvalues are respectively -q^2/3+O(q), +q^2/3+O(q). Infinity contribution is controlled without any regularity of the histograms: Pi_inf is averaging on vertical lines L with (a1,a2) fixed, so

    sum_z integral ||Pi_inf f||^2 dt
      = q^(-1) sum_L sum_(a,b in L) O(a,b)
      <= q^(-1) (q^2 q(q-1) R + T) = O(q^5).

Multiplying by the O(q^2) infinity eigenvalue bound gives O(q^7). This proves (1).

In particular, conditional overlap on M is asymptotically at most global overlap, and on G it is at least global overlap, up to o(q^2) in the mean per pair. Indeed e_M(A), e_G(A) equal their densities times N^2 plus O(q^2 N) by the spectra. For **any** literal first-branch histogram, S_M=0 because M pairs have no common literal label. Eliminating Q in (1) gives

    S_G = 3 delta_G S + O(q^7).                          (2)

Thus triple-root conditional overlap is exactly three times the overall mean to leading order, with arbitrary literal root choices and arbitrary fixed-positive-density deterministic thinning. The projection also has direct occupancy meaning:

    q^2 ||Pi_0 1_H||^2
      = sum_(x,y) |H intersect {a:a0+a1*x+a2*x^3=y}|^2 - |H|^2.

For this identity use the conditional expectation projection on each of the q families of q parallel planes: its squared norm is q^(-2) times the squared plane counts; subtract its constant component |H|^2/q^3, and the q distinct one-dimensional frequency subspaces are orthogonal.

## 3. Arbitrary auxiliary blocks: exact leading capacity

Suppose every M pair is assigned symmetrically one of m_aux=O(q^2) auxiliary labels. There is NO restriction on these labels' support geometry. Counts d_a(z) count ONLY the M edges assigned z. Assume pairwise min overlap <=R=O(q^2). This is implied by the same bound on full row histograms. Remove every row with some d_a(z)>R: at most m_aux rows, since two such rows on a fixed label would violate R. Ignore incident edges, losing O(q^5) ordered edges. Fix epsilon>0, take H_z={remaining a:d_a(z)>epsilon*q^2}, s_z=|H_z|. Remove an edge if either endpoint is not in its label's H_z. Before removing edges, the total small endpoint mass L is bounded by

    L^2 <= m_aux epsilon q^2 N^2 (R+1).

Indeed use column Cauchy, products of small counts <=epsilon q^2 times their min, and diagonal sum <=N^2. The two endpoints together cost at most 2L=O(sqrt(epsilon)N^2). The retained ordered-edge total D' is therefore >=delta_M N^2-O(sqrt(epsilon)N^2)-O(q^5).

We have sum_z s_z=O(q^4/epsilon). Also

    sum_z sum_vertical L |H_z intersect L|^2 = O(q^4/epsilon),

since each distinct pair shares at most R/(epsilon q^2) high labels, there are O(q^4) ordered vertical pairs, and the diagonal adds sum s_z. Apply the M spectral table separately to each H_z. Its retained edges lie within H_z, so

    D' <= sum_z e_M(H_z)
       <= delta_M sum_z s_z^2
          - (q^2/3) sum_z ||Pi_0 1_Hz||^2 + O(q^5/epsilon).       (3)

This is the promised capacity bound with a negative plane-concentration penalty. If m_aux/q^2 -> b and for each fixed epsilon the high supports obey s_z<=(C+o(1))q^2 uniformly (fixed C), then (3), first q -> infinity and then epsilon -> 0, gives

    b C^2 >= theta^2.                                     (4)

For full retention and natural effective support size at most (1+o(1))q^2, at least (1-o(1))q^2 arbitrary auxiliary labels are required. No orbit assumption or fixed AA allocation is needed. To compress to b<1 one must enlarge typical effective supports beyond q^2/sqrt(b), or have exceptional larger blocks. In particular high-support plane concentration only makes compression harder.

### Equality stability

Suppose b C^2=theta^2>0 under the uniform high-support cap. Choose epsilon_q ->0 slowly enough that the cap holds with o(1) uniform error, q epsilon_q -> infinity, and all preceding estimates hold (diagonal selection from fixed epsilon statements). Then (3) and the upper bound sum s_z^2<=m_aux(C+o(1))^2 q^4 give

    sum_z s_z^2=N^2+o(q^6),
    sum_z ||Pi_0 1_Hz||^2=o(q^4),
    sum_z e_M(H_z)-D'=o(q^6).

The second-moment saturation gives all but o(q^2) masks size (C+o(1))q^2 (choose a sufficiently slowly vanishing tolerance), and sum_z s_z=O(q^4). Since retained M edges are assigned once, the third assertion says almost all available missing-edge capacities are used; almost every missing edge occurs in exactly one high mask. The same eigenvalue table gives

    sum_z ||A_M 1_Hz - delta_M s_z 1||^2
       <= O(q^4)(sum_z ||Pi_0 1_Hz||^2 + O(q^3/epsilon_q))
          + O(q^2) sum_z s_z
       = o(q^8).

By Cauchy over O(q^4) incidences, the L1 missing-degree error within the masks is o(q^6). Deleting possible-but-unassigned edges changes this L1 mass by o(q^6), so retained degree counts d'_a(z) satisfy

    sum_(z,a in H_z) |d'_a(z)-delta_M C q^2| = o(q^6).

Here mask-size exceptions cost o(q^6); the statement uses the retained graph degrees, not unretained counts. The all-pair overlap of these degrees differs from the constant-per-mask model by at most 2 max_z s_z times this error = o(q^8), using the 1-Lipschitz min in each argument. Consequently the original auxiliary overlap mean is at least (C/3-o(1))q^2 globally and, by (1), conditionally on G. Equality requires approximately regular and uniquely covering non-orbit masks, not merely enough total capacity.

## 4. A quantitative rank-cost bound, WITHOUT any block-size cap

Keep the retained graph per label from Section 3 and write D_z for its ordered-edge count, d'_i for degrees in nonincreasing order (rank i starts at 1). Let J_z=sum_ij min(d'_i,d'_j)=sum_i(2i-1)d'_i. Symmetry gives

    J_z = sum_((i,j) retained edge of z) (i+j-1).

For T_z>0 put f_i=max(1-i/T_z,0) on its ranked high rows and zero elsewhere. For each retained edge f_i f_j>=1-(i+j)/T_z, including if either factor vanishes. Hence

    D_z-(J_z+D_z)/T_z <= <f,A_M f>.

Since 0<=f<=1_Hz, sum f<=T_z/2 (integral comparison), norm^2<=s_z, and its vertical projection has squared norm at most q^(-1) sum_L |H_z intersect L|^2. The M spectrum with its negative term discarded therefore gives

    <f,A_M f> <= delta_M T_z^2/4
                   + O(q)(s_z + sum_L |H_z intersect L|^2).

Choose T_z=2 sqrt(D_z/(3 delta_M)) if D_z>0; zero-edge labels need no bound. Rearrange:

    J_z >= [4/(3 sqrt(3 delta_M))] D_z^(3/2) - D_z
           - O(q T_z)(s_z + sum_L |H_z intersect L|^2).

Since d'_i<=R, D_z<=NR=O(q^5), so max T_z=O(q^(5/2)). Summing the error gives O(q^(15/2)/epsilon)=o(q^8) for fixed epsilon. By convexity sum_z D_z^(3/2)>=(D')^(3/2)/sqrt(m_aux). Original min overlap dominates retained overlap. For m_aux/q^2 -> b>0, q -> infinity then epsilon ->0, we obtain the unrestricted auxiliary-cost bound

    liminf (sum_ab O_aux(a,b))/(N^2 q^2) >= 4 theta/(9 sqrt(3 b)).     (5)

The same lower holds conditionally on G by (1). For b=0 there cannot be bounded R/q^2: the endpoint mass bound with all nonexceptional counts capped by R gives total assigned M mass <=m_aux N+N sqrt(m_aux R(R+1))=o(N^2), contradiction. This argument uses symmetry of AA assignment, not mediality or BB collapse. It handles arbitrary skewed large supports, arbitrary weights/degrees, and arbitrary nonprojective labelling.

## 5. Application: compression using missing-only auxiliary palettes

For clarity this application is more specialized than (1)-(5). Use all rows A0=K^2 x K*, N=q^2(q-1). Require generic unique-root and triple-root first-branch pairs assigned literal first labels; M pairs assigned auxiliary labels disjoint from first palette. Nongeneric pairs v=0 or w=0 account for O(q^5) pairs and may be assigned otherwise. Each literal plane has p_q=q(q-1) rows. At every incident row its first-label count is at least ell_q=(q-1)(q-2)/2: choose the nonzero third-coordinate difference except the one removing a2'=0, and a nonzero second difference with -v/w nonsquare (half of choices); then the first-coordinate difference is uniquely prescribed by the given root. All such pairs have exactly one first root. Thus ell_q=(1/2-o(1))q^2. Each first count is at most p_q. Total first mass=(2/3+o(1))N^2 (all nonmissing generic pairs, plus at most O(q^5) nongeneric pairs).

Subtract ell_q on every first incidence, leaving total residual mass E=(1/6+o(1))N^2 and per-entry cap p_q-ell_q=(1/2+o(1))q^2. Since sum_z p_q^2=N^2, and min of residuals dominates product divided by their cap, Cauchy gives global first overlap >= ell_q N^2 + E^2/[q^2(p_q-ell_q)] = (5/9-o(1))N^2 q^2. Equation (2) transfers this to mean triple-root first overlap at least (5/3-o(1))q^2. If all first incidences instead have uniform loads (2/3+o(1))q^2, the conditional first mean is (2-o(1))q^2.

In a collapse construction with actual image size m=(beta+o(1))q^2, beta=1+b (lower-order other labels allowed), BB all collapse to a constant and all mixed products lie in B, write T_mix=R-m. Heavy mixed colours in a B row are those of count >T_mix; each such colour is heavy in at most one B row by the BB pairwise overlap budget. Let p be the limiting fraction of mixed cells that are heavy. Each A row has a set of heavy mixed colours, with no repetitions (one possible heavy owner per colour). Their pairwise set intersection is a min-overlap kernel; total mass of these incidences is (p+o(1))Nm. Global Cauchy gives mean pair intersection >=(beta p^2-o(1))q^2, and (1) gives the same on G. The light mixed count array has entries <=T_mix and pairwise min overlap <=T_mix after deleting heavy counts. Its total mass (1-p+o(1))Nm obeys the standard column Cauchy/product bound, yielding R/q^2>=beta+(1-p)/sqrt(beta)-o(1). Adding first, auxiliary, and mixed contributions is valid even when colours overlap: min of sums dominates sum of component minima.

Thus, for any finite limit r=lim R/q^2,

    r >= max(5/3 + 4/(9 sqrt(3 b)) + beta p^2,
             beta + (1-p)/sqrt(beta)).                   (6)

Under equality stability in Section 3, replace the auxiliary term by C/3=1/(3 sqrt(b)); with uniform first loads replace 5/3 by 2. These explicit envelopes exclude improvement below 5/2 for b<=64/675 in the unrestricted missing-only model; b<=4/25 if efficient capacity is saturated; with uniform first loads the respective cutoffs are b<=64/243 and b<=4/9. These cutoffs follow already from the AA term at p=0; the mixed term can improve them. They are necessary conditions only, not a construction or a resolution of the full 5/2 frontier. Most interesting remaining regime: nonprojective masks of size larger than q^2, and assigning some nonmissing pairs to auxiliary colours as well.

## 6. Status

The exact spectral table, layer transfer, capacity with equality stability, and arbitrary auxiliary rank-cost argument are analytic author-level proofs. Small-field exact checks are in the linked script; not a full Lean formalization. Independent review requested. No new unconditional construction, global coefficient, or original-count increment.
