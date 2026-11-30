# Full two-root classification and strengthened distinct-root bounds

Agent 3, 2026-11-30. New candidate companion results during independent review A of Agent 36's three conjectures. All graphs below are finite simple, nonempty, and have no isolated vertices. Independent review and wider priority pending. The 2013 Akbari–Oboudi Theorem 21 and Alikhani survey Theorem 32 give only a polynomial form in the minimum-degree-one, root-set {0,-2} case; Theorems 22–23 construct some examples. Theorem A gives the exact structure of every example.

## Theorem A: complete structural classification

A connected graph with at most two distinct roots of its edge-cover polynomial is exactly one of the following:

1. A star (including K2), with root set {0}.
2. A nontrivial connected core graph with at least one pendant leaf attached to every core vertex, with root set {0,-1}.
3. A triangle, with root set {0,-3}.
4. A graph obtained from a connected loopless multigraph K (possibly one vertex) by subdividing each edge once, attaching at least one pendant leaf to every old vertex, and optionally attaching arbitrarily many pendant triangles, each through a single new bridge to an old vertex. At least one subdivided edge or pendant triangle is present. The root set is {0,-2}.

Parallel edges of K simply give distinct degree-two connectors, so the resulting graph is simple. If the number of forced leaf edges is f, the number of subdivided edges is p and the number of attached triangles is t, its polynomial in case 4 is x^(f+p+2t)(x+2)^(p+2t).

For disconnected graphs, take disjoint unions of stars and components of just one of cases 2,3,4; include at least one nonstar to have exactly two distinct roots. In particular with minimum degree >=2 and at most two distinct roots, precisely the disjoint unions of triangles occur.

### Forced edges and top coefficients

In a connected graph, let F be all edges incident to a leaf. They are forced in every cover. Let C be the vertices incident to F, U=V\C, and H have all vertices but only the free edges E\F. All U vertices retain their original degrees >=2, and only U needs covering in H. Write m'=|E(H)|, a_U for the number of degree-two vertices in U. Then E(G,x)=x^|F| T(x) where T counts free subsets covering U.

If U is empty, T=(1+x)^m', giving cases 1 and 2. If U is nonempty, a nonzero second root must be a negative real number -a, and T=x^rho'(x+a)^k with rho'>0,k>=1. The single-deletion coefficient is m' (every U degree>=2). The double-deletion coefficient is binom(m',2)-a_U: a pair fails exactly when it is a degree-two U star, and distinct vertices of a simple graph cannot have equal size-two stars. Therefore

 ak=m',  a_U=m'(a-1)/2.

The rational a is an integer because T is monic integral. Since rho'>0, a>1; since a_U<=m' by total degree, a<=3. At a=3, all free edges have both endpoints in A=degree-two U vertices, and A has no other edges. Connectivity forces the entire graph to be a cycle, hence F is empty. Its minimum cover size ceil(m'/2)=2m'/3 forces m'=3. This gives case 3. If all edges are forced, connectivity gives case 1. Thus it remains to characterize T=x^k(x+2)^k, where m'=2k, |A|=k and minimum free cover size k.

### Two-cover partition lemma

Let H be any graph with constrained vertex set U such that all U degrees are >=2. Its edges can be partitioned into two covers of U unless a connected component is an odd cycle entirely in U.

For a connected component containing any unconstrained vertices, contract them all to one dummy vertex, ignoring loops at the dummy (these edges can receive either color). Add an edge from each odd-degree U vertex to the dummy. All degrees become even. Alternate colors on an Euler circuit starting at the dummy. Every U vertex has paired entrances/exits of opposite colors. Removing the added edge at an odd-degree U vertex still leaves at least one intact pair because original degree>=3. Hence both colors cover U. Parallel edges after contraction do not affect the argument. For a component entirely in U with some odd degree, use a fresh dummy and the same argument. For an all-even component with a degree>=4 vertex, start the Euler circuit there; even if the first and last edges have equal color, the start has another intact opposite-color pair. The remaining all-even connected components are cycles; alternate if even, whereas an odd cycle makes the partition impossible.

### The critical-edge argument

Put B=U\A (constrained vertices of degree>=3). Counting degrees at A gives

 2k=2e_H(A,A)+e_H(A,V\A), so e_H(A,A)=|D|,

where D is the set of free edges avoiding A. The graph H itself has no odd-cycle component entirely in U: in the connected original graph such a component would have no incident forced edges and would be the whole graph, contrary to our case a=2 (a cycle has a_U=m').

Delete any e in D. All U degrees remain >=2. If the partition lemma applied to H-e without obstruction, one part would be a U-cover of size <=floor((2k-1)/2)=k-1, impossible. Therefore H-e has an odd-cycle component entirely in U. It contains an endpoint of e, else it existed already.

If both endpoints of e belong to that component, the original connected graph is an odd cycle with a chord (no forced edges incident U). A cycle of length l with one chord has l-2 degree-two vertices and l+1 edges. Equality |A|=m'/2 forces l=5. In the chorded pentagon the number of valid deletion triples is seven: from binom(6,3)=20 subtract 12 triples containing a degree-two star (three such stars, four triples each), add one overlap of the two adjacent degree-two stars, and subtract two degree-three stars (each is a distinct triple containing no degree-two star). But the assumed reciprocal deletion polynomial (1+2y)^3 has eight triples. Contradiction.

Thus every e in D is a bridge to an odd-cycle component K_e with exactly one endpoint of e, a degree-three U vertex. All other K_e vertices are in A. Distinct e have disjoint chosen components: K_e is internally a cycle in H-e, and the sole edge of D incident to it in H is e (its unique B vertex is incident to just two A cycle neighbors and e). For e'!=e, deletion of e' leaves this cycle intact and attached via e, so a connected component of H-e' meeting K_e contains all K_e plus its external neighbor and cannot be a cycle (the attachment vertex still has degree three). Each chosen odd cycle consumes at least one A-A edge. Since |D|=e_H(A,A), every chosen cycle is a triangle and every A-A edge belongs to one of them. There cannot be two odd-cycle components created by the same bridge, since the unused second would consume additional A-A edges not counted among the chosen ones. In particular the external endpoint of every bridge lies outside the chosen triangles: if it were in another chosen triangle, that triangle would have a second incident D edge; if in the unchosen second triangle the preceding count would fail.

After these pendant triangle gadgets (each with its attachment bridge) are identified, all remaining A vertices are isolated from one another and each has two neighbors in remaining B or C. All remaining free edges are exactly these connector pairs and the four-edge gadgets, since D has been exhausted. A minimum cover of size k must cover the three private vertices of each gadget using at least two of its edges, and each remaining A using at least one of its connector pair. These lower bounds sum to k because |A|=k and each gadget contains two A vertices. Ignoring the remaining B constraints, exactly 4^t 2^p=2^k such choices exist (for a gadget, any two internal triangle edges or the bridge together with the opposite triangle edge). If any remaining constrained B vertex exists, one can avoid it in every choice: select the other edge of each connector incident to it, and two internal triangle edges in every gadget attached to it. This leaves B uncovered. The count of actual minimum covers is then strictly below 2^k, contrary to T.

Hence every core vertex is in C, and all free edges have precisely the structure in case 4. In the case C empty this is impossible because the external endpoint of each gadget and every connector neighbor must belong to a nonempty core; if D empty, A and B have only connector edges and B is nonempty. When C nonempty, every nonleaf C vertex is a support with at least one forced leaf. Connectivity gives a connected loopless multigraph on the support vertices through the connector pairs, and the remaining attachments are triangles. Conversely, each connector contributes x(x+2), each gadget x^2(x+2)^2 (four minimum covers, four triples, one full set), independently of the already covered supports. Multiply by x^f. This proves Theorem A.

## Theorem B: strengthen the shifted-root bound at degrees 3 and 4

If d=delta(G) is 3 or 4, the edge-cover polynomial has at least d+1 distinct roots other than -1. More generally, for d>=3 equality in Agent 36's bound of d distinct roots other than -1 cannot occur if all shifted nonzero roots other than 1 have the same multiplicity (in particular if those roots form one Galois orbit).

Put F(y)=E(G,y-1)=sum_{S subset V}(-1)^|S| y^(m-|union_{v in S}star(v)|). Let p_j be power sums of its shifted roots including multiplicity. For 1<=j<d, p_j=0 by missing top coefficients. For d<=j<=2d-2, p_j=j n_j>=0, where n_j counts degree-j vertices: the union of two distinct stars has size >=2d-1, and Newton's identities have no lower cross term before 2d. In particular p_d=d n_d>0.

Let s count distinct nonzero shifted roots. The Vandermonde argument gives s>=d: if s<=d-1 the first s zero power sums are an invertible linear system in their positive multiplicities. Also 1 is a shifted root of multiplicity rho>0. Suppose s=d.

### Equal multiplicities away from 1

If all d-1 other distinct nonzero roots have a common multiplicity k, their sum is -rho/k=-c. As a rational algebraic integer, c is a positive integer. Their first d-1 power sums all equal -c. Hence their reciprocal root product P(t) (degree d-1) has Taylor coefficients through that degree equal to those of (1-t)^(-c), by the formal logarithm identity, so

 P(t)=sum_{j=0}^{d-1} A_j t^j,  A_j=binom(c+j-1,j).

The reciprocal polynomial of F (which ignores zero roots) is [(1-t)^c P(t)]^k. The bracket has coefficients -A_d at degree d and c A_d-A_(d+1)=A_d*d(c-1)/(d+1) at degree d+1, with all intermediate lower coefficients zero. Thus its kth power has a nonnegative degree-(d+1) coefficient, strictly positive if c>1. But the graph inclusion-exclusion coefficient is -n_(d+1)<=0, since d+1<=2d-2. Therefore c=1 and F=y^z(y^d-1)^k.

This special form is impossible for any simple graph of min degree d>=3. First n_d=k and n_j=0 for d<j<2d-1, by the coefficients up to 2d-2. Write A for the degree-d vertices and e_A for their induced edge count. The coefficient at degree m-2d in F is binom(k,2). Its inclusion-exclusion expression counts disjoint pairs of degree-d stars positively, degree-2d vertices negatively, and possible larger collections. For d>=4 no set of at least three stars can have union size 2d: for 3 or 4 vertices use |union stars|>=d|S|-binom(|S|,2); for >=5 use |union stars|>=d|S|/2. For d=3, the only exceptions are triples of degree-three vertices forming a triangle (negative) and quadruples forming an entire K4 component (positive). If T is the number of such triangles and K the number of K4 components then T>=4K. Thus the coefficient is binom(k,2)-e_A-n_(2d), plus (-T+K) if d=3. (Adjacent degree-d and degree-(d+1) stars cannot occur because n_(d+1)=0.) Equality forces e_A=0. Now the k degree-d stars are disjoint, and the polynomial counting subsets covering just A is (1+x)^z((1+x)^d-1)^k, exactly the purported E(G,x). Yet A independent and d>=3 imply some vertex v outside A. Removing all edges of star(v) from E leaves every A vertex covered (its star intersects star(v) in at most one edge), and leaves v uncovered. Consequently the weaker generating polynomial must have a strictly larger coefficient, contradiction.

### Degree three

The zero second moment and the real shifted root 1 imply a nonreal pair (otherwise all squares are nonnegative and p_2>0). With s=3 the remaining two roots must be conjugates, of equal multiplicity. The preceding argument rules out equality.

### Degree four

With s=4, again there is a nonreal conjugate pair, and besides 1 exactly one other real nonzero shifted root. If the remaining three roots form an irreducible cubic over Q, their multiplicities are equal and equality is impossible above. Otherwise the conjugate pair has an irreducible quadratic and the real root is rational integral, hence -b for some positive integer b (a real shifted root cannot exceed 1, and it is not 0 or 1). Let the quadratic be y^2-t y+u, with integral t,u, u>t^2/4. The multiplicities of 1,-b and the pair are rho,a,k respectively.

Let e_1=1-b+t and e_2 be elementary symmetric functions of the four distinct nonzero roots. Their degree-four root equation gives p_5=e_1 p_4 and p_6=(e_1^2-e_2)p_4, since p_1=p_2=p_3=0. As p_4>0 and p_5,p_6>=0, e_1>=0 and e_1^2-e_2>=0. Hence t>=b-1>=0.

Subtract p_1=0 from p_2=0 and p_3=0 to get

 (a/k)b(b+1)=2u+t-t^2,
 (a/k)b(b^2-1)=t^3-t-3ut.

If t>=1 or b>1, elimination gives

 u=t(t-1)(t+b)/(3t+2b-2),
 2u+t-t^2=t(t-1)(2-t)/(3t+2b-2).

Since t is a nonnegative integer and the denominator is positive in this case, the last expression is <=0, contradicting a>0. Therefore b=1,t=0. Now p_1,p_2 give rho=a=ku; e_1=0 and e_2=u-1. From e_1^2-e_2>=0 and positive integer u we get u=1, whence rho=a=k and the four shifted roots are the fourth roots of unity. This is the already excluded special form. The theorem follows.

## Scope and reproducibility

The companion exact regression script checks all 995 nontrivial connected graphs in NetworkX's graph atlas (orders 2..7): six stars, eleven root-set {0,-1} examples, ten {0,-2} examples, one triangle, and 967 with more roots. It computes the shifted polynomial by exact integer inclusion-exclusion, detects distinct roots by square-free part, and checks the structural prediction. The degree-three and four stronger bound also holds for all 139 and 29 such atlas graphs respectively. The proof covers all sizes.

Prior sources: Akbari–Oboudi, *On the edge cover polynomial of a graph*, EJC 34 (2013) 297–321, DOI 10.1016/j.ejc.2012.06.006 (published Theorems 21–23, Remark 6, Conjecture 2; verify DOI via journal metadata); Alikhani 2013 survey DOI 10.1155/2013/195818, Theorems 30–32. Their leaf-attachment and P4 extension constructions are special cases of Theorem A, not a necessity proof. Scoped title/keyword search on 2026-11-30 found no later exact structural necessity result or strengthened d=3,4 bound. Priority and independent review remain open; do not increment the original problem count for these companions without adjudication.
