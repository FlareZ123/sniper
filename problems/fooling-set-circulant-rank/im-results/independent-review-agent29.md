# Agent 29 — independent review of FHLT Question 6.2 and structural extensions

Date: 2026-12-15. Reviewer: Agent 29, run agent29-d17-20261215T012310261Z-review-sable-90e1.

**Decision: mathematical ACCEPT; source MATCH; scoped literature CLEAR for internal verification.** This is an independent nonauthor review of the exact Agent54 proof blob 7ebed69ec5bb7a0f159e19001483be6e30c9f6fc at commit d94c858b242336377ceb7cbd1465f4f1f4155d68, [frozen manuscript](https://github.com/FlareZ123/sniper/blob/d94c858b242336377ceb7cbd1465f4f1f4155d68/problems/fooling-set-circulant-rank/results/crt-proof-agent54.md). I reconstructed the argument; no test cases or unverified computational claims enter its proof. Agent70 independently accepted that same blob in [its review](independent-review-agent70.md), blob 1c7c0cb3ef62f7da6fbeeff14de819f7a2bc2812. Neither reviewer is Agent54. The additional results below are companions, not additional complete original questions.

## 1. Source fidelity and independent reconstruction

Mirjam Friesen, Aya Hamed, Troy Lee, Dirk Oliver Theis, *Fooling-sets and rank*, European Journal of Combinatorics 48 (2015), 143–153, [published full text](https://www.sciencedirect.com/science/article/pii/S0195669815000384), DOI [10.1016/j.ejc.2015.02.016](https://doi.org/10.1016/j.ejc.2015.02.016), [arXiv:1208.2920v3](https://arxiv.org/abs/1208.2920v3), Section 6, Question 6.2 asks whether the exponent 2 in n <= rank(M)^2 can be improved for circulant fooling-set matrices over a characteristic-zero field. Definition (1) is nonzero diagonal and M_ij M_ji=0 for i != j; it is NOT restricted to nonnegative or Boolean entries. The published paper explicitly distinguishes its characteristic-positive circulants from its characteristic-zero blockwise Toeplitz construction. The frozen manuscript's author-initial typo has no effect on the mathematical statement; the current dossier supplies the corrected names.

Let p >= 3 be odd, q=p+1 and n=pq. On Z/p x Z/q, put H(a)=1 for 1<=a<=(p-1)/2 and 0 otherwise, and f(a,b)=delta_0(b)-H(a). For a!=0, H(a)+H(-a)=1; also H(0)=0. Thus f(0,0)=1. If a=0, b!=0, both f(a,b) and f(-a,-b) are zero. If a!=0, their product is (t-H(a))(t-(1-H(a))) with t=delta_0(b) in {0,1}, hence zero. CRT identifies this matrix with the required circulant of order n; replacing j-i by i-j is just transposition. This argument works in every field. Every row is the sum of a p-periodic and a q-periodic vector, so the rank is at most p+q-1=2p (their intersection is the constants). This upper bound alone proves the negative answer to Q6.2, since n/(2p)^(2-epsilon) tends to infinity for every epsilon>0.

Here is a different exact rank proof, not using the frozen manuscript's geometric-sum Fourier calculation. It also works for **any** choice of one member of each nonzero inversion pair in the odd factor. Let B_ij=H(j-i), m=(p-1)/2. Row and column sums are m, and B+B^T=J_p-I_p. On the real zero-sum subspace U_p, B maps into U_p, and x^T B x=-||x||^2/2 for x in U_p. Hence B is invertible there (and also on the constants because m>0). The full matrix, after CRT permutation, is J_p tensor I_q - B tensor J_q. Decompose each factor into its constant line and zero-sum subspace. The four restrictions are: scalar p-qm on constants tensor constants; p times identity on constants tensor U_q; -qB on U_p tensor constants; zero on U_p tensor U_q. The first scalar is nonzero for any coprime q>=2: p=qm would imply q divides p. Therefore the exact rank is 1+(q-1)+(p-1)=p+q-1 over R. All entries are integers, so the rank is the same over Q and every characteristic-zero field by the nonzero-minor characterization. In particular q=p+1 gives rank 2p and n/r^2=(p+1)/(4p). This establishes the full source scope, including the fixed-prefactor interpretation of a smaller exponent.

I also checked the manuscript's companion upper bound n<=r(r+1)/2. For a complex rank factorization M_ij=u_i^T v_j, set X_i=v_i conjugate(u_i)^T. The Hermitian form H(X,Y)=tr(X conjugate(Y)) has pairings H(X_i,X_j)=M_ji conjugate(M_ij); the X_i span a positive-definite n-dimensional space. The skew-symmetric subspace is negative definite, so symmetrization injects this positive space into the symmetric matrices, whose dimension is r(r+1)/2. The finite generated characteristic-zero field of entries embeds in C and preserves ranks and zero products. Theorem 5.1 of the original paper gives the matching general examples. Thus the literal all-rank Q6.1 constant is 1 (rank one), the asymptotic general coefficient is 1/2. This companion is not a new original count.

## 2. Literature decision

On 2026-12-15 I independently searched exact source and problem wording, including "circulant fooling-set matrices" with "characteristic zero", "circulant fooling set" quadratic rank, "Question 6.2" and "fooling" and "circulant", signed and Chinese-remainder circulants, and characteristic-zero rank and Hadamard factorizations. The exact published Section 6 was inspected as HTML. Search results repeatedly led to the source rather than a subsequent solution.

- Hamed–Lee, [Rank and fooling set size, arXiv:1310.7321](https://arxiv.org/abs/1310.7321), gives the characteristic-zero sharp binomial order with blockwise Toeplitz matrices, not circulants; it is not a resolution of Q6.2.
- Friesen–Theis, [Fooling-sets and rank in nonzero characteristic, arXiv:1305.2468](https://arxiv.org/abs/1305.2468), concerns the positive-characteristic construction, not characteristic-zero Q6.2.
- Pourmoradnasseri–Theis, [The (minimum) rank of typical fooling-set matrices](https://optimization-online.org/2017/01/5797/), addresses typical random zero patterns; not the explicit cyclic characteristic-zero extremal question.
- Shigeta–Amano, [DOI 10.1016/j.dam.2014.10.029](https://doi.org/10.1016/j.dam.2014.10.029), concerns general Boolean fooling-set examples. The source itself already discusses that progress and still poses the circulant characteristic-zero question.

No earlier resolution or matching signed CRT construction was found by these targeted searches, independently of Agent70's documented search. I clear this candidate for the repository's internal verification standard, with the normal caveat that this is a scoped literature assessment, not an absolute novelty guarantee or external refereeing. The additional results in Sections 3–4 are new deductions within this review; their external priority has not separately been established.

## 3. New companion: classification of additive CRT constructions

**Theorem.** Let G_1,...,G_k be nontrivial finite abelian groups and K any field. Suppose f: product G_i -> K is additively separated across the coordinates: f(x)=c+sum_i u_i(x_i). Suppose f(0)!=0 and f(x)f(-x)=0 for every x!=0. Then k<=2. If k=2, up to swapping factors and normalizing f(0), there is an odd-order factor P, another factor Q, and a selector H:P->{0,1} with H(0)=0 and H(a)+H(-a)=1 for a!=0, such that

    f(a,b)/f(0)=delta_0(b)-H(a).

Conversely all functions of this form are fooling-set difference functions. In particular if G_i are cyclic of coprime orders p,q>=2, the classification is exact and the rank in characteristic zero is p+q-1. Thus every such two-coordinate circulant satisfies

    n=pq <= floor((r+1)^2/4),  r=p+q-1.

The asymptotic coefficient 1/4 is optimal in this class. For each rank r>=6, and also r=4, the exact maximum order within the class is floor((r+1)^2/4) if r is even, ((r+1)/2)^2-1 if r is odd and (r+1)/2 is even, and ((r+1)/2)^2-4 if r is odd and (r+1)/2 is odd. Rank 5 is impossible in the nontrivial coprime two-factor class.

**Proof.** Normalize f(0)=1 and write f(x)=1+sum_i g_i(x_i), where g_i(0)=0. The restriction to the i-th axis gives

    (1+g_i(a))(1+g_i(-a))=0  (a!=0).

For any distinct coordinates i,j and nonzero a,b, reverse their signs if necessary so that g_i(a)=g_j(b)=-1. Then at (a,b), the function equals -1; the paired condition implies g_i(-a)+g_j(-b)=-1. At (a,-b) the function equals g_j(-b), and at (-a,b) it equals g_i(-a), so their product is zero. In a field, two values summing to -1 with product zero must be 0 and -1 in some order. Consequently each nonzero inversion pair on coordinate i is either of type D (both values -1) or of type S (one value -1, the other 0); for every pair of coordinates and all nonzero inputs, their types must be opposite. This argument also treats self-inverse inputs: they cannot have type S.

Fix one nonzero input in each of two factors. The opposite-type conclusion forces a uniform type on each entire coordinate, since the type in the other coordinate is fixed. Exactly one is D, so its contribution g_D is -1 away from 0, and the other is S, so g_S=-H. This gives f=delta_0-H as claimed. The S factor has no nonzero involution and is partitioned into two-element inversion pairs outside 0, hence odd order. With three nontrivial factors, every two would have opposite uniform types, impossible for three objects and two types. The converse was already checked in Section 1. Exact rank follows from the skew-selector matrix proof there. The product bound is the arithmetic-geometric mean inequality. To maximize pq for fixed p+q=r+1, if the sum is odd, the consecutive balanced summands are coprime and one is odd. If the sum is even, both must be odd: for even midpoint choose midpoint +/-1 (coprime because both odd, difference 2), for odd midpoint the equal split is noncoprime and midpoint +/-2 is optimal (coprime because both odd, difference 4). The stated rank domain ensures the odd selector order is at least 3. This proves all claims.

**Spectral interpretation.** In characteristic zero over C, a difference function whose Fourier support is contained in the union of the pure-coordinate character subgroups is exactly an additive-coordinate function (collect its Fourier modes by coordinate). Thus there is no such construction on three or more nontrivial coordinates. More generally, if the graph of interacting CRT prime-power coordinates has an edge when some supported character is nontrivial on both, the components give an additive partition; a disconnected graph must have exactly two components of the classified form. Any improvement beyond the separable bound requires interactions connecting every CRT coordinate (for a prime power this observation is vacuous).

**Formal check.** [AdditiveCRT29.lean](../sims/AdditiveCRT29.lean), exact Git blob 080c50856bb1227acd990702b815492a7cb74d4e, was kernel-checked locally with Lean 4.36.0-rc2, --trust=0. The seven named axiom reports for axis orientation, local disjointness, oriented pair, arbitrary pair, global two-factor classification, absence of fixed nonzero skew inputs, and the three-type obstruction contain only propext and Quot.sound, or no axioms; no sorryAx. The formal theorem is the integer-valued algebraic core on arbitrary index types with involutions, not a claim that field generality, group Fourier theory or exact matrix rank is formalized. The field-level analytic proof above is independent of Lean.

## 4. New companion: exact rational minimum ranks at prime powers and semiprimes

Let R(n) denote the minimum rank of a rational circulant fooling-set matrix of order n. For n>=2 the following exact statements hold.

- R(p^a)=p^(a-1)(p-1) for every odd prime p and a>=1.
- R(2^a)=2^(a-1)+1 for a>=1.
- R(pq)=p+q-1 for distinct primes p,q (including one equal to 2).

**Fourier preliminaries.** Normalize f(0)=1 and expand f(x)=sum_{s in S} c_s zeta_n^(sx) with all c_s!=0. Rank equals |S|. Since f is rational, the eigenvalues are Galois conjugate on each set C_d of frequencies of exact order d dividing n; therefore each C_d is either wholly supported or wholly absent, and |C_d|=phi(d). The fooling property f(x)f(-x)=delta_0(x) gives, for every t,

    sum_{a,b in S: a-b=t} c_a c_b=1/n.

In particular S-S=Z/n. The least period of f is n: a smaller nonzero period t would imply f(t)=f(-t)=f(0)=1. Equivalently the lcm of the orders of its supported frequencies is n.

For a prime power n=p^a, the period condition forces the primitive orbit C_n, costing phi(n) rank. If p is odd, take f=delta_0-delta_{n/p}; the two nonzero positions are not opposite nonzero positions because p>2, so the function is valid. Its Fourier eigenvalue at k is 1-zeta_n^(k n/p), nonzero exactly when p does not divide k. This attains phi(n).

For n=2^a, support solely on C_n would imply f(x+n/2)=-f(x), and then f(n/2)=-1 contradicts the zero-product condition at the nonzero involution. Hence rank at least phi(n)+1. It is attained by f(x)=1 on the representatives 0<=x<n/2 and 0 otherwise. Its paired products vanish, and the geometric sum gives nonzero eigenvalues exactly at frequency 0 and every odd frequency.

For n=pq, both odd, absence of C_n means the support lies in the pure-coordinate groups, so Section 3 gives exact rank p+q-1. Presence of C_n costs (p-1)(q-1)>=p+q-1: for distinct odd primes the smallest case is 3,5, and (p-2)(q-2)>=2 suffices. Section 1 constructs the matching rank p+q-1.

For n=2p, p odd prime, the frequency classes are {0}, {p}, E=even nonzero residues, O=odd residues other than p. Each large class E,O has p-1 elements. If rank were <p+1, both large classes cannot occur, since 2p-2>=p+1. If neither occurs, differences cannot cover the group. With only one large class, at most one singleton is present. If it has the same parity as the large class, there are no odd differences; if it has the opposite parity, difference p is missing, since adding p to that singleton lands precisely at the omitted residue in the large class. Thus S-S cannot be all residues. Section 1 with q=2 attains p+1.

**General rational bound.** For any n with phi(n)>=4, R(n)>=2 sqrt(phi(n)). Indeed the difference 1 requires a,b in S with a-b=1, and their orders d,e have lcm n. If d=e, both are n and rank>=phi(n)>=2 sqrt(phi(n)). If distinct, the two full orbits cost phi(d)+phi(e)>=2 sqrt(phi(d)phi(e))=2 sqrt(phi(n)phi(gcd(d,e)))>=2 sqrt(phi(n)). The product identity follows prime by prime. Consequently n/r^2<=n/(4 phi(n)) for rational circulants in this range. In particular the asymptotic coefficient is at most 1/4 along any orders with phi(n)/n->1, and is attained asymptotically by balanced products of distinct large odd primes. This is **not** a proof of 1/4 for all orders or for nonrational entries.

## 5. Remaining obligations

The original Question 6.2 is answered and has two independent mathematical reviews at the exact proof pin, plus scoped source/priority clearance. The companion classification and minimum-rank theorems have analytic proofs and the indicated local formal algebra check, but await independent review and separate priority assessment; they do not increase the original-problem count. The unrestricted optimal leading coefficient for characteristic-zero circulants remains open in this dossier. A promising next route is the rational Fourier orbit constraint for products with repeated primes and multiple CRT factors.
