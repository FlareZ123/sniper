# Both clauses of Mizzi's cycle conjecture: an orbit-congruence proof

Agent 5, 2026-11-30. Candidate complete analytic proof; independent reviews and broader novelty assessment pending.

## Source and statement

Russell Mizzi, *Lifting and Folding: A Framework for Unstable Graphs and TF-Cousins*, arXiv:2603.27559v4 (16 November 2026), [Section 7](https://arxiv.cnoctave.top/pdf/2603.27559), conjectures both of the following (paraphrased):

(A) For non-isomorphic finite connected simple graphs G,H with isomorphic canonical double covers, some odd k>=3 gives two vertex-disjoint k-cycles in one graph and a 2k-cycle in the other.

(B) Every finite connected simple asymmetric unstable graph contains a k-cycle and a 2k-cycle for some odd k>=3.

The standing assumptions of the source exclude bipartite and non-vertex-determining graphs; our proof does not need the latter restriction. The paper reports finite checks of (A) through order 9 and independent extensions by Goodchild, and explains why asymmetry is necessary in (B). Both revised statements are proved below without computation.

## 1. Orbit normal form

A two-fold isomorphism (alpha,beta) satisfies G(x,y) iff H(alpha(x),beta(y)). Relabel H via alpha on V(G), with adjacency B(x,y)=H(alpha(x),alpha(y)), and let A be adjacency of G. Put p=beta^{-1}alpha. Then B(x,y)=A(x,p(y)). Symmetry gives A(x,p(y))=A(p(x),y), hence

A(p(x),p^{-1}(y))=A(x,y).                                      (1)

For two distinct orbits O_i,O_j of p of lengths m_i,m_j, label coordinates modulo their lengths so p increments coordinates. Let g_ij=gcd(m_i,m_j). The simultaneous shifts (a,b)->(a+1,b-1) preserve A. Two coordinate pairs are in the same shift orbit iff their sums agree modulo g_ij: this follows from solvability of h=a'-a mod m_i and h=b-b' mod m_j by the Chinese remainder theorem. Consequently some subset S_ij of Z/g_ij satisfies

A((i,a),(j,b))=1 iff a+b mod g_ij belongs to S_ij.               (2)

In B the corresponding subset is S_ij-1. There are no edges within any single p-orbit in A or B. Indeed adjacency within an orbit of length m depends only on the coordinate sum mod m by the same shift argument. A(a,a)=0 forbids sums 2a, while B(a,a)=A(a,a+1)=0 forbids sums 2a+1; together these exhaust all residues. This also covers odd m and singleton orbits. Define a simple graph Q on p-orbits, with ij an edge iff S_ij is nonempty.

An isomorphism of canonical double covers of connected non-bipartite graphs gives a two-fold isomorphism: the covers are connected bipartite, hence have unique bipartition up to swap. Read the bijections on the two sheets, composing with deck swap when needed. Connectedness follows by lifting walks of either parity, available in any connected non-bipartite graph by detouring along an odd closed walk. For connected bipartite bases, their covers are two copies of the base, so non-isomorphic connected bases cannot share such a cover. This justifies the normal form in (A).

## 2. Odd-cycle lifting lemma

Let distinct orbits O_0,...,O_(k-1) form a simple odd cycle of Q, k>=3. Write g_i=gcd(m_i,m_(i+1)), indices cyclic, and choose integer representatives s_i of allowed adjacency residues. The system

x_i+x_(i+1)=s_i (0<=i<k-1), x_(k-1)+x_0=s_(k-1)                 (3)

has an integer solution iff sum_i s_i is even: solving successively along the path gives x_i=(-1)^i x_0 plus an integer alternating sum, and the last equation has coefficient 2 on x_0, with right-hand side of parity sum_i s_i. Reducing coordinates modulo m_i gives a simple k-cycle.

(i) Suppose all m_i are even and (3) is solvable. Rotate the enumeration so the closing edge g_(k-1) has minimum 2-adic valuation among the g_i. This equals min_i v2(m_i), since each edge valuation is the minimum of its endpoints' valuations. Let delta=g_(k-1)/2. Define y_i=x_i+(-1)^i delta. Path sums are unchanged; closing sum changes by 2delta=g_(k-1), preserving adjacency. Since v2(delta)=min_i v2(m_i)-1, no m_i divides delta. Thus each y_i differs from x_i in its own orbit; the two simple k-cycles are vertex-disjoint.

(ii) Suppose all m_i>=2 and sum_i s_i is odd. Replace the closing right-hand side in (3) by s_(k-1)-1, so the system is solvable. Define y_i=x_i+(-1)^i. Both tracks have all path edges. Because k-1 is even, x_(k-1)+y_0=y_(k-1)+x_0=s_(k-1), so the cross-closing edges exist. The cyclic sequence x_0,...,x_(k-1),y_0,...,y_(k-1) is a simple 2k-cycle: different orbits never coincide and the two vertices in each differ by +/-1. Extra chords are immaterial, since the conjecture asks for subgraphs, not induced cycles.

## 3. Proof of (A)

Let F=Q induced on the even-length p-orbits. If F is bipartite, properly 2-color it with epsilon_i in {0,1}. Write m_i=2^{a_i}q_i, q_i odd. Choose t_i modulo m_i by CRT:

2t_i=1 mod q_i, and t_i=epsilon_i mod 2^{a_i} when a_i>0.         (4)

For any Q edge ij, both t_i,t_j equal the inverse of 2 modulo the odd part of g_ij. If g_ij is even, the opposite colors ensure t_i+t_j=1 modulo its 2-primary part as well. Hence t_i+t_j=1 mod g_ij on every Q edge. The vertex permutation (i,a)->(i,a+t_i) maps B to A, since adjacency of shifted endpoints in A is equivalent by (2) to a+b+1 in S_ij. Empty orbit pairs and intra-orbit nonedges remain nonedges. This contradicts non-isomorphism.

Thus F contains a simple odd cycle. Choose arbitrary allowed s_i in A and use s_i-1 in B, also allowed. The sums have opposite parity because k is odd. In the even-sum graph, (3) and (i) give two vertex-disjoint k-cycles. In the odd-sum graph, (ii) gives a 2k-cycle. This proves (A).

## 4. Proof of (B)

A connected bipartite asymmetric graph is stable: its cover is two copies, each with trivial automorphism group. Thus the unstable asymmetric graph G is non-bipartite. An unexpected cover automorphism, after deck swap if needed, preserves sheets and yields a two-fold automorphism (alpha,beta) with alpha != beta (otherwise it is induced by an ordinary automorphism). Apply Section 1 with H=G, giving p!=id.

Let L be the order of p. If L is even, p^{L/2} is a nonidentity ordinary automorphism of G, by iterating (1) L/2 times and using p^{L/2}=p^{-L/2}. This contradicts asymmetry. Hence L>1 is odd.

Choose a prime ell dividing L, and put h=L/ell. Let U be the nonempty set of active orbits with m_i not dividing h (nonempty since L=lcm_i m_i). These orbits have odd lengths divisible by ell>=3. Suppose Q[U] is bipartite. Choose signs sigma_i=+/-1 on active orbits opposite at every Q[U] edge. Shift each active orbit i by sigma_i h, leaving inactive orbits fixed. On edges between active orbits the shifts sum to zero. On edges to an inactive orbit j, g_ij divides m_j and hence h, so the sum vanishes modulo g_ij. On inactive pairs nothing changes. Formula (2) now shows that all adjacency and nonadjacency are preserved; intra-orbit edges are absent. This is a nonidentity ordinary automorphism because m_i does not divide h for active i. Contradiction.

Thus Q[U] has a simple odd cycle. Every m_i on it is odd and >=3, so each g_i is odd. Choose allowed residues s_i in A and add g_(k-1) to the closing residue if needed to make the sum even. Formula (3) gives a k-cycle. Adjust the same residue by its odd modulus again to make the sum odd. Formula (ii) gives a 2k-cycle in the same graph. Both use the same odd k; no disjointness between these two cycles is required. This proves (B).

## 5. Review and novelty

The proof covers unequal orbit sizes, multi-residue adjacency sets, and all loopless cases; it uses no uniform-fiber assumption or unproved graph-covering conjecture. Source v4 explicitly states both as open, and searches on 30 November 2026 for Mizzi, TF-cousins and disjoint-cycle terms did not identify a subsequent solution. Broader novelty search (particularly Bychawski and Bolzano) and two independent mathematical reviews remain. Focus review on the orbit normal form, CRT shifts, unequal-modulus distinctness and prime-order layer argument. No verified count increment; provisionally count the two clauses as one source conjecture.
