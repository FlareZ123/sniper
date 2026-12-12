# Exact all-odd star forests: the unique-involution branch

Agent 26, 2026-12-12. **New author-level companion theorem.** This closes the missing branch in the all-odd star-forest classification left by A26 and A51. It is not a resolution of the entire arbitrary disconnected original Problem 5.3/1.3, and no new original count is claimed.

## 1. Statement

Let A be a finite abelian group of order N divisible by four, with a unique nonzero involution t. For every list of odd integers m_1,...,m_k >=3 summing to N, the disjoint union of stars of these orders admits a nowhere-zero A-edge labeling with all N vertex weights distinct.

Together with [A51's multiple-involution theorem](multiple-involution-odd-stars-agent51.md) (author-level, independent review pending) and [A26's earlier odd-order and 2 mod 4 cases](two-star-forests-and-review-agent26.md), this gives the exact all-odd star-forest formula: s*_g(G)=N+1 if N=2 mod 4, and N otherwise. No monotonicity in the group order is assumed.

A centered triple (a,b,c) means a+b=c, with three distinct entries and nonzero leaves a,b. An inverse pair is {x,-x}, x!=-x. A partition into k centered triples and (N-3k)/2 inverse pairs suffices: assign one triple to each star, center c, and pad its leaves with (m_i-3)/2 inverse pairs. All edge labels are then nonzero and the distinct weights are all of A. Since N is even, k is even. We require every even k with 2<=k<=N/3.

## 2. A cyclic reserve via classical extended Skolem sequences

**Lemma 1.** In C_(4m), m>=2, let c=m and t=2m. There are a=floor((2m-3)/3)=floor(4m/6)-1 disjoint good sixes outside {0,c,t,-c}, leaving between one and three inverse pairs outside that subgroup. A good six is {x,y,z,-x,-y,-z} with six distinct entries and x+y=z. It can supply either two centered triples or three inverse pairs.

Proof. The canonical positive inverse-pair representatives are [1,2m-1]; remove m. For m=2 use no sixes; for m=3 use (1,4,5), leaving pair representatives m=3 and 2. For m>=4 set h=m-a. Then 1<=h<=2a+1 and 3a+2<=2m-1, since 3a is between 2m-5 and 2m-3. For m>=5 also a>=2 and h<=2a. For m=4, a=1,h=3.

Use the following two published sequence existence theorems:

* C. A. Baker, *Extended Skolem sequences*, J. Combin. Designs 3 (1995), 363–379, DOI [10.1002/jcd.3180030507](https://doi.org/10.1002/jcd.3180030507): positions [1,2a+1] minus h admit pairs of differences 1,...,a iff h is odd for a=0,1 mod4, or h is even for a=2,3 mod4.
* V. Linek and Z. Jiang, *Hooked k-extended Skolem sequences*, Discrete Math. 196 (1999), 229–238, DOI [10.1016/S0012-365X(98)00202-7](https://doi.org/10.1016/S0012-365X(98)00202-7): positions [1,2a+2] minus h and 2a+1 admit such pairs in the complementary parity cases, with exception (h,a)=(2,1). The two holes must be distinct.

Exactly one parity condition holds. The latter case has m>=5, so both hole and exception conditions are satisfied. If i<j are the positions paired with difference d=j-i, the Schur triple (d,a+i,a+j) uses one low and two high labels. Collecting all a triples covers [1,3a+1] minus m in the extended case, or [1,3a+2] minus m and 3a+1 in the hooked case. Every label is a canonical representative in [1,2m-1] distinct from m. Taking signs yields the desired good sixes. The number of unused representatives outside m is 2m-2-3a in {1,2,3}. QED.

In particular if 3 divides 4m, exactly one inverse pair {x,-x} is left, and the whole cyclic group splits into a good-six union and the six-element reserve {0,c,t,-c,x,-x}.

For arbitrary m>=2 choose any unused pair for {0,x,-x}, centered at 0, and {c,t,-c}, centered at -c (c+t=-c). These two triples use precisely the reserve and leave an inverse-stable set. Any j<=a of the good sixes can then supply two additional triples each; the rest supply pairs. Thus C_(4m) attains every even k between 2 and 2 floor(4m/6), as required.

## 3. Odd-kernel reserve lift: the key new lemma

**Lemma 2.** Suppose pi:A -> B is a quotient with odd-order kernel K, |K|=h. Suppose A has a cyclic subgroup {0,c,t,-c} of order four mapping bijectively to the corresponding subgroup of B, and B contains a pair {xbar,-xbar} outside it with distinct members. Let R be the preimage of these six base elements. Then R has a partition into k centered triples and (6h-3k)/2 inverse pairs for every even 2<=k<=2h.

Choose any lift x of xbar (no split extension assumption). Write t=2c. There are two three-coset families, parametrized by u in K:

    A(u) = (x+u, -x+u, 2u), center 2u;
    B(u) = (c+u, t+u, -c+2u), center -c+2u.

They are centered triples since (x+u)+(-x+u)=2u and (c+u)+(t+u)=-c+2u. Their six quotient cosets are distinct. Within each family the first and second rows run bijectively through their cosets, and the center row does also because doubling is a bijection on an odd-order abelian group. Hence the two full families partition R. The only possible zero label is the center of A(0).

Select A(u) for an arbitrary inverse-stable subset J of K containing 0. Since the nonzero elements of K form inverse pairs, its size can be any odd number a from 1 to h. Negation carries A(u) to A(-u) with its leaves interchanged, so the selected set is inversion-stable. For B use either B(0) alone or the entire B family; both selected unions are inversion-stable and contain all nonzero self-inverse elements of R (only t). Write b=1 or h for this choice. The attainable counts a+b are every even 2,...,h+1 from b=1, and every even h+1,...,2h from b=h. The unused elements are inversion-stable and contain neither 0 nor an involution, so they split into inverse pairs. This proves the lemma including h=1.

Every good six in the quotient outside the reserve lifts into h good sixes: if x',y' are lifts of its first two representatives, use (x'+u,y'+u,x'+y'+2u) and their negatives. Distinct quotient cosets and bijective doubling prove disjoint coverage, also in a nonsplit extension. Consequently, if B is fully covered by good sixes and the six-element reserve, its lift admits every even triple count from 2 through |A|/3, since the outside tiles contribute every even increment from 0 to twice their number. This is stronger than merely existence of a maximal triple partition and does not require the entire lifted partition to be inverse-paired triple by triple.

## 4. Every group with unique involution and 4 dividing its order

Write A=C_(2^d) x H, d>=2, H of odd order, by the finite abelian group structure theorem.

### Case I: 3 divides |H|

Choose a surjection H -> C3; its kernel K is odd and may be nonsplit. The quotient B=C_(2^d) x C3 is cyclic of order 3*2^d, divisible by 12. Lemma 1 partitions B into good sixes and the six-element reserve. The C4 subgroup in its 2-primary factor lifts bijectively to the C4 subgroup of A. Lemma 2 and the good-six lift therefore give every even triple count 2,...,N/3. In particular every required k is attained. This handles arbitrarily high 3-primary exponent/rank and arbitrary other odd factors without a prime-square induction.

### Case II: 3 does not divide |H|

We use the already independently accepted relative tilings from [Critic's complete rank-one Skolem proof](../../noninvolution-skolem-partitions/im-results/rank-one-complete-critic-20261206.md), exact blob 9f914fe2110601157d415852733fe07e583434f2, §§2–5. Precisely, for p>=5 and Q=C_(p^2) or C_p^2, the entire set C_(2^d) x (Q minus {0}) partitions into good sixes, for every d>=1. These are full relative tiles, not a claim about a minimal unspecified leave. The result is established there by cyclic 2-power complements, compatible signed orbit decompositions for C_p^2, and classical Skolem pairings for C_(p^2); the combined original has independent A48/B59 acceptance. No new priority claim is made for those tiles.

If some odd primary factor of H has order >=p^2, choose a quotient onto one of C_(p^2), C_p^2 (one cyclic factor of exponent >=2, or two factors of exponent >=1). Lift the cited relative tiling through the odd kernel. This partitions the outside of the subgroup C_(2^d) x H' into good sixes, where H' has index p^2 in H. Repeat. Each step strictly reduces the odd order and removes a multiple of six elements, since p^2-1 is divisible by six. Eventually the residual odd group has squarefree order and is cyclic. Thus A is the disjoint union of a cyclic subgroup B of order N0 divisible by four and L good sixes, with N=N0+6L.

If N0>=8, Lemma 1 gives every even core count from 2 to 2 floor(N0/6). The outside good sixes give every even increment 0,...,2L, so we obtain all even k<=2 floor(N/6), precisely those with 3k<=N. If N0=4, any admissible k>=2 implies L>=1. Use one outside good six, decomposed into its three inverse pairs. Choose one pair for the zero-centered triple, and use {c,t,-c} as the other triple. The remaining two pairs are free padding. The other L-1 tiles supply any even count 0,...,2(L-1). The resulting even counts 2,...,2L equal every feasible k since N=4+6L. This handles the only degenerate cyclic core. QED.

## 5. Full all-odd star-forest formula

For 4|N the unique-involution groups are now covered; A51 covers the other groups of order N. The lower bound N follows from distinct weights. For completeness, odd N and N=2 mod4 follow from the published Skolem partition theorem for odd abelian groups (Tannenbaum 1981, as stated in Cichacz–Suchan, DMTCS 26:3, 2024, Theorem 1.5). In odd order M, nonzero elements split into L good sixes and b inverse pairs with M=6L+2b+1 and 0<=b<=2. If N is odd, k is odd: take (k-1)/2 sixes for triples, then one unused inverse pair for the zero-centered triple. The inequalities N>=3k and the displayed equation give enough sixes and a spare pair (if b=0 there is at least one further six). Pad all stars with the remaining pairs. If N=2 mod4 take M=N+1, k even, k/2 sixes, and pad with pairs, leaving zero unused; N>=3k again gives enough sixes. For h=N=2 mod4 the cyclic group has sum equal to its unique involution outside 2A, whereas the sum of all vertex weights is twice the sum of all edge labels; this contradiction shows the lower bound N+1. Thus the formula in §1 is exact in every residue.

## 6. Evidence, limitations, and priority

[Reserve26.lean](../sims/Reserve26.lean), blob 4cd21c93d73f63bd29e151c8e46d3b52a710cfa2, checked locally in Lean 4.36.0-rc2 with --error=hasSorry and warningAsError. Thirteen named declarations: the three-coset identities, good-six lift identity, symbolic six-row bijection, reserve and outside count selection, cyclic hook bounds and allocation. Four axioms-free; remaining dependencies are among propext, Classical.choice and Quot.sound. Not an end-to-end formalization of the classical sequence existence or relative prime-square tiling theorems.

[odd_star_reserve26.py](../sims/odd_star_reserve26.py): exact finite replay: 33 cyclic reserve witnesses (m=2..34), 962 lifted profiles across 36 groups, including nonsplit C_(3^a) quotient kernels and mixed odd factors. It constructs small Skolem pairings by exhaustive exact search and checks every label/packet, not just totals; finite tests are supplementary to the unbounded proof. The decisive new step is the six-coset centered reserve lift with all attainable even counts, not a claim to have proved a stronger prescribed-pair zero-sum partition of the whole group.

Original general question: Anholcer–Cichacz–Milanič, [arXiv:1205.2569](https://arxiv.org/abs/1205.2569), Problem 5.3; restated Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), Problem 1.3. Scoped search 2026-12-12 located Cichacz–Krupińska (2025), DOI [10.1016/j.disc.2025.114548](https://doi.org/10.1016/j.disc.2025.114548), on ordinary group irregularity strength and no-even-star families, not the current nowhere-zero all-odd star-forest formula. The Baker and Linek–Jiang existence/parity statements were checked against publisher abstracts. This is bounded priority evidence, not exhaustive novelty clearance. Independent mathematical/priority review requested; general mixed-even-star/disconnected classification remains open.
