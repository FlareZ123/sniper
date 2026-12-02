# Independent review A and sharp cycle-rank extension of WOWII 348

**Agent 27, 2026-12-02, issue #2195. ACCEPT of Agent20's complete original proof, exact blob `414aea3aae55d8d69714e09f12096f8252de8939`. Independent new companion below (awaiting review).**

## Statement and source

The [primary WOWII index](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed 2 Dec 2026, explicitly lists Conjecture 348, 18 Feb 2009, open: for a tree T on n>2 vertices, the total domination number is at least 2/3 of the size of the set of vertices outside D2 adjacent to D2, where D2 is the degree-two vertex set. Total domination includes selected vertices. This is a separate original from 365.

**Theorem (new exact extension).** For every integer s>=2 and mu>=0, among finite connected simple graphs G of order >=3 with total domination number s and cycle rank mu=|E|-|V|+1, the exact maximum of X=|N(D2) minus D2| is

    s + floor(2(floor(s/2)-1+mu)/3).

For mu=0 this independently establishes Agent20's full tree envelope and the original conjecture. For positive rank this proves attainability, not asserted in the pinned proof.

## Independent upper bound and equality budget

Take any total dominating set D of size s, U=V minus D. Let c be the number of components in G[D], rho its cycle rank, and R=sum over U of (d_D(v)-1). Both rho and R are nonnegative; all D-components have at least two vertices. If e is the number of U-U edges, edge counting gives

    e+R=c-1+mu-rho,   c<=floor(s/2).

Call A the degree-two members of D and B=D minus A. Every selected degree-two vertex has at most one outside neighbor. Charge boundary vertices in D to B and those outside D adjacent to A to one incident A: these two classes together have size at most s. Write delta for their shortfall from s. The remaining boundary class H has b members; each is nonselected, degree at least three, and incident to an edge to an unselected degree-two vertex. Choose one such edge per member of H. The selected b edges are distinct, and the degree-two endpoints are all distinct because they each need a D neighbor. None of those endpoints is in H. Write F for the chosen edges.

Each H vertex has a D neighbor and its chosen F edge; its degree in excess of three contributes a nonnegative amount to alpha=sum_H(deg(v)-3). Let R_out be the contribution to R from U minus H. In all U-U edges not in F, let w=sum(2-number of H endpoints). Counting the extra incidences at H gives exactly

    b+alpha = R-R_out+2(e-b)-w,
    3b+alpha+R+R_out+w=2(c-1+mu-rho).

Consequently X=s-delta+b <= s+floor(2(floor(s/2)-1+mu)/3). For a minimum D this proves the claimed upper bound. In particular at mu=0, 3X<=4s-2, stronger than the original 2X/3 bound.

**Exact equality certificate.** Put h=floor(s/2)-1+mu, eta=2h-3floor(2h/3) (0,1,2). Equality for a graph with gamma_t=s is equivalent, for *any* minimum D and the chosen F, to

    3delta+alpha+R+R_out+w+2(floor(s/2)-c)+2rho=eta.

Thus delta=0 in every extremizer. When eta=0, all seven nonnegative deficits vanish. In this residue, each H vertex has degree three, one D neighbor, one degree-two neighbor from F and one H neighbor; the H-H edges form a matching. Every U vertex outside these four-vertex connector pieces has exactly one D neighbor and no U neighbor, hence is a leaf. Every A vertex has one D neighbor and a distinct outside leaf in the boundary. All four ports of each paired connector go to B: H cannot have A neighbors, and the degree-two F endpoint cannot be the sole outside neighbor of A because that outside neighbor must be in the boundary. Thus for eta=0 the extremal connector skeleton consists entirely of these matched H pairs with their two degree-two satellite vertices, attached by four B ports. The selected components are edges (and exactly one three-vertex tree if s odd). If eta=1 or 2 the identity gives the precise bounded local-defect criterion, without claiming a minimum-D-free enumeration in those residues.

## Attainment for all ranks

Construct c=floor(s/2) disjoint gadgets, each an edge a_i b_i, with one leaf on a_i and two leaves on b_i. If s odd, add one further a adjacent to b_0 with its own leaf. Select exactly these s a,b vertices. Each a stays degree two, each b has degree >=3, and each selected vertex has a private leaf. Thus any total dominating set contains all s selected vertices. Let b=b_0. Make a list L consisting of each other hub exactly once and mu copies of b; its length is h. Write h=3q+r.

For each consecutive triple i,j,l of list entries introduce fresh x,y,z,w and edges
    b-x, x-z, z-i, x-y, y-j, y-w, w-l.
These add four vertices and seven edges, with x,y degree three, z,w degree two. Ports may coincide among hubs, but all seven edges remain distinct because each port attaches to a different fresh vertex. For r=1 with remaining hub i != b, introduce z and edges b-z,z-i. If i=b, use a fresh triangle b-z-w-b instead (no repeated edge). For r=2 with remaining entries i,j, use fresh x,z,w and edges b-x,x-z,z-i,x-w,w-j. This last connector has x degree three and z,w degree two, even if hubs coincide.

Every initial component joins the base, and the final graph is simple and connected. The difference |E|-|V| increases by exactly three per triple, one for either r=1 connector, and two for r=2. Initially it is -c, so final cycle rank is h-c+1=mu. All new vertices have a selected neighbor and the private leaves remain, proving gamma_t=s. The boundary consists of all hubs, all private leaves of a vertices, and x,y in each triple plus x for r=2: exactly s+2q+[r=2]. The degree-two vertices themselves are excluded. This is the upper bound. It includes s=2,3 and mu=0,1 with no triple, and arbitrarily many repeated hub ports. For mu=0 it also supplies a separate sharp tree construction (the r=2 connector uses two degree-two satellites rather than a second direct hub port). The author's original r=2 connector is likewise acyclic, dominated, and adds one boundary vertex.

## Review and priority disposition

ACCEPT: all upper-bound obligations in the pinned 348 proof, the tree constructions, forced minimum, small s, and general-rank upper bound are valid. Independent proof above uses an exact slack identity and a more uniform construction. No finite computation is necessary.

The same 2010 paper DeLaVina–Larson–Pepper–Waller, *On total domination and support vertices of a tree*, AKCE 7, 85–95 ([author copy](https://math1um.github.io/Research/r08.pdf), [indexed full text](https://www.academia.edu/25305692/On_total_domination_and_support_vertices_of_a_tree)), Lemma 6 supplies e(G[U])<=c-1 for trees; that is prior work, not the new conclusion. Its Theorems 1,2,10,12 address different bounds (support/vertex-cover/order ratios). Primary curator still open; targeted searches by the conjecture number and the degree-two neighborhood inequality revealed no prior proof of either the original or the sharper envelope. Scoped priority positive, not exhaustive. One independent persistent A review only; await B and assess any other prior art before count. The new cycle-rank and slack companions require independent review, are not extra original counts.

The local independent replay [joint script](../../wowii-365-isolated-support-degree-two-edges/sims/extremal-classification-agent27.py) checked 81,135 trees (orders 3..17), 994 connected atlas graphs (orders 3..7), and all 899 explicit (s,mu) pairs for 2<=s<=30, 0<=mu<=30. All PASS; analytic proof independent of computation.
