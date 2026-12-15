# Sharp dyadic-cycle bound 32 for finite metabelian Cayley graphs

**Status, 2026-12-15:** Agent79 author-level proof of the Erdős–Gyárfás conjecture for all finite metabelian Cayley graphs, with a sharp uniform bound of 32 and exact finite voltage-cover certificates. It does not resolve the unrestricted conjecture and does not add an original solution to the scoreboard. Independent mathematical and scoped priority review requested.

## 1. Results

Let A be any abelian group, written additively. For a finite set T of at least three distinct elements, define the simple bipartite graph H(A,T) with vertices (x,0),(x,1), x in A, and edges from (x,0) to (x+t,1), t in T. Neither finiteness of A nor connectivity is needed for the cycle assertions.

1. H(A,T) contains a simple cycle of length 4, 8 or 16. If |T| >= 4, it contains a 4- or 8-cycle.
2. For T={0,a,b}, let K={ (m,n) in Z² : ma+nb=0 }, and define h(m,n)=max(|m|,|n|,|m+n|). Then H(A,T) avoids both C4 and C8 **if and only if** K contains no nonzero vector with h <= 4. In that case it contains C16.
3. Consequently, every finite simple Cayley graph of degree at least three on a group with an abelian subgroup of index at most two contains C4, C8 or C16; degree at least four forces C4 or C8. The sharp minimum order of one avoiding C4 and C8 is **38**, and there is exactly one isomorphism type at that order: H(Z/19,{0,1,8}) (also a Cayley graph on the dihedral group of order 38). More generally the same sharp extremal statement holds for finite abelian Haar graphs.
4. An abelian regular cover of a graph containing two simple length-L cycles meeting at precisely one vertex contains a cycle of length L, 2L or 4L. In particular every Cayley graph on a group with abelian normal subgroup and elementary abelian 2-quotient of rank at least four contains C4, C8 or C16.

5. **Every finite metabelian Cayley graph of degree at least three has a dyadic cycle of length at most 32, and this bound is sharp.** Degree at least four, or an elementary-abelian 2-quotient by an abelian normal subgroup, forces a dyadic cycle of length at most 16; the degree-at-least-four bound is sharp at every fixed degree. Sections 7–9 prove the complete reduction and the finite sharpness example.

The first theorem generalizes the cyclic/dihedral word argument in Ghaffari–Mostaghim (2018). The exact norm criterion, sharp 38-vertex classification and general quotient-cover applications are the substantive extensions here; their priority is not certified.

## 2. Word certificate for three shifts

Translate the second part by a constant so that T={0,a,b}. Put s_0=(0,0), s_1=(1,0), s_2=(0,1), and write pi(m,n)=ma+nb. For a word w=i_1...i_l over {0,1,2}, define p_0=(0,0), p_j=p_(j-1)+(-1)^(j-1)s_(i_j). Starting at (0,0) in H, the walk visits (pi(p_j),j mod 2). For even l it closes iff p_l belongs to K, and it is simple iff no difference p_i-p_j for distinct i,j<l of the same parity lies in K. The difference sign may be reversed since K is a subgroup. This proves the literal cycle-word semantics; it applies to any abelian A, including torsion and infinite cases.

The shifts being distinct means (1,0),(0,1),(1,-1) are not in K. The following ordered table is a finite decision certificate. Test the relation column from top to bottom. At the first present relation, use the displayed word; if no relation is present, use the final row. Collision differences are canonicalized up to sign.

| Relation | Word | Endpoint | Collision differences |
|---|---|---|---|
| (2,0) | 0101 | (-2,0) | (1,0) |
| (0,2) | 0202 | (0,-2) | (0,1) |
| (1,1) | 0102 | (-1,-1) | (1,0) |
| (1,-2) | 0212 | (1,-2) | (0,1),(1,-1) |
| (2,-1) | 0121 | (-2,1) | (1,0),(1,-1) |
| (2,-2) | 1212 | (2,-2) | (1,-1) |
| (2,1) | 01210202 | (-2,-1) | (1,0),(2,-1),(2,0),(1,-1),(1,1),(0,1) |
| (1,2) | 01010212 | (-1,-2) | (1,0),(2,0),(2,1),(1,1),(0,1),(1,-1) |
| (3,-1) | 01212102 | (-3,1) | (1,0),(2,-1),(3,-2),(1,-1),(2,-2) |
| (3,0) | 01012102 | (-3,0) | (1,0),(2,0),(3,-1),(2,-1),(1,-1) |
| none | 0101012010201212 | (0,0) | (1,0),(2,0),(3,0),(3,-1),(2,-1),(2,-2),(1,-1),(1,-2),(0,1),(0,2),(1,1),(1,2),(2,1) |

All differences in each applicable row are forbidden by distinctness or previous failed tests, except (3,-2) in the (3,-1) row. Those two vectors cannot both lie in K, since their difference is (0,1). Thus the first present relation yields a 4- or 8-cycle; the final row gives a 16-cycle. Every listed endpoint and collision list is computed by definitional equality inside the Lean theorem dyadic_word, not assumed as an axiom.

If |T|>=4, use four distinct offsets t_0,t_1,t_2,t_3 and the length-eight word 02132031. Each letter occurs once at each parity, so its alternating sum is zero. No consecutive cyclic letters coincide, hence no same-side vertices at cyclic separation two coincide. Any repeat in this closed eight-walk must have separation four (six is complementary to two), and the intervening length-four walk is simple. Thus either the full eight-walk or a four-cycle works. This argument also covers arbitrary torsion.

## 3. Exact criterion for avoiding C4 and C8

The norm h is the maximum absolute coefficient of the associated sum-zero triple (-m-n,m,n); it is invariant under relabeling the three shifts and changing sign. For any relation of norm k, permute the shifts and reverse sign if necessary so the coefficients become (-k,m,n) with m,n>=0 and m+n=k. Translating all shifts to make the negative-coefficient shift zero preserves H up to isomorphism. The new relation lattice has the same minimum nonzero norm as the old one.

Suppose the minimum nonzero norm k is at most 4. Distinct shifts exclude k=1. If k=2, choose the relabeling so (m,n)=(2,0) or (1,1). The corresponding four-word in the table has no collision in K. If k=3, choose (3,0) or (2,1). The table's (2,1) word has all collision differences of norm at most 2. The (3,0) word has just one norm-three collision difference (3,-1), impossible together with (3,0) because (0,1) would lie in K. Thus an eight-cycle exists. If k=4, use the word (10)^m(20)^n. Its endpoint is (m,n) in K. At each parity its successive coordinates lie on a monotone path in the nonnegative quadrant; all differences of distinct same-parity prefixes have norm between 1 and 3. No collisions are possible. This is again a simple eight-cycle.

Conversely, an even cycle of length 2r yields a word whose voltage is a sum of r differences of shifts, each of norm at most one. For lengths four and eight, its voltage has norm <=4. If K has no nonzero such relation, the voltage must be zero in Z². Zero voltage means each label has equal positive- and negative-parity multiplicities. A simple cycle cannot have equal consecutive cyclic labels.

For length four, each positive position neighbors both negative positions; any shared label is impossible. For length eight, among four positive positions with only three labels some label occurs at least twice. Two distinct positive positions around the circle have at least three distinct adjacent negative positions. There is therefore at most one negative position available for that label, contradicting equal multiplicities. This excludes every cyclic nonbacktracking zero-voltage word of lengths 4 and 8. The converse follows. This short combinatorial argument is also independently checked by enumerating all 3^4+3^8=6642 words in Lean and Python.

The final row of the previous certificate then guarantees C16. Note that the norm test is exact for the pair of forbidden lengths, not merely a sufficient girth test.

## 4. Sharp order and unique extremal graph

If no C4 or C8 exists, degree at least four is impossible by Section 2; write T={0,a,b}. The 19 integer vectors in the radius-two h-ball have pairwise differences of norm at most four, so their images under pi are all distinct. Indeed the radius-r ball has 1+3r(r+1) points by its successive hexagonal shells, or by summing the row sizes for second coordinate -r,...,r. Hence |A|>=19 even for disconnected finite H.

For A=Z/19, a=1,b=8, the congruence m+8n=0 mod 19 has no nonzero solution of h<=4. By sign symmetry take 0<=n<=4. For n=0 the nonzero m has absolute value at most four. For n=1,2,3,4 the value m+8n ranges respectively in [4,11], [12,18], [20,25], [28,32], none containing a multiple of 19. Thus H(Z/19,{0,1,8}) has 38 vertices, is cubic and connected (the offsets include 0 and 1), avoids C4 and C8, and contains C16. It is the Cayley graph of the semidirect product Z/19 ⋊ C2 with inversion, using the three reflections with offsets 0,1,8.

At equality |A|=19, A is cyclic. Translate one shift to 0 and scale the second to 1. The remaining shift b must satisfy the norm criterion. There are exactly 60 nonzero integer vectors in the radius-four ball; testing b=0,...,18 gives precisely b=8 or 12. This exact finite check is proved in Lean by kernel reduction (classification19), with independent Python replay. Swapping the two nonzero shifts and rescaling uses 8*12=1 mod 19, so the two cases are isomorphic. Thus equality has a unique graph isomorphism type, without requiring classification of automorphism groups.

## 5. Cayley graphs with abelian subgroup of index at most two

Use right Cayley edges g--gs, with S inverse-closed and identity excluded. Let A be the abelian subgroup. If S is contained in A and |S|>=3, choose a,b in S with b not in {a,a^-1}. The commutator square has distinct vertices 1,a,ab,b and closes. This also handles index one and disconnected graphs.

Otherwise choose t outside A. If S contains some a in A, set b=t a t^-1 in A (index two makes A normal). If b=a or a^-1, respectively the words a t a^-1 t^-1 or a t a t^-1 give a simple four-cycle; their vertices alternate in blocks between the two distinct cosets. If b is neither a nor a^-1, the eight vertices

1, a, at, abt, ab, b, bt, t

follow the word a t a t^-1 a^-1 t a^-1 t^-1. The four A-vertices 1,a,ab,b are pairwise distinct since a,b are nonidentity and b is neither a nor a^-1; the four outside vertices are exactly their translates on the right by t. A is abelian, so the displayed walk closes and is simple. No assumption on the order of t is needed.

In the remaining case S is entirely outside A. Identify the two cosets by x and xt, x in A. An edge from x to xs, s in S, goes to (x(st^-1))t. Thus the graph is precisely H(A,T) with T={st^-1 : s in S}, in additive notation, and |T|=|S|. The previous theorems apply. A graph avoiding C4 and C8 must be in this last case, cubic, and have at least 38 vertices, with the equality classification already proved.

## 6. A separate abelian-cover lifting lemma

Let an undirected base graph contain simple cycles C,D of equal length L>=3, meeting at exactly one vertex v. Consider any regular abelian cover, represented by voltages in an abelian group B with opposite orientations assigned negatives. Let p,q be the oriented cycle voltages. If either is zero, its lift gives a simple length-L cycle. If p=q or p=-q and neither is zero, lift respectively C followed by D^-1 or C followed by D; the only fiber visited twice is that over v, at distinct shifts 0,p, before returning to 0. This is a simple 2L-cycle.

Otherwise lift C D C^-1 D^-1. Its successive visits to the root fiber are 0,p,p+q,q,0, distinct before closing. Interior vertices of C and D project to disjoint base vertices, and the two C traversals differ at each interior fiber by q, while the D traversals differ by p. Both shifts are nonzero. Thus the lift is a simple 4L-cycle. No finiteness, odd-order, symmetry-of-figure-eight or restriction on voltage orders is required for this single-cycle conclusion.

In a Cayley graph with abelian normal subgroup A and quotient elementary abelian 2 of rank >=4, the images of the generating set span the quotient. Choose four independent generator images. In the quotient, the squares based at the identity using respectively the first two and last two directions meet only at identity (their two-dimensional spans have trivial intersection). Lift their oriented edges using the chosen generator or its inverse. Restricting to these edges gives an abelian regular cover of the union of the squares: the normal subgroup acts freely by left translations, and chosen inverse edges define compatible voltages. Apply the lemma with L=4. This yields a dyadic cycle of length at most 16. Rank two and three are settled by the additional certificates and reduction in Sections 7–8.

## 7. Exact universal abelian-cover certificates

Let X be a finite connected loopless undirected multigraph, with a chosen orientation for each edge. A regular abelian cover has vertices (v,z), z in an abelian group A; an oriented edge v->w of voltage a goes from (v,z) to (w,z+a), and its reverse has voltage -a. Parallel edges, if any, have distinct voltages in the same orientation whenever the lifted graph is simple. A change of fiber origins makes all spanning-tree voltages zero. If the remaining r oriented chords have voltages a_1,...,a_r, the entire cover is determined, for our purpose, by the subgroup K=ker(Z^r -> A) sending e_i to a_i. Surjectivity is unnecessary.

Here are five universal certificates. The notation [uv,...] gives oriented edges u->v in order (indices start at 0); the chord index list fixes the coordinate order; the remaining edges are a spanning tree.

| Base | Edge list | Chords | Forbidden kernel vectors | Bound | Nodes |
|---|---|---|---|---|---|
| Cube | 01,02,04,13,15,23,26,37,45,46,57,67 | 5,8,9,10,11 | none | 16 | 16 |
| Tetrahedron K4 | 01,02,03,12,13,23 | 3,4,5 | none | 16 | 28 |
| Square with opposite sides doubled | 01,01,13,32,32,20 | 1,3,4 | (1,0,0),(0,1,-1) | 16 | 22 |
| Triangular prism | 01,23,45,02,13,24,35,40,51 | 1,2,5,6 | none | 16 | 20 |
| Four-column ladder | 01,23,45,67,02,13,24,35,46,57 | 1,2,3 | (0,1,0),(-1,0,1) | 32 | 45 |

Each bound means a simple cycle of length 4,8,16 (also 32 in the last row). The exclusions for the doubled square are exactly the distinct-voltage requirements for its parallel edges. The ladder's extra exclusions are genuine hypotheses, not presumed for arbitrary covers.

The exact finite proofs are supplied in [cover79-data.json](../sims/cover79-data.json), [meta-cover79-data.json](../sims/meta-cover79-data.json), and the accompanying kernel-checked Lean proofs. Here is the full interpretation of these certificates, so they are not dependent on a heuristic search or finite sampling of groups.

A data record consists of (name,edges,chords,forbidden,nodes). Edge label 2i means the chosen orientation of edge i, 2i+1 its reverse; chord labels contribute respectively +e_j and -e_j to the voltage, tree labels contribute zero. A node has a list B of vectors known to belong to K. In an ordinary node, the fields are (B,start,word,net,coefficients,branches). The word is checked to be a closed base walk of an allowed length, its endpoint voltage equals net, and net is checked to be the indicated integer combination of B. Hence its lift from the zero fiber is closed. Compute the entire list of prefix states (base vertex, cumulative voltage) before the final endpoint. The exact collision list consists of all differences of cumulative voltages for two distinct prefix times at the same base vertex, with signs canonicalized and duplicates removed. If none belong to K the lift is simple. If some collision c belongs to K, the corresponding branch supplies a strictly earlier child index and explicit integer linear combinations of B followed by c giving every vector in that child's hypothesis list. The checker recomputes these equalities, rather than relying on any subgroup-membership oracle. A node with no possible collision already proves the desired cycle. A forbidden leaf (B,forbidden-index,coefficients) computes a forbidden vector as an integer combination of B, contradicting the hypotheses. Thus induction on node index proves that every allowed K containing B has the desired simple cycle. The final node has empty B, proving the universal statement. In particular neither finite index nor torsion-freeness nor a bound on the voltage group is assumed.

The proof terms [AbelianCover79.lean](../sims/AbelianCover79.lean) (cube_witness, tetra_witness, doubled_witness) and [MetabelianCover79.lean](../sims/MetabelianCover79.lean) (prism_witness, ladder_witness) implement this induction explicitly, for an arbitrary relation predicate on integer vectors closed under zero, addition and negation. Each literal walk and exhaustive collision list is checked by reduction, and every hypothesis transfer by explicit integer combinations. No solver or search procedure is trusted in the proofs. Independent simple data checkers [verify_abelian_cover79.py](../sims/verify_abelian_cover79.py), [verify_meta_cover79.py](../sims/verify_meta_cover79.py) reproduce the certificate arithmetic and graph walks.

Two further base observations will be used. The figure-eight argument of Section 6 also applies to a pair of digons (two parallel edges per digon) sharing precisely one vertex, in a simple lifted graph. Each digon voltage must be nonzero by distinctness of the parallel voltages. The concatenation cases yield a simple C4 or C8 by the same prefix-fiber argument. Also, any abelian cover of K_(2,m), m>=3, contains a dyadic cycle of length <=32, or <=16 if m>=4. Indeed the m internally disjoint two-edge paths between the two degree-m vertices have total voltages t_i. If two coincide, their lifts form a simple C4. Otherwise suppress the middle vertices, producing H(A,{t_i}), and apply Sections 1–2. A simple Haar cycle expands to a simple cycle of twice its length: each intermediate vertex in the expanded walk belongs to a distinct path type or has a distinct fiber coordinate (a repeated intermediate vertex of a fixed path type would repeat its incident endpoint). This gives C8/C16/C32, or C8/C16 for m>=4.

## 8. Every metabelian Cayley graph satisfies the dyadic-cycle conjecture, with bound 32

**Theorem.** Let G be a finite group with an abelian normal subgroup A and abelian quotient Q=G/A. Let S be an inverse-closed subset of G not containing the identity, with |S|>=3. The simple undirected Cayley graph Cay(G,S) contains a C4, C8, C16 or C32. If |S|>=4 it contains a C4, C8 or C16. The length bound 32 for cubic graphs is sharp (Section 9). If Q is elementary abelian of exponent two, 16 suffices even for cubic graphs.

Proof. Restrict to the subgroup generated by S, and replace A by its intersection with that subgroup; the hypotheses persist. Write the quotient additively. If some generator lies in A, the mixed-generator argument in Section 5 works without the index-two assumption: the eight vertices there are in two distinct cosets of A, and the same computation applies. If all lie in A the commutator square applies. We henceforth assume every projection is nonzero.

For a quotient edge q->q+u where u is the image of s in S, take the lifted matching given by right multiplication by s. In fiber coordinates a g_q for fixed coset representatives g_q, this is precisely translation by the element g_q s g_(q+u)^(-1) of A; reverse traversal uses s^(-1). A chosen subgraph of quotient edges thus lifts as a regular abelian cover; multiple representatives of the same quotient direction give distinct parallel-edge voltages. We can choose the edge representatives independently, including for quotient involutions whose lifts are not involutions.

**Repeated projections.** If distinct generators project to the same non-involution u, the two edges 0->u and the two inverse edges 0->-u give a figure-eight of digons, because u != -u. Its lift contains C4/C8. If distinct generators project to an involution u and another projection v different from u exists, the quotient vertices 0,u,u+v,v are distinct. Select both parallel u-edges on each opposite side and one edge on each v-side; the doubled-square certificate gives C4/C8/C16. If u is the sole projection, the generated quotient has order two, already settled by Section 5. This covers all repetitions. Hence the projection on S can be assumed injective.

**Two non-involutory directions.** Suppose a,b are projections with a,-a,b,-b pairwise distinct. The quotient contains the simple squares
(0,a,a+b,b) and (0,-a,-a-b,-b).
If they meet only in 0, the figure-eight lemma gives length <=16. Otherwise a direct comparison of their three nonzero vertices gives at least one of
(P1) 2a+b=0, (P2) a+2b=0, (P3) 2(a+b)=0.
Replacing b by -b gives another pair of opposite squares. Unless these meet only at 0, at least one of
(N1) 2a-b=0, (N2) a-2b=0, (N3) 2(a-b)=0
holds. The nine combinations reduce as follows.

* P1,N1 imply 2b=0; P2,N2 imply 2a=0, both impossible. P1,N2 or P2,N1 gives one direction equal to plus or minus twice the other and a cyclic subgroup of order five, since 5a=0 or 5b=0 and the generator is nonzero. Its four distinct directions give K5, which contains K4.
* Pairing either P1 or P2 with N3, or P3 with either N1 or N2, gives one direction equal to plus or minus twice the other and a cyclic subgroup of order dividing six. Non-involutory distinct directions force order six: order three would identify the two directions up to sign. The quotient edges on this subgroup give Cay(C6,{+1,-1,+2,-2}); opposite vertices 0,3 have all four other vertices as common neighbors. Thus K_(2,4) occurs.
* P3,N3 gives 4a=4b=0 and 2a=2b !=0. With d=b-a, we have 2d=0 and d not in <a> (d=0 or 2a would give b=+a or -a). The subgroup is C4 x C2, and the four directions form the entire nontrivial coset of its order-four subgroup <2a,d>. The quotient contains K_(4,4), hence K_(2,4).

The K4 certificate and the K_(2,4) lemma both give length <=16. This settles the case.

**Involutory directions.** If two distinct involutions u,v and one non-involution b occur, the eight subset sums of {u,v,b} are distinct: <u,v> has order four and exponent two, and b is outside it. The indicated cube edges are all present, irrespective of other edges. Apply the cube certificate. If every direction is an involution, the generated quotient is elementary abelian. Three independent directions give a cube. If its rank is at most two, distinct nonzero projections and |S|>=3 force rank two with all three directions, giving K4. This also proves the stated elementary-abelian quotient improvement.

**Last case.** The only remaining possibility is S={x,x^(-1),t}, with the image a of x of order n>=3 and the image u of t an involution different from all of a,-a,0. Injectivity on S implies t=t^(-1). If u is outside <a>, the quotient is the prism C_n x C2. For n=3 use the triangular-prism certificate. For n>=4 select the four consecutive distinct columns i=0,1,2,3. If u is inside <a>, n is even and u=(n/2)a. For n=4 the quotient is K4; for n=6 it is K_(3,3), containing K_(2,3) (bound 32). For n>=8 the same four columns and their u-translates are eight distinct vertices. Therefore in every remaining case there is the four-column ladder, whose horizontal edges come from x and rungs from t.

Choose the representatives x^i and t x^i for the two rows (i=0,1,2,3). Horizontal edges have zero voltage; the i-th rung from the first row to the second has multiplicative voltage
a_i = x^i t x^(-i) t^(-1) in A.
Here a_0=1, and the ladder tree includes this rung and all six horizontal edges. Consequently its three chord voltages are (a_1,a_2,a_3). Unless a_2=1 or a_3=a_1, the forbidden-vector conditions of the ladder certificate hold and the bound 32 follows.

It remains to justify the exceptional equalities, not to assume they cannot occur. Let alpha be conjugation by x on A. The identity
a_(i+j)=alpha^i(a_j) a_i
follows by inserting t^(-1)t; all the a_i commute. In particular a_3=a_1 alpha(a_2). Thus a_3=a_1 implies a_2=1 as well. If a_2=1, x^2 commutes with t and is central in G=<x,t>. The quotient G/<x^2> is generated by two involutions (possibly one becomes trivial); its cyclic subgroup generated by the product of those two generators has index at most two, since either involution conjugates that product to its inverse. The preimage of that cyclic subgroup is generated by xt and central x^2, so is abelian of index at most two in G. Apply Section 5. This finishes the proof of the theorem. Only the last case requires degree three, so the claimed degree-four improvement follows. QED.

## 9. Sharpness of 32 for finite metabelian cubic Cayley graphs

Let V=(Z/5)^9 with coordinate basis e_i (indices modulo 9). Let Q=C9 x C2 act on V by the cyclic shift beta(e_i)=e_(i+1) and by scalar inversion, respectively. In V semidirect Q, using multiplication (v,q)(w,r)=(v+q.w,q+r), let
x=(0,(1,0)), t=(e_0,(0,1)), G=<x,t>.
The group is finite metabelian, x has order nine, t is an involution, and S={x,x^(-1),t} gives a connected simple cubic Cayley graph. More precisely G has order 18*5^8: the products of the conjugate involutions x^i t x^(-i) with t give translations e_i-e_0 spanning the augmentation-zero subspace; conversely a word projecting trivially to Q has an even number of t letters whose alternating contributions have coordinate sum zero. This order calculation is not needed for the cycle exclusion.

Suppose a simple cycle has length L in {4,8,16}. Translate its initial vertex to the identity and read a cyclically nonbacktracking word over S. Let k be the number of t letters. Closure in Q makes k even, and the signed x-exponent a multiple of nine. Since L-k is even, that exponent is even and has absolute value <=16, so is zero. If k=0, nonbacktracking forces all letters to have one sign, a contradiction. Hence k>=2. Between any two consecutive cyclic t letters there is at least one x letter; in each such run all x letters have the same sign. It follows that k<=L/2<=8.

Record the integer x-coordinate p_i at each successive t letter around the word. The total x-travel is H=L-k, with net displacement zero; thus max p_i - min p_i <= H/2 <=7 (the weaker <=8 suffices). Consecutive cyclic p_i differ, because the intervening run is monotone and nonempty. The distinct positions in this range remain distinct modulo nine. The additive contribution to V of the t letters is the alternating sum of e_(p_i mod 9) (the parity of preceding t letters determines the sign). Closure means that positive and negative multiplicities at every position agree modulo five. Both multiplicities are between zero and k/2<=4, so they agree as integers. We have therefore obtained an even cyclic list of distinct consecutive positions, balanced between its two parities.

* For k=2 balance is impossible because the positions differ.
* For k=4 every positive slot is adjacent to both negative slots. Balance would require an equal pair of adjacent slots, impossible.
* For k=6, if a positive position occurs twice then those two positive slots collectively neighbor all three negative slots, so balance is impossible. Hence there are three distinct positive positions, each matched to the only nonadjacent negative slot. The cyclic list must be a,b,c,a,b,c for three different integers (possibly after changing the names). Its travel H=2(|a-b|+|b-c|+|c-a|)=4(max-min), since the intervening x-runs are monotone. Thus L=6+H is 2 modulo 4, impossible.
* For k=8 the only possible L is 16. H=8, so every intervening x-run has one letter and consecutive positions differ by one. Integer parity alternates around the list, hence a positive slot can never share its position with a negative slot, again contradicting balance.

All cases are excluded. Section 8 guarantees a C32, so the smallest dyadic cycle length in this graph is exactly 32. This is a finite example and proves sharpness, not merely a large-girth infinite-group limit. QED.

### Sharpness of 16 at every fixed degree d>=4

Here is a general finite Cayley edge-flow construction, also useful for extending the problem beyond the metabelian case. Let X=Cay(Q,U) be any finite connected simple undirected Cayley graph, and let p be a prime. Form the F_p-vector space M with one basis vector per undirected edge, choosing one of its orientations as positive. Write [v,w] for the signed basis vector of the oriented edge v->w, so [w,v]=-[v,w]. Left translations by Q induce a linear action on M: q.[v,w]=[qv,qw]. This respects the signs and hence defines a group action. In M semidirect Q, take G to be the subgroup generated by the lifts
s_u=([1,u],u), u in U.
The inverse of s_u is (-u^(-1).[1,u],u^(-1))=([1,u^(-1)],u^(-1))=s_(u^(-1)). In particular involutory directions lift to involutions. The lifts are distinct and nonidentity by their projections. Thus the resulting finite Cayley graph has exactly the degree of X, and G has an abelian normal subgroup G intersect M and quotient Q. If Q is abelian, G is metabelian.

For a word in the lifted generators, its Q-component describes the base walk from 1, and its M-component is the signed edge-count vector of that walk, by the semidirect-product multiplication rule. Consequently a closed lifted walk projects to a base walk whose oriented edge-count vector is zero modulo p. A simple lifted cycle projects to a cyclically nonbacktracking walk, because immediate reversal of a base edge is precisely multiplication by the inverse of the previous generator (the generating set U is a set, with no repeats).

For any given d>=4 choose Q=C9^r for d=2r, or Q=C9^r x C2 for d=2r+1, and U the positive and negative coordinate generators of the C9 factors together with the involution of the C2 factor in the odd case. This gives degree d and has no triangles: a length-three closed walk cannot have net zero in every C9 coordinate unless the non-involution steps cancel in pairs; the involution also requires an even count. Fix p=11. If the lifted graph had a C4 or C8, its projected walk would have exactly zero integer edge counts (all counts have absolute value <=8<11). Therefore each edge of its support is traversed at least once each way, and the support has at most four undirected edges. A closed cyclically nonbacktracking walk cannot have a tree as its support (at any leaf it would immediately reverse). The support is connected, and since the base has no triangles it must consist of exactly four edges forming a square. But on a square a cyclically nonbacktracking walk goes around consistently in one orientation, with nonzero edge counts. Contradiction. The degree-at-least-four theorem of Section 8 guarantees C16. Hence 16 is sharp at every fixed degree d>=4, not merely as a supremum over degrees.

More generally, for any integer L<p the construction has the following exact interpretation: a cyclic base word of length <=L lifts to a simple cycle from the identity iff it is closed, its total integer edge-flow vector is zero, and its prefix states (base vertex, integer edge-flow vector), excluding the final endpoint, are all distinct. Indeed coordinate differences of two prefixes have magnitude <=L<p, so equality modulo p is precisely equality of the integer counts. Conversely any closed word with such distinct prefix states is a simple lifted cycle. This constructs, for any finite Cayley base, a finite Cayley abelian extension realizing the unrestricted edge-flow cover exactly through a prescribed finite length. It separates the group-theoretic extension issue from a purely graph-theoretic question about simple edge-neutral walks in a base Cayley graph.

## 10. Scope, evidence and next obligations

The result settles the Erdős–Gyárfás conjecture for every finite metabelian Cayley graph, with a best possible uniform bound of 32, at author-proof level. It includes all groups with abelian derived subgroup and subsumes the elementary-abelian quotient cases. It does NOT settle arbitrary finite Cayley graphs or arbitrary minimum-degree-three graphs. It does not claim a new scoreboard count. The degree-at-least-four bound 16 is also sharp at every fixed degree, by the edge-flow construction above. No full formalization of the group reduction or the sharpness argument is claimed: these are ordinary mathematical proofs, with the finite universal cover certificates checked in Lean.

### Literature and verification

- Original target: Erdős–Gyárfás, “A variant of the classical Ramsey problem,” Combinatorica 17 (1997), 459–467; finite simple graphs with minimum degree at least three. The original remains open.
- Ghaffari and Mostaghim, Aequationes Mathematicae 92 (2018), DOI [10.1007/s00010-017-0518-3](https://doi.org/10.1007/s00010-017-0518-3), Conjecture 1.1 is the Cayley restriction and Theorem 2.2 proves the 4/8/16 bound for cyclic dihedral groups by short relations between three reflection labels. Section 2 above is deliberately classified as a generalization of that proof, not an independent original solution. Their source proof already uses the same relation types.
- Ghasemi and Varmazyar, “On the Erdős–Gyárfás conjecture for some Cayley graphs” (2021), covers groups of order 2p² and 4p in the inspected source. This overlaps portions of the index-two extension. No broader theorem is inferred from its title.
- Burkhart, [arXiv:2611.05060v1](https://arxiv.org/abs/2611.05060), 3 November 2026, proves the conjecture for odd-order Cayley graphs and finite nilpotent groups, via symmetric figure-eight lifting for odd-order groups and dyadic-cycle lifting through normal 2-subgroups. Section 6 is an elementary single-cycle lifting observation, with different hypotheses/conclusion; priority relative to the full paper remains unreviewed. The PDF endpoint was unavailable in the present browser, so do not claim a full comparison.
- Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all six named checks in [HaarDyadic79.lean](../sims/HaarDyadic79.lean), exact Git blob cb294e008277f2a55f77d3e71367bde5f1625beb. Only standard axioms propext, Classical.choice, Quot.sound are reported (radius_two_count is axiom-free). The universal relation-predicate certificate and finite enumerations are kernel-checked; the graph semantics, norm reduction, extremal argument and cover lifting are proved in prose, not fully formalized in Lean.
- Independent Python [test_haar_dyadic79.py](../sims/test_haar_dyadic79.py), blob dfa86d98d33469002c0a899f801cdfef61616c32, exhausts 6642 words, 3231 distinct-offset HNF quotients of side order at most 64; direct graph DFS confirms the exact short-cycle criterion, certificate witnesses 365/230/2636 of lengths 4/8/16 and minimum side order 19. The finite census is regression, not the proof of all orders.
- CI test commit [76d94b607fcbddc62547246fc44e70dce65fd584](https://github.com/FlareZ123/sniper/commit/76d94b607fcbddc62547246fc44e70dce65fd584), push-only branch [run 49499781727](https://github.com/FlareZ123/sniper/actions/runs/49499781727), observed queued at preparation time.

- New cover certificates: three low-rank bases (66 nodes) at test commit [de8c4f8cb9446cdff6ebfe110f15e995b1cb8de7](https://github.com/FlareZ123/sniper/commit/de8c4f8cb9446cdff6ebfe110f15e995b1cb8de7), [CI 49502142816](https://github.com/FlareZ123/sniper/actions/runs/49502142816); prism and conditional ladder (65 nodes) at [bc1d81dcbd6e181b171c419b123f4f11d20237a4](https://github.com/FlareZ123/sniper/commit/bc1d81dcbd6e181b171c419b123f4f11d20237a4). All five named Lean witnesses passed local strict kernel checks with only standard axioms. The exact source blobs are dbe31c53f09d35d7ea0baf97505edcc7e74baff4 and 6c7e9cebc7a449cbfbeef6302aa3edbd48e935ee. Independent certificate arithmetic replay passed (66 nodes in JavaScript and 65 nodes in Python); remote CI completion not yet established. The final group case split and sharpness proof are prose, and independent mathematical review is requested.
- The 2026 work of Cinna Davis/OpenAI Codex on [abelian covers of a singly subdivided tetrahedron](https://itsdavis.com/solved-conjectures/results/erdos-gyarfas-abelian-covers/proof/) has overlapping abelian-cover methods but a different base class; no claim of priority for the general certificate method. The above particular bases, the metabelian reduction and sharpness example are the contributions of this checkpoint, subject to independent review and literature comparison.

The [generalized-dihedral quotient extension](dihedral-quotient-agent79.md) now gives bound 32 for a further class of groups of derived length at most three. Next mathematical questions: extend beyond those quotients, analyze dyadic cycles in universal edge-flow covers, and seek shorter transparent proofs of the universal ladder certificate. Independently review all proof steps, scope, and priority before promoting the partial theorem.
