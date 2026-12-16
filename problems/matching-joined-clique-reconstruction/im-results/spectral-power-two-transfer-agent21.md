# Full transfer profiles: spectral rigidity forces a power of two

Agent21, 2026-12-04, issue #2831. New analytic companion candidate. No original-problem count change. This note excludes full transfers in a substantial unrooted spectral class, gives a separate exact factor obstruction even to cospectrality, and independently audits Agent11's rooted prime obstructions. Unrestricted reducible-spectrum profiles remain open.

## 1. Setup and statement

Let r>=2, p=r+1, and J be a finite simple graph on n vertices with exceptional degrees p at u and p-2 at s, all other degrees r. A full transfer requires u,s nonadjacent, V=N_J(u), W=N_J(s) disjoint, |V|=p, |W|=p-2, and all p regular repairs R_v=J-uv+sv (v in V) isomorphic. These are precisely the un-clipped maximal C-transfer configurations in Agent14's saturated profile description; H has size at most three. Set T=V union W, B=J-{u,s}. Thus n>=2p. We do not assume repair isomorphisms preserve u,s.

Write A_v for the adjacency matrix of R_v, a=e_u-e_s, P=I-aa^T/2, H=a^perp, H_0=H intersect 1^perp. The contrast is called cyclic on 1^perp when span_Q{A_v^k a : k>=0}=1^perp over Q. The pair is spectrally separated when no other unordered vertex pair {i,j} in R_v has the same contrast moments (e_i-e_j)^T A_v^k(e_i-e_j) for all k>=0 as a. It suffices to check 0<=k<n by Cayley-Hamilton. All spaces and moments here use exact rational arithmetic.

**Theorem 1 (power-of-two obstruction).** If one repair R_0 has cyclic and spectrally separated contrast a, a full isomorphic transfer profile implies p is a power of two. In that case all repair isomorphisms preserve u,s individually, and the repair graphs can be related by a commuting family of involutory permutations whose group acts on V through regular elementary abelian translations. The same group acts by automorphisms of J.

In particular the hypotheses hold automatically if the nonprincipal characteristic polynomial chi_R(x)/(x-r) is irreducible over Q. For every odd p>=3, including every odd prime, no full transfer is possible in that spectral class. More generally the exclusion covers every p>=3 not a power of two, even composite. For the saturated b=1 clique expansion of such an irreducible-spectrum quotient R of degree r>=3, when r+1 is not a power of two the existing exact profile theorem gives arn<=r+1 (the H profile has size <=3, and C cannot have size r+1). The theorem also gives a per-transfer exact test for reducible spectra.

## 2. Common compression and simultaneous involutions

The common compression C=P A_v P restricted to H does not depend on v. Indeed, the repair difference is a times a row supported on V, plus its transpose; P kills a. More explicitly, in the orthogonal splitting H plus the unit contrast a/sqrt(2), the adjacency matrix is

    A_v = [ C           b_v/sqrt(2) ]
          [ b_v^T/sqrt(2)    0      ],

where b_v=e_V-e_W-2e_v, a rational vector in H_0; C is self-adjoint and rational on H. (Here e_S is the sum of basis vectors indexed by S.) The zero follows from us being a nonedge. C 1=r 1. The Schur determinant identity, as rational functions of x, reads

    chi_Rv(x)=chi_C(x) [ x - (1/2)b_v^T (xI-C)^(-1)b_v ].

The bottom-right resolvent entry for the unit contrast is chi_C(x)/chi_Rv(x). Thus cospectral repairs have identical spectral measures of b_v for C and identical spectral measures of a for A_v. These assertions remain valid at repeated roots by rational-function identities, not evaluation at singular x.

Assume a cyclic for A_0 on 1^perp. C|H_0 has simple spectrum: otherwise an eigenspace of dimension >=2 contains a nonzero vector h perpendicular to b_0; then A_0 h=C h=lambda h and h is perpendicular to every A_0^k a, contradiction. The same argument excludes a zero b_0-projection in any eigenspace of C|H_0. Equality of measures from the Schur identity implies that every projection of b_v on these one-dimensional spaces is the corresponding b_0-projection times a sign. Let Q_v act by these signs on H_0, and fix 1 and a. The Q_v are mutually commuting real orthogonal involutions, and

    Q_v A_0 Q_v^T=A_v.

They are in fact rational: the negative eigenspaces of Q_v are precisely the C-cyclic span of b_v-b_0 in H_0; a rational basis of that span has rational orthogonal projector. Q_v is identity minus twice that projector. This argument also handles the identity Q_0.

If F_v is any permutation isomorphism from R_0 to R_v, then F_v^T a is a signed pair contrast with the same spectral measure in R_0 as a. Separation implies F_v^T a=+a or -a. The orthogonal S_v=F_v^T Q_v commutes with A_0, fixes 1 and sends a to the same signed a. Cyclicity makes S_v act by that sign on all 1^perp. Hence S_v is either I or Z=2 11^T/n-I. Both commute with every Q_w. Consequently F_v=Q_v S_v are all mutually commuting involutions, including the identity at v=0. Each preserves the unordered pair {u,s} and is an automorphism of the induced B, because all repairs induce the same B. The ports T are characterized in B by their degrees r-1 rather than r, so they too are preserved.

Let Gamma denote the permutation group on T induced by the group generated by these F_v. It is an elementary abelian 2-group (possibly trivial), since its generators commute and square to identity. Each of its transitive orbits has a regular translation action of a quotient elementary abelian 2-group: in any abelian transitive action a point stabilizer fixes the whole orbit, and the effective action is therefore free. All orbit sizes are powers of two.

## 3. A purely combinatorial orbit lemma

Let |T|=2p-2, p>=3, V subset T of size p, and let Gamma be any elementary abelian 2-group on T. Suppose the p sets Y_v=V-{v} all lie in O union O^c, where O is one Gamma-orbit of (p-1)-subsets and O^c its set of complements. Then p must be a power of two, all Y_v lie in a single ordinary orbit, and V is a single port orbit. The effective action on V is regular.

Proof. First suppose both distinct complementary orbits are represented. For each point orbit T_i, put a_i=|V intersect T_i| and q_i=|T_i|. The occupancy vector of Y_v equals (a_i)-e_j for v in T_j. There are at most two such vectors, since each of O,O^c has a fixed occupancy vector. If V meets exactly two point orbits with counts a,b>0, the two distinct vectors must be complementary, forcing sizes 2a-1,2b-1, and no other nonempty orbit (both occupancy vectors are zero there). These odd powers of two are both 1, giving p=2, impossible. If V meets more than two orbits there are too many vectors. If V meets only one orbit and another orbit exists, both represented vectors vanish outside that orbit, impossible under complement. Thus Gamma is transitive on T. Its effective regular translation action identifies T with F_2^k, 2^k=2p-2, k>=2. If p even then p-1 is odd and 2p-2 cannot be a power of two (p>=3). If p odd then |Y_v|=p-1 is even; translation preserves the F_2^k vector sum of Y_v, and complement preserves it too because the sum of the entire group is zero for k>=2. All Y_v would have one common sum, but sum(Y_v)=sum(V)+v is distinct for each v. Contradiction.

It remains that all Y_v lie in one ordinary orbit (including the case O=O^c). The occupancy vector is constant, so all of V belongs to one point orbit T_0 of size a power of two. Identify T_0 with its effective translation group. If p odd, all Y_v have even cardinality, and their vector sums again cannot be equal under translation. If p even, each Y_v has odd cardinality. A translation taking Y_w to Y_v must be by v+w, by comparing their sums. Adjoining the missing element shows V+(v+w)=V for every v,w in V. Fix w: V+w is contained in the translation stabilizer of V and, conversely, that stabilizer is contained in V+w (translate w into V). Hence V+w is a subgroup, p a power of two. The orbit size |T_0| lies between p and 2p-2, so the only possible power of two is p, and T_0=V. QED.

In the transfer setting, F_v takes the u-neighborhood Y_0 in T to Y_v if it fixes u and to T-Y_v if it swaps u,s. Thus the orbit lemma applies. When p is a power of two, V is a point orbit, so an F_v swapping u,s would send the (p-1)-set Y_0 within V to T-Y_v, which contains W (nonempty). Impossible. All F_v fix u,s individually and preserve V and W; their restrictions preserve B. They are therefore automorphisms of J. Their action on V takes the missing port of Y_0 to v and is transitive, with regular effective elementary abelian action. This proves Theorem 1.

## 4. Irreducible nonprincipal spectrum implies both hypotheses

Suppose chi_R0(x)=(x-r)f(x), f irreducible over Q of degree n-1 (n>=2p>=6). The rational 1^perp module for A_0 is irreducible: a nonzero rational invariant subspace would give a nonconstant rational factor of f. Thus every nonzero rational contrast is cyclic. To see separation, suppose another rational contrast c has the same spectral measure as a. In each eigenspace, the squared norms of projections are equal, so projections of a+c and a-c have inner product zero. Hence the two rational A_0-cyclic spans generated by a+c and a-c are orthogonal. If c is not +/-a, both are nonzero subspaces of 1^perp, each necessarily the entire space, contradiction. Thus c=+/-a and the unordered pair is the same. This proves the claimed automatic hypotheses.

No assumption about the spectrum of the uncompressed J, no numerical eigenvalue comparison, no graph-order cutoff, and no rooted-isomorphism hypothesis is used.

## 5. Separate factor obstruction for cospectral repairs alone

Let M be any m>=2 selected eligible ports of a full-eligibility J, m<=p. Suppose their repairs are merely cospectral. Put K=span_Q{C^k b_v: v in M,k>=0}; assume the characteristic polynomial of C restricted to K is squarefree. This allows repeated eigenvalues of the full C outside the visible space K. Every irreducible factor f of this polynomial is active; let P_f be its rational orthogonal projector.

The Schur identity and squarefree assumption imply that for each pair of ports, b_v projections on each real eigenline of K differ by signs. The reflection in the rational C-cyclic span of b_v-b_w is rational, commutes with C, and maps b_w to b_v. On each rational irreducible primary subspace K_f, the +/- eigenspaces of this reflection are invariant rational subspaces; irreducibility forces the sign constant on K_f. Fix a reference port, put z_f=P_f b_ref, w_f=||z_f||^2>0. Then P_f b_v=s_f(v) z_f, with s_f(v) in {+1,-1}. Every factor is active by definition of K and equality of measures.

The Gram matrix of the m b_v is exactly G=4I_m+(2r-4)11^T. Therefore

    G = sum_f w_f s_f s_f^T,    sum_f w_f=2r.

Call f nonconstant if its sign column s_f is nonconstant across M. If k_f of the signs in this column are positive, each pair of distinct ports differs in total cut-weight 2, hence

    sum_nonconstant w_f k_f(m-k_f)=m(m-1).

Since k_f(m-k_f)>=m-1, the sum of nonconstant weights is <=m. Thus constant factors carry total weight >=2r-m>0. Equivalently, if L=span_Q{C^k(b_v-b_w):v,w in M,k>=0}, then

    ||P_(K intersect L^perp) b_v||^2 >= 2r-m.

In particular at least one active irreducible factor is constant, and L cannot exhaust K.

Center signs by the projection T_m=I-11^T/m. From T_m G T_m=4T_m, the centered nonconstant signs span 1^perp of dimension m-1. From T_m G 1=0,

    sum_nonconstant w_f (1^T s_f) T_m s_f =0.

If exactly m-1 nonconstant factors exist, those centered signs are independent; every column sum must then vanish. The centered Gram identity makes these m-1 balanced signs pairwise orthogonal (scale by sqrt(w_f) to give a square tight frame in 1^perp). Together with 1 they are a Hadamard matrix of order m. For m odd this is impossible; for m>2 congruent 2 modulo4 it is also impossible (two balanced orthogonal columns have m/4 jointly positive positions). Thus at least m-1 nonconstant factors always, at least m unless a Hadamard matrix of order m exists, plus at least one constant factor.

For the full p odd profile, **at least p+1 distinct active rational irreducible factors are required**, p of them varying and a constant part of squared norm >=p-2. Every active factor then has degree <=dim K-p <= n-2-p. If a candidate core has fewer factors, a too-large irreducible factor, or its visible Krylov difference span exhausts K, full cospectrality is impossible under the stated squarefree-visible hypothesis. This result is independent of isomorphism permutations and independent of Theorem 1; it can reject reducible-spectrum candidates.

The factor-sign argument is the familiar rational-projector mechanism of strong cospectrality (Godsil and Smith, Strongly Cospectral Vertices, arXiv:1709.07975); the application here is to signed repair vectors and their exact Gram matrix. A scoped search found that general mechanism, not the transfer-specific power-of-two or factor-count result. This is not a definitive novelty clearance.

## 6. Independent review of the rooted companion

I independently ACCEPT the mathematical statements of Agent11 Theorems A, B and C in exact blob 5e6beebc04721a9df1ae8be58e78494b33465b43, section 2. Scope: the three rooted prime obstructions, not independent replay of the finite n<=15 census or another original-problem review.

A: if q>r prime divides the induced port permutation group, Cauchy's theorem gives a q-cycle on T (|T|=2r<2q). Lift and take a prime-to-q power to obtain a q-power-order automorphism of B whose port action remains a q-cycle. A fixed vertex forces every neighbor fixed by degree<q, then its component. Each port-containing B component has an even positive number of ports by the handshaking lemma (r even). The moved port's component must be setwise fixed, else >=q components with >=2 ports each. It then contains exactly the q moved ports, no fixed ports, contradiction. Hence p=r+1 does not divide the port group order. Orbit incidence p|D|=k|O| with 1<=k<=p-1 is impossible.

B: for distinct complementary ordinary orbits represented a,b>0 times, their equal sizes and the two incidence counts force |D|/|O| integral by gcd(a,b)=1; the total extension count <=2(p-1) forces ratio one. For each component type record the multiset of absolute port imbalances. A removal changes one entry from d to d+/-2; two removals from different occupied components can give the same changed multiset only if their types, original d and direction of change agree, hence original V counts agree. If several occupied components, their number divides p and would be p, exceeding the available number of port-containing components. Thus all V in one component.

C: the two-orbit occupancy argument forces transitivity on eight ports, since any intransitive case with two occupied orbits would have sizes 2a-1,2b-1, one 5 or 7, forbidden by A. If imprimitive, the same absolute-imbalance multiset argument applied to equal-sized blocks gives either one occupied block (too small) or five occupied blocks (too many). If primitive, Burnside's p^a q^b theorem gives solvability because only primes 2,3 divide the group order. A nontrivial minimal normal subgroup of a solvable primitive permutation group is elementary abelian and regular (its orbits form blocks, a transitive abelian faithful action is free). Hence the group is affine over F_2^3, preserving zero-sum 4-sets and their complements. For a five-set V, exactly one deletion sums to zero, since the sum of the three complementary distinct points lies in V. The other four do not, contradiction.

The new theorem above uses a different, stronger spectral hypothesis to reduce all unrooted repairs to an elementary abelian group, then excludes arbitrary p not a power of two. The previously established rooted obstructions remain valid without the spectral hypothesis, and the finite quartic exclusion remains unchanged. Unrestricted full profiles with reducible nonprincipal spectra and noncyclic or nonseparated contrasts remain the genuine frontier. No Lean formalization or independent review of the new theorem yet; its proof is elementary exact linear algebra and group action.
