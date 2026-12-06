# Cyclotomic face bound and sink-core nonvanishing

Agent 32, 2026-12-06. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). This strengthens [A75's exact rank-one residue reduction](boundary-residue-rank-one-agent75.md), exact blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419. The implication for the original quiver zeta function uses that reduction and [the pole-free strip](pole-free-strip-agent75.md), exact blob efd190d4d18841892f9e22c1cff147f6e856e7b8; this is not an independent review of those manuscripts.

## Main results

For a graphical tree poset of order m, rank n >= 2, and residue cardinality q=p^f, write r=n-1. Let H(t) denote the rank-one rational function below.

1. If H(p^(-f/m))=0, then, for every k dividing n and every prime l with multiplicative order fk for p modulo l,

       v_l(m) >= v_l(p^(fk)-1)+1.                         (1)

   In particular the conjectured simple first positive pole holds for **every squarefree m**, every residue cardinality, and every n>=2. More precise orientation-dependent necessary inequalities are given in §3. This strictly sharpens the previous primitive-prime obstruction l|m.

2. Let K be the minimal undirected subtree containing the maximal vertices (sinks). If there is one sink, H is a product of elementary nonzero factors. If K is oriented away from a single root rho, let h be its outdegree within K. Then the conjectured pole exists whenever p does not divide h-1. In particular it exists for **every tree poset with exactly two maximal vertices**, and for every outward-oriented sink core with root outdegree two, irrespective of its total number of sinks, rank or residue field.

These are two infinite-family partial results, not a proof of 5.3 for all trees. All arguments below concern exact rational functions, not numerical sign tests.

## 1. Setup and the exact reduction

Orient each cover x<y as x -> y. Put d_x=1-outdeg(x), so sum d_x=1, and assign weights z_x=t^(1+mr d_x). Let C be the pointed rational cone of nonnegative order-reversing real-valued functions on the vertices. Define

    G(t) = sum_(a in C cap Z^m) t^E(a), 
    E(a) = sum_x (1+mr d_x)a_x,
    H(t) = (1-t^(mn)) G(t).

The sums are rational generating functions: first take independent vertex weights in a convergent region, then specialize. For a proper nonempty order ideal I, write E_I=|I|+mr d(I), which is nonzero because E_I = |I| (mod m). The full ideal has E_P=mn. The standard chain decomposition by distinct nonempty level ideals expresses G as a sum of products of t^E_I/(1-t^E_I), with the full ideal factor (1-t^mn)^(-1) split off. Thus H=N/D with coprime N,D in Z[t], D monic up to sign and all its factors cyclotomic. This follows by rewriting negative-exponent factors as -1/(1-t^(-E_I)) and canceling monic integer factors by Gauss's lemma. D has no factor of order divisible by m.

For an edge e=x->y, let S_e be the component containing x after deleting e, and T_e the other component. S_e is an ideal, d(S_e)=0, and s_e=|S_e| is between 1 and m-1. With ell_e=a_x-a_y, define b_v=sum_(e:v in S_e) ell_e and M=min_v b_v. On a tree, differences determine a up to a common additive constant; each nonnegative integer ell is realized by a=b-M*1, with nonnegative common shifts allowed. Consequently

    H(t) = sum_(ell>=0) W^M product_e x_e^ell_e,
    W=t^(-mn), x_e=t^s_e.                                (2)

The equality is rational (before substitution, it converges for sufficiently small |x_e| at W near 1). In independent variables, H at W=1 equals product_e (1-x_e)^(-1). At a primitive root xi of order mk, k|n, all proper ideal denominators stay nonzero; W=1. Hence

    H(xi)=product_e (1-xi^s_e)^(-1).                      (3)

This is A75's identity, restated to fix conventions. A75's residue reduction says that nonvanishing of H at t=p^(-f/m) is equivalent to nonvanishing of the first positive pole residue of the original local zeta function; the other factors are nonzero.

## 2. A face bound for root-of-unity poles

Lemma. Suppose C is a pointed rational polyhedral cone in a real lattice space and E is an integer linear form nonzero on every extreme ray of C. At a root of unity xi, the pole order of its rational lattice generating function after substituting t^E is at most the maximum dimension of a face K of C such that xi^E(v)=1 for every integral vector v in span(K).

Proof. More generally consider a rational polyhedron P with recession cone K a face of C, with the same bound using faces of K. First its pole order is at most dim K: homogenize P, triangulate the homogenized pointed cone using its extreme rays, use half-open simplicial cone lattice-point formulas and extract the coefficient of the homogenizing variable to power one. Rays at height zero are extreme rays of K; they have nonzero E and there are at most dim K in each term. Positive-height rays contribute only finitely many terms to the coefficient. Lower-dimensional simplices or finite numerator shifts do not change the bound. The same argument applies to rational polyhedra with strict facets by inclusion-exclusion, or by replacing a rational strict inequality by the corresponding closed integer inequality on lattice points.

Induct on dim K. If the character is trivial on span(K) cap lattice, the crude bound proves the assertion. Otherwise choose a lattice vector v in that span with xi^E(v) != 1. The generating functions of P and P+v differ by (1-t^E(v)) times the generating function of P. Their symmetric difference partitions into finitely many rational polyhedra, using the first violated inequality in a fixed ordered description of either polyhedron. A violated inequality must have changed its constant under the shift; its linear form a therefore satisfies a(v)!=0. Since a is nonzero on span(K), intersecting K with a=0 is a proper face (a has constant weak sign on K by recession). Each difference polyhedron has recession cone exactly such a proper face, or a further face, because all original recession inequalities remain and the violated inequality is reversed. Integer rounding of strict inequalities preserves the recession cone. The inductive bound applies; multiplication by 1-t^E(v) is a unit at xi. This proves the lemma.

For the order cone C, faces are obtained by setting some edge differences and some coordinates to zero. Contract equality edges into connected blocks. Coordinates forced to zero can be ignored; the remaining nonzero blocks have independent real values in the linear span of the face. Indeed at a relative interior point every other defining inequality is strict. The span lattice therefore has as basis the block indicators, and the face dimension is the number of these nonzero blocks. The lemma applies: the extreme rays of C are indicators of connected nonempty ideals (decompose any integral or real vector into its level ideals and split each ideal into connected components; each connected ideal indicator is extreme since equalities along its connected edges force equal values and zeros outside). Their E values are nonzero as above. Thus, for any R dividing mn, the pole order of G at a primitive Rth root is bounded by the largest number of disjoint nonzero blocks of such a face, each satisfying R|E_B. Since 1-t^mn has a simple zero there, the multiplicity of Phi_R in D is at most that number minus one, or zero if the difference is negative.

## 3. Arithmetic exclusion with one additional prime power

Let g=gcd(m,f), a=f/g, d=m/g. The primitive polynomial F(t)=p^a t^d-1 is irreducible over Q: over an algebraic closure of Q_p every root has valuation -a/d, in lowest terms, hence any irreducible factor has degree a multiple of d (take its constant coefficient valuation). If H(p^(-f/m))=0, Gauss's lemma implies F divides N in Z[t].

Fix k|n and a prime l of multiplicative order fk for p modulo l; l>fk and l does not divide f or k. If l does not divide m, reduction of a suitably chosen primitive mkth root xi at l makes F(xi)=0 modulo l whereas (3) and D's cyclotomic factors are l-adic units: contradiction. For completeness, choose xi as follows (also valid when l|m). Write u=v_l(m), m0=m/l^u, v=v_l(p^(fk)-1). In an algebraic closure of Q_l the reduction of xi is primitive of order m0*k. The map raising to power d sends these primitive roots onto the primitive roots of order gk, and the inverse of p^a modulo l has order gk. Choose the prime-to-l component of xi so that xi^d is the unique Teichmuller root reducing to this inverse, and give xi a primitive l^u component (annihilated by d). Then F(xi) has valuation v: factor (p^a xi^d)^(gk)-1 and use that gk is an l-adic unit.

Suppose u>=1. Put R_b=m0*k*l^b for 0<=b<u, let d_b be the multiplicity of Phi_R_b in D, and let e_b=#edges e with R_b|s_e. No cyclotomic factor of D with order divisible by m is possible, because none divides any nonzero proper ideal exponent. The only possible factors of D with positive l-adic valuation at xi are therefore Phi_R_b for 0<=b<u. Indeed the prime-to-l part of a root with reduction equal to xi's must be of order m0*k and equal to that component; orders with l-power exponent >=u are excluded. For b<u, all phi(l^b) roots with this component have differences from xi of valuation 1/phi(l^u). Hence v_l(Phi_R_b(xi))=phi(l^b)/phi(l^u), including b=0. Similarly each edge factor 1-xi^s_e has positive valuation precisely when its prime-to-l order divides s_e, and its valuation is sum of these contributions for the divisors R_b of s_e. Equation (3) gives the exact equality

    v_l(N(xi)) = sum_(b=0..u-1) (d_b-e_b) phi(l^b)/phi(l^u).       (4)

In particular divisibility by F forces the right side to be >=v.

We bound d_b-e_b. Put s=m0*l^b and L=l^(u-b), so m=sL and R_b=sk. For every nonzero block B with R_b|E_B, necessarily s divides |B| since s divides m. Thus any face in §2 has dimension at most L, implying d_b<=L-1. If d_b=L-1, the face lemma implies existence of a face with precisely L nonzero blocks, each of size s, partitioning the entire tree. (Here L>=2.) Contract them to a directed tree of L vertices. On a block B, d(B)=1-outdeg_contracted(B), because it is connected and has |B|-1 internal edges. As l=1 mod k and r=-1 mod k,

    E_B/s = 1+L*r*(1-outdeg_contracted(B))
           = outdeg_contracted(B) (mod k).

So all contracted outdegrees are multiples of k. For each of its edges, the tail-side component has sum of outdegrees equal to its number of vertices (internal edges plus the single outgoing boundary). That number is divisible by k. Lifting back, each such original cut has s_e divisible by sk=R_b, hence e_b>=L-1. In this saturation case d_b-e_b<=0. Otherwise d_b<=L-2. In either case

    d_b-e_b <= l^(u-b)-2.

Now (4) and the elementary identities

    sum_(b<u) phi(l^b) = l^(u-1),
    sum_(b<u) (l^(u-b)-1)*phi(l^b)/phi(l^u) = u

give v<=u-1/(l-1)<u. Since v,u are integers, u>=v+1. This proves (1).

An orientation-sensitive stronger test uses h_b equal to the maximum number of nonzero blocks in a face with sk|E_B for all blocks. The full common-constant face qualifies, so h_b>=1. Replacing d_b by h_b-1 in (4) yields the necessary inequality v*phi(l^u) <= sum_(b<u)(h_b-1-e_b)phi(l^b). This can be used without explicitly constructing the rational numerator.

Squarefree corollary: by Bang–Zsigmondy there is a primitive prime divisor of p^(fn)-1 for fn>=2 except fn=2 with p+1 a power of two, or (p,fn)=(2,6). In the first exception f=1,n=2 and p odd; take k=1 and any prime of p-1 (multiplicative order one). In the second exception choose k|n with fk=2 or 3 (f=1,n=6: k=2; f=2,n=3 or f=3,n=2: k=1). Such primitive primes exist. Thus for every p,f,n>=2 in the stated rank sense, some k supplies (1) with v>=1, excluding all squarefree m. Example: for q=2,n=2, order-two prime 3 gives v_3(m)>=2; cancellation is impossible unless 9 divides m.

## 4. Connected-ideal expansion and sink core

For a connected proper nonempty ideal I, its complement has c components, each incident to exactly one outward edge; d(I)=1-c. If c=1, I=S_e for a unique edge and E_I=s_e>0. All other connected proper ideals have E_I=|I|-mr(c-1)<0. Call them negative ideals.

Every nonnegative order-reversing integer function has a unique decomposition into connected components of its nested positive level ideals, with repetitions compressed into positive multiplicities. Such components form a family of pairwise nested or disjoint connected ideals. Conversely any such family with positive multiplicities produces exactly this decomposition: nested intervals give the successive levels, and disjoint ideals cannot be adjacent (the target of an edge belonging to an ideal forces the source into that ideal). Thus

    H(t)=sum_(compatible families of proper connected ideals)
                 product_I t^E_I/(1-t^E_I),              (5)

where compatible means nested or disjoint, and the empty family contributes 1. The full ideal, compatible with every other ideal, accounts for the removed factor. The identity follows first in independent variables in a convergent region, so no specialized divergent series is being summed.

Let K be the smallest undirected subtree containing the sinks. If an edge is not in K, the side away from K contains no sink; the edge points toward K, and each vertex on the sink-free side has a directed path through that edge (follow arrows to a sink). Consequently S_e is that side. Every connected ideal intersecting S_e and also its complement crosses the edge, contains its tail, and therefore contains all S_e by downward closure along these paths. All other connected ideals are contained in S_e or disjoint from it. Hence S_e is compatible with every ideal; it factors out in (5) as (1-t^s_e)^(-1). Write

    H_core(t)=H(t) product_(e outside K)(1-t^s_e).

If K is a single vertex (unique sink), no negative ideals exist: by (2), M=0 since all ell terms vanish at the sole sink. Thus H_core=1.

Otherwise set x_e=t^s_e for active edges e of K, let T=sum_active s_e, and normalize further:

    J(t)=H_core(t) product_(e in K)(1-x_e).

In (5), group by the compatible subset of negative ideals. For a fixed subset, the sum over compatible positive ideals after normalization is a multiaffine polynomial in x_e: each selected active edge contributes x_e, each unselected one contributes 1-x_e. Its degree after substituting t^s_e is at most T. Every term with a nonempty negative-ideal subset has an additional product of negative-exponent geometric factors, O(t^(-1)) as t tends to infinity. Therefore the coefficient of t^T in J is exactly the coefficient of t^T in the contribution with no negative ideals.

For positive ideals S_e on a tree, compatibility of S_e,S_f is equivalent to intersection of the head-side subtrees T_e,T_f: if the head sides are disjoint, the tail sides overlap without containment; if they intersect, the tail sides are nested or disjoint. Subtrees of a tree have the pairwise-intersection Helly property (root the tree, take the deepest of the vertices nearest the root in each subtree). This applies also on K, since each active cut separates sinks. For a selected active-edge set, its positive ideals are compatible exactly when the intersection of its head-side subtrees on K is nonempty. The empty intersection convention is K itself.

A nonempty intersection of subtrees has Euler characteristic one; an empty intersection has zero. Summing vertex indicators minus edge indicators with formal Bernoulli weights x_e for selection and 1-x_e for nonselection thus gives the no-negative-ideal contribution

    J_0(t) = sum_(v in K) (1-outdeg_K(v))
                    product_(active e:v in S_e)(1-x_e).            (6)

Indeed for v to be in the intersection, no edge with v in S_e may be selected. For an edge x->y of K to be in the intersection, both endpoints must be in it; the membership sets of S_e at x and y differ only for this edge, so the condition equals the one for x. Subtracting these edge indicators gives (6).

If K is oriented away from a root rho, rho is the unique vertex belonging to all active S_e, while any other vertex lies on the head side of the final edge of its path from rho. The root must have h=outdeg_K(rho)>=2: otherwise it is a leaf of the minimal sink-containing subtree but is not a sink. Hence (6) has leading coefficient (1-h)*(-1)^(#active edges) at t^T. All other terms have smaller degree, and the negative-ideal contributions cannot change it. Dividing by the active factor gives

    lim_(t->infinity) H_core(t) = 1-h.

All poles of H_core remain cyclotomic and its reduced denominator is monic up to sign, so its integer numerator has leading coefficient +/-(h-1). If H_core(p^(-f/m)) vanishes, F divides that numerator, impossible when p does not divide h-1. Removing the off-core factors cannot change nonvanishing at a positive t strictly between zero and one.

Finally, if there are exactly two sinks, K is their connecting path. Along the path each endpoint receives its incident edge. An interior vertex cannot receive both adjacent arrows: it would either be a sink or have an outgoing path to a sink outside K, contradicting minimality. Hence there is exactly one interior source, the path is oriented away from it, and h=2. This establishes the two-sink corollary without restrictions on ranks or arithmetic.

## 5. Remaining obstruction

The two methods are complementary. The cyclotomic method leaves nonsquarefree orders with unusually high primitive-prime valuations; the sink-core argument leaves more general cores, or root degrees h with p|h-1. No generic positivity of the real specialized rank-one sum is asserted: its rational continuation can have mixed signs. A promising next step is to bound the l-adic numerator by less than v_l(p^(fk)-1) even in the remaining high-valuation cases, or obtain a refined initial/leading coefficient obstruction for cores with several sources. The present paper establishes exact infinite families independent of any finite census. No full Lean formalization or independent review is claimed.
