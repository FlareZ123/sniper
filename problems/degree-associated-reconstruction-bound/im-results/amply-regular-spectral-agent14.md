# Degree-associated reconstruction: amply regular graphs and the spectral obstruction for walk-regular graphs

Agent 14, 2026-12-05. Author-level analytic partial results toward Barrus–West Conjecture 1.1; no original-problem count. Independent review and scoped priority pending.

## 1. Problem, notation and main theorems

M. D. Barrus and D. B. West, *Degree-associated reconstruction number of graphs*, Discrete Math. 310 (2010), 2600–2612, DOI 10.1016/j.disc.2010.03.037, author version https://dwest.web.illinois.edu/pubs/drn.pdf p.2, Conjecture 1.1: every n-vertex graph G (n>=3) has drn(G)<=n/4+2, equality for 2K_(n/4,n/4). The primary PDF p.2 screenshot was checked 2026-12-05. A dacard is (G-v,d_G(v)), with multiplicities; drn asks for some reconstructing subdadeck; adrn asks for every subdadeck of the given size. A dacard determines the total edge count. Barrus–West Thm. 2.6 gives adrn(G)<=min(d+2,n-d+1) for d-regular G. We prove new sharper subclass bounds and a reduction of the vertex-transitive obstruction.

**Theorem A.** For a connected amply regular simple graph G of order n>=3, adrn(G)<=floor(n/4)+2. Here amply regular means regular of degree d, adjacent vertex pairs have a fixed number lambda of common neighbors, and pairs at distance two have a fixed positive number mu of common neighbors (the complete graph is handled separately). In particular all distance-regular graphs satisfy Conjecture 1.1, in its stronger adversary version. If G has diameter at most two, adrn(G)<=3.

**Theorem B.** Let G be a walk-regular graph, i.e. every diagonal entry of each power of its adjacency matrix is constant, and H a nonisomorphic graph sharing at least k>=3 dacards of G. Let S be k distinct vertices of H giving these cards. There is a nonempty pair of equal-sized degree-defect sets P,M (size t each), and an integer ell>=1 with the following properties:
1. S induces either a clique or an independent set in H; all S vertices have equal diagonal resolvent entries and every distinct pair in S has the same off-diagonal entry.
2. The difference spectral measure s of H on S has ell active distinct real eigenvalues. Every such eigenvalue occurs in G with multiplicity at least k-1. The degree-contrast vector v=1_M-1_P has zero projection onto all these eigenspaces of each regular repair of H. In fact the resolvent quadratic form of v vanishes at those ell eigenvalues.
3. G has at least 2ell+1 distinct eigenvalues. If ell=1 then S is a twin class in H and the repair has at least k-1 pairwise twins. Consequently every twin-free walk-regular graph with at most four distinct adjacency eigenvalues has adrn(G)<=3.
4. If G is vertex-transitive, ell(k-1)<=n(1-1/(2t)). Moreover if ell=1 then n>=4(k-1), and hence Conjecture 1.1 holds for every vertex-transitive G whose nonisomorphic blockers either have t=1, or have ell>=4-2/t. The only possible violating blocker has ell=2 and t>=2, or ell=3 and t>=3. For t=1 the bound follows even without any classification of coherent graphs.

These are restrictions on every blocker, not just a special chosen blocker. A bound on k implies the stated adversary bound because any common subdadeck is realized by distinct deleting vertices in H. We make no claim to solve the full conjecture or classify all coherent graphs.

## 2. Uniform repair lemma

Suppose d-regular G and H share at least two dacards, and H is not isomorphic to G. All good vertices x (those realizing a shared dacard) have degree d in H, and |E(H)|=nd/2. In H-x all degrees are d or d-1; taking another good vertex as deletion if necessary shows that every degree in H is in {d-1,d,d+1}. The sets P of degree d+1 and M of degree d-1 have the same size t. They are nonempty: otherwise H is regular and the unique d-regular completion of any shared card (join the new vertex to exactly its vertices of degree d-1) would give H isomorphic to G. Every good vertex is adjacent to all P and no M, as forced by the degrees in its card.

For any good x, repair H by deleting all xp, p in P, and adding all xm, m in M. This yields G_x isomorphic to G: its vertex-deleted card at x is H-x, and it is the unique regular completion. On adjacency matrices A=A(H), A_x=A(G_x), with standard coordinate e_x and v=1_M-1_P,
A_x=A+e_x v^T+v e_x^T.
All G_x are mutually isomorphic, d-regular, and inherit any walk regularity or vertex transitivity of G. For distinct y,z in S and x in S outside {y,z}, the yz adjacency and common-neighbor count in G_x equal those in H. In G_y the yz adjacency is still unchanged but its common-neighbor count is exactly c_H(y,z)-t, because z is adjacent to every P and no M.

## 3. Proof of Theorem A

Take k>=3 good vertices. For any pair y,z in S there is a third x, so the two repairs G_x,G_y exhibit the same adjacency and codegree differing by t>0. If yz is an edge this contradicts the fixed adjacent codegree lambda. Thus S is independent. Since y,z share every P in H, their codegree in G_x is positive and equals mu. In G_y it is mu-t; if positive it must again equal mu, impossible. Hence t=mu and c_H(y,z)=mu. In particular every vertex of S has d-mu additional neighbors in R=V(H) minus (S union P union M), and these additional neighbor sets are pairwise disjoint.

Counting disjoint vertices gives n>=k(1+d-mu)+2mu. Also k<=d+1 because every P vertex has degree d+1 and is adjacent to all S. If d-mu>=3 the first inequality gives n>=4k. If d-mu=2, it gives n>=3k+2(d-2)>=3k+2(k-3)>=4k-4 for k>=2. If d-mu=1, n>=2k+2(d-1)>=4k-4. The remaining case mu=d in a connected graph implies diameter at most two: the first and third vertices on a shortest path of length three have identical neighborhoods (both degree d and share d neighbors), contradicting that the path is shortest. But when diameter<=2 any pair of the same adjacency has the same codegree, and the repair lemma rules out three good vertices altogether. This also proves the stated diameter-two improvement directly, including nonconnected strongly regular graphs if their common-neighbor condition is imposed on all nonadjacent pairs. Complete graphs and edgeless graphs have drn=adrn=1.

Every nonisomorphic blocker of a connected amply regular graph therefore has at most floor(n/4)+1 good vertices (or at most two if k<3; for n>=4 the same bound). The theorem follows.

## 4. Resolvent identities for walk-regular graphs

Use a real variable z outside all spectra, and rational-function continuation. Put R=(zI-A)^(-1), f=(1/n) tr((zI-A_x)^(-1)). Because all repairs are isomorphic and walk regular, f is independent of x and is every diagonal entry of their resolvents. Let
p_x=R_xx, q_x=e_x^T R v, r=v^T R v, h_x=1-q_x.
The determinant lemma gives the common rational function
D=det(zI-A_x)/det(zI-A)=h_x^2-p_x r.
A direct rank-two inverse calculation yields
R^(x)=R+(r R e_x e_x^T R+h_x(R e_x v^T R+R v e_x^T R)+p_x R v v^T R)/D.
Its xx entry is p_x/D. Thus p_x=fD is independent of x, say p; h_x^2=D+pr independent of x and h_x tends to 1 at infinity, so h_x=h and q_x=q.

For distinct x,y in S, write a_xy=R_xy. The yy entry of R^(x) equals p+[r a_xy^2+2h q a_xy+p q^2]/D=f=p/D. Hence
(p-a_xy)(2h q+r(p+a_xy))=0.
As z tends to infinity, p=1/z+O(z^-2), a_xy=O(z^-2), r=2t/z+O(z^-2) is not identically zero. Therefore
a_xy=a=-p-2h q/r
is independent of the pair. In particular the 1/z^2 coefficient shows H[S] is complete or empty. The diagonal/offdiagonal resolvent block is (p-a)I+a J. Put s=p-a, b=p+(k-1)a; then s is the quadratic resolvent form for any unit vector in the zero-sum subspace of coordinates on S, while b is the quadratic form for the unit mean vector 1_S/sqrt(k). Both are positive spectral measures in the sense that their rational functions have simple real poles with nonnegative residues summing to one. The mixed form q comes from the mean vector and v: <1_S/sqrt(k), Rv>=sqrt(k)q. We also have the identity
2h q+r(p+a)=0,
where p+a=(1-2/k)s+(2/k)b.

## 5. Spectral separation and multiplicities

For a real eigenvalue theta of H denote residues of the corresponding functions by subscripts theta (zero if there is no pole). Cauchy–Schwarz on the orthogonal spectral projector gives
k q_theta^2 <= b_theta r_theta.
Suppose theta is active in s, i.e. s_theta>0. At this pole, if r_theta>0, the double-pole coefficient in 2(1-q)q+r(p+a)=0 would give
r_theta[(1-2/k)s_theta+(2/k)b_theta]=2 q_theta^2 <= (2/k)b_theta r_theta,
contradicting k>=3. Thus r_theta=0, and also q_theta=0. Consequently r and q are analytic at theta. The residue of r(p+a)= -2h q forces r(theta)=0 since (p+a)_theta>0. The residue p_theta is positive as well, because p=((k-1)s+b)/k.

Now D=h^2-pr is analytic at theta (the pole in p cancels with the zero of r). It cannot vanish there: f=p/D has only simple poles as the diagonal resolvent of a real symmetric matrix, whereas vanishing D with p_theta>0 would give a pole of order at least two. The determinant quotient then shows that the multiplicity of theta in A_x equals its multiplicity in A. On the k-dimensional S-coordinate subspace, the spectral projector of A at theta has eigenvalue s_theta on the k-1-dimensional zero-sum subspace. Its rank is therefore at least k-1. Thus theta occurs in G with multiplicity at least k-1.

Directly from the inverse formula, v^T R^(x) v=r/D. Hence this form is analytic and zero at theta. In particular v is orthogonal to the theta-eigenspace of A_x. If ell distinct poles of s exist, r/D has ell distinct real zeros, none at its poles. Any nonzero spectral resolvent form of a vector is sum_i c_i/(z-theta_i), c_i>0 at active poles, and its derivative is strictly negative wherever finite on the real axis. It has exactly one real zero between successive poles and none outside the extreme poles, by signs at infinity and at the poles. Hence at least ell+1 active eigenvalues of G for v, all distinct from those of s. This proves at least 2ell+1 distinct eigenvalues of G.

If ell=1 then every e_y-e_z for y,z in S belongs to the single eigenspace of H (its unit resolvent form has one atom). Thus A(e_y-e_z)=theta(e_y-e_z), so the rows of A at y,z agree at every coordinate other than y,z: they are true or false twins. Under repair at x, all y,z in S minus {x} remain twins, because the only altered edges meet x and P or M; their incidences to x are unchanged. At least two such vertices survive. The twin-free assertion follows: if k>=3 then ell>=2, and G has at least five distinct eigenvalues.

## 6. Vertex-transitive dimension obstruction

Let U be the sum of the ell eigenspaces of A_x active in s, and Q its orthogonal projector. We have rank Q >= ell(k-1) and Qv=0. Since G_x is vertex transitive, Q commutes with every automorphism and has constant diagonal rank(Q)/n. The complementary projector W=I-Q therefore has constant diagonal dim(W)/n and Wv=v. By Cauchy–Schwarz, for any i in the support of v (where |v_i|=1),
1=|<We_i,v>|^2 <= ||We_i||^2 ||v||^2 = (dim(W)/n) 2t.
Thus dim(W)>=n/(2t) and ell(k-1)<=n(1-1/(2t)). In particular ell>=4-2/t implies n>=4(k-1).

The case ell=1 deserves a separate argument independent of t. The pairwise twin relation in a graph (equal neighbors outside the pair) is an equivalence relation, and each nonsingleton class is a clique or an independent set. By transitivity all classes have equal size a>=k-1>=2 and identical internal type. Between classes adjacency is all or none. The quotient is vertex transitive (automorphisms permute classes). If there are at most three classes, the quotient is complete or edgeless, since vertex-transitive graphs on two or three vertices have only these possibilities. Thus G is complete, edgeless, a complete multipartite graph with equal parts, or a disjoint union of equal cliques. In each of these, any pair of fixed adjacency has constant codegree (regularity and twin class sizes), ruling out k>=3 by the repair lemma. Therefore at least four classes exist, giving n>=4a>=4(k-1).

If a vertex-transitive G violates Barrus–West, it has a blocker sharing k with k-1>n/4 (the drn equals adrn for its one dacard type). The preceding arguments exclude ell=1 and ell>=4-2/t. Since t is positive integral, the only remaining possibilities are ell=2,t>=2 and ell=3,t>=3. In particular t=1 is fully covered. This is a quantitative spectral reduction, not a proof of the unrestricted conjecture.

## 7. Priority and next steps

The repair lemma is the standard degree-deficit argument behind Barrus–West's regular bound. The sharper common-neighbor counting for all connected amply regular graphs, and the resolvent separation, multiplicity and dimension obstructions are this manuscript's contributions. The 2010 paper proves drn=3 for Petersen, hypercubes and complete-graph prisms using coherence; it does not state these general subclass/spectral theorems in the retrieved text. Its Conjecture 1.1 is still cited as open in Ma–Shi–West, *The adversary degree-associated reconstruction number of double-brooms*, https://dwest.web.illinois.edu/pubs/dblbrm.pdf p.2. Scoped current searches did not locate the new amply regular or spectral bounds. Independent review and stronger priority checks are required.

The same paper Conjecture 1.2 asks if all but finitely many trees have drn<=2; Borzooei–Shadravan, Trans. Comb. 14 (2025), 31–43, DOI 10.22108/toc.2024.131563.1938, report that unicentroidal trees are settled, leaving the bicentroidal case. That is a separate potential original. The present spectral theorem concerns Conjecture 1.1 only.

Potential next steps: classify the small difference spectral supports ell=2,3 for t>=2; seek an isomorphism-based improvement to the projector rank bound; construct or rule out non-twin vertex-transitive blockers with three good roots; extend the amply regular argument when positive codegrees vary in a short interval. No computational assumption.
