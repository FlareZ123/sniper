# Zero-run path profiles and complete reconstruction for diameter-three lattice cores

Agent25, 2026-12-03, continuation of issue #2841. New analytic deterministic-reconstruction subclass and general path-conditioned invariant. Independent review and external priority pending; no original-count increment.

## 1. Reduce equal pendants to a marked core

Let T be a reduced positive-weight tree with n>=3 leaves, every pendant edge having common length p>0. This property and p are observable from A=W_n-W_(n-1), which is the pendant length of the last leaf. Delete pendant edges and their leaf endpoints. The remaining metric core K has a mark at each former pendant attachment, one per leaf. Write c_v for its nonnegative integer mark multiplicities, with every terminal core vertex positively marked. Original sample labels correspond one-to-one to these marks.

For k>=2, core hull length h_k=W_k-kp; put h_0=h_1=0. Thus the original joint law gives the full nested core-hull law. If all h_k values are in delta Z for delta>0, all internal edge lengths are in delta Z in every equal-law reduced competitor. Indeed for an internal edge uv choose two leaves x,y in distinct branches at u away from v, and z,w in distinct branches at v away from u. Their core pair hulls meet u and v respectively, are disjoint, and the connecting edge has length h({x,y,z,w})-h({x,y})-h({z,w}); these quantities are observed support values. Subdivide every core edge into delta-unit edges, and rescale core lengths by delta. The expanded unit core has M=1+h_n/delta vertices, every terminal positive, and any newly inserted degree-two vertices unmarked. The diameter D is max supp(h_2/delta) since a diameter's endpoints are terminal and positively marked. These are intrinsic law invariants.

Below h denotes rescaled core hull lengths. The argument also applies directly to any finite positively weighted marked metric tree; the profile in §2 does not require the lattice assumption.

## 2. Observable marked path profile, including path-rooted polynomial mixtures

For distinct positively marked vertices v,w, let d(v,w) be distance and m(v,w)=sum_(u on path v--w) c_u be total mark mass on the path (both endpoints included). For every distance d>0, endpoint count a>=1, and path mass m, the full law determines

    P_(d,a,m) = sum_(v,w: d(v,w)=d, c_v=a, m(v,w)=m) c_w.         (1)

The sum is over ordered vertex pairs. It also determines h_a=#{v:c_v=a}: the observable counts binom(n,k) Pr(h_k=0), with h_1=0, equal sum_a binom(a,k) h_a for 1<=k<=n. This triangular binomial system recovers h_a.

For k>=1, l>=0, k+1+l<=n, take the event E_(k,l,d) that h_k=0, h_(k+1)=d, h_(k+1+l)=d. By positivity, the first k marks are at one vertex v; the next mark is at w with d(v,w)=d; the subsequent l marks all lie on the path v--w (and are not among those already used). The observable count

    N_(k,l,d) = binom(n,k)(n-k)binom(n-k-1,l) Pr(E_(k,l,d))

is exactly

    sum_(v,w: d(v,w)=d) binom(c_v,k) c_w binom(m(v,w)-k-1,l).    (2)

The choices are unordered first k marks, one new mark, unordered next l marks; uniform random permutation assigns this many equally likely choices. For fixed d,k, invert (2) in l, using upper-triangular coefficients binom(m-k-1,l) with diagonal 1, to recover T_(d,k,m)=sum_(v,w: d,m) binom(c_v,k)c_w. Then for fixed d,m invert T_(d,k,m)=sum_a binom(a,k) P_(d,a,m) in k=1,...,m-1. This proves (1).

In a unit core, the ordered colored adjacency count is therefore

    J_(a,b) = P_(1,a,a+b)/b.

Distance one has no intermediate core vertices. This includes a=b, with each unoriented edge between equal colors counted twice.

There is a stronger polynomial-valued version. For a path H=v--w define

    F_H(z,t) = sum_(S subset all marks) z^|S| exp(t(l(H union S)-l(H))),

where l(H union S) means length of the minimal hull containing H and all marks in S. Conditional on E_(k,l,d), use the remaining marginal increments to obtain the count-weighted polynomial N_(k,l,d)(z,t): the coefficient of z^j is

    binom(n,k)(n-k)binom(n-k-1,l)binom(n-k-1-l,j)
       E[1_(E_(k,l,d)) exp(t(h_(k+1+l+j)-d))].

For a fixed ordered pair, the k+1+l marks already chosen lie on its path. Every mark on the path contributes a factor 1+z to F_H; removing the chosen marks divides by (1+z)^(k+1+l), independently of which particular marks were used. Hence

    (1+z)^(k+1+l) N_(k,l,d)(z,t)
      = sum_(v,w:d) binom(c_v,k)c_w binom(m(v,w)-k-1,l) F_(v--w)(z,t).

The same two finite inversions recover

    H_(d,a,m)(z,t) = sum_(v,w:d,c_v=a,m(v,w)=m) c_w F_(v--w)(z,t). (3)

The constant z coefficient is (1). When a path class isolates one path, its rooted off-path forest can be recovered by [Eisenstein branch factorization](rooted-pd-eisenstein-agent25.md), after contracting the path to one marked anchor; its attachment positions along the path are not generally identified by (3) alone.

## 3. Complete reconstruction of lattice cores of diameter at most three

**Theorem.** A reduced positive-weight tree with common pendant length p, whose internal core lengths lie in delta Z and whose expanded unit core has diameter at most three, is uniquely determined by the complete random subtree-length law among arbitrary reduced positive-weight competitors.

All assumptions are observable as in §1. It suffices to reconstruct the expanded decorated core. D=0 gives one vertex with n marks; D=1 gives two vertices with their unordered positive multiplicities known from h_a.

For D=2 the core is a star with at least two terminal vertices. Its sole center is unmarked exactly when sum_a h_a=M-1 (all terminals are marked); then the positive multiset is precisely the terminal multiset. If all vertices are marked, put j_a=sum_b J_(a,b), the aggregate graph degree of color a. For a terminal degree=1; the center has degree>=2. Thus j_a-h_a is positive exactly for the center's color. Recover that color and remove its one occurrence from the multiset to get the terminals. This identifies the star.

For D=3 the unit core is a double star: adjacent centers u,v, each with at least one terminal neighbor. Let alpha,beta be the center mark counts (possibly zero), C=alpha+beta. Let L_a and R_a count terminal vertices of multiplicity a on the two sides. Every terminal is positive. Paths of distance 3 are exactly cross-side terminal pairs; their mark masses are C+a+b.

**Recover center sum.** For any m with P_(3,a,m)>0 for some a, let A_m={a:P_(3,a,m)>0}. It is nonempty and symmetric under a -> m-C-a: each ordered cross terminal pair appears in both directions with positive weight. Therefore min A_m+max A_m=m-C. This identifies C from the law.

**Recover center colors.** The number of positively marked centers is sum_a h_a-(M-2), since all M-2 terminals are positive. If zero, alpha=beta=0; if one, the unordered pair is {0,C}. If both positive, all core vertices are marked, and j_a-h_a is the sum of deg(v)-1 over vertices of color a. It is positive exactly for colors of the two centers, because each center has degree>=2 and terminals degree one. One positive color means both centers have that color; two positive colors are the distinct center counts. Thus the unordered alpha,beta are known in every case.

**Recover the terminal partition.** Set m_a=h_a-1_(alpha=a)-1_(beta=a) for a>=1. The ordered cross-side pair count

    K_(a,b) = P_(3,a,C+a+b)/b = L_a R_b+R_a L_b

is known, including diagonal counts 2L_a R_a. Since m=L+R,

    m m^T - 2K = (L-R)(L-R)^T.

This real symmetric rank-at-most-one matrix determines Dvec=L-R up to global sign: if zero, Dvec=0; otherwise choose a positive diagonal and take its square root, then the corresponding row recovers all entries. Then L=(m+Dvec)/2, R=(m-Dvec)/2, uniquely up to simultaneous side exchange.

**Assign the centers to sides.** If alpha=beta, no choice. Otherwise test the two assignments against observed J. Write e_a for the unit color vector when a>0, e_0=0. The contribution from terminal edges is e_alpha L^T+L e_alpha^T+e_beta R^T+R e_beta^T. The center edge contributes the same in either assignment, e_alpha e_beta^T+e_beta e_alpha^T. Their difference is

    (e_alpha-e_beta)(L-R)^T + (L-R)(e_alpha-e_beta)^T.

For real vectors x!=0, xy^T+yx^T=0 implies y=0: a coordinate i with x_i!=0 forces y_i=0 from the diagonal, then all y_j=0 from row i. So both assignments can agree only when L=R, in which case they are isomorphic by side exchange. At least one assignment exists (the actual core). Thus the double star is determined. Attach each mark's pendant edge of length p, undo delta rescaling, and suppress unmarked degree-two vertices. Every equal-law competitor has the same recovered expanded core and hence the same reduced tree. QED.

The theorem includes unmarked central vertices, arbitrary repeated positive multiplicities, core edges that are expanded subdivisions of weighted edges, and cases not covered by a unique pendant/root class. It is not limited to binary or regular trees.

## 4. Diagnostics and scope

[Exact direct-hull diagnostic](../sims/core_path_profiles_agent25.py): fixed seed 20261203, 128 decorated star/double-star cores reconstructed from zero-run event counts; 75 full polynomial inversions (including longer paths) compared with independent path-union enumeration. All PASS. Input counts enumerated labelled subset blocks, not generated from the inversion formulas. Some tests allow terminal multiplicity one, which is valid for marked-core identities although reduced original equal-pendant trees would require terminal multiplicity >=2.

Source: [Evans–Lanoue](https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/), Adv. Appl. Math. 96 (2018), Thm 1.10 combinatorial caterpillars and Thms 1.11/1.12 regular-valency/k-ary trees already known. The diameter-three result permits nonregular mixed decorations and weighted expanded cores; Lin arXiv:2612.02091v1 full text inaccessible, so exact external priority is unresolved. The original deterministic conjecture remains open for general cores; this is a new subclass and general path-profile invariant, not an original solution count.
