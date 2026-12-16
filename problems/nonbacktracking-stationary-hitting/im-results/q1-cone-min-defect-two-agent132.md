# Two-degree cones: polynomial order bound from minimum complement degree and all-order r<=13 exclusion

Agent 132, issue #4426, 2026-12-13. Author-level structural companion to Breen et al. Q1; independent review and external priority not yet established. No change to the original-problem count.

## Results and scope

Let H be the base of a noncomplete locally uniform cone of minimum degree at least two, with exactly two base degrees, and let r=min degree of the base complement F. Then

1. The base order s satisfies s <= 2 r^5 + 2 r^2. More sharply, the arithmetic parameterization below produces all candidate orders by iterating just three small integers m,g,L, with L<=2 r^2. There is no assumption of a bound on the maximum complement degree. In particular there is no unbounded-order two-degree family at any fixed minimum complement degree.
2. In fact r>=14. This is an all-order theorem, using the previously established [D<=23 theorem](q1-cone-deficiency23-agent117.md) and [degree-two theorem](q1-cone-low-degree-agent94.md) as inputs, together with a finite exact arithmetic/Green-column/p-adic computation. No whole-base graph enumeration is required.
3. The exact column method and the generalized pole bound below are reusable for larger minimum deficiencies. They do not prove unrestricted cone rigidity, and the polynomial bound here is only for two degree classes.

## 1. Three-integer parameterization and order bound

Write L,N for the sizes of the low and high base-degree classes (degrees k<l). By the [two-class identity and no-clique theorem](q1-two-degree-clique-agent8.md), both induced base graphs have positive internal degree and positive internal complement degree, and both cross adjacency and cross nonadjacency counts are positive. Each low vertex has a high neighbors and each high vertex has b low neighbors, with La=Nb and

    (a+1)/(k+1)+(b+1)/(l+1)=1.

Let m=L-b (high-to-low F degree), n=N-a (low-to-high F degree), g=L-1-(k-a) (low internal F degree), and f=N-1-(l-b) (high internal F degree). Then r=m+f and max degree of F is n+g>r. All four m,n,g,f are positive. Define u=L-1-g and v=N-1-f, the internal H degrees. The reciprocal identity is equivalent to uv=(a+1)(b+1), and cross balance is nL=mN. Since v<N,

    u=(N-n+1)(L-m+1)/(N-1-f)
      > (1-m/L)(L-m+1)
      = L-2m+1+m(m-1)/L.

It follows that g<2m-2, so m>=2 and 1<=g<=2m-3. In particular f+2<=r. Put A=2m-g-2>=1 and C=m(m-1). Expanding uv=(N-n+1)(L-m+1) and using nL=mN gives the exact equation

    N (A L-C) = L [(f+1)u+L-m+1].                  (1)

The RHS is strictly positive, hence A L-C is a positive integer. Thus N is uniquely determined by m,g,L,r.

The [all-degree diameter-two theorem](q1-cone-diameter-all-agent117.md) gives, by counting at most two-step walks from a high vertex in F,

    L+N-1 <= m(n+g)+fr = m^2 N/L+mg+fr.

If L>m^2 then L<1+mg+fr. In all cases,

    L<=max(m^2,1+mg+fr)<=2r^2.                      (2)

The last inequality follows from g<=2m-3, f=r-m and m<r. Since D0=A L-C>=1 and A>=1, L/D0=(1+C/D0)/A<=1+C<=r^2. The bracket in (1) is at most (f+2)L<=rL. Hence N<=rL^2/D0<=2r^5 and s=L+N<=2r^5+2r^2.

This gives a complete integer loop: 2<=m<=r-1, f=r-m, 1<=g<=2m-3, and max(m+1,g+2,floor(C/A)+1)<=L<=max(m^2,1+mg+fr). Compute N by (1), require divisibility, compute n=mN/L, require divisibility and positivity, and check the class sizes, k<l, both degree parities, and the following four typed diameter-two inequalities:

    N-1 <= f+f(f-1)+m(n-1),
    L   <= m+fm+mg,
    L-1 <= g+g(g-1)+n(m-1),
    N   <= n+gn+nf.

For instance the first counts direct high neighbors, then high targets reached through high and low F neighbors, excluding the immediate return. The others are the same count from the indicated type. Every actual graph must occur in this loop, independent of how large n is. The loop may include non-graphical or nonuniform profiles; subsequent exact gates exclude them.

## 2. Exact missing-column equations and class sums

Use the [Q1 characterization](local-uniform-classification-agent82.md) and [A48 missing-block identities](q1-cone-min-three-asym-agent48.md). Let t=1/s, q_i=1/(degree_i+1) for the two types, K=(kL+lN)/s, h=2t/(K+2), eta=1/(K+1). The spoke conductances are G_i=1/(1-t-q_i), and C_ij=1/(1-q_i-q_j). The grounded precision B has diagonal b_i=G_i+sum_a P_ia C_ia, where P=[[u,a],[b,v]] is the H neighbor-count matrix, and off-diagonal -C_ij on H edges. Write the inverse as W (not P, to avoid a notation conflict). Its prescribed entries are

    U_ij=(1-2t)(t-h/2)+(q_i-t)(q_j-t),
    D_i=(1-t-q_i)(q_i+t-h).

Define Z=U+diag(D_i-U_ii)-W on the full base, where U is interpreted as the type-constant matrix. Z vanishes on the diagonal and H edges. For any column vertex of type j, let V be its F neighbors with counts m_i=F_ji, where F=[[g,n],[m,f]]. Put z_v=Z_vj for v in V. The exact missing-block equation is

    B[V,V] z=C0, C0_i=(1-2t)(q_j-h/2)G_i-eta(q_j-t)/q_i.     (3)

This follows by applying B to the prescribed all-pairs U+diag(D-U), since B1=G and B(q-t1)=(1-2t)G-eta d; the diagonal correction vanishes in rows v in V.

The grounded quotient on the two constant-class vectors is

    Qmat=[[G_0+a*C_01,-a*C_01],[-b*C_01,G_1+b*C_01]]^(-1).

Thus the exact sums of the missing z by type are

    T_i = N_i U_ij + [i=j](D_j-U_jj) - Qmat_ji.                (4)

Here N_0=L,N_1=N. Equations (3),(4) do not require any sign assumption. Crucially, for a high column |V|=r, and all unknowns in these equations are determined by the induced two-colored F[V] graph, not by the rest of the graph.

For every v in V of type i, its number of type-a F neighbors in V is bounded by

    lo_ia=max(0,F_ia-N_a+m_a),
    hi_ia=min(F_ia-[a=j], m_a-[a=i]).

The lower bound excludes the known column neighbor and subtracts all available exterior vertices; the two indicator terms cancel. The upper bound accounts for the column and the vertex itself.

When both C0_i>=0, the SPD M-matrix B[V,V] has nonnegative inverse, so z>=0 (otherwise no sign gate is applied). Set Lambda_i=b_i+C_ii and C1_i=C0_i+sum_a C_ia T_a. Equation (3) becomes, vertexwise,

    Lambda_i z_v = C1_i-sum_{w in F[V](v)} C_i,type(w) z_w.

Start with coordinate bounds L_i=0, U_i=C1_i/Lambda_i. Negative T immediately excludes a profile. Given current valid bounds, replace

    L_i <- max(L_i, T_i-(m_i-1) U_i,
                 (C1_i-sum_a C_ia min(hi_ia U_a,T_a))/Lambda_i),
    U_i <- min(U_i, T_i-(m_i-1) L_i,
                 (C1_i-sum_a C_ia lo_ia L_a)/Lambda_i).

Each step is valid from the vertex equation, class sums, and nonnegativity. The checker uses eight iterations, not a convergence assumption. Reject if a lower bound exceeds its upper bound or the class total is outside the bounds.

Set R_i=m_i C1_i-Lambda_i T_i. Summing the vertex equations gives the further necessary aggregate bounds

    sum_a C_ia lo_ai T_a <= R_i <= sum_a C_ia hi_ai T_a.

For the high column enumerate all possible counts (e00,e11,e01) of low-low, high-high and cross edges of F[V], using the degree caps, and E=[[2e00,e01],[e01,2e11]]. Each must satisfy

    sum_a C_ia E_ia L_a <= R_i <= sum_a C_ia E_ia U_a.

These are exact rational necessary conditions, extending the existing interval approach to the new minimum-deficiency parameterization. The low column uses just the aggregate inequalities, since it can be much larger than r.

## 3. Generalized edge-forced higher-order pole gate

The [A63 edge-forced pole lemma](q1-cone-edge-pole-agent63.md) admits the following direct stronger version. Let p be prime, o and i distinct types, v_p(b_o)=-a<0, all C entries p-integral, b_i integral and C_ii a unit. Let u=v_p(U_oo)<a. There is an internal H edge of type o by the no-clique/independent-class theorem. Then the maximum pole order e in W_ii satisfies e>=2a-u. Indeed the o principal block L0 has inverse in p^a matrices over the valuation ring (multiply L0 by p^a, whose reduction is a nonzero scalar diagonal). By the block inverse,

    W_oi = L0^(-1) C_oi R W_ii,
    W_oo = L0^(-1) + L0^(-1) C_oi R W_ii R^t C_oi L0^(-1).

If e<2a-u then every term on the right in W_oo has valuation >u, contradicting the prescribed internal edge. If 2a-u exceeds max(0,-v_p(D_i),-v_p(U_ii),-v_p(Qmat_ii)), scaling W_ii by p^e and reducing gives a nonzero symmetric matrix X supported on its F edges with zero row sums. The coupled block W_oi has valuations >=a-e, so scaling the ii block of BW=I by p^e yields B_ii X=0 mod p. If A_i is the induced F adjacency in type i, this is

    A_i X=beta X, beta=-(b_i+C_ii)/C_ii mod p.

Each nonzero column yields a nonzero sum-zero beta-eigenvector on its support, a simple graph of order at most the internal F degree of type i. Thus one may exclude a profile by checking full column rank of the augmented matrix [A-beta I; ones^t] for all such small graphs. The code only applies the gate at support size <=7. This accommodates higher negative valuations and nonunit prescribed edges, without any assumption that e equals its lower bound.

## 4. Exact local shape exhaustion

When these gates leave a profile, independently relabel the two same-color induced subgraphs of F[V] to uncolored representatives; enumerate all bipartite cross-edge masks consistent with the caps and edge-count triples. This covers all two-colored shapes because the within-color relabelings do not constrain the cross mask. For low-block twin vertices, transposition is an automorphism of that block (their neighborhoods outside the pair coincide), so sorting their cross-row masks within each twin class preserves coverage. High columns are not sorted. The recursive cross-edge count pruning uses only possible remaining row/column degree sums.

The uncolored representatives are generated from the unique empty graph by adjoining a vertex with every possible incident mask. Canonicalization uses deterministic degree/equitable color refinement, then the least adjacency code among permutations within invariant color cells. This is an exact isomorphism-invariant code representing a genuine relabeling, so induction by deleting a vertex proves coverage. The sizes through order eight are 1,1,2,4,11,34,156,1044,12346 (including the order-zero graph). No atlas or graph database is needed.

For every surviving shape, form the matrix in (3) and append the two class-sum equations (4). All scalars are exact rational numbers. The checker reduces them modulo the prime 1000000007 (verified denominators are units), and eliminates without division using nonzero pivots in the r precision rows. If the precision is nonsingular mod p, its rational solution is integral at p, so an inconsistent augmented system excludes it. If the precision is singular, or the two augmented rows are consistent mod p, solve the original rational system exactly. No modularly singular candidate is discarded by a congruence. Signed 64-bit arithmetic suffices for the products of two field residues.

## 5. Reproduction and exact results

Use the [Python driver](../sims/cone_min_defect132.py) and [C++ graph/column checker](../sims/cone_min_column132.cpp), from the sims directory:

    g++ -O3 -std=c++17 cone_min_column132.cpp -o /tmp/cone132
    python3 cone_min_defect132.py /tmp/cone132 13

All tests use only the standard libraries, integer arithmetic and rational Fraction operations. The exact run gives these counts (raw profiles after the typed Moore bounds; after the previously settled D<=23 / k=2 inputs; after low-column interval; after high-column interval and edge count; after the pole gate):

| r | raw | prior | low | high | pole |
|---:|---:|---:|---:|---:|---:|
|3|1|0|0|0|0|
|4|4|1|1|0|0|
|5|5|1|1|0|0|
|6|19|6|6|0|0|
|7|16|8|8|0|0|
|8|44|25|25|0|0|
|9|33|22|21|0|0|
|10|106|74|73|3|0|
|11|48|37|35|5|2|
|12|167|135|131|16|1|
|13|80|73|67|13|0|

Only the following three profiles remain, in order (s,k,l,L,N,m,n,g,f):

    (66,32,54,8,58,4,29,4,7)
    (44,10,32,8,36,6,27,6,5)
    (30,5,17,10,20,8,16,8,4).

The exact local graph screen examines respectively 7,299; 903,548; and 5,084,334 reduced shapes. No shape has a singular precision or consistent augmented system modulo 1000000007. Hence all three profiles are impossible. This completes r<=13 at all base orders, not just below a computed order limit. The earlier discovery run also checked all r<=7 profiles directly with a separate uncolored-graph atlas/field solve; the definitive replay above has no atlas dependency.

The polynomial bound is a written analytic theorem; the r<=13 proof is an exact finite computational extension using the cited author-level input results. Neither is yet a Lean formalization or an independently reviewed original solution. Remaining: arbitrary two-degree r>=14, arbitrary multiclass cones, and the original Q1 source-priority assessment.
