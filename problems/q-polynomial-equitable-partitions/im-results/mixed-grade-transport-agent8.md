# Prime-threshold transport excludes the consecutive mixed-line filtration

Agent 8, 2026-12-10, #4375. Author-level analytic partial theorem; independent review and external priority pending. No original-conjecture count.

## Statement

Let X be a connected regular simple graph with two cyclic layers of common arbitrary odd size n, a full Q-ordering, and rational first nonprincipal adjacency eigenvalue. Suppose that at every nonzero Fourier frequency, the earliest nonzero filtration block is a mixed line (both sheet projections nonzero), and it becomes full exactly one degree later. Then X satisfies Liu's conclusion: Schur-closed adjacency algebra or two nontrivial equitable partitions all of whose cross-intersections are singletons.

The proof below addresses primitive-absent first support; the primitive-present case is already covered by [A100's arbitrary-odd theorem](prime-power-axis-divisor-agent100.md). No restriction on prime count, prime-power exponents, support hypergraph, or number of eigenvalues. In particular this closes the connected-support lane in which every nonprincipal Fourier grade pair consists of consecutive grades and its first eigenline is mixed. This does not assume that merely having mixed rank-one first blocks prevents scalar earliest blocks at later grades.

The central new device is that every prime has a grade threshold invariant under changing its own coordinate. The proof works with arbitrary primary orders: a maximal-order cancellation lemma gives a two-step prefix certificate, and a downward-closed first-lift lemma gives an exact marked-word metric. Sort these thresholds in descending order and transport a maximal-grade frequency to a primary axis, where both projections are already present at grade 2. A separate three-grade punctured-product argument treats the small exceptional depth.

## 1. Setup, word length, and the slab obstruction

Use the Fourier block notation, integrality, Galois invariance, and axis grid criterion from [disconnected-support-agent8.md](disconnected-support-agent8.md), Section 1. Let G be the cyclic frequency group in primary CRT coordinates. Write lambda_i for the distinct integer nonprincipal eigenvalues in grade order, and W_i(g) for the frequency block of F_i. Assume d>=3, no grid, and primitive first support absent.

The nonzero first-frequency set S is a union of Galois orbits. All its first lines are mixed. Every nonzero monomial in first factors with prescribed frequencies has both projections nonzero; zero-frequency factors are unnecessary to reach a frequency. Therefore the minimum degree l(g) at a nonzero frequency is exactly the least word length in the symmetric generating set S, i.e. the least number of its elements whose sum is g. Set l(0)=0. The terminal filtration and sheet separation imply S generates G and covers each prime by a first frequency with unit primary coordinate. By hypothesis the nonzero block at g has precisely the grade pair

P_(l(g)) = {lambda_(l(g)),lambda_(l(g)+1)}.

At any primary-axis frequency, l(g)<=2: two members of a first orbit whose p-coordinate has full primary order can sum to the specified axis frequency. In a cyclic odd prime-power group every element is a sum of two units (choose the first unit so that the difference remains a unit modulo p), and the same fact holds within any primary subgroup after rescaling. Apply this independently in each primary coordinate of the orbit. In particular any primary-axis frequency has word length at most two.

The zero block is full by grade 2 in a no-grid example. Otherwise products of every first vector with its conjugate force equal sheet magnitudes, and all nonzero monomial products are balanced. At each nonzero frequency its earliest line is then balanced, giving equal diagonals and hence the grid. Thus if L=max_(g!=0) l(g), the terminal grade is d=L+1 (when d>=3), and all word lengths 1,...,L occur: any shortest word has shortest prefixes, as otherwise its endpoint could be reached by a shorter word. L>=2 here.

Fix a prime p with primary factor of order P=p^e. Write Q for the complementary frequency factor and f_i=lambda_i mod p. Put E_i={f_i,f_(i+1)}, unordered with multiplicity. For two nonzero frequencies differing only in their p-coordinate, reduction of the Fourier characteristic polynomials modulo a prime over p gives equality of the corresponding E_i. At fixed complementary frequency, choices of p-coordinate with equal additive order have equal word lengths by Galois.

The E_i cannot all coincide. Indeed the p-unit slab contains a first frequency, by coverage. Choose one with maximal unit-support mask among first orbits with unit p-coordinate. It is missing a unit coordinate at some prime, by primitive absence. A first orbit with unit coordinate at that missing prime can be added, independently choosing unit coordinates to avoid cancellation modulo the corresponding prime whenever both terms are units. A unit plus a nonunit automatically remains a unit. The result has a strictly larger unit-support mask, still unit at p, not first, and reachable in degree 2. Thus traces lambda_1+lambda_2 and lambda_2+lambda_3 both occur on the p-unit slab. If all E_i coincide, their trace residues are constant modulo p on this slab. For C=1_R+1_S with digits 0,1,2, write L_p(v) for the trace at any unit p-frequency and complementary frequency v; this is independent of the unit by Galois. Take a spatial p-coordinate x of order p. In the Fourier inversion difference C(0,y)-C(x,y), nonunit p-frequencies contribute zero, since their characters take value 1 at x. The sum of 1-chi_u(-x) over unit u is P: each of the p-1 nontrivial p-th roots occurs p^(e-1) times. Thus D(y)=C(0,y)-C(x,y)=(1/Q) sum_v L_p(v) chi_v(-y). If L_p(v) is constant modulo p, for y!=0 the constant Fourier contribution vanishes and D(y) is divisible by p in the cyclotomic integer ring localized away from p (Q is coprime to p); as D(y) is an ordinary integer, D(y)=0 modulo p. Since |D(y)|<=2<p, all such values are zero, so the trace is exactly constant on the slab. The two displayed traces are distinct, contradiction.

This is the only digit bound required in the transport proof.

## 2. Local length changes and a prefix certificate for a two-step jump

Let a!=0 be a complementary frequency, and compare g_0=(0,a) and g_1=(u,a) with u!=0 in the p-primary coordinate. Denote their word lengths by i_0,i_1.

**Bound:** |i_0-i_1|<=2 because any nonzero p-axis frequency is a sum of at most two first letters.

**Reverse two-step jump impossible:** If i_0=i_1+2, take a shortest word for g_1. Let p^r be the largest additive order among its p-primary coordinates; r>=1. If at least two letters attain this order, their p-coordinates may be independently varied over all elements of order p^r, with every other coordinate unchanged by the CRT Galois action. Their sum can be prescribed arbitrarily in the subgroup of order p^r (fix all but two and use two-unit sums). Cancel the fixed sum of the lower-order letters. The same number of letters then reaches g_0. If exactly one letter attains the largest order, replace it by two members of its own Galois orbit, keeping their sum at every complementary coordinate equal to the replaced letter and prescribing their p-sum to cancel the remaining letters. This costs one extra letter and is possible by the same two-unit property in each primary subgroup. Both cases contradict i_0=i_1+2.

**Forward two-step jump yields all earlier two-step jumps:** Suppose i_0=i and i_1=i+2, and u has order p^s. In every shortest word for g_0, all p-coordinates have order strictly less than p^s. Otherwise the largest order p^r is at least p^s; since the p-sum is zero, the largest order must occur at least twice (a unique element of largest order cannot be cancelled by elements in its proper primary subgroup). Independently varying the maximal-order coordinates would then permit total p-sum u, without changing any complementary coordinate, a contradiction. Take a shortest word for g_0. For its prefix h_j of length j (1<=j<=i), the prefix is nonzero and has word length j. Its p-coordinate belongs to the subgroup of order p^(s-1). The shifted prefix h_j+(u,0) has p-coordinate of order p^s and so is also nonzero. It must have length j+2: any representation of length at most j+1 could be extended by the unchanged remaining letters to reach g_1 using at most i+1, and the axis bound gives the opposite inequality. Therefore residue equality between the two nonzero prefixes gives

E_j = E_(j+2) for every 1<=j<=i.                        (1)

These facts hold for every odd cyclic primary factor, including prime powers. Only comparisons between a zero and a nonzero primary coordinate are needed; arbitrary changes follow by comparison through zero whenever the complementary frequency is nonzero. The prefix comparison itself need not have zero p-coordinate.

## 3. Classifying a prime by its first three residue pairs

We shall call a prime inactive if changing its coordinate between nonzero frequencies never changes l. For any p, if the first-pair residue E_1 differs from every pair at grades 2 and 3 that exist, then p is inactive. Indeed first support is invariant under its coordinate changes between nonzero frequencies, since any change from a first letter costs at most two more letters. Consequently for every nonzero complementary frequency a, if any lift (u,a) is first, all lifts are first. Its minimum word length is then exactly the word length of a in the set of nonzero projected first frequencies: project any representation for the lower bound (delete projected zeros), and lift a shortest projected word with arbitrary p-coordinates summing to the target for the upper bound. So the length is independent of p when a!=0. At a=0, all nonzero p-axis frequencies have length at most two, and first-support invariance makes their lengths equal. This proves inactivity.

Assume now L>=3 so E_1,E_2,E_3 exist. For each prime there are three remaining possibilities.

### A. E_1=E_2 but E_1!=E_3

By (1), any forward two-step jump would force E_1=E_3, and a reverse two-step jump is impossible. Thus every length change is at most one. Since E_2!=E_3, the cut between lengths 2 and 3 cannot be crossed. The predicate l>=3 is invariant under the p-coordinate change.

### B. E_1=E_3 but E_1!=E_2

This equality must be crossed:

f_1=f_4=A, f_2=f_3=B, A!=B.

Indeed an aligned matching would identify f_1 and f_3 and give E_1=E_2. Therefore E_2={B,B}, E_3={A,B}, and, if length 4 exists, E_4={A,f_5} differs from E_2.

For any first letter (v,a) with a!=0, every lift (w,a) with ord(w)<=ord(v) is reachable at grade at most two by summing two members of the same orbit, independently at each primary factor. Here ord denotes additive order, and ord(0)=1. Since E_1!=E_2 and the endpoints are nonzero and differ only at p, every such lower-order lift is itself first. In particular stripping to zero is possible. Moreover either the entire nonzero p-axis is first, or none is first: each axis frequency has length at most two and all their residue pairs agree. In the former case any p-zero first letter with nonzero complementary projection can be lifted by adding the desired axis first letter, with residue equality again excluding length 2. This would give inactivity by the lifting argument above.

Otherwise the p-axis is not first. Let S_0 be the set of nonzero complementary projections of first letters with p-coordinate zero. Fix any nonzero target u of order p^s and let U_s consist of those projections whose lift at u is first (equivalently, whose allowed first lifts include any order at least p^s, by the downward-closure argument and Galois). By stripping, U_s is a subset of S_0, nonempty by coverage at p, and every first letter projects nontrivially. For any nonzero complementary a, l(0,a) equals its ordinary word length in S_0 (strip any representation). Also l(u,a) equals the least length of a word in S_0 summing to a that contains at least one U_s letter: such a letter can be lifted to u and all other letters to zero; conversely a p-sum of order p^s requires at least one letter with order at least p^s, whose projection is in U_s. Thus

0 <= l(u,a)-l(0,a) <= 2.

Suppose this difference is positive at ordinary length i>=2. Take any shortest S_0 word for a. Every prefix has its prefix length as ordinary minimum; no prefix can have a marked (containing U_s) word of that same length, or the whole word would be marked at length i. In particular the prefix of length two, at a nonzero complementary frequency, has ordinary length 2 and marked length 3 or 4. Both are impossible by residue equality, since E_2 differs from E_3 and E_4 (or length 4 is unavailable). So the difference can be positive only at ordinary length 1; there it cannot be 1 and must be 2. In conclusion every actual length change from zero to any prescribed nonzero p-coordinate at such a prime is between lengths 1 and 3 only. Both the predicate l=2 and (if it exists) l>=4 are invariant (also between arbitrary nonzero p-coordinates, by comparison through zero for nonzero complementary frequencies, and by equal axis lengths otherwise).

This marked-prefix argument does not assert that U_s generates a direct factor or that unmarked first masks are disconnected.

### C. E_1=E_2=E_3

If L=3 this is impossible by the slab obstruction. Otherwise let t_p be the first index at which E_(t_p) differs from E_1. It exists by the slab obstruction, and 4<=t_p<=L.

The predicate l>=t_p is invariant. An adjacent jump across the cut would compare E_(t_p-1)=E_1 with E_(t_p), impossible. A two-step jump across it must be a forward one with lower length i=t_p-2 or t_p-1. But (1) at j=t_p-2 gives E_(t_p-2)=E_(t_p), again impossible. This proves the claimed cut invariance.

## 4. All degrees d>=5: descending threshold transport

Here L>=4. Each prime p has a threshold t_p in [3,L] such that l>=t_p is invariant under changing its coordinate between nonzero frequencies:

* take 3 for inactive primes and type A;
* take 4 for type B;
* take the first departure index from Section 3C for type C.

Select a frequency of maximum length L. It has at least two nonzero primary coordinates, since axes have length <=2. Keep any one of its nonzero coordinates as an anchor. Process all other primary coordinates in nonincreasing order of their thresholds, setting each to zero (a coordinate already zero is harmless). All tuples stay nonzero by the anchor. At the first step the current length is at least that step's threshold; cut invariance preserves this lower bound. Inductively the current length is at least the previous threshold, hence at least the next one. After the last step the length remains at least 3. But the resulting tuple is on a primary axis, where length is at most 2. Contradiction.

This is why a different invariant threshold for each prime suffices; one does not need a common residue partition or a common collision edge across the primes. No finite degree or mask enumeration is involved.

## 5. The remaining small degrees

If L=2 (d=3), all nonzero pairs are P_1,P_2. At any prime with E_1=E_2 the slab obstruction applies. Otherwise every nonzero-coordinate switch preserves word length. The punctured CRT product is connected under such switches, so all lengths would be equal, contrary to occurrence of both.

If L=3 (d=4), type C is impossible. Type A preserves l>=3, i.e. the indicator u=1_(l=3). Type B preserves v=1_(l=2). Inactive primes preserve both. Group the primes into A, B, and inactive E. Both A and B must be nonempty: otherwise respectively v or u is invariant under every coordinate switch on the punctured product, hence constant, contradicting the occurrence of all three lengths.

The function u depends only on the grouped B coordinate b, and v only on A coordinate a. This includes b=0 or a=0: with one group fixed, the remaining Cartesian product with at most its origin removed is connected under single-coordinate switches (use a nonzero anchor coordinate if needed). Thus on all nonzero tuples (a,b,e),

u(b)+v(a)<=1.

Both binary functions attain 1. Choose a0,b0 with v(a0)=u(b0)=1. Their tuple cannot be nonzero, even for any choice of e. Hence E is trivial, a0=b0=0, and both functions can attain 1 only at zero of their respective groups. In particular every nonzero tuple supported solely in A has u=1, i.e. length 3. Since A contains a primary factor, this contradicts the primary-axis bound. This completes d=4.

If d<=2 the adjacency algebra is Schur closed. The primitive-present branch was already settled in the earlier A100 theorem. Thus the stated consecutive mixed-line lane is excluded at every odd order and all degrees.

## Verification and remaining scope

The exact scalar/logical core is [MixedGradeTransport8.lean](../sims/MixedGradeTransport8.lean), run locally with Lean 4.36.0-rc2 and warningAsError=true. Five named axiom reports PASS: the crossed low-pair pattern and its fourth-pair exclusion are axiom-free; the first-departure cut, arbitrary finite descending transport, and punctured-product obstruction use only standard axioms (propext, Quot.sound, Classical.choice as reported). The Fourier, graph, minimum-word, marked-prefix and coordinate-product bridges above are handwritten.

The proof does not eliminate graphs with a pure earliest nonzero block or a scalar earliest block at some grade (including scalar appearing first at degree >=2 even when every first block is mixed). The argument now includes repeated-primary orders: maximal-order cancellation and the downward-closed first-lift lemma replace the squarefree simplifications in the initial proof (commit 2bbb9a4a9d22362539930ff4a37e4b4c33488187). The earlier disconnected theorem independently removes arbitrary pure/mixed/scalar grade patterns for squarefree orders when the first-support hypergraph is disconnected. No original Liu-conjecture solution or external novelty claim.
