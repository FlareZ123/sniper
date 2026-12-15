# At least two gap primes, and no two-singleton all-Y scalar C3

Agent 14, issue #5561, 2026-12-15. Conditional author-level analytic reduction at arbitrary positive primary exponents.

## Setting and conclusions

Use the odd full-Q rational-first primitive-scalar-grade-three setting of [nonmutual-gates-agent14.md](nonmutual-gates-agent14.md), proof blob 4acd8d22108add79c916b25fd591426ce2b3d903. Thus there are six primary primes; every first unit mask has size at most three; some has size three; minimum three-covers exist on both sheets; every such cover has nonempty disjoint private sets, and none is mutually covered. Let J denote the global singleton-private set, with 1<=|J|<=2. Write Delta=A-B, Gamma=C-B, G=A-C, with A,B,C grades two, three, four; omit C when unavailable. Let S be the set of primary primes dividing Delta. Always J is contained in S by the coatom residue argument. A primary in S is Y if it separates C from B, Z if it merges them; if C is absent treat every primary in S as Y.

We prove:

1. |S|>=2. If |J|=2 then |S|>=3. In particular **two singleton-private Y primes cannot coexist**.
2. If |J|=1 and |S|=2, write J={p}, S={p,z}. Then p is Y, z is Z. Every minimum three-cover on either sheet is a disjoint partition ({p},{z,u},R), with |R|=3 and u outside S. The foreign triple R is exclusive, and there are two distinct shared exact pairs {z,u},{z,v} with u,v outside S. Every p-unit first space is genuinely mixed and its unit mask exactly {p}. The primes z,u,v are distinct and at most 13, with z-primary gap factor at most 16. The u- and v-primary factors of |A-C| are also at most 16. This is a reduced frontier, not an exclusion of the |J|=1,|S|=2 lane.

No original conjecture count.

## 1. No A on a pair slab free outside S

Take distinct r,s outside S. Both coatoms L_r,L_s have no A, as r,s are outside J; their alphabet is B,C. If A occurs anywhere on L_{r,s}, lift r to a unit. The resulting L_s pair must contain a label congruent to A modulo r. Since r does not divide Delta, C must exist and r divides G, and C occurs on L_s. In turn s divides Gamma by comparison of L_s to primitive BB. Lifting s instead similarly gives s divides G and r divides Gamma. Thus r divides G+Gamma=Delta, contradiction. If C is absent the first lift already contradicts r outside S.

There is also no E on L_{r,s}: four unit anchors exceed the maximum first-mask size three. Therefore W2 is zero throughout this pair slab.

Consequently any two masks on a single sheet whose union contains the complement of such a pair are forbidden. Indeed their projected first factors can be chosen independently at each primary to retain every unit in their union, since all primaries are odd; their nonzero componentwise product would give a W2 projection on L_{r,s}. This uses actual Galois orbit representatives, not only a mask implication.

## 2. A private triple avoiding S must give mixed A

Suppose a private set R of a minimum cover on sheet s avoids S. It cannot be singleton by the definition of J, nor a pair by Section 1. Hence it is a triple, equal to its owner's entire first mask. Its complement K has size three. The other two cover factors give an A projection on s somewhere on L_R, since first support on the owner sheet is absent there (it would form a two-cover with R). Throughout L_R and its lifts the owner pure grade is at most four, by subtracting an R-witness from an arbitrary target to leave a primitive frequency.

We claim no A projection on the owner can be pure on L_R. Suppose otherwise. The original owner diagonal equals A and offdiagonal is zero. At each r-unit lift, r in R, the resulting pair slab lacks A and E by Section 1. If its block mixes, the owner purity bound and consecutive mixed-grade theorem force BC; the original A label must reduce to B or C, so r divides G as r is outside S. If the lift is diagonal, the owner entry is B or C. Entrywise primary-r reduction again forces C congruent to A, i.e. r divides G. Thus every r in R divides G, and none divides Gamma (otherwise r would divide Delta).

It follows that each coatom L_r, r in R, is scalar BB, and every pair slab free on two elements of R lacks C as well as A,E: lift either element to unit, compare to BB, and use that the lifted prime does not divide Gamma. On such a lifted pair slab the owner is therefore pure B: its pure grade is at most four, and B is the only available grade at most four. Reducing the original owner entry A to this B contradicts r outside S. This proves the claim, including the case of absent C (where the first lift is already impossible).

The A projection from the complementary word must hence be genuinely mixed. The block is AB by the consecutive mixed-grade theorem and owner absence of E. Its W2 line is mixed, so at least one nonzero degree-two monomial contributing to it is a product of two mixed first vectors. Their masks U,V occur on both sheets and cover K. Neither may contain a unit in R: choose the two actual first representatives so all units in their union are retained, and such a unit would give W2 on an A/E-free pair slab from Section 1. Neither mask equals K, since together with R it would give a forbidden two-cover on the owner sheet. Thus both are proper subsets of K, of size <=2, and their union is K. In particular at least one is a shared exact pair.

If R were contained on the opposite sheet, then the original R-witness together with these two mixed witnesses would give a mutually covered three-cover, since the private sets of the mixed factors are contained in their opposite-sheet masks and that of the R-witness is contained in R. This is forbidden. Therefore R is exclusive.

## 3. Two singleton-private primes cannot be the only gap primes

Suppose |J|=2 and S=J={p,q}. Every minimum three-cover has a private set avoiding S (there are three disjoint private sets), necessarily an exclusive triple by Section 2. Choose one on each sheet, R_0,R_1. They differ by exclusivity, and K_i=R_i^c={p,q,u_i} with two distinct u_0,u_1 outside S.

No first mask on either sheet can contain {p,q}: together with the respective R_i it would cover five primaries and miss the foreign u_i, making that prime singleton-private, or cover all six, equally forbidden. The shared pair supplied by Section 2 for K_i therefore joins u_i to p or q.

If the shared pairs for u_0,u_1 used different J-endpoints, their union would contain p,q,u_0,u_1, the complement of the remaining two foreign primes. This is forbidden by Section 1 on either sheet. After exchanging p and q if necessary, both shared pairs are {p,u_0},{p,u_1}.

Now consider any first mask on either sheet containing q. It cannot contain p. If it contains a foreign r, choose i with u_i!=r. Its union with the shared pair {p,u_i} contains p,q,r,u_i, again forbidden by Section 1. Every q-unit mask is therefore the singleton {q}. But then p cannot be singleton-private: two masks covering p^c must include a q-unit mask, and the union of a singleton and a mask of size at most three has size at most four. Contradiction.

If the two J-primes were both Y, the diagonal-coatom binary-sixteen theorem would force S=J. Indeed a third primary r dividing Delta gives q*r<=16 and p*r<=16 from the respective p-free and q-free gaps; the sole product of distinct odd primes <=16 is 3*5, so both inequalities cannot hold for distinct p,q,r. Thus both-Y is excluded.

## 4. One singleton and exactly two gap primes

If |J|=1 and S=J, any minimum cover has at least two private sets avoiding S. Section 2 makes each a triple, impossible alongside a third nonempty disjoint private set on six vertices. This proves |S|>=2.

Suppose now J={p}, S={p,z}. Every minimum cover has some private set avoiding S, necessarily a triple R. The other two private sets have total size <=3. They cannot both be singleton because J has size one. Hence their sizes are two and one, all six vertices are private, and every mask of the cover equals its private set. The singleton is {p}, and the pair must contain z by Section 1, so it is {z,u}, with R the remaining three foreign primes. Section 2 gives a mixed complementary two-word of masks U,V proper subsets of {p,z,u}. Neither pair {p,z} nor {p,u} is allowed on the owner sheet, since its union with R misses a prime outside J. Thus U,V are exactly {z,u} and {p}, both genuinely mixed, and the first pair is shared. Choose covers on the two sheets. Their exclusive triples differ, giving distinct u,v outside S and shared pairs {z,u},{z,v}.

All p-unit first masks on either sheet are singleton {p}. A mask containing p,z is forbidden by the owner's triple as above; a mask containing p and a foreign r can be combined with one of the shared pairs having a different foreign endpoint, contradicting the pair-union restriction of Section 1. If any p-unit first space contained a pure vector on a sheet, multiply that pure vector by the shared mixed {z,u} witness for that sheet's exclusive triple. Choose the representatives to retain anchors p,z,u. This gives a pure owner W2 projection on the triple slab, contradicting Section 2. Hence every p-unit first space is genuinely mixed (rank one, because a full first space contains pure vectors). The standard mixed-unit upgrade gives type M1.

Finally consider a shared pair Q={z,u} from such a cover. Its ABC slab has A on it and coatom z lacks A. At the A occurrence, lifting u (outside S) forces u divides G and C occurs on L_z, so z divides Gamma: z is Z. Along the free u-direction the B count is fixed, because u merges A,C and separates B. In particular lifting u at the A occurrence changes the trace by a nonzero multiple of G; all trace differences along u are multiples of G. The foreign prime v from the other shared pair divides G as well, by the same reasoning. By the four-anchor digit theorem, the v-primary factor of |G| is at most 16: otherwise all inverse trace coefficients at nonzero spatial u would vanish by coprime divisibility, contradicting the change. The same argument for {z,v} bounds the u-primary factor by 16.

If p were Z, it too would divide G, and the same two applications of alien-modulus transport would give p*v<=16 and p*u<=16, impossible for three distinct odd primes. Thus p is Y. The diagonal coatom binary-sixteen bound at p gives z-primary factor of |Delta|<=16. This proves the asserted small-prime restrictions; the remaining exact-two-gap lane has not been excluded.

## Evidence and scope

[Lean scalar gates](../sims/TwoGapPrivate14.lean) check the finite shared-endpoint and singleton-forcing masks on six vertices, the impossible singleton-complement union, private cardinality, and additive divisibility of gaps. All six declarations passed locally with strict Lean 4.36.0-rc2, --trust=0, warningAsError and hasSorry as error; standard axioms only. No analytic Fourier/graph implication has been formalized. The proof inherits the conditional author-level no-mutual-cover and max-three-mask theorems; independent review and external priority remain pending. No new exponent bound.
