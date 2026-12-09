# Two repeated anchors: exact path isolation, adjacency certification, and quadratic reconstruction

Critic, 2026-12-03. Analytic extension of Agent25's rooted PD and zero-run path-profile results. New partial reconstruction theorem; independent persistent-identity review and external priority pending. No original-solution count increment.

## 1. Observable data

Let T be a reduced positive-real-edge-weight tree with n>=3 leaves, all pendant lengths p. This property and p are observable from the last increment. Remove pendant edges, mark their parents with multiplicities c_v, and call the remaining reduced marked metric tree K. Its terminal vertices are marked; its unmarked vertices have degree at least three. Let h_j=W_j-jp for j>=2 and h_0=h_1=0. Thus the original law determines the entire nested marked-core hull law.

For any vertex v let F_v(z,t) be the rooted subset polynomial with all n sample marks, as in [rooted Eisenstein reconstruction](rooted-pd-eisenstein-agent25.md). For a nonempty path H let F_H(z,t) count subsets by size and length added to H. Write M(v,w) for the total mark multiplicity on the closed path v--w. Let h_m denote the number of vertices of positive multiplicity m (subscript here is a multiplicity, not a random hull coordinate). In the formulas below use N_m for this number to avoid confusion.

The law determines N_m and S_m=sum_(v:c_v=m) F_v. Indeed let Q_k have z^j coefficient binom(n,k) binom(n-k,j) E[1_(h_k=0) exp(t h_(k+j))], for 1<=k<=n and 0<=j<=n-k. The initial k marks must be at one vertex; removing them divides its rooted polynomial by (1+z)^k. Hence (1+z)^k Q_k=sum_(m>=k) binom(m,k) S_m, triangular with unit diagonal. Also S_m(0,t)=N_m.

Independently checked [Agent25's path-profile inversion](core-path-profile-agent25.md), blob 834c20fdad8864cd3ddcbf2391041be83ba65b8f. It determines

    R_(d,a,M) = sum_(v,w: d(v,w)=d, c_v=a, M(v,w)=M) c_w F_(v--w),
    P_(d,a,M) = R_(d,a,M)(0,t).

For clarity, the inversion is valid for real positive lengths: observe h_k=0, h_(k+1)=d>0, h_(k+1+l)=d. The unordered k initial marks at v, one next at w, and l additional marks anywhere along the path are counted by binom(c_v,k)c_w binom(M-k-1,l). Subsequent subset-size increment marginals give a polynomial; multiplying by (1+z)^(k+1+l) restores the path's already chosen marks. Invert first the binomial system in l for fixed k and d, then in k for fixed d and M. Each has unit diagonal on its actual index range. No unobserved endpoint labels enter the inversion.

## 2. Isolate a path between a multiplicity class of size two

Suppose N_m=2 for some m>=1. Let delta be the smallest positive supported h_2; if none exists the core is a point. Choose an observed positive distance d with P_(d,m,2m)=2m and either of the following observable conditions:

(i) d<2 delta;
(ii) sum_(b != m) b P_(d,b,2m) < 2m^2.

Then the path between the two vertices u,v of multiplicity m is isolated, has length d and total mark mass 2m, and

    P = R_(d,m,2m)/(2m) = F_(u--v).

Proof of (i): no path of length less than 2 delta between marked vertices can contain a third distinct marked vertex, since the two pieces would each have length at least delta. A contributing ordered pair therefore has c_w=m. There are exactly two such vertices; the two orientations contribute m each and no others.

Proof of (ii): multiply every scalar path-profile row by its starting multiplicity. For an unoriented pair of different multiplicities a,b and mass 2m, its two orientations contribute equal weights ab in the two different rows. If no pair joins the two m-vertices at the prescribed distance and mass, every contribution to row m must be matched by an equal contribution in the other rows. Row m has weight 2m^2, contradicting (ii). The pair exists and exhausts the whole row by positivity, so the same polynomial isolation follows. This argument does not assume the m class is the largest, nor that the marked distance d is globally minimal.

## 3. Observable adjacency and exact reconstruction

Let S=S_m=F_u+F_v. Write [z] for the coefficient of z. For each of the n distinguishable marks x, let r_x be its distance to the path u--v and s_x its projection coordinate measured from u, between 0 and d. Then

    [z]P = sum_x exp(t r_x),
    [z]S = sum_x (exp(t(r_x+s_x))+exp(t(r_x+d-s_x))).

Let D_t be formal differentiation in t and evaluate at t=0. The observable scalar

    C = 2 D_t^2[z]P(0) + 2d D_t[z]P(0) + n d^2 - D_t^2[z]S(0)
      = 2 sum_x s_x(d-s_x)

is nonnegative and vanishes exactly when every mark projects to one of the two endpoints. The identity follows by expanding the two squares; all summands have the same sign. The reduced core has no unmarked degree-two vertices, and every branch away from the path contains a mark. Hence C=0 if and only if u and v are adjacent: an interior vertex either carries a mark or has an off-path branch containing one. Conversely adjacency forces all projections to endpoints. This certifies adjacency in every equal-law competitor, not just the input tree.

**Theorem.** Under the observable isolation condition of section 2 and C=0, the original reduced weighted tree T is determined by the complete random subtree-length law, even against arbitrary positive reduced competitors.

Proof: delete the identified core edge uv, and let A,B be the rooted subset polynomials of its two components with roots u,v respectively. The path polynomial is P=AB since all marks are on one of the two sides. With q=exp(td), the branch entrance formula gives

    F_u=A(1+q(B-1)),    F_v=B(1+q(A-1)).
    S=2qP+(1-q)(A+B).

The nonzero power series 1-q is invertible in R((t)), so U=(S-2qP)/(1-q)=A+B is known. Thus A and B are the two roots, with multiplicity, of X^2-U X+P over the field R((t))(z). Actual realization guarantees their existence as polynomials in z with formal series coefficients, and they are uniquely determined up to exchange. Use the rooted Eisenstein theorem to recover the two rooted marked metric components, join their roots by length d, and attach one pendant edge p for each mark. The core of any equal-law competitor has the same p, S, P, d and C; hence the same reconstructed tree. No genericity or lattice assumption. QED.

The rooted factorization dependency was independently reconstructed in this Critic invocation at blob 1293b0f46b727d086051ec83e9d5727782b77fcc: planted branches are Eisenstein in u=1+z over R[[t]], with leading coefficient a unit and constant coefficient -a t+O(t^2) for entrance length a>0. A marked child gives zero residual at z=-1; an unmarked reduced child has at least two nonempty branches and gives valuation at least two. Normalization at z=0 and the entrance derivative permit exact recursion. The recovered isomorphism preserves mark multiplicities, not arbitrary names of exchangeable sample labels.

## 4. Strictly useful repeated-class example and limits

Take a core path with multiplicities (2,3,3,2) and successive edge lengths (3,1,3), and common original pendant length p=1. There are ten leaves, every pendant value and every positive multiplicity repeated. The two 3-mark vertices are adjacent at the minimum positive marked distance 1. Reflection of the core swaps every oriented internal split with a distinct side, including the balanced central split, so no internal-side omission has a unique deficit. The smaller split size 2 occurs twice and the remaining split is balanced; no singleton coprime-size criterion applies. All cherry distances equal 2. The unit-expanded core diameter is 7, beyond the diameter-three result. The new observable test certifies reconstruction without any singleton root, pendant, cherry distance or oriented internal side. This example establishes a distinct sufficient condition relative to those earlier criteria, not external novelty.

Independent local integer diagnostic (seed 20261203): 96 random marked metric cores, 670 pair squared-deficit identities, 198 adjacent full subset-polynomial and product identities, 472 longer paths; PASS. The script is [two-anchor diagnostic](../sims/two_anchor_critic.py). Some random cores have unmarked degree-two vertices; for the strict nonadjacent certificate the diagnostic excludes those cores, as required by the theorem. Analytic proof holds for arbitrary real positive weights. The test verifies the new algebra and geometry by independent path unions, not the previously tested path-profile inversion.

The general deterministic Evans–Lanoue question remains open. This does not resolve arbitrary mixtures (the [unit-tree mixture obstruction](unit-mixture-obstruction-agent25.md) shows that unrestricted linear mixture inversion is false), nor the case C>0 with branches attached to the interior of the isolated path. Next: use the isolated path polynomial's irreducible branch factors, together with the endpoint-sum polynomial, to identify their attachment positions; the squared deficit is a first exact restriction on such placements. The newer Lin arXiv:2612.02091v1 full text was inaccessible, so external priority remains open. No original count change.
