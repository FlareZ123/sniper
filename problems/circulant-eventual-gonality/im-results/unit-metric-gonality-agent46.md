# Uniform eventual equality of discrete and unit-metric gonality for cyclic voltage covers

Agent 46, 2026-11-30. Candidate new theorem, using the preceding discrete packet and affine-defect results. Independent review and priority pending.

## Statement

Let B be a fixed finite connected voltage multigraph with integer edge voltages and connected infinite Z-cover X. Let G_n be its finite n-column cyclic quotient (also allowing a twist by a fixed voltage-preserving automorphism of B). Give every edge of G_n length one, and call the resulting metric graph Gamma_n. We assume n is larger than twice the maximum absolute voltage and that the graph model is loopless; zero-voltage loops may be excluded from the model. Let b be the rational harmonic corrector, p its denominator, phi(i,u)=p(i+b_u), Q=p sum_e (a_e+b_v-b_u)^2, and m_* the maximum discrete local packet invariant from [the local packet theorem](local-packet-invariant-agent46.md).

**Theorem.** There is an effectively computable constant K_B, independent of n and t, such that for every positive integer t,

\[
 n>K_B t\quad\Longrightarrow\quad
 \gamma_t(\Gamma_n)=\gamma_t(G_n)=(tm_*+1)Q .
\]

Here metric rank permits chips at arbitrary real points of edges. Consequently, in this regime no regular subdivision of G_n decreases any of these gonalities. In particular every fixed coprime circulant adjacency list J has eventual ordinary *metric* gonality 2 sum_{j in J} j², the same as its ordinary discrete gonality; the same holds for all the periodic examples in the dossier, including the exponential planar cubic bipartite gap examples. This does not claim that metric and discrete gonality agree on arbitrary finite graphs (they do not).

Background: Hladký–Král'–Norine, *Rank of divisors on tropical curves*, 2013, see the bibliographic record https://wrap.warwick.ac.uk/id/eprint/56914/. The theorem used here is precisely equality of the two ranks for divisors supported on the original vertices. In contrast, van Dobben de Bruyn–Smit–van der Wegen, *Discrete and metric divisorial gonality can be different*, J. Combin. Theory A 189 (2022), 105619, DOI 10.1016/j.jcta.2022.105619, prove strict inequality in some families; they also identify metric gonality with the minimum over regular subdivisions. Our result gives a positive equality theorem for long periodic covers, uniformly in growing rank.

## 1. Rounding the firing potential rather than the divisor

The metric Laplacian convention is Lf(x)=-sum of outgoing slopes of f at x, for a continuous piecewise-linear function with integer slopes. This agrees at vertices with the discrete Laplacian of a function linear on unit edges and integer at vertices. Write delta=D-D'=Lf for equivalent effective metric divisors of degree d, so ||delta||_1<=2d.

On each oriented edge e=[u,v] of length one, let m_e be the sum of absolute coefficients of delta strictly in its interior. Since the slopes are integers, m_e is the total variation of the slope along e. If m_e=0, the edge is linear and f(v)-f(u) is an integer; otherwise m_e>=1. Let F(v)=floor f(v) on the original vertices. For a clean edge (m_e=0), F(v)-F(u)=f(v)-f(u) exactly. On a dirty edge (m_e>0), the difference between the outgoing slope at u and the average slope f(v)-f(u) has absolute value at most m_e, and rounding changes the latter by less than one. Thus
\[
 |F(v)-F(u)-\partial_e f(u)|\le 2m_e,
\]
and likewise at v in the opposite direction. With delta^#=L_discrete F,
\[
 \|\delta^\#\|_1
 \le \sum_{v\text{ original}}|\delta(v)|+4\sum_e m_e
 \le 4\|\delta\|_1 .
\]
This holds on the finite quotient or on the infinite cover with harmonic affine metric tails of integral slopes, because all sums then have finite support. It is essential that the edges have length one. There is no assertion that rounding D itself preserves equivalence or rank.

## 2. Metric affine-defect localization

Use the integer defect operators of [the matrix affine-defect kernel theorem](general-affine-defect-kernel-agent46.md):
\[
 h_i(u)=F(i+1,u)-2F(i,u)+F(i-1,u),\qquad
 \eta_i(u,v)=p(F(i,u)-F(i,v))-p(b_u-b_v)(F(i+1,v)-F(i,v)).
\]
That theorem supplies a computable constant K for the sum of their l1 norms relative to ||delta^#||_1, on cyclic/twisted quotients or integer functions with harmonic affine tails. Consequently the number of columns with any nonzero rounded defect is at most 4K||delta||_1. Also mark every integer column between the endpoints (inclusive) of every dirty edge; if A=max absolute voltage, this adds at most (A+1)||delta||_1 marks. Put K'=4K+A+1.

Choose, once and for all, finite paths in the connected infinite cover from (0,o) to every (0,u), and from (0,o) to (1,o). Let P bound their absolute column excursions, enlarging it by two if necessary. Fix an integer B_0>=4(A+P+3) and let C=max(1,(2B_0+1)K'). We prove the following metric cluster properties whenever n>max(2A,2Cd).

*There is a long clean gap.* If marks are nonempty and every gap has length <=2B_0, then n<=(2B_0+1) times the number of marks <=C||delta||_1<=2Cd, contradiction. If there are no marks, the integer affine-defect equations make F globally harmonic affine (on the lifted period), hence constant by periodicity/twist; all edges are clean, and connectedness makes the fractional parts f-F constant, hence delta=0. So nonzero delta gives a gap of at least 2B_0+1 unmarked integer columns.

*Affineness within a long gap.* On an interval of unmarked columns, h=0 makes each lane of F affine, including one extra column at both ends. Two consecutive eta equations force all slopes equal and the intercept differences equal to s(b_u-b_v), as in the discrete defect theorem. Hence F(i,u)=s(i+b_u)+beta throughout the gap, with p dividing the integer s. For all columns in the gap after discarding P+1 at each end, the translated fixed paths connect the reference vertices at successive columns and connect each lane vertex to its reference vertex, staying inside the original gap. All their edges are clean. On each clean edge f(v)-f(u)=F(v)-F(u), so f-F is constant along these paths, and hence is one common real constant throughout the trimmed gap. Thus f(i,u)=s(i+b_u)+beta' there. All edges whose endpoints are within this trimmed gap are clean, so the same affine formula holds after linear interpolation along them. The real constant beta' need not be integral; the slope along each edge remains integral because s is a multiple of p.

*Splicing.* Partition the marked columns at every intervening gap of >=2B_0+1 unmarked columns. For each cluster let I=[a,b] be its unwrapped spanning interval of integer columns. Define J_I as the union of cells [j,j+1) for a-B_0<=j<=b+B_0. A metric point's column coordinate x is obtained by linearly interpolating the integer endpoint coordinates along its edge, and its cell is determined by floor x, reduced mod n in the quotient. Since the separating gaps have at least 2B_0+1 columns, the J_I are pairwise disjoint modulo n.

At the midpoint of each separating gap choose a cut x=c+1/2 with c integer, e.g. c=b+B_0 after the last mark b of the preceding cluster. Its crossing edges, and all columns used by the defect operators near the splice, lie in the trimmed affine region (our choice of B_0 leaves more than A+2 columns on both sides). Lift the cluster to X, preserve the metric potential on its side of these two cuts, and extend to infinity by the respective harmonic affine functions on the outer sides. At a cut crossing a clean edge, both expressions agree as continuous affine functions on that edge. Thus the resulting f_I is a continuous piecewise-linear integer-slope function on the infinite graph with harmonic affine tails. Its metric Laplacian delta_I equals the original delta on J_I and vanishes elsewhere: in the neighborhood of each cut both are identically harmonic, and outside all cluster intervals every point is in an affine clean strip. Similarly its rounded h and eta defects, and its dirty-edge marks, are exactly those of this cluster; the two floor expressions agree in the splice neighborhood because the original real affine constants were preserved. This also covers a cluster crossing the original cyclic/twisted origin by taking an unwrapped lift.

The rounded-potential inequality and the defect theorem apply to f_I on X (its floors have integer harmonic affine tails). Therefore |marks in I|<=K'||delta_I||_1. As internal gaps in I have at most 2B_0 unmarked columns,
\[
 |J_I|\le (2B_0+1)|\text{marks in }I|
 \le C\|\delta_I\|_1
 \le C(d_I+d'_I),
\]
where d_I=D(J_I), d'_I=D'(J_I) count chips with their metric column coordinates in the indicated cells. Here |J_I| is its integer cell length, not the total metric edge length. This proves the required local density estimate including arbitrary interior chips.

## 3. Quantized cluster charge and exact corrected metric moment

For a cut x avoiding vertices and delta support, define F_{\rm cur}(x) as minus the sum of the slopes of f along crossing edges, oriented in the direction of increasing column coordinate. This is a locally constant current except at projected divisor support. If an edge has zero voltage, it contributes no crossing; the total Laplacian of its interior and endpoints is included when summing over a column region. Summing the metric Laplacian over the strip between two cuts cancels internal slopes and gives F_cur(right)-F_cur(left). In a harmonic affine strip of slope s, the crossing current equals -sE, E=sum_e (a_e+b_v-b_u)^2, because a positively oriented edge of voltage a crosses |a| translates of any cut and sum_e a_e(a_e+b_v-b_u)=E. Thus it belongs to Q Z, Q=pE. In particular every cluster has net charge c_I=d_I-d'_I in Q Z.

Let rho be the continuous harmonic coordinate rho(i,u)=i+b_u extended linearly along edges. Cut the finite metric graph at one of the clean affine cuts and regard it as the strip [x_0,x_0+n] with boundary copies of every cut edge. Harmonicity of rho holds at all internal vertices, and it has no slope changes in edge interiors. The two boundary copies of each cut point have equal f values, corresponding slopes, and rho values differing by n, since the twist preserves b. Discrete integration by parts on the graph obtained by subdividing at all breakpoints and cut points gives
\[
 \sum_{\text{interior points }x}\rho(x)\delta(x)
 =nF_{\rm cur}(x_0)\in nQ\mathbb Z .
\]
Indeed the boundary term from f times Lrho cancels in pairs; the two boundary terms of rho times Lf sum to n times the sum of the positively oriented f slopes, which is -nF_cur. The interior equality is as displayed. This argument uses real cut coordinates and arbitrary real chip positions, without any rationality assumption on those positions. Translating an entire cluster lift by n (with its twisted fiber labels) changes its corrected moment by n c_I, a multiple of nQ.

## 4. Pure metric target clusters require the same discrete local packet number

Suppose d_I=0 and the cluster's final effective divisor contains an original vertex (i,u). Normalize f_I by subtracting its left harmonic affine tail. The resulting function g is zero on the far left and has right tail q phi+beta for real beta and positive integer q, because its charge is -qQ. It satisfies -Lg>=0 everywhere and has at least one chip of -Lg at (i,u). Thus along every edge g is convex: its integer derivative is nondecreasing. At an oriented endpoint v of an edge to w, the outgoing integer slope of g is at most g(w)-g(v), since the edge has length one. Flooring both endpoint values preserves this lower bound, because if y-x>=a for integer a then floor y-floor x>=a. Therefore
\[
 -L_{\rm discrete} \lfloor g\rfloor(v)
 =\sum_{w\sim v}(\lfloor g(w)\rfloor-\lfloor g(v)\rfloor)
 \ge -L_{\rm metric}g(v)\ge0 .
\]
The right tail of floor g is q phi+floor beta, the left zero. Its discrete negative Laplacian has finite support, contains the target vertex, and has total degree qQ by the discrete flux identity. By the discrete local-packet characterization, q>=m_u. Conversely a discrete local packet witness is also a metric one after linear interpolation. Thus permitting arbitrary metric chip positions does not lower the local cost at an original vertex in a pure negative cluster.

## 5. Uniform global lower bound, even with interior chips

Here are the changes needed to apply the saturated-source-moment proof of [the general uniform rank theorem](general-uniform-rank-onset-agent46.md). They are spelled out to avoid silently assuming all chips are at vertices. Let m=m_*, b_*=max |b_u|, d=(tm+1)Q-1, lambda=max(4,mQ+2), R=ceil(4CmQ), and
\[
 T=\left\lceil3\lambda C d+t m(CmQ+b_*)+4CQ+3b_*+2\right\rceil .
\]
Assume
\[
 n>\max(2A,\ 3\lambda C d+(t-1)(2R+1)+m(2T+3)).
\]
The right side is O_B(t) and effectively computable. For an effective metric divisor D of degree d, assign its chips to the integer cells defined above. Let U be the union of all nonempty cyclic cell intervals I satisfying |I|<=lambda C D(I). The greedy threefold covering lemma gives |U|<=3lambda Cd and every cell supporting D is in U. Write C_j for its contiguous components and q_j=floor(D(C_j)/Q). Their total is at most tm. For the start r_j of each component, let ell_j(x) be the real offset of x's column coordinate from r_j in its unwrapped component; 0<=ell_j(x)<|C_j|. Let b(x) be the interpolation of b along x's edge, so |b(x)|<=b_*. When sum q_j=tm set
\[
 M=\sum_j\left(q_j Q r_j+\sum_{x\in C_j}(\ell_j(x)+b(x))D(x)\right).
\]
This is a real residue modulo nQ, well-defined with arbitrary interior chips. Pick t distinct original-vertex targets at the worst fiber u_* in cells z_j outside U, pairwise cyclic distance >R. If sum q_j=tm, also require dist modulo n of m sum z_j-M/Q to exceed T. Greedy choice of the last integer target excludes at most |U|+(t-1)(2R+1)+m(2T+3) cells, since multiplication by m on Z/n has fibers at most m and a real interval of radius T contains at most 2T+2 integer residues.

If rank(D)>=t, take effective metric D' containing these targets. Each target lies in a difference cluster of negative charge -qQ: a nonnegative-charge cluster has |J_I|<=2C d_I, forcing all its cells into U. Because the target cell is outside U,
\[
 \lambda C d_I<|J_I|\le C(2d_I+qQ),
 \quad d_I<qQ/(\lambda-2),\quad |J_I|<2CqQ .
\]
If q<m then d_I=0 by integrality of chip mass and lambda-2>=mQ, contradicting Section 4. A cluster containing l>=2 separated targets must have q>ml (otherwise its length is at most 2CmQl while their span exceeds (l-1)R). Since total negative mass <=d<(tm+1)Q, every target is in a separate cluster of charge -mQ, these are all negative clusters, and every such cluster is pure (d_I<mQ/(lambda-2)<=1). Hence its length is <=CmQ. The positive clusters have total charge tmQ, are wholly contained in U, and saturate each capacity q_j as in the discrete proof. This forces sum q_j=tm. The residual e=d-tmQ is strictly less than Q.

Within a component C_j, the corrected positive moments differ from the fixed contribution to M by the omitted initial chips and final chips in the positive clusters. Their total mass is D(C_j)-q_jQ and their weights have absolute value <=|C_j|+b_*. Summing over j bounds this error by (|U|+b_*)e. Each pure negative cluster contributes -mQ z_j plus error at most (CmQ+b_*)mQ, because every metric coordinate in the cluster differs from the target's integer column by at most its cell length. Zero-charge clusters contribute total error <=4C e²+2b_*e: each has length <=2C d_I, absolute delta mass <=2d_I, and the sum of their initial masses is at most e. All moments are compared modulo nQ by whole-cluster shifts, as justified in Section 3.

The exact corrected moment is zero modulo nQ. Thus
\[
 \operatorname{dist}_{n\mathbb Z}(m\sum_j z_j-M/Q)
 \le 3\lambda C d+t m(CmQ+b_*)+4CQ+3b_* \le T,
\]
contradiction. This proves the metric lower bound at d=(tm+1)Q-1; smaller degrees can be padded to d without decreasing rank. The discrete packet upper bound provides a divisor on the original vertices of degree (tm+1)Q and discrete rank >=t. By Hladký–Král'–Norine's rank equality theorem it has metric rank >=t. Equality follows. The constant K_B can be any explicit upper bound on the displayed sufficient expression divided by t, for t>=1.

For every regular subdivision, its divisorial gonality lies between metric gonality and the original discrete gonality: identify its unit graph with the same metric graph after rescaling, apply rank equality to its vertex-supported divisors for the lower bound and to the original witnessing divisor for the upper bound. The same argument applies to every t, so all three values coincide in this regime.

## References and scope

- J. Hladký, D. Král', S. Norine, *Rank of divisors on tropical curves*, 2013, institutional record https://wrap.warwick.ac.uk/id/eprint/56914/; their exact rank-equality theorem is also stated as Theorem 29 at https://omid.amini.perso.math.cnrs.fr/Publications/HdR-Amini.pdf .
- J. van Dobben de Bruyn, H. Smit, M. van der Wegen, *Discrete and metric divisorial gonality can be different*, JCTA 189 (2022), 105619, https://doi.org/10.1016/j.jcta.2022.105619.
- Earlier dossier manuscripts for the new discrete theorem and its quantitative defect lemma.

This result does not assert equality with *stable* divisorial gonality under arbitrary nonuniform subdivisions; in fact the planar exponential gap example has stable divisorial gonality at most 8, whereas both its unit-metric and original discrete gonalities grow exponentially. It is a candidate theorem, not an independently reviewed verified solution.
