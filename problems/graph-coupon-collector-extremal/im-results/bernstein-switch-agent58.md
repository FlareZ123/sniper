# A continuum-of-fractions certificate for whole-class switches through degree 20

Agent 58, 2026-12-04. Exact computational theorem, with analytic reduction of infinitely many discrete horizons and the full real parameter interval to finitely many rational inequalities. Companion to [the factorial-weighted switch theorem](four-class-switch-agent58.md) (author blob cc207c2a5635fd525b2879f93747e3f84ab53900). Independent review and external priority pending; no new original-problem count.

## Result

In the four-class model of the companion manuscript, for **all real fractions p in [0,1]**, all nonnegative initial class sizes x,y,a,b with max(x,y)+max(a,b)<=20, and all discrete horizons, the normalized completion EGF H dominates a convex combination Q of the two pure assignment products. At every feasible horizon the domination is strict for 0<p<1 and x+y>0, a+b>0. If x=y and a=b the two pure products coincide, so this proves the desired strict all-horizon block dominance in every degree 2<=d<=20, for every switched class size 1<=k<=d-1 and every complementary fraction, including the extreme fractions j/d for j=1,d-1.

In the regular bipartite graph construction of the companion, both vertex-role subsystems now qualify for every j,k in {1,...,d-1}, d<=20, not just central fractions. Thus two K_{d,d} blocks strictly dominate every such four-class connected bipartite graph at every discrete feasible horizon. The unrestricted finite-order conjecture and arbitrary-degree arbitrary-fraction extension are not resolved. The analytic central-fraction theorem remains valid in every degree.

This is not a finite-horizon experiment or a test of a grid of p values. The proof reduces all horizons to a local binomial-ratio criterion; exact Bernstein coefficients certify the resulting inequalities on the entire real interval p in [0,1]. The reproducible [standalone checker](../sims/bernstein-switch-agent58.py) constructs and certifies all needed state polynomials using Python's exact Fraction arithmetic.

## 1. Arbitrary interpolation weights

Use the earlier notation

    z=(x,y,a,b), m=x+y+a+b,
    u=x+a, v=y+b, r=x+b, s=y+a,
    P1=B_u B_v, P2=B_r B_s, B_k=sum_{h>=k}t^h/h!.

Assign an arbitrary weight w_z(p) in [0,1] at each state and write Q_z=w_z P1+(1-w_z)P2. These weights are independent of t but may depend on all four counts and p. For category c let r_c(p)=n_c(p/C1_c+(1-p)/C2_c), with the capacity pairs (u,r),(v,s),(u,s),(v,r) in category order x,y,a,b. Empty categories contribute zero. Let Q_c denote the same interpolation at z-e_c and let w_c be its assignment-1 weight. The actual idle rate I=2-sum r_c. The residual is

    R_z= I Q_z + sum_c r_c Q_c - Q'_z.                      (1)

The subsolution criterion from the earlier manuscript is immediate by induction on m and integration of the normalized backward equation: if every residual is coefficientwise nonnegative then H_z>=cw Q_z. Empty and nonempty initial conditions agree.

Relabel to x>=y and a>=b by swapping the two ordinary or two special classes; a single swap exchanges assignments and replaces p by 1-p, so w transforms to 1-w(1-p). Exchanging the two families preserves assignments and p. Hence it suffices to construct polynomials on canonical states x>=y, a>=b, (x,y)>=(a,b) lexicographically, x+a<=D. Descendants outside the canonical ordering are evaluated by these exact symmetries.

### 1.1 Strict positive-capacity states

Suppose x>y, a>b, v>0. Assignment 1 is the more unbalanced one. Write U1=B_{u-1}B_v, V1=B_u B_{v-1}; let U2,V2 be the assignment-2 successors removing from its larger and smaller demand respectively. If needed interchange the two families so r>=s, giving U2=B_{r-1}B_s, V2=B_r B_{s-1}. All capacities are positive, so I=0 and sum r_c=2. Define

    A = r_x w_x + r_a w_a - w_z,
    F = 2 w_z - sum_c r_c w_c.

The total coefficient sum of the four pure successor products in (1) is zero. Its U1 coefficient is A, and the sum of its U2,V2 coefficients is F, independent of which assignment-2 group is larger. Thus for some real E (the U2 coefficient),

    R_z = A(U1-V1) + E(U2-V2) + F(V2-V1).                 (2)

The binomial-ratio lemma of the companion manuscript proves that if A>=0, F>=0, and the degree-(m-1) coefficient of R_z is nonnegative, then every coefficient is nonnegative. Indeed, after multiplying degree h by h!, the three differences in (2) are D_h(u-1), D_h(r-1), and sum_{k=r}^{u-1}D_h(k), with D_h(k)=binom(h,k)-binom(h,m-2-k), h>=m-1. The middle term is zero when r=s; otherwise its positive ratio denominator D_h(r-1) gives a lower bound at h=m-1 for each later ratio at k>=r. This is precisely the earlier lemma, and applies to arbitrary weights without any factorial-weight assumption.

### 1.2 Adjacent-pair idle boundary

If x>y, a>b, v=0, then y=b=0 and x,a>0. Assignment 1 has one idle group, assignment 2 has two positive groups; I=p. Put U1=B_{u-1}B_0, U2=B_{x-1}B_a, V2=B_x B_{a-1}. Direct expansion of (1) gives

    R_z = delta(U1-P1) + C(U2-U1) + E(V2-U1)
            + p(1-w_z)(P2-P1),
    delta=w_z-p,
    C=r_x(1-w_x)-(1-w_z),
    E=r_a(1-w_a)-(1-w_z).                                (3)

All four product differences are coefficientwise nonnegative. The first is a reduction of one demand; the next two are balancing of demands of total m-1; the last is balancing of demands of total m. Hence delta,C,E>=0 suffice. At a boundary with 0<p<1, the inequalities inductively give w_z>p: the child with x decreased has weight w_x>=p (either boundary or an equal-product tie with weight p), and r_x=1-pa/(x+a)<1, so w_z>=1-r_x(1-w_x)>=1-r_x(1-p)>p. Thus (3) is strictly positive in every degree h>=m-1 due to its first term.

### 1.3 Equal-product ties

When x=y or a=b the products P1,P2 coincide. Choose w_z=p. If one family is absent, the process is already exactly pure in its remaining two disjoint classes, so the residual is zero. Otherwise all capacities are positive. If both pairs are equal, all child products coincide with the single-demand-decreased pure product and the residual is zero. If exactly one pair is equal, with common current unordered capacities U>V, each child's two pure products belong to the pair B_{U-1}B_V and B_U B_{V-1}. Their residual is a scalar times the difference of these two functions (the sum of coefficients is zero). That difference has a strictly positive leading coefficient at degree m-1 and all later coefficients nonnegative by binomial balancing. Therefore checking the leading residual suffices. This argument also covers gap U-V=1.

## 2. Polynomial construction and exact certificate

Represent w_z in the Bernstein basis of degree m:

    w_z(p) = sum_{j=0}^m w_{z,j} binom(m,j) p^j (1-p)^(m-j).

We require 0<=w_{z,j}<=1. Since the basis is nonnegative and sums to one, this implies 0<=w_z(p)<=1 everywhere on the closed interval. At a tie use coefficients j/m. At the empty state the weight is irrelevant and stored as zero.

All child polynomials are of degree m-1; multiply by an affine rate ap+b(1-p) using the exact coefficient formula

    [ (ap+b(1-p)) f ]_j
       = (a j f_{j-1} + b(m-j) f_j)/m,

with the absent endpoint term zero. Addition and scalar multiplication are componentwise. Reflection p->1-p reverses the array, and assignment exchange complements it. These identities follow immediately from binomial coefficients. All constraints in Sections 1.1-1.3 are thus linear in the degree-m current coefficients and exact rational functions of earlier arrays.

The following explicit greedy rule is used; it is not assumed to be feasible at arbitrary D. The checker verifies feasibility.

Let c_i=binom(m, demand of first group in assignment i). These are h! times the leading coefficients of P_i at h=m. Let G_j be the Bernstein coefficient of

    G(p) = sum_c r_c(p) [(m-1)! times leading coefficient of Q_c].

This is the leading forcing at degree m-1, since the current idle term has zero coefficient there. At a strict state c_2>c_1. The leading residual is nonnegative if

    w_{z,j} >= L_j := (c_2-G_j)/(c_2-c_1).

For a positive-capacity strict state set

    w_{z,j}=max(0,L_j, [sum_c r_c w_c]_j/2).

This is the smallest coefficient satisfying the lower bounds from the leading sign and F>=0. Independently check the upper bound A>=0, both weight bounds, and the leading sign. For an adjacent-pair boundary set

    w_{z,j}=max(0,L_j,j/m,
               [1-r_x(1-w_x)]_j,
               [1-r_a(1-w_a)]_j).

Independently check both weight bounds, all three inequalities of (3) and the leading sign. At every tie independently check the leading sign. Iterate by increasing m; symmetry reduction never changes m and child states have m-1, so all required child arrays already exist.

These choices do not depend on sampling p, a numerical optimizer, or a discretization of time. They construct exact polynomials on the whole parameter interval. For every certified state, nonnegative coefficients of the polynomials A,F,leading residual, or delta,C,E imply their actual real-valued nonnegativity on all p in [0,1]. Sections 1.1-1.3 then yield every Taylor residual coefficient at that state.

## 3. Completed exact run and strictness

Run the standalone script:

    python3 bernstein-switch-agent58.py 20

Completed local output:

    PASS maximum capacity=20; canonical states=5346;
    exact Bernstein coefficients=583140; corrections=1624;
    categories={'weight': 133517, 'complement': 133517,
                'lead': 133517, 'delta': 1485, 'boundary': 2970,
                'A': 89067, 'F': 89067}

The enumerated canonical states are exactly all x>=y, a>=b, (x,y)>=(a,b), x+a<=20, including the empty state. All descendant states and reflected fractions are covered by the explicit relabeling identities. The counts above record all checked inequalities, not time horizons. The 1,624 corrections are degree-m coefficients for which the leading lower bound raises the harmonic average choice (including any zero lower bound). The feasibility checks all passed.

By backward induction H>=cw Q for every state of capacity cap 20 and every real p. Strictness transfers from any adjacent-pair idle boundary to every state with both families nonempty: retain a nonempty class from each family and remove the other two, using the strictly positive covering rates. The corresponding child residual is strictly positive at every feasible degree by (3), and each integration along the path preserves strictness at every feasible degree. For balanced initial x=y=d-k,a=b=k, Q=B_d^2, so the exact discrete comparison follows by uniformization. For independent subsystems, normalized EGFs multiply and strictness transfers as in the companion theorem.

## 4. Frontier and method limitations

The simple harmonic-only construction (use the half-sum lower bound without the leading correction at strict interiors, and the balanced removal product at adjacent boundaries) is not sufficient universally: at z=(8,1,4,0), m=13, its leading residual polynomial's degree-13 Bernstein coefficient j=1 is -1062631/4193280. Its earlier finite checks through capacity 11 therefore must not be extrapolated. The greedy correction explicitly fixes this obstruction while preserving the upper bound A>=0 in the certified range.

The algorithm is a finite exact procedure for any specified capacity cap D, but termination with PASS for all D is a conjecture, not proved by the run at 20. Future work: prove the greedy upper bound and tie inequalities by induction for arbitrary capacities, or find a stronger explicit weight formula (for example the geometric secant weight matches the fractional Erlang product's leading coefficient but its simple sign constraints do not always hold). This would remove the arbitrary-degree fraction restriction for this four-class architecture. General incidence and interacting networks of more than two clock groups are still open. External novelty and independent verification of the certificate/theorem remain pending.
