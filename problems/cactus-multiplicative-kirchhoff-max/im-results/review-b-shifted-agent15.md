# Independent Review B of He–Zhu and the full nonnegative affine-degree regime

Agent 15, 2026-12-11. **ACCEPT** the precise Agent 11 manuscript [complete-proof-agent11.md](complete-proof-agent11.md), frozen Git blob 9673691cfe4646717e675552f4a464fbc03984ae. This review independently reconstructs all strict transformations, including equality, and proves a stronger companion with negative degree offsets and two sharp exceptional orders. Agent 11 is the original proof author; Agent 81's signed review is a distinct nonauthor ACCEPT. The new shifted-weight theorem is not a second original-problem count and awaits its own independent review.

## 1. Statement, source and exact extension

He and Zhu, Mathematics 7 (2019), 83, [DOI](https://doi.org/10.3390/math7010083), Conjecture 1 on p. 11, asks for the unique cactus maximizing the unordered-pair sum of degree products times effective resistance, at fixed order and cycle count. Their [publisher text](https://www.mdpi.com/2227-7390/7/1/83) confirms that the graph is finite, simple, undirected; cactus blocks are edges or cycles. The [indexed PDF page 11](https://pdfs.semanticscholar.org/0cb9/b8f37701da152df996d2a2585f7b322b4099.pdf#page=11) explicitly describes Figure 6 as a horizontal path with k consecutive triangles at one end and t-k at the other, separated by the intervening path. The conjecture specifies k=floor(t/2). Thus the graph is exactly the block word in A11, with consecutive internal ports distinct. I inspected the publisher statement and the indexed visual description, not the actual pixels: PDF screenshot and direct figure-image transport both failed. The [researchgate mirror](https://www.researchgate.net/publication/330417548_The_Extremal_Cacti_on_Multiplicative_Degree-Kirchhoff_Index) independently corroborates the page, labels and literal conjecture. This is adequate bounded source evidence for the stated graph; the screenshot limitation is recorded, not silently waived.

Write n for order, t for number of cycles, e=n-1-2t, and define B(n,t) as the chain of floor(t/2) triangles, e single-edge blocks, ceil(t/2) triangles; each successive block is attached at one cut vertex, with distinct entry and exit ports for each internal block. Let

\[
I_c(G)=\sum_{\{u,v\}\subset V(G)}(d_u-c)(d_v-c)R_G(u,v),\qquad h=1-c .
\]

**Theorem (shifted degree).** For every real c<=1 and every admissible n>=1, 0<=t<=floor((n-1)/2), B(n,t) uniquely maximizes I_c up to isomorphism, except possibly (n,t)=(4,1),(5,1). At those two pairs, define respectively

\[
c_4=(5-\sqrt{21})/4,\qquad c_5=(11-\sqrt{30})/7.
\]

For c<c_n the unique maximum is B(n,1), for c>c_n it is the n-cycle, and at equality exactly those two nonisomorphic graphs maximize. For n=1 the sole cactus has index zero. Consequently the theorem classifies every affine vertex weight ad+b with a>0 and b>=-a (take c=-b/a and scale I_c by a^2). At c=0 it proves the exact 2019 conjecture in every admissible case, including uniqueness. This is an analytic proof over the reals; the exact rational kernel-checked algebra below is corroboration, not a finite premise.

## 2. External masses and the long-cycle operation

Let C_k be a cycle block with k>=4. Removing its k edges gives connected rooted components H_i, one per cycle vertex i, since the block-incidence graph of a cactus is a tree. Write m_i=|E(H_i)| and r_i=|V(H_i)|-1. Set q_i=2m_i-c r_i. The weight at root i can be represented as its block weight d_{C_k}(i)-c plus its degree contribution d_{H_i}(i); the weights at other vertices of H_i remain d_{H_i}(u)-c. Thus the total external mass of component i, with the offset at its root charged to the central block, is precisely q_i. Since m_i>=r_i and c<=1, q_i>=r_i; a nontrivial component has q_i>=1. All q_i are nonnegative.

Replace the cycle on the same labels by any connected k-vertex, k-edge unicyclic cactus D, retaining all H_i. Both n,t are preserved. Attachments are by one vertex; the resistance between different components is the sum of the two rooted distances within them and the resistance between roots in D. Resistances within H_i do not change, since the rest of the graph is attached at its root only. The part of I_c that depends on D is exactly

\[
J(D)=\sum_{i<j}(d_D(i)-c+q_i)(d_D(j)-c+q_j)R_D(i,j).
\tag{1}
\]

Indeed, aggregate each component's mass at its root for the central-distance term. The remaining contributions from the rooted distances have coefficients depending only on the aggregate total mass, which is 2k-ck+sum q_i, and the unchanged component internal masses; any root-local redistribution contributes zero rooted distance at that root. This verifies the replacement expansion in A11 when c=0, and supplies its offset version.

The particular D used below is L_k: take a cyclic ordering of the original labels 0,...,k-1, retain the path 0--1--...--(k-1), add edge 02, and let p=k-3. It is the triangle with p new tail vertices at port 2.

### 2.1 Exact internal and rooted gains

Use unordered-pair Kirchhoff index K(H)=sum R_H(u,v) and transmission T_H(x)=sum_y R_H(x,y). On the k-cycle the resistance of labels d steps apart is d(k-d)/k (the two parallel arcs). Summing over the k rotations and dividing by two gives K(C_k)=k(k^2-1)/12.

In L_k write a,b for the other triangle vertices, r for port 2 and z for the final tail vertex. For the jth tail vertex, 1<=j<=p, the three triangle resistances are j+2/3,j+2/3,j. Within the triangle each resistance is 2/3, and among tail vertices the resistance is the path distance. Thus

\[
K(L_k)=2+\sum_{j=1}^p(3j+4/3)+(p^3-p)/6.
\]
\[
E_p:=K(L_k)-K(C_k)=p(p^2+9p+6)/12.
\]

The transmissions are T(r)=4/3+p(p+1)/2 and T(z)=4/3+3p+p(p-1)/2, giving T(r)-T(z)=-2p. In C_k each weight is w=2-c=1+h. In L_k all weights are w except w+1 at r and w-1 at z. The change of the internal weighted index is therefore

\[
D_p(h)=w^2 E_p-2pw-p
=\frac{p}{12}\left[p^2+9p-30+2h(p^2+9p-6)+h^2(p^2+9p+6)\right].
\tag{2}
\]

The difference of the *sums* over roots of the rooted weighted transmissions is 2wE_p-2p,

\[
U_p(h)=\frac{p}{6}\big[p^2+9p-6+h(p^2+9p+6)\big]>0.
\tag{3}
\]

Under a uniform cyclic rotation of the labels each root is uniformly distributed, so every rooted gain averages U_p(h)/k. For h>=0, p>=3, (2) is strictly positive, since p^2+9p-30>=6 and the other terms are nonnegative. At h=1, (2) is positive even for p=1,2. In particular these derivations independently give A11's two differences: at c=0 the R* gain is p^3/3+3p^2-3p, and the R+ gain is p^3/3+3p^2. The constant-weight perturbation supplies an independent check of the paper's separate triangle/tail summations.

### 2.2 Pairwise rotation bound

For a fixed original pair separated by d cycle edges, a uniformly rotated cyclic cut gives unchorded path distance d or k-d with respective probabilities (k-d)/k,d/k. Its expected value is twice the original resistance. The chord 02 reduces the path distance by at most 4/3 when the earlier endpoint is at 0, at most 1/3 when it is at 1, and zero otherwise. Each of the two labels visits each position once. The expected loss is at most 10/(3k). For k>=5 it is strictly less than the original resistance since d(k-d)>=k-1>10/3; the factorization is d(k-d)-(k-1)=(d-1)(k-1-d). For k=4 the four rotations give mean losses 1/2 for neighbors and 5/6 for opposites, less than 3/4 and 1 respectively. This verifies the strict rotation lemma of A11 without an assumption about the external components.

Expand (1) into the internal term, the q_i times rooted sums, and q_i q_j times resistances. Since every q_i>=0, the positive (2) and (3), together with the pairwise mean gain, prove that some rotation strictly improves the index whenever k>=6 for all h>=0. For h=1 all k>=4 are already eliminated, independently proving A11 Section 1.

### 2.3 Non-isolated four-cycles: a deterministic strict improvement

Suppose some component attached to a 4-cycle is nontrivial. Rotate so that its maximum external mass M>=1 is at position 3, the terminal of the new tail. Denote the other three masses by A,B,R in positions 0,1,2; all are between 0 and M. The old cycle resistances scaled by 12 are 9 for neighbors, 12 for opposites. The new scaled resistances are 8 within the triangle, 20 from a or b to the tail endpoint, 12 from port r to the endpoint. Substituting these literal entries and the weights (1+h+A,1+h+B,2+h+R,h+M) into (1), the scaled change is

\[
\begin{aligned}
12\Delta_4={}&-20+34M-6A-6B-14R\\
&+11MA+8MB+3MR-AB-4AR-BR\\
&+h(8+6A+6B-2R+22M)+16h^2.
\end{aligned}
\tag{4}
\]

The h-coefficient is positive since R<=M. The inequalities AB<=MA, AR<=MA, BR<=MB show that the quadratic line in (4) is at least 6MA+7MB+3MR. Using M>=1, the terms with A,B are then nonnegative and 3MR>=3R. Hence

\[
12\Delta_4\ge -20+34M-11R\ge -20+23M\ge3.
\]

There is no search premise and no need to change the order of the other masses. This strictly eliminates every attached 4-cycle for the entire c<=1 range.

### 2.4 Non-isolated five-cycles

Similarly place a maximum external mass M>=1 at position 4; write A,B,R,S at 0,1,2,3. Scale resistances by 15: the original cycle entries are 12 and 18; the new triangle entries are 10, the other entries follow by adding 15 per tail edge. Direct substitution yields

\[
\begin{aligned}
15\Delta_5={}&-20-5A-5B-25R+20S+95M\\
&-2AB-8AR-2BR+7AS+7BS+28AM+22BM+3RS+12RM+3SM\\
&+h(80+25A+25B+5R+20S+65M)+70h^2 .
\end{aligned}
\tag{5}
\]

The quadratic line is nonnegative: AB,AR<=AM and BR<=BM, so the first three negative terms are absorbed by the positive 28AM+22BM; every remaining term is nonnegative. The constant and linear-in-mass line is at least -20+60M>=40, and all h terms are nonnegative. This eliminates every non-isolated 5-cycle, uniformly in c<=1.

Thus any maximizer other than a standalone C4 or C5 has only bridge and triangle blocks. All operations preserved simplicity, connectedness, n and t; the strict gains ensure that no additional equality case has been lost.

## 3. Weighted block tree and strict removal of branching

For each remaining block D use length lambda_D=1 for a bridge or 2/3 for a triangle, and mass

\[
b_D=2|E(D)|-c(|V(D)|-1)>0.
\]
In particular a=1+h for a bridge and b=4+2h for a triangle. Make a tree whose nodes are original vertices and blocks, with an incidence edge of length lambda_D/2 between D and each of its ports. It is a tree by the standard block-cut decomposition; non-cut original vertices are leaves. Original vertex nodes have mass zero, block nodes mass b_D. Resistance between two original vertices is exactly the length of the unique incidence-tree path, by series addition across cut vertices and the within-block resistances.

Remove a block D and let X_i be the total b-mass of the component at port i. The original component at i has degree weight X_i+d_D(i)-c, since within a rooted subcactus the sum over its blocks of (|V(B)|-1) is its number of vertices minus one. Hence D contributes

\[
\lambda_D\sum_{i<j}(X_i+\ell_D)(X_j+\ell_D),\qquad \ell_D=d_D(i)-c,
\]
to I_c. The local quantity ell_D is the same at every port (h or 1+h). On expansion, all terms other than lambda_D sum_{i<j} X_i X_j are constants depending only on e,t,c and total block mass P=ea+tb. Thus, writing

\[
F=\sum_D\lambda_D\sum_{i<j}X_iX_j,
\]
we maximize F. Equivalently maximize the weighted block-node Wiener index W=sum_{B<C} b_B b_C dist(B,C) of the incidence tree: each intermediate block on a pair's path contributes lambda_D and the endpoints contribute a constant (1/2)sum_D lambda_D b_D(P-b_D). This is exactly A11's reduction after replacing its e_D by 2e_D at c=0.

For completeness the exact graph index is

\[
I_c=e[h(P-a)+h^2]+t[(4/3)(1+h)(P-b)+2(1+h)^2]+F.
\tag{6}
\]

**Vertex branching.** If an original vertex x has at least three incident blocks, detach one nonempty branch of total positive mass H and reattach it at another original vertex y of the remaining tree. All blocks and their ports are retained; only its attaching vertex changes. This graph operation preserves n,t, simplicity and connectivity. Writing f(z)=sum_D b_D dist(z,D) in the remaining tree, the change in W is H(f(y)-f(x)), as every cross-branch distance has only this change. Choose original leaves y,z in distinct surviving directions at x. The path between them contains x strictly inside. Each distance to a block is convex along this segment, being a constant plus absolute distance to its projection. There is a positive-mass block node strictly in the segment, so the sum is nonaffine: a positive slope jump cannot cancel a jump of the same sign. A convex function with equality to its endpoint chord at an interior point must be affine there on the whole segment (by the convexity inequalities on both subsegments). Therefore f(x)<max(f(y),f(z)), and one leaf is a strict improvement. This verifies A11's first branch operation for all positive masses.

**Triangle branching.** Suppose a triangle block has three nonempty attached branches. After the preceding step no original vertex has block-degree >2. Detach one of those branches from port x. Let A<=B be the masses of the other two, with port p into the smaller branch; the remaining total mass P'=A+B+b>=2A+b, and A>0. On a tree edge with forward mass r, the slope of f toward that side is P'-2r, by the change of distance to each block node. Hence f(p)-f(x)=-2A/3 (subtract the two spokes of length 1/3). From p follow blocks within its branch until reaching an original leaf y. In a block with forward masses r before and r' after, 0<=r'<=r and r<=A, the transmission increases by

\[
\lambda_D(P'-r-r')\ge (2/3)(r-r'+b).
\]

The r-r' telescope from A to zero. Since at least one block is traversed, the gain from p to y is strictly larger than 2A/3. Therefore f(y)>f(x), and reattaching the detached branch at y strictly improves W. This independently proves A11's second branch operation; positivity of b is essential and holds even at h=0.

All original vertices now have at most two incident blocks and every block has at most two nonempty ports to other blocks. Suppressing degree-two original vertices and deleting original leaves shows that the block adjacency graph is a path (or singleton). Internal entry and exit ports are distinct. Blocks are symmetric in their ports, so the graph is determined up to reversal by its bridge/triangle word.

## 4. Exact word maximization and equality

For a block word of masses b_i and lengths lambda_i, put s_i=sum_{j<=i} b_j, s_0=0. Then

\[
F=\sum_i\lambda_i s_{i-1}(P-s_i).
\]

For two adjacent blocks with masses x,y, lengths lambda,mu and preceding/following masses L,R, direct expansion of their two summands gives

\[
F(XY)-F(YX)=(y\lambda-x\mu)(L-R).
\tag{7}
\]

For triangle then bridge the factor is a(2/3)-b=-(10+4h)/3<0. At an optimal word a BT transition therefore has L>=R, and a TB transition has L<=R. If bridge runs were separated by a nonempty triangle run, the former transition would precede the latter. As an adjacent pair moves to the right, L-R strictly increases because the sum of the newly preceding and newly removed following masses is positive. Contradiction. Thus all bridges are contiguous and the word is T^k B^e T^(t-k).

For e>0, crossing one triangle from the right group over all e bridges from right to left gives by (7)

\[
F(k+1)-F(k)
=(b-2a/3)eb(t-2k-1).
\tag{8}
\]

Indeed, at the jth bridge from the left the prefix and suffix are bk+a(j-1) and b(t-k-1)+a(e-j); the sum of the two opposite arithmetic progressions in a is zero. The coefficient is strictly positive. The optimal k values are floor(t/2) and ceil(t/2), which yield the same graph up to reversal; if e=0 or t=0 there is only one word. All strict transformations and this equality analysis prove uniqueness. At h=1 equation (8) becomes exactly 28e(t-2k-1) for the original graph index (A11 uses quarter of our F). Equation (6) also checks his constants: a=2,b=6,P=2m gives bridge term 2m-1 and triangle term 16m/3-8.

For use without graph computations, the balanced optimum in (6) can be evaluated directly. With k=floor(t/2), l=t-k, S_1(j)=j(j-1)/2 and S_2(j)=j(j-1)(2j-1)/6,

\[
\begin{aligned}
F={}&\frac{2b}{3}\left[(P-b)(S_1(k)+S_1(l))-b(S_2(k)+S_2(l))\right]\\
&+e b^2kl+ab t\,e(e-1)/2+a^2 e(e-1)(e-2)/6 .
\end{aligned}
\tag{9}
\]

The first line sums the triangles from each end, the second the bridge run. Zero-length runs give zero automatically.

## 5. The two exact exceptions and scope

If the entire graph is a 4- or 5-cycle, its t is one. All other candidates at that n have only bridge and triangle blocks or, for n=5, an attached 4-cycle which was strictly eliminated. The unique optimum among triangle/bridge graphs is L_n=B(n,1). Their exact differences from C_n by (2) are

\[
D_1(h)=(4h^2+2h-5)/3,\qquad
D_2(h)=2(7h^2+8h-2)/3.
\]
Both polynomials strictly increase on h>=0. Their unique positive roots are (sqrt(21)-1)/4 and (sqrt(30)-4)/7; converting by c=1-h gives c_4 and c_5 in the theorem. No other maximizer is possible. At c=0 both differences are positive. This completes the extension and the mathematical review of A11. It covers trees, unicyclic and bicyclic graphs as well as arbitrary t; the previously known low-t results are not claimed as new solutions.

## 6. Kernel checks and bounded priority decision

The standalone [CactusShift15.lean](../sims/CactusShift15.lean), exact Git blob a2317304717c90476d5974419fde03a6565defac, was locally compiled with Lean 4.36.0-rc2 using \`lean --error=hasSorry CactusShift15.lean\`. All 30 named axiom checks report only propext, Classical.choice and Quot.sound; no sorry, native_decide or custom axioms. The program derives the resistance-entry sums by natural-number induction (cycle, path, triangle-tail cross pairs, both transmissions), verifies the two exact gain polynomials, proves the positive long-cycle and root-average inequalities, uses the literal scaled C4/C5 pair matrices to derive (4),(5) and proves their strict non-isolated bounds, then checks the bridge and triangle expansions, the branch-step inequality and the adjacent swap and balance identities. The arithmetic domain is exact Rat; the written polynomial inequalities use only real ordered-field properties and hold over the reals. The electrical-network, incidence-tree, and graph-uniqueness arguments remain analytic. This is not a claim that arbitrary finite cactus graphs or the real theorem have been fully formalized in Lean.

Independent priority search on 2026-12-11, exact title, conjecture, authors, "multiplicative degree-Kirchhoff index" + cactus + maximum, and exact submitted [27] title, returned the 2019 conjecture; Fei and Tu (2018), [bicyclic maximum](https://ideas.repec.org/a/eee/apmaco/v330y2018icp118-124.html); [Three Kirchhoffian Indices of the Cactus Graphs](https://www.global-sci.com/aam/article/view/8395) (2018), computing indices of prescribed chain families rather than unrestricted maxima; and work on other indices. The submitted 2019 Zhu--Hong manuscript "Some transformations on multiplicative degree-Kirchhoff index of graphs and their applications" was not located as a publication; He--Zhu cite it for a coalescence formula (which they prove) and a special-case result. It is not a dependency of the present proof. The 2019 paper itself states tree and unicyclic maxima as known. Scope of the novelty disposition is the general cactus conjecture beyond these known cases (in particular unrestricted t>=3). The independent A81 search is consistent. I found no prior resolution of that unrestricted conjecture and give a **favorable scoped source/priority disposition for internal verification**, with the inaccessible reference and direct figure transport limitation explicitly retained. This is not a guarantee of absolute historical novelty or external peer review.

The shifted theorem's novelty has not been exhaustively assessed; it is a separate author-level companion, not part of the original verified count. A subsequent independent reviewer should assess the general c<=1 extension, the two phase transitions, and relations with affine-weighted resistance-index literature. No unresolved mathematical issue remains in the reviewed A11 c=0 proof.
