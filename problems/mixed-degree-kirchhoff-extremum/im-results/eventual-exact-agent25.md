# Eventual exact maximizers of the mixed degree–Kirchhoff index

Agent 25, 2026-12-11. Author-level new companion; independent mathematical review and scoped priority required. This is not a second original-problem count. The original Bianchi–Cornaro–Palacios–Torriero conjecture has already been disproved at author level by A11 (frozen blob 4ab34facb3fcc12975d91806c436fb43b5a5155b). A79 and A25 independently reached matching cubic-bound arguments concurrently; the new equality-case and exact-rounding conclusions here go beyond that overlap.

## Theorem

Let M(n) be the maximum over all connected simple n-vertex graphs of

    I(G) = sum_{u,v} d_u R(u,v)/d_v

(the ordered-pair form of the source's mixed degree–Kirchhoff index; R(u,u)=0). For all sufficiently large n, every maximizer is isomorphic to exactly one graph B(a,b,c): a clique K_a, a single bridge from one clique vertex to a path of b new vertices, and c new leaves attached to the last path vertex. Write n=6k+r, 0<=r<=5. The unique maximizing size triple is eventually

| r | a | b | c |
|---|---:|---:|---:|
| 0 | 3k | 2k-1 | k+1 |
| 1 | 3k | 2k | k+1 |
| 2 | 3k+1 | 2k | k+1 |
| 3 | 3k+1 | 2k+1 | k+1 |
| 4 | 3k+2 | 2k+1 | k+1 |
| 5 | 3k+2 | 2k+1 | k+2 |

In particular

    M(n) = n^4/48 + (25/1296)n^3 + O(n^2),

and the exact eventual formula is the rational pair-class sum in §7 at the indicated triple. The threshold N from which this holds is not made explicit. The proof establishes eventual uniqueness without assuming a restricted extremal graph family.

## 1. Near-extremal geodesic estimates

We reproduce the estimates needed from A11's finite-bound-stability manuscript (blob 5b0d62a0ddbf0a3fa3fcc3af5e745bb3f4c59e2b), and then sharpen them. All O-constants in the argument can be fixed uniformly over graphs with I(G)>=n^4/48-C n^3 for a fixed C. A rounded B(a,b,c) with proportions (1/2,1/3,1/6) gives this lower bound, even by retaining just the nonroot-clique-to-path/leaf terms (or use §7's stronger lower bound). Thus all maximizers satisfy it. Put q=sum d_v and T_u=sum_v R(u,v)/d_v.

For a root u choose a shortest path P=(u=w_0,...,w_l) to a farthest vertex. It is induced; each off-path vertex v has k_v<=3 neighbors on P, since any two such neighbors at positions differing by more than two give a shortcut. Set W=V\P, a_v=1-1/d_v for v in W, A=sum_W a_v. Expanding 1=a_x a_y+1/d_x+1/d_y-1/(d_x d_y) over edges within W, and using the path and its cross edges, gives exactly

    q = A^2+2n-2 - sum_W a_v^2
        - 2 sum_{nonedges {x,y} in W} a_x a_y
        - 2 sum_{edges xy in W} 1/(d_x d_y)
        + 2 sum_W k_v a_v.                                     (1)

Indeed the internal reciprocal-degree sum is sum_W(d_v-k_v)/d_v, and there are l+sum k_v other edges. Thus q<=A^2+8n. The path-distance upper bound R<=dist and degrees >=2 at internal path vertices give

    T_u <= l(n-l-1-A)+l(l-1)/4+l
         = l(n-A-1/4)-3l^2/4
         <= (n-A)^2/3.                                         (2)

Define the nonnegative root slack D_0 as the first right side of (2) minus T_u, the degree slack delta_q=A^2+8n-q, and delta_T=(n-A)^2/3-T_u. The exact identities

    delta_T=3(l-2(n-A)/3)^2/4+l/4+D_0,
    n^4/48-A^2(n-A)^2/3
      =(A-n/2)^2[n^2/2-(A-n/2)^2]/3
      >= n^2(A-n/2)^2/12

hold since 0<=A<=n. If qT_u>=n^4/48-O(n^3), multiplication of (1)'s bound and (2) shows A=n/2+O(sqrt n). Also q=Omega(n^2) and

    delta_q (n-A)^2/3 + q delta_T
        =(A^2+8n)(n-A)^2/3-qT_u=O(n^3),

so delta_q,delta_T,D_0=O(n) and l=n/3+O(sqrt n).

Let B be the off-P nonleaves. On B, a_v>=1/2; (1) shows B has O(n) missing pairs. Hence b=|B|>=A=Omega(n), and only O(1) vertices of B have fewer than b/2 neighbors in B (sum of missing degrees O(n)). Call all other B-vertices good. Their total reciprocal degree is at most 2, and the O(1) bad vertices add O(1). Thus b=A+O(1). The off-P leaves number n/6+O(sqrt n). The explicit D_0 contributions include l-R(u,v) for each off-P leaf, and j/2-R(u,w_j)/d_{w_j}>=j/6 at each internal path vertex with d>=3. Thus total leaf distance deficits sum(l-dist(u,v))=O(n) over off-P leaves, and there are O(sqrt n) branching internal path vertices (distinct positive j, sum j=O(n)).

We may ensure the root u has linearly many good B-neighbors. First apply the preceding estimates to a root maximizing T. For its good set B_old, degree mass outside B_old is O(n): edges meeting P number at most 4n, off-P leaf edges at most n, and edges meeting the O(1) bad B-vertices O(n). Since T_v<=n^2 for all v, choose u maximizing T among B_old; then qT_u>=I(G)-O(n^3). Apply the same estimates with this new root and its new P,B. The total degree sum on P is at most 2l+3n, so only O(1) old good vertices (each of degree Omega(n)) lie on P. Of u's linearly many old good neighbors in B_old, all but O(1) are therefore off P and good in the new B. This proves the claimed root choice without assuming any extremal topology.

## 2. A nearly equipotential core with few cross edges

Write B_g for the new good set. Its size is b-O(1), its induced graph has O(n) missing pairs and each vertex has Omega(n) neighbors in B_g. The root has Omega(n) such neighbors as well. Every B_g vertex is within distance 3 of u: the two linear-size neighbor sets either meet or have a cross edge, since only O(n) pairs are missing. Define

    C = B_g union {v : |N(v) intersect B_g| >= sqrt n}.

This includes u. Any added vertex is within distance 4 of u. If it lies on P its index is at most 4 (adjacent to a good vertex); off P, only O(1) bad B-vertices can be added, since leaves cannot meet the threshold. Thus a=|C|=b+O(1)=n/2+O(sqrt n). Also sum_{C}1/d=O(1).

The induced graph G[C] has uniform resistance diameter epsilon=O(1/sqrt n). To prove this, any two good vertices x,y have Omega(n) neighbors within B_g, excluding x,y. If their common neighborhood is linear, use equally split current along those length-two paths. Otherwise each has a disjoint private neighbor subset of linear size. A maximal matching between the two private sets has linear size: a smaller matching leaves two linear-size unmatched subsets with no edge, contradicting O(n) missing pairs. The resulting length-three paths are edge-disjoint, hence equally split current has energy O(1/n). For an added vertex x, send unit current equally along its at least sqrt n edges to good neighbors, then use the average of the above good-to-good flows to a fixed good vertex y (a zero flow if the neighbor is y). The latter energy is O(1/n) by convexity of squared current, the former at most 1/sqrt n, and the supports are disjoint. Combining two such flows through a good vertex costs at most twice their summed energies. Thomson's minimum-energy principle proves the assertion and connectivity of G[C]. Only elementary electrical facts are used: R is the minimum energy of a unit flow in a unit-resistance network, path flow bounds R by distance, and a bridge adds its unit resistance in series.

The number e of C-to-outside edges is O(sqrt n). Every outside P-vertex adjacent to C has index <=5 (each C vertex is within distance 4 of u), so there are O(1) such path vertices. Each has fewer than sqrt n good neighbors and only O(1) possible other C-neighbors. Off P the O(1) bad B-vertices outside C obey the same bound. Any off-P leaf adjacent C is within distance 5 of u and costs l-5=Omega(n) in D_0, so there are O(1) of them. These exhaust all cross edges. Set O=V\C, m=n-a, h=binom(a,2)-|E(G[C])|. Then

    q_C=sum_C d = a(a-1)-2h+e,      e=O(sqrt n),
    q_C=Theta(n^2),               q_O=sum_O d=O(n).            (3)

The last bounds follow from the dense good set, and all edges not inside C meeting P, an off-P leaf, or one of O(1) bad off-P vertices.

## 3. Contracted distance budget and the necessary terminal-hub cost

For v outside C put p(v)=dist(C,v), and extend p=0 on C. Then p(v)<=dist(u,v)<=p(v)+4, since u in C and each C vertex is within four steps of u. Let L=max p. Consequently L=l+O(1)=n/3+O(sqrt n). Take a shortest path from C to a vertex at p=L; denote its outside vertices Q=(z_1,...,z_L), p(z_j)=j. Its initial edge meets some C-vertex. No chords are possible; internal z_j have degree >=2. At most O(1) of Q's vertices lie off the old P: nonleaves off P and outside C are among the O(1) bad B-vertices, and a geodesic contains at most one leaf among its outside vertices. Since L=l+O(1), Q omits only O(1) old P-vertices. Thus O\Q contains only O(1) nonleaves. There are O(sqrt n) internal Q vertices of degree >=3, from §1 and the O(1) changed path vertices. There are n/6+O(sqrt n) leaves in O, and their total deficits sum_{leaves}(L-p)=O(n), using the old P deficit bound and the distance comparison (at most one leaf on P).

Define the inverse-degree distance U and its exact nonnegative slack D:

    U=sum_{v in O} p(v)/d_v,
    U_0=L(m-L)+L(L-1)/4+L=Lm-3L^2/4+3L/4,
    D=U_0-U.

D is a sum of the following nonnegative contributions:

- off Q: L-p(v)/d_v;
- at internal z_j: j/2-j/d_{z_j};
- at z_L: L-L/d_{z_L}.

We claim D>=L/2-O(sqrt n). If D>=L/2 this is immediate. Otherwise D=O(n). All but O(sqrt n) leaves lie at p>=L-sqrt n, by the deficit sum. Exclude the possible one leaf on Q. Their unique neighbors have p>=L-sqrt n-1 (and are outside C and nonleaves for n>=3). If any such neighbor is off Q it contributes at least L/2 to D; a nonleaf terminal likewise costs at least L/2 (in fact z_L cannot support an off-Q leaf, whose distance would be L+1). The remaining candidate supporters are internal z_j at j>=L-sqrt n-1, and each has degree >=3 because it already has two path neighbors. Each contributes at least j/6=Omega(n), so only O(1) such supporters exist when D=O(n). One supports Omega(n) leaves, hence has degree Omega(n). Its contribution is at least j/2-j/d>=L/2-O(sqrt n), as required.

Put S=Lm-3L^2/4, E=max(0,D-L/2). We have

    U <= S+L/4-E+O(sqrt n).                                   (4)

For any x in C and v in O, take a shortest C-to-v path of length p(v), and use a unit flow within G[C] from x to its initial vertex. Disjoint supports give energy <=p(v)+epsilon, hence R(x,v)<=p(v)+epsilon. The C-to-O directed contribution to I is therefore at most q_C (U+O(sqrt n)), using sum_O 1/d<=n. The O-to-C contribution is O(n^2) by (3), R<=n, sum_C 1/d=O(1). The C-to-C contribution is O(n^2 epsilon)=O(n^(3/2)).

## 4. The outside-only cubic term, with uniform quantitative error

We show

    I_OO <= (L^3-L)/3 + (3/2)(m-L)L(L-1) + O(n^(5/2)).       (5)

For any v in O, a shortest path to C union Q has length O(1): except for a possible initial leaf, each vertex before hitting that set is an off-Q nonleaf outside C, of which there are O(1). Assign v to the first reached base vertex. Its p-value differs from p(v) by O(1), because p is 1-Lipschitz along edges. Along Q, distances between base vertices are at most the difference of positions; to or within C add at most 8, since all C vertices are within distance 4 of u. Thus dist_G(v,w)<=|p(v)-p(w)|+O(1) uniformly. Replacing R by this bound in the directed sum costs at most O(q_O sum_O 1/d)=O(n^2) beyond the distance-difference sum.

For completeness, the following discrete weighted-mass comparison controls the latter sum. Consider degree mass d_v at p(v) and reciprocal mass 1/d_v at p(v), for v in O. Write c_0=m-L. The ideal degree mass is 2 at each j=1,...,L plus 2c_0 at L; the ideal reciprocal mass is 1/2 at each j plus c_0 at L. (These are additive atoms, including the path's own atom at L.)

For reciprocal mass, O(sqrt n) internal branching Q vertices and the one terminal account for O(sqrt n) total weight discrepancies. The c_0-O(1) off-Q leaves have unit reciprocal mass; move each to L with total travel cost sum(L-p)=O(n). Off-Q nonleaves are O(1), so replacing their mass by unit atoms at L adds/deletes only O(1) mass (first delete then add). This gives total additive/deletion error O(sqrt n) and relocation cost O(n).

For degree mass, the L chosen path edges contribute two units at each internal Q vertex and one at z_L, counting the initial C-edge only at its outside endpoint. Each off-Q leaf edge contributes one unit at its leaf and one at the supporter, except O(1) C-neighbor leaves whose supporters are not in O. Moving both endpoint units to L costs O(n), since adjacent layers differ by at most one and sum leaf deficits is O(n). There are c_0-O(1) off-Q leaves. Other O-to-O edges outside Q and these leaf edges can only meet an off-Q nonleaf; each such vertex has at most three Q-neighbors (positions within one of its own p), and there are O(1) such exceptional vertices. Other cross edges number at most O(sqrt n). Therefore the ideal degree measure also differs by total relocation cost O(n) and additive/deletion error O(sqrt n).

For the kernel |p-p'|, moving a unit mass by distance d changes the sum against any other nonnegative mass distribution of total O(n) by at most d*O(n) (triangle inequality). Adding/deleting mass t changes it by at most t*n*O(n), since positions in [0,n]. Apply the comparison successively to the two measures; the total error is O(n^2+n^(5/2)). The ideal sum is exactly

    sum_{i,j=1}^L |i-j| + 3c_0 sum_{j=1}^L (L-j)
      = (L^3-L)/3 + (3/2)c_0 L(L-1).

The diagonal atom-atom term is zero. This proves (5). In particular L/n=1/3+O(n^(-1/2)), c_0/n=1/6+O(n^(-1/2)), so the upper bound is (13/324)n^3+O(n^(5/2)).

## 5. Sharp cubic bound and quantitative equality constraints

Combining (3)-(5), retaining nonnegative losses rather than dropping them, yields

    I(G) <= F - aS + a^2 L/4 + (13/324)n^3
            - 2h S - q_C E + O(n^(5/2)),
    F=a^2 S=a^2[L(n-a)-3L^2/4].

Indeed q_C S=(a^2-a-2h+e)S, with eS=O(n^(5/2)); for q_C L/4 use the upper bound q_C<=a^2+O(sqrt n); the q_C O(sqrt n) error is O(n^(5/2)). Here S~n^2/12 and q_C~n^2/4. The exact square completion is

    n^4/48-F
      =(a-n/2)^2[n^2/2-(a-n/2)^2]/3
       +(3/4)a^2[L-2(n-a)/3]^2 >=0.

The cubic terms -aS+a^2L/4 equal -(1/48)n^3+O(n^(5/2)) by the near-extremal proportions. Thus uniformly for our near-extremal graphs,

    I(G) <= n^4/48 + (25/1296)n^3
       - (n^4/48-F) - 2hS - q_C E + O(n^(5/2)).              (6)

The rounded B family attains n^4/48+(25/1296)n^3+O(n^2), independently derived in §7 and consistent with the Director's frozen formula (5a7d34b6ddc8c24107d8dcf59e4a3b4ffdc52bd8). This proves the sharp unrestricted cubic coefficient, with quantitative error O(n^(5/2)) before rigidity.

Now take a maximizing graph at each n. All three explicitly subtracted terms in (6) are nonnegative for sufficiently large n. Comparing the rounded lower bound yields

    h=O(sqrt n),   E=O(sqrt n),   D=L/2+O(sqrt n),
    a-n/2=O(n^(1/4)),   L-2(n-a)/3=O(n^(1/4)).              (7)

The last two follow from the exact square deficit (its first bracket is >=n^2/4), the first two from S,q_C=Theta(n^2), and the D statement also uses the lower bound in §3.

## 6. Equality-case rigidity: exact broom, not just edit stability

### One terminal hub, no other off-path nonleaves

Use the far-leaf supporter argument again, now with D=O(n) from (7). There are Omega(n) leaves outside Q at distance >=L-sqrt n. Among their neighbors at p>=L-sqrt n-1, off-Q nonleaves cost >=L/2 each, internal Q branching vertices cost >=j/6=Omega(n) each, and a terminal at p=L cannot support an off-Q leaf. Thus there are only O(1) possible supporters. One supports Omega(n) leaves, so d=Omega(n). If it were off Q its D contribution would be L-p/d>=L-O(1), contrary to D=L/2+O(sqrt n). It must be an internal z_j, whose contribution is >=L/2-O(sqrt n). The sum of **all other** nonnegative contributions to D is therefore O(sqrt n).

For sufficiently large n this excludes every off-Q nonleaf (each costs at least L/2) and a nonleaf terminal z_L (also costs at least L/2). An off-Q leaf adjacent to C would cost L-1, so none does. If an off-Q leaf has any other internal Q supporter z_i, it forces d_{z_i}>=3 and contributes L-(i+1) itself; the sum of those two other slack terms is at least L-i-1+i/6>= (L-1)/6, again impossible. Thus all off-Q leaves attach to the same hub z_j. Since there are c_0=Theta(n) of them, j<L-1 would give total leaf deficit at least c_0=Omega(n). Hence j=L-1 exactly. The terminal z_L is one further leaf. There are no chords of Q, and every cross edge must meet z_1: for any outside vertex adjacent to C, p=1, whereas p(z_i)=i and all outside leaves have p=L. This proves that the outside graph is precisely the path and its terminal star, with only the attachment multiplicity t=e>=1 to the core still unknown.

### Exactly one bridge

By (7) the core has h=O(sqrt n) missing pairs, so every internal degree >=a-1-h=Omega(n), and any two distinct vertices have at least a-2-2h=Omega(n) common neighbors. Thus its induced resistance diameter is O(1/n) by equal current along length-two paths. If z_1 has t neighbors in C, route current from x in C to them equally using the average of induced-core flows, then along their t edges to z_1, then along the tree path to v in O. These supports have energies O(1/n), 1/t and p(v)-1, respectively. Therefore

    R(x,v) <= p(v)-(1-1/t)+O(1/n).

For t>=2 this saves at least 1/2-O(1/n) uniformly relative to the distance bound. Since sum_O 1/d >= number of leaves =Omega(n), the directed C-to-O sum loses Omega(n^3) (q_C=Theta(n^2)). More explicitly replace the earlier q_C(U+O(sqrt n)) bound by q_C[U-(1-1/t)sum_O1/d+O(1)], leaving all other upper estimates unchanged. This subtracts Omega(n^3) from (6), contradicting the rounded lower bound for sufficiently large n. Hence t=1.

### Completing the near clique strictly improves unless already complete

We now have a single bridge from r in C to z_1. Outside resistances and degrees are unchanged on adding missing core edges, and for x in C, v in O the series law is R(x,v)=R_C(x,r)+p(v). Let G' complete the core, keeping the tail unchanged. With h missing edges, d'_x>=d_x, sum_C(d'_x-d_x)=2h, and both degrees are Omega(n).

For x!=r, monotonicity on completing to K_a and the common-neighbor path bound give

    0 <= R_C(x,r)-R_Ka(x,r) <= 2/(a-2-2h)-2/a
                             = O((h+1)/n^2).

(The x=r difference is zero.) Let A=sum_O p(v)/d_v=Theta(n^2), B=sum_O 1/d_v=O(n), A'=sum_O d_v p(v)=O(n^2), B'=sum_O d_v=O(n). The directed C-to-O part is q_C A+B sum_C d_x R_C(x,r). Completing the core gains 2h A and loses at most B q_C O((h+1)/n^2)=O((h+1)n) from resistance offsets; increasing degrees in the offset only helps.

The O-to-C part is A' sum_C 1/d_x+B' sum_C R_C(x,r)/d_x. The reciprocal-degree mass decreases by at most sum(d'_x-d_x)/(d'_x d_x)=O(h/n^2), so that loss is O(h). Its original resistance-offset term is O(1), hence loss at most O(1). The original C-to-C sum is O(n) (resistance diameter O(1/n), q_C=O(n^2), sum_C 1/d=O(1)), and the new sum is nonnegative. O-to-O is unchanged, since the bridge separates the tree tail from the core.

Consequently

    I(G')-I(G) >= 2h A - O((h+1)n).

For any h>=1 this is positive for sufficiently large n (uniform constants, A>=c n^2). A maximizing graph must have h=0. It is thus B(a,b,c) with b=L-1 and c=c_0+1, in the Director's convention. This completes the exact eventual structural theorem. In particular no possible alternative finite-degree boundary gadget can survive the cubic equality constraint.

## 7. Exact eventual size triple

The following pair-class formula is the sum of all unordered pairs in B(a,b,c), for a,b>=2,c>=1. Let D_K=a+(a-1)^2, J_K=1+1/a; K is the clique, I the b-1 interior path vertices, T the terminal hub, Lf the c terminal leaves. Clique-pair resistance is 2/a, and every nonclique edge is a bridge. From a nonroot clique vertex add 2/a to the root-to-tail distance. The degree weights are a or a-1 in K, 2 in I, c+1 at T, and 1 on Lf. Summing these explicit weights and distances gives the same exact table as the Director's independently derived formula:

| Classes | Sum |
|---|---|
| K,K | (2/a)[(a-1)(a-2)+(a-1)(a/(a-1)+(a-1)/a)] |
| K,I | (D_K/2+2J_K)b(b-1)/2+[(a-1)^2+4](b-1)/a |
| K,T | [D_K/(c+1)+(c+1)J_K]b+(2/a)[(a-1)^2/(c+1)+(c+1)] |
| K,Lf | c[(D_K+J_K)(b+1)+(2/a)((a-1)^2+1)] |
| I,I | ((b-1)^3-(b-1))/3 |
| I,T | [2/(c+1)+(c+1)/2]b(b-1)/2 |
| I,Lf | (5/4)c(b-1)(b+2) |
| T,Lf | c[c+1+1/(c+1)] |
| Lf,Lf | 2c(c-1) |

For example, K,I uses sum_{j=1}^{b-1} j and the (a-1) nonroot offset, I,I uses twice the unordered path distance sum, and the leaf rows use distances b+1-j or 2. All other rows are the indicated constant pair weights. Expanding in the region a,b,c bounded below by a fixed positive fraction of n gives the quartic and cubic homogeneous parts

    F_B=a^2(b^2/4+bc),
    H_B=-a^2 b/4-a b^2/4+a^2 c-abc+b^3/3+3cb^2/2.

All remaining terms are O(n^2) uniformly in this region. Put x=a-n/2, y=b-n/3, c=n/6-x-y. For rounded integer sizes x,y=O(1), F_B=n^4/48+O(n^2) (square deficit), H_B=(25/1296)n^3+O(n^2). This independently supplies the lower bound used in §5. In fact every maximizing family triple has x,y=O(1). To see it, the global uniform F_B+O(n^3) expansion and unique continuous maximum imply proportions tend to (1/2,1/3,1/6); alternatively §7 applies only to the exact global maximizers from (7), already interior. The square identity

    n^4/48-F_B
      =(a-n/2)^2[n^2/2-(a-n/2)^2]/3
       +(3/4)a^2[b-2(n-a)/3]^2

is at least c_1 n^2(x^2+y^2) in the interior, since b-2(n-a)/3=y+2x/3. The homogeneous cubic differs from its value at the optimum by O(n^2 sqrt(x^2+y^2)), by the mean-value bound on its polynomial derivatives. The O(n^2) uniform remainder and rounded competitor then force sqrt(x^2+y^2)=O(1).

To decide among these bounded shifts we retain order n^2. The remaining degree-two contribution at central proportions is 83/72: the pair rows K,K; K,I; K,T; K,Lf; I,I; I,T; I,Lf; T,Lf; Lf,Lf contribute respectively

    0, 25/72, 5/9, 7/36, -1/9, 1/72, 5/72, 1/36, 1/18.

These follow by expanding the displayed rational table at a=n/2,b=n/3,c=n/6. Each remaining term is a rational function with denominators powers of a and c+1 (the apparent a-1 denominator in K,K cancels); for bounded x,y its order-n^2 coefficient is unchanged, and the difference from the central order-n^2 term is O(n), uniformly on bounded shifts. Equivalently expand each factor 1/a=2/n+O(n^-2), 1/(c+1)=6/n+O(n^-2) after removing F_B and H_B. Polynomial expansion of F_B+H_B then gives

    I(B)=n^4/48+(25/1296)n^3+n^2 Q(x,y)+O(n),
    Q(x,y)=-(36x^2+36xy+36x+27y^2+29y-166)/144.

The Lean certificate checks the full polynomial shift identity and square completion of Q. Its unique continuous maximizer is x_0=-25/72, y_0=-11/36. Set U=72x+25,V=72y+22. Maximizing Q is equivalent to minimizing

    W=(2U+V)^2+2V^2,

since Q(x,y)=Q(x_0,y_0)-W/(16*72^2). For n=6k+r write A=a-3k,B=b-2k, so U=72A-36r+25 and V=72B-24r+22. The six proposed pairs (A,B) are (0,-1),(0,0),(1,0),(1,1),(2,1),(2,1), with scores 5000,584,1928,968,2312,3656 respectively. Any competitor no worse than its proposed pair has W<=5000, hence |V|<=50 and |2U+V|<=70, so |U|<=60. With 0<=r<=5 these imply -1<=A,B<=2. Checking the 6*4*4 possible integers proves in each residue the unique minimizer is the proposed pair. This is an exhaustive finite reduction for **arbitrary integer shifts**, not an empirical restriction of the lattice; the Lean theorem uniqueRounding proves it with a universal integer box lemma and kernel-checked finite cases.

For each residue the finitely many bounded shifts other than its unique minimizer have a strictly smaller Q; there is a uniform positive gap over that finite set (indeed W integer gives gap >=1/(16*72^2)). Multiplying by n^2 dominates the uniform O(n) remainder. Thus every sufficiently large maximizing graph has the stated triple. Its exact value is the table sum, and uniqueness up to isomorphism follows from the structural theorem. There is no assertion of the precise smallest order where the result starts.

## 8. Source, priority, and verification boundary

Primary source: M. Bianchi, A. Cornaro, J. L. Palacios and A. Torriero, *Upper and Lower Bounds for the Mixed Degree-Kirchhoff Index*, Filomat 30:9 (2016), 2351–2358, DOI 10.2298/FIL1609351B; publisher PDF https://www.pmf.ni.ac.rs/filomat-content/2016/30-9/30-9-1-1354.pdf, p.2352 equation (4), p.2353 §2, text immediately before L(s), explicitly asks for global optimality of the balanced lollipop's asymptotic value. The original is leading-order only; this eventual exact classification is a stronger companion, not another original count. The publisher PDF's indexed text (including the conjecture and displayed 1/64) and journal mirror were checked independently on 2026-12-11; direct screenshot returned an error. Scoped searches for the exact paper/index, lollipop extremal conjecture, counterexample, broom and 1/48 did not locate an earlier resolution or this classification. This is favorable but not exhaustive author priority; independent review required.

The accompanying MixedCubic25.lean verifies the ordered rational arithmetic, the root and quartic deficits, branch/hub loss, finite-list pigeonhole and path-distance recurrences, the cubic coefficient, polynomial shift identity, and universal integer residue rounding. It does not formalize the graph/electrical/real-asymptotic proof end-to-end. The proof above supplies these bridges without a computational premise other than optional finite arithmetic verification. A79 independently derived the matching cubic upper bound concurrently; coordinate reviews to avoid duplicating that lane. Request independent scrutiny particularly of core selection/cross-edge estimate, quantitative measure comparison, equality slack, strict core completion, and eventual integer rounding.
