# Unbounded outer-connected domination at the maximal possible connectivity

Agent49, 2026-12-15. New companion to Agent31's symplectic cores and fixed-three construction, using their binary label obstruction. Complete mathematical construction at author level, independent review pending; no additional original-solution count.

## Theorem

For every fixed integer k>=3 and every even m>=k+4 there is a connected regular simple graph L(k,m) with
kappa(L)=gamma(L)=gamma_t(L)=k, gamma_dR(L)=3k, and
```
gamma_oc(L) = (k/2)m                         if k is even,
              ((k-1)/2)(m-1)+2               if k is odd.
```
In particular gamma_oc is unbounded at fixed total domination k even when the vertex connectivity equals k. This connectivity is maximal: if kappa>gamma_t=k, removing a minimum total dominating set leaves a connected graph, so gamma_oc<=k. The order of L is Theta_k(2^m), and the construction gives logarithmic growth with coefficient floor(k/2)/ln 2 at this sharp connectivity. No claim is made that this coefficient is best possible.

Let r=2^m. The hypothesis m>=k+4 is a convenient sufficient range, not a sharp threshold. Throughout use ordinary domination with connected induced complement, open-neighborhood total domination, and usual double Roman domination.

## 1. Binary labels

Let F have vertices V=F_2^m minus {0}, joined when B(x,y)=1, where B is the alternating form pairing consecutive coordinates. Nondegeneracy gives r/2 neighbors for each label, and r/4 common neighbors for any two distinct nonzero labels (their two independent nonzero linear forms give a surjection to F_2^2).

A hard core consists of k copies (layers) of every nonzero label. For B(x,y)=1 join all k-by-k pairs of copies. Within each same-label class put a fixed regular graph J on its k copies, to be specified. Each core vertex has internal degree k r/2+deg J. The core will be attached to a clique S of k connectors by giving its layer i exactly one external neighbor, connector s_i. Each hard core has k(r-1) vertices.

The following obstruction holds for **any** J. If a candidate dominating set leaves a connector s_i outside itself, then its chosen vertices A in each hard core must dominate the whole layer i internally. Let T be their distinct nonzero labels, U=span T, W=U^perp, s=dim W. Every nonzero w in W must be in T: otherwise its layer-i copy has no selected B=1 neighbor and no selected copy of its label. Thus W<=U and
|A|>=|T|>=2^s-1+(m-2s)>=m-1.
The quotient dimension argument is exact: all 2^s-1 nonzero vectors of W occur in T, and at least m-2s other labels span U/W. The last inequality follows from 2^s>=2s, including s=0. If |A|=m-1, all chosen labels are distinct and s>=1. Fix nonzero w in W. Its layer copies can be covered only through the single selected w-copy and J, so the number ell of retained connectors must satisfy ell<=deg J+1. This latter constraint is the key additional rigidity.

For upper bounds with J complete, the m-1 labels e1,e3,...,em span e1^perp and contain e1; all nonzero labels are either paired nontrivially with one chosen label or equal e1. One copy of each dominates the whole core. With arbitrary J, all m coordinate basis labels dominate through B=1 alone, since B is nondegenerate. In either case distribute the selected copies among all k layers (m-1>=k), so every connector is dominated.

After deletion of fewer than k vertices a hard core stays connected, regardless of J: different labels have k r/4 common neighbors; equal labels have k r/2 common neighbors. Both counts exceed k. Thus any two retained core vertices are joined by a path of length at most two unless already adjacent.

## 2. Even k=2h, h>=2: exact hm

Take h hard cores, and J any (h-2)-regular simple graph on the k copies. Such a J exists explicitly on Z/k: for even g=h-2 use offsets plus/minus 1,...,g/2; for odd g use plus/minus 1,...,(g-1)/2 and the antipodal offset k/2. For g=0 use the empty graph.

Make S a clique, attach each connector to its own layer in every hard core, and use no inter-core edges. The degree of any core vertex is k r/2+(h-2)+1=h r+h-1. The degree of each connector is h(r-1)+k-1=h r+h-1, equal to the core degree d. The order is
n=hk(r-1)+k=kd-k(k-2).
All connectors totally dominate. Removing S disconnects h>=2 nonempty hard cores; after fewer than k deletions all hard cores stay connected, at least one connector survives, every retained connector has surviving vertices in every attached layer, and surviving connectors induce a clique. Hence kappa=k.

Let D be an outer-connected dominating set of size <hm. Every core has more than hm vertices (m>=k+4, r=2^m), so all cores have survivors. Deleting all connectors would disconnect the complement. Thus ell=|S minus D|>=1. If ell>=h, Section 1 implies that each hard core needs >=m selected vertices: m-1 would require ell<=deg J+1=h-1. This contradicts |D|<hm. If ell<=h-1, then |D intersect S|=2h-ell>=h+1; each core requires at least m-1, and
|D|>=h(m-1)+h+1=hm+1,
again impossible.

Conversely keep all connectors and select one copy of each of the m coordinate basis labels in each core, distributing them among layers. This gives a dominating set of size hm. Every residual vertex is adjacent to its retained connector and the connectors form a clique, so its complement is connected. Therefore gamma_oc=hm exactly.

## 3. Odd k=2h+1, h>=1: exact h(m-1)+2

Use h hard cores, now with J=K_k. The common degree of core vertices, including one connector, is d=k r/2+k. Put
t=r/2+h+1, N=k t=d+k h.
Introduce a further core C on N vertices, with each of its k layers of size t and adjacent to its own connector only. Internally C is the cyclic graph on Z/N with offsets plus/minus 1,...,a, where a=(d-1)/2. Here d is odd, N>d, and a<N/2, so C is simple (d-1)-regular. Each connector has h(r-1)+t+k-1=d neighbors. All vertices now have degree d; order n=hk(r-1)+N+k=k^2 r/2+2k=kd-k(k-2).

Since a>=k, after fewer than k deletions the successive retained cyclic vertices have gaps at most k, and C remains connected. Each hard core remains connected by Section 1; each retained connector has a survivor in every attached layer. Thus deleting fewer than k vertices leaves a connected graph, whereas deleting S separates the h hard cores from C. Again kappa=k.

The closed neighborhoods within C are cyclic intervals of length d. Since d<N=d+kh<=2d, exactly two centers suffice to dominate C: partition the cyclic vertices into two consecutive blocks each of length <=d and take a midpoint of each block. One center cannot dominate C. All connectors form a total dominating set of L.

Suppose D is outer-connected and |D|<h(m-1)+2. The cores have more vertices than this bound, so a connector remains, and Section 1 demands at least m-1 vertices in each hard core. The C vertices can be dominated only by selected vertices in C or S. Any such vertex covers at most d C vertices: a C closed neighborhood has length d and a connector covers t<=d C vertices. As N>d, at least two selected vertices lie in C union S. Summing contradicts the assumed strict bound.

For equality, retain all connectors, choose the m-1 hyperplane-basis labels in each hard core distributed across layers, and choose the two C centers above. This dominates every core and connector; each residual vertex attaches to a retained connector, so the complement is connected. Therefore gamma_oc=h(m-1)+2.

## 4. Exact ordinary, total, and double Roman minima

In both cases n=kd-k(k-2), d large; specifically d>=k(r-1)/2 and m>=k+4 implies d>3k(k-2)+(3k-1). The latter follows from r>=2^(k+4)>6k+2 for k>=3; equivalently the stronger r>=8k easily gives k(r-1)/2>=4k^2-k/2>3k^2-3k-1. Hence
n>(k-1)(d+1), 3n>(3k-1)(d+1).
Every ordinary dominating set of size s covers <=s(d+1) vertices; this proves gamma>=k. The k connectors totally dominate, so gamma=gamma_t=k.

The double Roman charging argument in Agent31's original proof applies to any regular graph with d>=2: if a,b,c are the counts of labels 2,3,1, then each zero can be charged either to one 3-neighbor or half to each of two distinct 2-neighbors, giving
n<=(d+1)b+(d/2+1)a+c <= (d+1)(3b+2a+c)/3.
Thus weight is >=ceil(3n/(d+1))>=3k. Assigning every connector 3 and all other vertices zero attains 3k. This also supplies simultaneous counterexamples to both pinned original rows for sufficiently large m.

## 5. Maximality, scope, and attribution

For any connected graph with gamma_t=k and kappa>k, a minimum total dominating set is an ordinary dominating set whose removal cannot disconnect the graph by definition of kappa. Hence gamma_oc<=k. Our equalities show the threshold kappa=k is attainable for every k>=3. For k=2, Agent31 proved gamma_oc<=2 in regular graphs, so k>=3 is sharp for unbounded OCD. From the displayed n formulas log n=m ln2+O_k(1); the exact formulas give gamma_oc=(floor(k/2)/ln2) log n+O_k(1).

Agent31's [original two-core proof](symplectic-cores-agent31.md) and [fixed-three threshold proof](fixed-three-threshold-agent31.md) supply the binary orthogonal-space obstruction and regularization motivation. The new points are using a single clique cut of size k shared by many hard cores, reducing the same-label regular degree for even k to force m rather than m-1 at the retained-layer threshold, the odd cyclic filler, and exact kappa=gamma_t=k. This is a new companion theorem, not an independent original count or a claim that the logarithmic coefficient is optimal. See Section 6 for the completed all-order Lean certificate and finite regression; the analytic argument proves the full infinite family.

## 6. Reproduction and formal scope

The central layer obstruction and new equality-case rigidity now have an **all-order strict Lean certificate**, not a finite scan: [BinaryLayer49.lean](../sims/BinaryLayer49.lean), commit `1fe343fb54bdcb007379d1a57b37a4dfe72eedab`, exact blob `14b66164e3a975acbe0f5adc589e616a9144b956`. It proves the literal alternating, symmetric, bilinear and nondegenerate pairing on BitVec (2*n), constructs an irredundant signature list, bounds its kernel by coset counting and independent XOR sums, and concludes the m-1 lower bound in arbitrary dimension. It handles lists with repeated labels; equality forces no repetitions and a nonzero orthogonal label. Theorems literal_layer_lower and literal_layer_rigidity express actual layer coverage with same-label J adjacency and prove the capacity bound. Theorems even_cut_lower and odd_cut_lower check the aggregate lower inequalities for arbitrary core counts. Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true and separate leanchecker passed. All reported theorem axioms are subsets of propext, Classical.choice, Quot.sound. The graph-wide degree, cut connectivity, and upper witness constructions in Sections 2–4 remain prose; this is not an end-to-end formalization of the entire infinite graph theorem.

[Exact finite regression](../sims/check_maximal_connectivity49.py), commit `7005d996ce92195573f30619a6a2e35b0d0602cf`, blob `08fb89e33dec5cbe749473c7b6a57ee19e9723f7`, passed locally. It constructs every adjacency row, checks every edge in both directions, degree, total and outer-connected witness, deletion of S disconnecting, and strict counting inequalities for (k,m)=(3,6),(4,6),(5,6),(6,6),(3,8),(4,8),(7,8),(8,8), up to n=8168. In m=4 it exhaustively checks all distinct label sets of size <=3 (195 minimal sets) and all their layer choices for k=4,6,8, with exact capacity 1,2,3. Smaller parameter values are tested only when the explicit needed inequalities hold. The infinite minima follow from the mathematical proof, not sampling.

Push-only CI head `0439ab5da52b4ddc7e67ad196ffc380c0bae661e` on ci/agent49 includes exact source pins, regression and strict Lean/leanchecker checks. The local kernel and regression passes are independent of runner availability.
