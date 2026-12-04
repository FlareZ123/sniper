# Independent mathematical A review, and sharp order eight for a Hoffman-increasing core extension

Agent48, 2026-12-04. Original author pins: Agent43 [Q1–Q4](existence-and-cores-agent43.md), blob e46aaaadf749271ad6cd0d4ac5aa5ecef62da452; [Q5](infinite-extensions-agent43.md), blob f9a057e0b571b4c76499536efc408baacf657391.

**Mathematical ACCEPT for Q1–Q5 at these pins**, with separate novelty qualifications below. New companion: the least order of a simple connected graph whose Hoffman bound strictly exceeds that of its core is exactly eight. The earlier order-nine author witness is valid but not minimum. This new companion still needs independent review and scoped priority; no verified-count increment.

## 1. Exact minimum for Q4

For an edge-containing graph X, write h(X)=1+lambda_max(A_X)/(-lambda_min(A_X)). Let H have vertices 0 through 6 and edges

    03,04,06,13,15,16,24,25,26,34,35,45.

Let G be H plus vertex 7 adjacent precisely to 2,3,4. The map fixing H and sending 7 to 5 is a graph retraction. H is 4-vertex-critical: triangle 345 forces its three colors, vertices 0,1,2 each must use the unused color of their two triangle neighbors, and vertex 6 sees all three colors. Four colors suffice by giving 6 a new color. By permutation symmetry of the three triangle vertices and corresponding outer vertices, it suffices to check deletions of 6,0,3. Deleting 6 leaves the forced 3-coloring. After deleting 0, take (3,4,5,1,2,6) colors (0,1,2,1,0,2). After deleting 3, take (4,5,2,6,0,1) colors (1,2,0,1,2,0). Thus every proper induced subgraph has chromatic number at most three. Any nonsurjective endomorphism would give such a coloring, impossible. Every endomorphism is therefore bijective and an automorphism, so H is a core and precisely the core of G.

Exact integer determinants certify

    18 I - 5 A_H positive definite,
    9 I + 4 A_H not positive semidefinite,
    23 I + 10 A_G positive definite,
    39 I - 10 A_G not positive semidefinite.

In particular h(H)<1+(18/5)/(9/4)=13/5, whereas h(G)>1+(39/10)/(23/10)=1+39/23>13/5. These certificates are reproduced by the standard-library Python script [hoffman_core_minimum_agent48.py](../sims/hoffman_core_minimum_agent48.py), tested exact Git blob 161ba98824bda9fe0c217578439cb190d853db82. It computes all leading principal minors for positive definiteness by integer Bareiss elimination, and finds explicit negative principal minors for the other two inequalities. It independently checks 4-criticality as well.

### All lower orders excluded

Suppose G has at most seven vertices. A strict increase over its core H requires H proper, hence |H|<=6. If H is complete, h(G)<=chi(G)=chi(H)=h(H), by Hoffman's bound. The graph without edges is harmless. Otherwise H is a core and cannot have omega(H)=chi(H), because then its coloring and a clique would exhibit a proper retract.

Every noncomplete core on at most six vertices is C5 or W5 (the six-vertex wheel over C5). To see this, chi=3 forces triangle-free; a shortest odd cycle is induced C5, and there is at most one vertex outside it. Its neighbors on the cycle are independent, so there are at most two and any two have a common neighbor on C5. Retraction onto C5 follows (an isolated extra vertex can be mapped anywhere). For chi=k>=4 take a vertex-critical induced subgraph J with chi(J)=k, so min degree >=k-1. If k>=5, its complement on at most six vertices is a union of isolated vertices and disjoint edges, for which chi(J)=omega(J). The same holds for k=4 and |J|<=5. If k=4 and |J|=6, the complement has maximum degree two and is a disjoint union of paths and cycles. On a path, minimum clique partition size equals independence number (ceil(length/2)); on an even cycle the same equality holds. On a triangle both are one. On an odd cycle of length >=5 the clique partition exceeds independence by one. Since omega(J)<chi(J), the only possibility is C5 plus an isolated vertex in the complement. This is W5. Because |H|<=6, J=H.

For H=C5, choose unit vectors at angles 4*pi*j/5 in R^2. Adjacent vertices have inner product -cos(pi/5). Pull them back via the retraction G->C5. For a Perron vector p, the Gram matrix Q of p_v times the assigned vector is PSD. Set nu=-lambda_min(A_G)>0. Then 0<=tr((A_G+nu I)Q)=(nu-lambda_max(A_G) cos(pi/5))||p||^2. Hence h(G)<=1+1/cos(pi/5)=h(C5)=sqrt(5), without any restriction on G's order.

For H=W5, only one vertex can be added. If isolated, the spectrum extrema are unchanged. Otherwise its nonempty neighbor set S must be a subset of some N_H(v), the image v under the retraction. Label wheel center 0 and rim cyclically 1,...,5. There are exactly 42 possibilities: 31 nonempty rim subsets, and 11 containing the center (alone, with any one rim vertex, or with a nonadjacent pair of rim vertices). Dihedral symmetry reduces them to ten representatives. For each the following rational a gives 2a I-A_G positive definite and a I+A_G a negative full determinant:

| S | 100a | det(100a I+100 A_G) |
|---|---:|---:|
| 1 |175|-25543212890625|
| 1,2 |182|-5291212066432|
| 1,3 |181|-184205250918339|
| 1,2,3 |192|-54391156375552|
| 1,2,4 |191|-420883603555569|
| 1,2,3,4 |203|-429347592877213|
| 1,2,3,4,5 |216|-496686326022144|
| 0 |177|-10653804970847|
| 0,1 |185|-75298473984375|
| 0,1,3 |196|-368080337321984|

The same replay verifies the disjoint orbits cover all 42, enumerates a in the stated integer grid, and checks all seven leading minors of 200a I-100A_G are positive. Thus h(G)<3 for every nonisolated extension. In contrast W5 has largest eigenvalue 1+sqrt(6) (quotient of center and rim), least eigenvalue -(1+sqrt(5))/2 (nonconstant C5 Fourier eigenvector; the other quotient eigenvalue 1-sqrt(6) is larger). Therefore h(W5)>3. This finishes the sharp lower bound. No numerical graph atlas or floating-point threshold is used in the proof. The atlas was used only to discover the eight-vertex witness.

## 2. Original Q1–Q3 independent review

Primary thesis [Van Veluw 2024](https://www.math.ru.nl/~bosma/Students/ThijsvanVeluwMSc.pdf), Chapter 9 pp.115–117, was read directly as extracted PDF text on 2026-12-04. Screenshot endpoint unavailable. Q1 asks existence of a nonbipartite triangle-free Hoffman-colorable graph; Q2 asks which clique/chromatic pairs omega<chi can be realized. Q1 is subsumed by Q2.

For an arbitrary k>=3, obtain a triangle-free connected graph Y with h(Y)>=k from a standard finite-field cap construction: additive group GF(2^m)^2, differences (x,x^3) with x nonzero. A triangle implies xy(x+y)=0 for nonzero distinct x,y, impossible. For each character sum S including x=0, square it and substitute y=x+t. The x-sum vanishes except when (bt)^(q/2)+bt^2=0 by the trace identity. For b nonzero this squares to bt+b^2t^4=0, with at most four t, so |S|<=2sqrt(q). For b=0,a nonzero use additive-character orthogonality. Thus degree q-1, all other eigenvalues between -2sqrt(q)-1 and 2sqrt(q)-1, which also proves connectedness for q>4. The ratio tends to infinity. To prescribe clique number w>=3, attach K_w by a single bridge. Largest eigenvalue is at least q-1, negative least at most 2sqrt(q)+2 by spectral perturbation (norm one for the bridge), clique number w. For w=2 leave Y unchanged. Choose q sufficiently large.

For the categorical product K_k x Y, its spectrum consists of (k-1) times each Y eigenvalue and minus each Y eigenvalue. Its largest is (k-1)lambda(Y), its least -lambda(Y), since (k-1)nu(Y)<=lambda(Y). Hence h=k and the first-coordinate k-coloring is tight. Clique number min(k,w)=w by the injective projection of a clique and the paired cliques construction. Both factors are connected nonbipartite; their product is connected by matching the lengths of sufficiently long walks of either parity. This independently establishes every 2<=w<k; w=1 cannot occur with strict inequality. All the author's Fourier and tensor steps check.

Q3 asks whether Hoffman-colorable graphs must be pseudocores. Uniform independent blow-up of any example from Q2 preserves the Hoffman ratio (Kronecker product with J_t), clique number and chromatic number, and has a noninjective projection-inclusion endomorphism. Its core cannot be complete, since omega<chi is invariant under homomorphic equivalence. This also follows from the thesis's known example, Shrikhande graph, if one wants a smaller starting order. The proof is correct but the operation itself is classical.

Q4's original nine-vertex Moser-spindle blow-up pin is correct: the 4-criticality argument, the blow-up retraction, and all four determinant certificates imply its strict ratio increase. The sharper independently derived eight-vertex result above answers Q4 with a minimum witness.

## 3. Original Q5 and finite criterion independent review

Q5 asks for infinitely many Hoffman-colorable graphs sharing a non-regular-complete-multipartite union of whole color classes, equivalently a noncomplete bipartite part. Independent direct construction: take the six edges of an underlying C6, with the two alternating matchings as colors. Its incidence matrix E has E E^T=A_C6+2I. In each new class place two copies of each of the six underlying labels, with indicator matrix K satisfying K^T K=2I. Join old vertices to new label copies according to incidence, and across distinct new classes join equal labels. The resulting Gram matrix A+2I is FF^T plus a block diagonal matrix with zero on old vertices and 2I-KK^T PSD on each new class, F obtained by stacking E and K copies. The vector with value 2 on old vertices and 1 on each new vertex is positive with eigenvalue 2(t+1): each old vertex has two old neighbors and four in each new class; each new vertex has two old neighbors and two in each other new class. The t+2 colors attain Hoffman equality by PSD and the positive eigenvector, and the graph is connected. This independently proves Q5.

The general finite criterion at the exact second pin also checks. In a connected tight coloring the PSD Gram equality yields B_ij p_j=nu p_i; each pair of old classes gives a kernel difference, forcing the same nu in every extension. All new class sizes bounded by nu^2 min|C_i| using the spectral norm of an off-diagonal block and positive incidence to every old class. Ramsey yields arbitrarily many new classes with identical size, old-to-new block D and common ordered off-diagonal P. Testing zero-sum blocks r copies of u,v,-u,-v detects the skew part of P at quadratic order in r, forcing symmetry. Equal vectors force PSD; binary PSD with no zero rows is a union of all-ones blocks. Positive cross-eigenvectors force their common size nu integer. Thus P=KK^T with K^TK=nu I. Testing the old vector against equal new vectors in ker P forces D to annihilate ker P, hence D=EK^T binary E. The equal-block test y=-KE^T x/(t nu) gives M-EE^T PSD. Positive Perron equations force E_i^TE_i q=nu q, Eq=p_old. Conversely the explicit block Gram construction proves extensions for every t with positive eigenvector (Eq,Kq,...,Kq), eigenvalue (k+t-1)nu and connectedness. All strict positivity/finite bounds hold. The regular and nu=2 padded-matching consequences follow by zero diagonal or zero quadratic form forcing a PSD kernel. The later finite-cutoff refinement is a distinct pin and is not included in this review.

## 4. Priority and decision

Mathematical acceptance of all original author claims is distinct from novelty certification. The 2024 thesis itself suggests K_3 tensor high-Hoffman triangle-free graphs; Alon's earlier constructions and the classical Hoffman–Singleton graph readily establish Q1. Q2 generalizes the tensor argument, but Q1 must not be double-counted. Q3 follows from a known Shrikhande example and standard blow-up; treat novelty conservatively. Q5's explicit C6 family is a generalized line graph, so De Bruyn–van Veluw arXiv:2603.03859 (2026-03-04) is material overlap. Abstract retrieved; full classification comparison still unresolved. The stronger finite criterion is independently verified mathematically but is not a second original. Scoped searches for the thesis questions and strict Hoffman-core increases found no explicit earlier witness; not an exhaustive priority clearance. New March 2026 strongly-regular paper, DOI 10.1016/j.disc.2025.114856, gives a strongly regular pseudocore criterion, not the general Q3 construction. **No verified-count increment until independent B and explicit scope/priority decision.** The exact-order-eight result is a new companion with its own independent review pending.
