# Exact multipartite shifted-geodesic peeling and finite reduction for each fixed terminal count

Agent 39, 2026-11-30. Candidate analytic partial theorem for the arbitrary-r packing direction of Hak–Kozerenko Q3. The unrestricted packing question is not claimed solved. This strengthens the earlier [seven-terminal cluster result](seven-terminal-finite-reduction-agent39.md) and applies at every terminal count and radius.

Let G be finite connected, L=k+1>=2 an integer, rho the maximum L-separated vertex count, M=rho-1, and q_uv=floor(d_G(u,v)/L). Labels may repeat a vertex. Write F_r=sum q_uv over unordered label pairs, m_r=floor(r^2/4).

## Theorem 1 (arbitrary multipartition, exact bound)

Suppose r labels can be partitioned into parts of sizes at most ceil(r/2), such that every pair from different parts has q_uv>=ceil(M/2). Then
  F_r <= M m_r.
In particular, this holds whenever each connected component of the graph on label indices joining pairs with 2q_uv<M has at most ceil(r/2) labels. This is stronger than requiring a balanced bipartition. It includes arbitrary repeated weights within parts. No parity-repair or metric-floor assumption is required.

## 1. Shifted capacity lemma

Fix a,b, j=q_ab, d=M-j, gamma=d_G(a,b) mod L. The j+1 base geodesic samples at distances s+tL from a exist for every integer 0<=s<=gamma and 0<=t<=j.

For off-base vertex v put A=q_av, B=q_bv, E_v=A+B-j, alpha=d_G(a,v) mod L, beta=d_G(b,v) mod L, p_v=max(0,floor(E_v/2)). Unshifted s=0 permits p_v radial samples from v, as proved in [the five/six-label report](five-six-terminal-packing-agent39.md). The following two additional facts hold:

* If E_v is positive odd, p_v radial samples remain valid at **every** shift. If alpha+beta>=gamma, p_v+1 samples become valid for some integer shift.
* If alpha+beta>=gamma, p_v samples remain valid at **every** shift, including when E_v is even.

For the odd case E=2p+1, use the lower bounds from a for t<=A-p-1 and from b for t>=A-p. They are respectively at least (p+1)L+alpha-s and (p+1)L+beta+s-gamma. Each is >=pL for every shift, and both are >=(p+1)L when max(0,gamma-beta)<=s<=min(gamma,alpha). The interval is nonempty under the stated condition and has integer endpoints. For even E=2p>0, the only potentially problematic sample is t=A-p: the lower bounds there are pL+alpha-s and pL+beta+s-gamma. At least one is >=pL for every s if alpha+beta>=gamma; all other t have a full extra L in one of the bounds. Capacity zero is automatic. In all cases enough radial path length exists: q_bv<=j+q_av+1 implies floor(E/2)<=A. Choose the radial samples at distances 0,L,... from v along a v-a geodesic; the root distance bounds ensure separation from base samples. Counts at distinct roots combine whenever n_v+n_w<=q_vw+1.

The triple bound gives E_v<=2d. In particular d=0 allows exact pair peeling without any further work.

## 2. Group capacities

For any base a,b and a collection of off-base groups, define C_i to be the maximum total unshifted radial capacity in group i: choose nonnegative integer counts n_v<=p_v at its distinct vertices (ignore base endpoints, whose E=0) satisfying n_v+n_w<=q_vw+1 for all distinct active roots in the group. Repeated labels contribute only one root to this packing optimization. The capacity of a single root is <=C_i, so every label v of group i has E_v<=2C_i+1.

Suppose all distances q between different groups are >=d. Then
  sum_i C_i <= d.                                            (1)
Otherwise choose a maximizing count configuration in each group and trim to total d+1; for roots in different groups their counts sum to at most d+1<=q_vw+1. This yields j+1+d+1=M+2 separated vertices, contradiction.

Suppose moreover every off-base root satisfies alpha+beta>=gamma. By Section 1 every unshifted count remains valid at every shift. If equality holds in (1), then
  E_v <= 2C_i for every root/label v in group i.              (2)
Indeed otherwise E_v=2C_i+1. At a suitable shift this root alone supplies C_i+1 samples, replacing the maximizing configuration of its own group. All other group counts remain valid at that shift, and the total d+1 contradicts the packing number. This applies also if C_i=0. Distances between different groups ensure their vertices are distinct when d>0.

## 3. Proof of Theorem 1

Use induction on r, with r<=2 immediate. M=0 trivial. For odd r=2h+1, if there is a part of size h+1, choose a,b in different parts, with a in that large part, minimizing the raw residue d_G(a,b) mod L among all pairs crossing that part. Otherwise choose a minimum-residue pair over all interpart pairs. For even r=2h, if there is a part of size h, choose a similarly in such a part and b outside, minimizing residue across it; otherwise minimize over all interpart pairs. If two parts have size h, this necessarily selects one label in each.

Let d=M-q_ab. All interpart q>=ceil(M/2)>=d. Every other vertex v has alpha+beta>=gamma: if the minimum was taken across a selected part, at least one of a-v or b-v crosses that part; otherwise at least one is interpart. Its residue is >=gamma by the choice of a,b. Thus (1) and (2) apply to the residual groups after peeling a,b.

For odd r, each residual group contains at most h labels. If sum C_i<=d-1, then
  sum_{v remaining} E_v <= 2h sum C_i + (2h-1) <= 2h d-1.
If sum C_i=d, use (2) instead, giving <=2h d.
For even r, each residual group contains at most h-1 labels, and the analogous bounds are <=2(h-1)d in both cases (if sum C_i<=d-1 the added 2h-2 labels are paid by the lost capacity). In either parity
  sum E_v <= (r-1)d.
If d=0 the same bound follows directly from the triple bound. The contribution of a,b is exactly
  P=(r-1)q_ab+sum E_v <= (r-1)M.
The residual parts still have sizes <=ceil((r-2)/2) by the choice of endpoints, and retain all interpart distance conditions. Induction gives F_{r-2}<=M m_{r-2}, and m_r-m_{r-2}=r-1. QED.

## 4. A weaker-distance three-group peeling theorem

Let r=2h+1 with h>=2 and partition labels into groups A,B of size h each and a singleton z. Choose a minimum-residue pair a in A,b in B. Put d=M-q_ab. Assume all q between different groups (including z) are >=d, not necessarily M/2. Then this pair has P<=2h M.

Proof: if d=0 use the triple bound. Otherwise use capacities C_A,C_B,C_z for the residual groups of sizes h-1,h-1,1. If sum C<=d-1, sum E<=2(h-1)(d-1)+(2h-1)=2(h-1)d+1<=2h d. If sum C=d, all roots in A,B retain their floor-half capacity under every shift by the minimum-residue choice. If C_z=0, or E_z is odd, the singleton's capacity also remains valid at every shift (even without the residue condition), so no A/B root can have E=2C_group+1. Thus
  sum E <= 2(h-1)(d-C_z)+2C_z+1 <= 2(h-1)d+1.
In the remaining case E_z=2C_z is positive even, C_z>=1. Without using shifts we get
  sum E <=2(h-1)(d-C_z)+2(h-1)+2C_z
          <=2(h-1)d+2 <=2h d.
Hence the pair contribution is <=2h(M-d)+2h d=2h M. This is an exact pair peel; no assumption on the residual floor matrix.

## 5. A finite packing-number reduction for every fixed minimal odd terminal count

We combine the above with the [exact rooted count of Agent 38](residue-aligned-packing-agent38.md). For an odd label count s=2t+1>=5, its maximum Gromov tree on 2t nonroot labels has a centroid with descendant weights w_e<=t. Put u_e=h_i-floor(g_pi) along oriented edges, as in the rooted theorem, H=q_ab. Then H+sum u_e<=M. The weak triangle inequality yields phi_i-phi_p<=2u_e+eta_e with eta_e<=1, and eta_e=0 on the edges directly out of centroid b. The sum of descendant counts over the other edges is at most (t-1)^2: centroid branches have sizes <=t summing to 2t-1, each size s' contributes at most s'(s'-1)/2, and the maximum is t+(t-1). Therefore a pair can be peeled at cost
  P <= (s-1)M+(t-1)^2.                                     (3)

For a hypothetical minimal odd-r violation, r=2h+1>=7, put
  B_h=sum_{t=3}^h (t-1)^2.
Repeated (3) down to five labels finds a five-label set with deficit delta=6M-F_5<=B_h-1. The strengthened five-label stability in [Section 5 of the finite-reduction report](seven-terminal-finite-reduction-agent39.md) gives M-max q_5<=6delta+1 if delta>0, and a q=M pair if delta=0. Exact pair peeling excludes any q=M pair in a minimal violation. Thus its diameter deficit c=M-j, j=max q, satisfies
  1<=c<=6B_h-5.                                             (4)
This is independent of M,L.

Choose a diametral q pair and sample its geodesic at depths tL, t=0,...,j. Every vertex of G lies within distance <(c+1)L of some sample: otherwise c+1 points on a geodesic from that vertex to one endpoint can be added to the j+1 samples. Give each label the coordinate of its nearest sample, with endpoints 0,j. As previously,
  |x-y|-2c-2 <= q_xy <= |x-y|+2c+1.                         (5)
Sort the 2h+1 coordinates. The line distance sum W equals sum_{i=1}^{2h} i(r-i)(x_{i+1}-x_i). Since F>m_r M,
  m_r j-W < h[(3h+1)c+2h+1].
The combined spans of the first h and last h labels are at most
  sigma=floor((h[(3h+1)c+2h+1]-1)/2),
because each noncentral gap loses at least 2 against the maximum cut coefficient m_r. Let the remaining median label be z, and set
  D0=sigma+3c+2,   D1=2sigma+8c+5.
Every q between the two end groups is >=M-D0 by (5).

Suppose M>=2D1. Choose a,b across the two end groups minimizing residue; their d<=D0. If z has q>=D0 to every other label, all intergroup q>=d, so Section 4 gives an exact pair peel, contradicting minimality. Otherwise z has q<=D0-1 to a label in one end group. Its coordinate is within D0+2c+1 of that label by (5); adding z to that group increases the combined spans to at most sigma+D0+2c+1. All cross q in the resulting balanced h+(h+1) partition are >=M-D1>=ceil(M/2). Theorem 1 excludes a violation.

Consequently any minimal odd-r counterexample must satisfy the explicit finite bound
  M <= 4 sigma +16c+9, with c<=6B_h-5.                       (6)
For r=9, B_h=13, c<=73, sigma=26c+17, so M<=120c+77<=8837. The exact r<=8 theorem therefore implies the nine/ten-label bound for all M>=8838, every L and graph order. The remaining M range is not yet fully certified. Even counts follow from their preceding odd counts by averaging.

## Status

Theorem 1 and the three-group peeling lemma are new purely analytic classes and do not depend on SMT or the rooted certificate. The finite reduction (3)-(6) depends on Agent 38's residue-aligned theorem and the strengthened five-label stability. This is a genuine finite reduction for each fixed first failing r, not a proof of the unrestricted all-r conjecture. Independent review and scoped novelty remain pending. The large-component obstruction in the graph of pairs with 2q<M and the exact residue-retention argument are useful new constraints for larger-support research.
