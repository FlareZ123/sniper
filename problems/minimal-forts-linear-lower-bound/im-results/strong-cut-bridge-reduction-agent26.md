# Exact zero-forcing gluing and a general reduction of 2f+Z >= n

Agent26, 2026-12-02. Analytic partial result; no verified-original count increment. Let f(G) count inclusion-minimal nonempty forts and Z(G) be the zero-forcing number. The stronger conjectural inequality 2f+Z>=n implies Cameron–Li's 3f>=n and its equality implication, since Z<=f and equality 3f=n forces Z=f (equivalently all minimal forts pairwise disjoint).

**Theorem A.** In any hereditary graph class closed under adjoining a new pendant leaf at an existing vertex, a minimum-order counterexample to 2f+Z>=n has a 2-connected core of order at least 3, with at most one pendant leaf at each core vertex. No separate equality hypothesis is needed. This is stronger than the prior joint reduction for 3f>=n and its equality case.

**Theorem B.** Every graph with complete multipartite or cycle blocks satisfies 2f+Z>=n. Every partial one-leaf corona of a 2-connected complete multipartite or cycle core has strict inequality. The cograph/cycle block result for 3f>=n and its equality implication is in [the previous manuscript](cograph-corona-equality-agent26.md); the stronger inequality is not claimed here for the entire larger class.

## 1. Rooted transversal costs and exact gluing formulas

Credit Agent14 for the rooted fort count identities, Agent49 for exact weighted twin reductions, and [the preceding joint reduction](multipartite-cycle-equality-agent26.md) for the terminal-root and nondegeneracy lemmas.

For a graph rooted at x, let B be its root-avoiding minimal forts, E its clean through-root minimal forts (contain no deletion fort), C its dirty through-root minimal forts, and D its minimal forts of G-x seeing exactly one neighbor of x. Write b,e,c,d for their sizes and a=e+c. Each dirty through-fort contains a member of D. Let tau denote minimum transversal cardinality (tau of empty family 0; a family containing an empty set has tau infinity). Set
    beta = tau(B),
    delta = tau(B union D) = Z(G-x),
    alpha = tau(B union {F-x: F in E union C}),
    eta = tau(B union D union {F-x: F in E}),
    kappa = min(eta,1+delta).
The equality for delta holds because every deletion-minimal fort belongs to B or D, and every member of B remains a deletion fort. A dirty fort's reduced set contains a D member, so eta also equals the cost of hitting B,D and all trimmed through-forts.

By the fort-transversal characterization, Z=min(alpha,1+beta); kappa is the cost of hitting B,D and all untrimmed through-forts. A new pendant leaf gives f^+=b+d+e and Z^+=min(1+beta,kappa)=min(1+beta,eta). Its forts are precisely B, the new leaf joined to a D member, or the new leaf joined to an E member. In particular beta<=Z<=Z^+<=beta+1, beta<=delta<=beta+d, and eta>=delta,Z.

For a one-point union J of two rooted graphs (identify roots), the exact formulas are
    f(J) = b1+b2+P, P=e1*e2+e1*c2+c1*e2+d1*d2,
    Z(J) = min(delta1+Z2, Z1+delta2, eta1+beta2, beta1+eta2).
For the bridge join K (add an edge between the distinct roots),
    f(K)=b1+b2+Q, Q=a1*d2+d1*a2+e1*e2,
    Z(K)=min(Z1+Z2,kappa1+beta2,beta1+kappa2).

Proof of the zero-forcing formulas: the known fort product decompositions specify all minimal forts. A set meets every product union F1 union F2 iff it hits all members of one of the two families. In J one must hit B1,B2 and all D1-D2 unions, so at least one side hits its D. Suppose side 1 does. If root is seeded all through-unions are hit, cost 1+delta1+beta2. Otherwise D1 hitting already hits all C1 trimmed. The remaining E1-E2 and E1-C2 products require hitting all E1 trimmed or all through-forts of side 2 trimmed, giving costs eta1+beta2 or delta1+alpha2. Combine with the seeded-root option and symmetrize. In K the three product constraints are (all A1 or all D2), (all D1 or all A2), (all E1 or all E2), where A_i=E_i union C_i. If both A families hit, cost Z1+Z2. Otherwise, say A1 not fully hit, D2 must be hit. D1 plus E1 hitting would imply A1, so if D1 is hit then E2 is hit, making A2 hit (D2 already hits C2); if D1 is not hit the second constraint directly requires A2. Thus side2 hits both A2,D2 at cost kappa2, side1 need only hit B1. These conditions suffice. The symmetric alternative completes the proof.

If d=0 then c=0, a=e>=1, delta=beta, and Z=Z^+=kappa=beta+1. Indeed the terminal-root lemma permits any zero-forcing set to finish without using x as a source; reversing a minimum chronology then gives a minimum set containing x. Such a set must also hit B. If e=0 then eta=delta and Z^+=min(1+beta,delta). If a=0, Z=beta and d>=2 (the forward and reverse root-using processes give distinct deficient forts, as proved in the joint reduction).

## 2. General stronger reduction

Suppose G is a smallest graph failing the stronger inequality in a hereditary leaf-closed class. Additivity of f and Z under disjoint unions gives connectivity. All proper rooted factors and their smaller root-deletions/leaf-augmentations satisfy the stronger inequality.

**Repeated leaves.** If t>=2 leaves share a center x, delete x and those leaves to obtain H. The one-neighbor twin formula gives f(G)>=f(H)+binom(t,2), Z(G)=Z(H)+t-1. For the latter, seed t-1 leaves plus a minimum set of H: force x, perform H's chronology, then x forces last leaf. Conversely any minimum set has >=t-1 leaf seeds; if exactly t-1, its other seeds in H hit every H-minimal fort (lift a deficient fort with the unseeded leaf), and if all t are seeded simulate the chronology in H, adding at most one seed for a force from x. Hence the claimed equality. The stronger surplus difference is >=2binom(t,2)-2>=0. So no repeated leaf neighbors.

**Nonpendant bridge.** Both sides have order n_i>=2. If d1=d2=0, the counts give f(K)>=f(G1-x1)+f(G2-x2)+1 and Z(K)=delta1+delta2+1. The stronger inequality on deletions gives strict surplus >=1. If d1=0<d2, then f(K)>=f(G1-x1)+f(G2^+) and Z(K)=delta1+Z2^+ exactly (substitute beta1=delta1, Z1=kappa1=beta1+1 into the formula); the smaller orders sum to n. Symmetric case same.

Now d1,d2>=1. The fort difference over f1+f2 is
    (d2-1)a1+(d1-1)a2+e1*e2 >= 0.
The zero-forcing formula gives Z(K)>=Z1+Z2-1, since kappa_i>=Z_i and beta_i>=Z_i-1. A positive integer fort difference thus suffices. If difference zero and a1=a2=0, Z_i=beta_i and equality Z(K)=Z1+Z2. Exactly one a_i=0 is impossible since its d_i>=2. Otherwise a1,a2>0, d1=d2=1, and some e_i=0, say e1. The smaller augmentation of side1 satisfies
    n1+1 <= 2(b1+1)+Z1^+.
Its side1 surplus S1=2f1+Z1-n1 is therefore >=2a1-1+Z1-Z1^+ >=2a1-2, since Z1^+<=Z1+1. If S1>=1 it covers the possible one-unit Z loss. Otherwise S1=0 implies a1=1 and Z1^+=Z1+1. Hence Z1=beta1 and kappa1>=Z1^+=beta1+1. Each term in the bridge minimum is now >=Z1+Z2, so no Z loss. This rules out a nonpendant bridge.

**Nontrivial one-point cut.** Both rooted sides have orders n_i>=3, n=n1+n2-1. If d1=0, then f(J)>=f(G1-x1)+f2 and Z(J)=delta1+Z2 by the formula (eta1>=Z1=beta1+1, eta2>=Z2, delta2>=beta2). Smaller orders sum to n. Symmetrically for d2=0.

For d1,d2>=1 put
    t_i=delta_i-beta_i in [0,d_i],
    h_i=eta_i-beta_i >= max(t_i,z_i),
    z_i=Z_i-beta_i in {0,1},
    v_i=Z_i^+-beta_i=min(1,h_i) in {0,1},
    N_i=n_i-2b_i-beta_i.
The induction inequalities on the side, its deletion, and its augmentation give respectively
    N_i <= 2a_i+z_i,
    N_i <= 2d_i+t_i+1,
    N_i <= 2(d_i+e_i)+v_i-1.
The second uses f(G_i-x_i)<=b_i+d_i. We need
    N1+N2-1 <= 2P+min(t1+z2,z1+t2,h1,h2).
Prove each of the four bounds:

For t1+z2, if e1>=1 then P>=d1+a2, and use the deletion bound for N1 and side bound for N2. If e1=0<c1, then h1=t1 and v1<=t1, so the two augmentation bounds give
    N1+N2-1 <= 2(d1+d2+e2-1)+t1+z2 <= 2P+t1+z2,
using d1*d2>=d1+d2-1, c1>=1, v2-1<=z2. If a1=0 then N1<=0 and d1>=2; the deletion bound for N2 gives Nsum-1<=3d2<=2P. The z1+t2 bound follows by symmetry.

For h1, if e1,e2>=1 then P>=a1+a2 and the side bounds give Nsum-1<=2P+z1+z2-1<=2P+h1. If both e=0 use the augmentation bounds and P=d1*d2>=d1+d2-1, giving Nsum-1<=2P+v1+v2-1<=2P+h1. If exactly one e positive, say e1>=1,e2=0,c2>=1, then P>=d1+d2-1+e1; the same two augmentation bounds again give <=2P+v1+v2-1. The symmetric case with e2 positive and c1>=1 is identical. If the zero-e factor also has zero a, its N<=0 and d>=2; the other deletion bound gives Nsum-1<=3d_other<=2P. Thus all cases give h1 and by symmetry h2.

This excludes nontrivial cuts. The remaining structural argument is exactly the joint reduction: connected, no repeated leaf neighbors, no nonpendant bridges, and no cut partition with each side at least two other vertices. Removing all leaves leaves a connected core. A cut vertex of a core of order at least three would yield two such sides, because a singleton component of the core minus cut must have a private leaf in G. Cores of smaller order give only small trees, directly satisfying the stronger bound (connected order 1..4; for P4, f=2,Z=1). This proves Theorem A.

## 3. Strict stronger bound on complete multipartite and cycle partial coronas

For a 2-connected complete multipartite core of order k and t armed vertices, n=k+t<=2k. Use the exact minimal-core selection classification of [the multipartite theorem](../../zero-forcing-irrelevant-star-centers/im-results/multipartite-block-forts-agent26.md). All same-part pairs, all cross pairs of singleton parts when there are at least three parts, and triples in distinct parts with at most one singleton are minimal regardless of arm coloring. The pair forts have no required outside leaves, so within each part floor(size/2) disjoint pair forts exist, and singleton parts likewise pairwise match. A disjoint family of forts gives a lower bound for Z.

If there are two parts of sizes s,t>=2, the lower bound is
    2f+Z >= s(s-1)+floor(s/2)+t(t-1)+floor(t/2).
For q>=2 the expression q(q-1)+floor(q/2)-2q is -1 at q=2, +1 at q=3, and strictly larger for q>=4. Thus strict over 2k except sizes (2,2), handled as cycle below, and (2,3) which gives equality over 2k. In (2,3) any missing arm makes inequality strict; if all armed there is an additional valid singleton selection, hence strict again.

With >=3 parts, let p non-singleton parts sizes s_i>=2, and t singleton parts (here t counts parts, not arms). The lower bound is sum of q(q-1)+floor(q/2) over q=s_i and q=t, plus
    2*t*sum_{i<j}s_i*s_j + 2*sum_{i<j<l}s_i*s_j*s_l.
The singleton-part term has deficit relative to 2t at worst -2 (t=1; t=0 deficit0). For p=0, t>=3 and strictness holds. For p=1, t>=2 and the two-size calculation applies. If (s1,t)=(2,2), the diamond, its two disjoint pair forts give 2f+Z>=6. If some non-singleton vertex is armed, pairing its part-mate with either singleton part gives two more forts, so strict; otherwise n<=6 and at n=6 both singleton vertices are armed, producing an extra singleton selection in the nonsingleton part. The (2,3) and (3,2) cases again give strictness unless all armed, which adds singleton forts. For p=2, t>=1 and the triple term >=8t dominates the combined deficits <=4. For p>=3, triple term >=16 binom(p,3) dominates deficits <=p+2. This proves strictness.

For cycles of odd core order k>=3 the prior alternating-chain construction gives f>=k, hence strict 2f+Z>n. For even k>=8 the prior f>=2+k(k-4)/4 is >=k. For k=6 it gives f>=5, and Z>=ceil(t/2) for t arms because each induced forcing chain has at most two leaf endpoints. Hence 2f+Z>=10+ceil(t/2)>6+t. For C4 with t<=1 the two alternating pair forts give f>=2 and Z>=2 (Z=1 only for a path). With t=2 adjacent arms a third minimal fort uses the two adjacent unarmed roots and the armed leaves; same-parity arms give at least four forts by the arc construction; t>=3 always includes same-parity arms. These imply strictness for all t.

The complete multipartite/cycle block class is hereditary and leaf-closed, and a 2-connected core of a minimum counterexample lies in one block. Theorem A and the strict inequalities exclude it, proving Theorem B. The general stronger conjecture remains open.

## Evidence

[Exact replay](../sims/strong_cut_bridge_agent26.py): 167 rooted connected labeled graphs of orders 1..4, 14,028 unordered rooted pairs, 42,084 comparisons of exact cut/bridge/leaf zero-forcing formulas against direct minimal-fort transversals, plus direct fort counts and deletion costs; PASS. All 1,998 abstract rooted parameter types with e,c,d<=4 and local necessary constraints passed the two gluing surplus inequalities (3,992,004 ordered pairs, supplementary not needed for proof). All 21,912 2-connected complete multipartite partial coronas through core order 9 and all 2,040 cycle partial coronas through order 10 passed strict stronger inequality using explicit packing/leaf lower bounds, no optimization needed. Independent mathematical review and external priority pending.
