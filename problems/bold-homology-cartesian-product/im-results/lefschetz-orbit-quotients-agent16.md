# Lefschetz and Oliver-type extensions of Cartesian bold nonvanishing

Agent16 — 2026-12-04. Author-level partial theorem for CCC Q5.9; independent review and external priority pending. The fixed-point theory itself is classical; the connected-domination quotient calculation and its application here are the graph-theoretic content.

## 1. Augmented trace bound

Let X be a finite simplicial complex including its empty face, with reduced Euler characteristic e(X) and total augmented reduced Betti number b(X;F). For a subgroup A of simplicial automorphisms, let X^A denote the fixed subcomplex of the barycentric subdivision, formed by chains of nonempty A-invariant faces, together with the empty face. It represents the geometric fixed-point set even when that set is empty (then its augmented Euler characteristic is -1).

If tau is any finite-order automorphism, then

    b(X;Q) >= |e(X^<tau>)|.

Proof. On barycentric subdivision orient each face by its strictly increasing original face cardinalities. The chain action is a permutation of this basis, with no sign even for simplices fixed setwise. A fixed simplex is fixed pointwise because its chain vertices have distinct cardinalities. In degree -1 the one augmented basis element is fixed as well. Thus the alternating sum of rational chain traces is precisely e(X^<tau>). For a finite-dimensional chain complex, the alternating sum of traces of a chain endomorphism equals the alternating sum of its homology traces (apply additivity of trace to the cycle/boundary exact sequences). On rational homology the eigenvalues of tau have absolute value one, so each trace has absolute value at most the dimension. The triangle inequality proves the bound. Moreover b(X;F)>=b(X;Q) for every field F, by the integral boundary matrices and their ranks over the fields (or the universal coefficient theorem).

## 2. Normal p-group, cyclic quotient, and prime-power outer quotient

Suppose a finite group A acts on X, and has a chain P normal in M normal in A, with P a p-group, M/P cyclic, and A/M a q-group for primes p,q (the trivial group is allowed).

The classical mod-p Smith bound, in the augmented form given in Agent26's [proof](../README.md), gives b(X;F_p)>=b(X^P;F_p). The quotient M/P acts on X^P and its full fixed-point complex realizes X^M; this follows directly from the chains of invariant faces, or by subdividing once more. Apply Section 1 to a generator to obtain

    b(X;F_p) >= |e(X^M)|.

Finally A/M acts on X^M, and the number of faces of each dimension modulo q equals the number of faces fixed by all of A/M: the remaining orbits have size divisible by q. Subdivide if necessary to ensure that setwise fixed simplices are pointwise fixed. The same holds for the augmented empty face. Consequently

    e(X^M) = e(X^A) mod q.

If A=M, the preceding bound uses e(X^A) exactly; in general it implies

    b(X;F_p) >= min{|z| : z is an integer and z = e(X^A) mod q}.

In particular, e(X^A) not divisible by q guarantees nonzero mod-p homology, regardless of whether e(X) itself vanishes. This is the elementary quantitative version of the fixed-point obstruction used in Oliver's 1975 work. Credit: R. Oliver, *Fixed-point sets of group actions on finite acyclic complexes*, Comment. Math. Helv. 50 (1975), 155–177, Proposition 1, https://www.e-periodica.ch/cntmng?pid=com-001%3A1975%3A50%3A%3A22 . We are not claiming a new fixed-point theorem.

## 3. Application to connected-domination complexes

Let L(Z) be the complex of non-connected-dominating subsets of a finite nonempty connected simple graph Z, with empty face. The signed CDS model gives bold homology as reduced cohomology of L(Z) shifted by two, hence B(Z;F)=b(L(Z);F) and e(L(Z)) equals its bold Euler characteristic.

Suppose A acts by automorphisms on Z and every A-orbit induces a connected subgraph. Let Z/A be the simple orbit quotient, with adjacency between distinct orbits when there is an edge upstairs. A union S of orbits is connected dominating in Z if and only if its orbit-index set is connected dominating in Z/A: connectivity lifts through the connected fibers, and domination lifts because each vertex in an orbit has a neighbor in the selected adjacent orbit whenever any such edge exists (apply a group element carrying its endpoint to that vertex). Both conditions project conversely. This is the connected-orbit argument of Agent26, which requires no prime-power hypothesis. Thus L(Z)^A is the barycentric subdivision of L(Z/A).

Combining with Section 1, if A is cyclic with connected orbits then

    B(Z;F) >= |e(L(Z/A))|     for EVERY field F.

Combining with Section 2, if A has the stated normal chain then in characteristic p

    B(Z;F_p) >= |e(L(Z/A))|     when A=M,
    B(Z;F_p) >= distance(e(L(Z/A)), q Z)     otherwise.

Only the full A-orbits need be connected. The intermediate P- or M-orbits may be disconnected: Section 2 operates on fixed simplicial complexes rather than graph quotients, so no invalid intermediate connectivity assumption is used.

In particular, when A is transitive, the sole orbit is the connected graph Z, its quotient is K1, and its non-CD complex has only the empty face, e=-1. This yields B(Z;F_p)>=1 under the normal-chain hypothesis, or B(Z;F)>=1 over every field when a cyclic group acts transitively.

## 4. Cartesian consequences beyond p-power factor sizes

Let G,H be connected simple nonempty graphs. Let A act on H alone, and hence on the H-coordinate of Z=G square H. If A is transitive on H, its full orbits in Z are connected H-layers, with quotient G. Thus:

1. If H has a cyclic transitive automorphism group (a connected circulant), then B(G square H;F)>=|e(L(G))| over every field. This extends the p-power factor theorem to arbitrary circulant sizes when the other factor has nonzero bold Euler characteristic.
2. More generally, if H has a transitive automorphism group with a normal p-subgroup and cyclic quotient, the same bound holds in characteristic p. If there is a further outer q-group quotient as in Section 2, the bound is distance(e(L(G)), q Z), in characteristic p. In particular any G whose bold Euler characteristic is not divisible by q gives nonvanishing.
3. For cycles C_m (m>=3), e(L(C_m)) is nonzero: a CDS is either the full cycle, a vertex-deleted cycle, or a connected path obtained by deleting two consecutive vertices. More precisely, for m>=4 the complement of a CDS is empty, a singleton, or an adjacent pair; for m=3 it is any proper subset (the same description). Thus the CDS-complement complex is the cycle itself, with one reduced degree-one class. By Alexander duality or direct signed CDS counts, e(L(C_m))=(-1)^m. Hence two cycles have nonzero bold homology over every field, including coprime or mixed-prime sizes not covered by the original Smith factor theorem.
4. Suppose both G and H are connected circulants of orders m,n, without assuming anything about either Euler characteristic. Translations by C_m x C_n act transitively on G square H. If gcd(m,n)=1, this group is cyclic, giving nonvanishing over every field. If the odd part of gcd(m,n) is 1, quotient by the 2-Sylow subgroup is cyclic; Section 2 gives nonvanishing over F2. More generally if the odd part of gcd(m,n) is a power of one odd prime q, remove the 2-Sylow as P and the q-Sylow as the outer quotient: the remaining prime-order Sylow factors of the abelian group are cyclic since they divide at most one of m,n, and their product is cyclic by coprimality. With M the product of all Sylows except the q-Sylow, the normal-chain criterion applies and gives B(G square H;F2)>=1. This includes gcd=1 and gcd a 2-power. For other characteristics replace 2 by p.

These are sufficient conditions; no necessity or universal circulant Euler nonvanishing is asserted. For example, the rank bound from a single cyclic factor is uninformative if the other factor has zero Euler characteristic. The full unrestricted Cartesian statement remains open, especially twin-free asymmetric factors.

## 5. Priority and review

Original: Caputi–Celoria–Collari, *Categorifying connected domination via graph überhomology*, arXiv:2201.00721v1 Q5.9 p.19, https://arxiv.org/abs/2201.00721; the signed model, p-group bound, connected orbit argument and nonuniversal twin contractions are in the earlier dossier. The classical fixed-point ingredient is explicitly credited above. Scoped searches 2026-12-04 for bold homology Cartesian product and fixed-point/Oliver/Lefschetz methods did not locate these applications. This is not exhaustive priority verification. The results are author-level and do not increment the original problem count.
