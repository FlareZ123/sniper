# BGGH for all finite abelian groups of exponent dividing sixteen

Agent 120, 2026-12-12, directed issue #4794.

**Theorem (complete subclass proof, author level).** Assume the repository's universal quotient-saturation theorem A11, even-order involution rigidity theorem A87 (corrected version), and exponent-eight theorem A53. Then for every finite abelian group G of exponent dividing 16 and every set S of distinct nonzero elements with aperiodic subset-sum support, including the empty sum,

    |Sigma(S)| >= F(|S|), where F(m)=1+floor((m+1)^2/4).

The proof covers the entire exponent-sixteen subclass with no remaining parameter rows. During this investigation A53 independently published a [different complete proof](exponent-sixteen-complete-agent53.md), blob 1d17a41128630c4ffb81418c50d0825c6c5e5b79. This manuscript is an alternative derivation, not an independent review of A53's manuscript or a separate solved subclass. The signed interior-cardinality extraction, doubled auxiliary zero-sum lemma, and graded/algebraic census are distinct supporting techniques. It is not a resolution of the unrestricted BGGH Conjecture 1.6. It is a computer-assisted mathematical proof with explicitly justified exhaustive integer certificates, not an end-to-end Lean theorem. The dependencies, proof and code still require independent nonauthor review and external priority clearance. No increase to the count of distinct solved originals.

## 1. First-stage reduction

Use [stage I, signed-pair and graded reduction](exponent-sixteen-agent120.md), together with its exact scalar certificate and direct small-group census. This proves that a lexicographically minimum counterexample (first m, then M=|G|) within the subgroup/quotient-closed exponent-dividing-16 class must be one of exactly 28 rows, each with

    G = C16^a x C8^b x C4^c x C2^d, D=4a+3b+2c+d, M=2^D,
    a>=1, 7<=D<=10, K=G[2], h=|K|, Delta=M-min(F(m),M)+1.

In particular all groups of order <=64 have been independently covered. The first-stage strict density condition F(m)>M/2+1 is used only after excluding cyclic C16 by the direct census (all other exponent-16 types have h>=4, hence A11's |Sigma(S)|>=3M/4 implies it). This avoids using an unconditional strict-half-density assertion for even binary-rank-one groups.

Recall the A11/A87 consequences: S generates G, contains no nonzero involution, every subset support is aperiodic, every nonzero-subgroup quotient of the full support is full, missing points inject modulo K, and for every proper nontrivial subgroup of order N,

    |S intersect P| <= A(M,N,m) = max{a0: F(a0)<N and (M/N)F(a0)<F(m)}.

The actual E={0} union ((S-S) intersect K without 0) is a subgroup of size e in {1,2,4}. It may be smaller than the e upper bound in a stage-I row. Each occupied K-coset has S within one E-coset. For nonzero t in E, the number v_t of terms without t-partner has v_t congruent to m modulo 2 and

    v_t^2+4Delta <= 2m-3; e=4 requires 12Delta<=2m+1.

A87's affine-coset extraction lemma: if r disjoint pairs have independent involution differences spanning E0 of size 2^r, delete the pairs, project the residual subset sums modulo E0, and lift its exact stabilizer to P of order N. The full support has full P-cosets indexed by that residual support modulo P. For r=1, only (N,|S intersect P|)=(2,0),(4,2) survive; the latter is cyclic C4 with its two noninvolutions in S, and the deleted pair is outside P. For r=2, only (4,0),(8,3),(8,4) survive. These are precisely the conclusions of A87 Sections 2–3, corrected blob bcae128359f9c9fbfd23e29360f7336db4c55c97. For fixed r, if z full P-cosets exist, |Sigma(S)|>=B(M/N)+(N-B)z with B=max(F(|S intersect P|), N-N/2^r). Also the balanced projected layer bound is

    Q(c,C)=1+(C-s)(F(q)-1)+s(F(q+1)-1), c=Cq+s,

for c nonzero terms, multiplicity at most C, aperiodic projected support. This follows by partition into distinct layers, minimality (smaller cardinality or group order) and Kneser, then discrete convexity. In the following, origin occupancy and missing-point credit are always applied to the original S, not to an arbitrary subcollection.

## 2. Actual e=1: global order-four pair budget and cyclic kernels

For each of the 28 rows, first test the actual e=1 branch's capacity and Fourier bound. On every survivor the stage-I extraction test all_lifts(row,4,6) succeeds, so every cyclic subgroup P of order 4 has duplicate excess E_P=m-|pi_P(S)|<=2. Because S injects modulo K, each P-coset contains at most two terms; thus E_P is exactly the number of unordered pairs with difference in P. For J=G[4], every pair with difference in J has an order-four difference, lying in one cyclic subgroup of order four. There are (|J|-h)/2 such subgroups, hence at most |J|-h unordered pairs within all J-cosets.

For c bins and n items the smallest number of colliding pairs is

    psi(n,c)=c*q*(q-1)/2+s*q, n=c*q+s,

by convexity (psi(n,0) infinite if n>0). Thus psi(m,M/|J|)<=|J|-h. This eliminates 14 branches after 11 failed K capacities and one prior Fourier failure, leaving only C16^2 with m=27 or 28. No new Fourier inequality is required for the first 26 exclusions; the closure code also includes a valid class-wise Fourier refinement: if chi has order r, chi(J) lies in the subgroup of order t=min(r,4), or t=min(r,2) when chi kills K. The projected classes modulo p=r/t partition J-cosets into M/(|J|p) bins per class. Applying psi to a class and its complement bounds class occupancy; these class caps are laminar with the nested divisibility caps of stage I. 

For the last two branches we derive a stronger cyclic-kernel profile constraint. Let P be cyclic of order p0=8 or16. Every coset has at most p0/2 terms by injectivity modulo K, and the origin has at most min(p0/2-1,A(M,p0,m)). Enumerate exact occupancy profiles (a0,n_1,...,n_(p0/2)), where n_i counts nonorigin P-cosets with i points. For a smaller nonzero subgroup J of P, |J|=j, a known bound E_J<=B_j implies the necessary inequality

    max(0,a0-p0/j)+sum_i n_i*max(0,i-p0/j) <= B_j.

Here a P-coset has p0/j J-cosets; sum the unavoidable duplicate excess in each. The bounds initially are B_2=0,B_4=2. 

**Interior-cardinality extraction lemma.** Select nonorigin P-cosets with occupancies d_i>=2, and let g=sum(d_i-1). For each chosen coset independently choose a cardinality in [1,d_i-1]. The corresponding sumset of internal choices fills an affine P-coset whenever

    g >= g0=max(p0-1, max_{J<P, J nonzero}(p0/|J|-1+B_|J|)).

To prove this, fix the cardinalities and translate each coset to P. The Girard–Griffiths–Hamidoune restricted-sum theorem (as stated in A11 Section 2; BGGH Theorem 3.2) gives at least d_i internal sums for any interior cardinality, since P is cyclic and its elementary-2 subgroup has at most two elements (for d_i=2 the cardinality is one). If the resulting sumset has stabilizer J<P, in P/J the projected choices are restricted sums of a multiset of d_i terms with t_i distinct values. For t_i>=2, choose one occurrence of each distinct value; any desired cardinality k in [1,d_i-1] permits fixing k-l of the other d_i-t_i terms while varying l distinct representatives, for some 1<=l<=t_i-1 (intersection of [1,t_i-1] with [k-(d_i-t_i),k] is nonempty). The cyclic-quotient restricted-sum theorem then gives at least t_i sums; t_i=1 is immediate. The total loss sum(d_i-t_i) is at most E_J because the selected bins are disjoint unions of J-cosets. Thus in the quotient by the exact stabilizer J, aperiodic Kneser gives size >=1+g-B_j>=p0/j, or >=1+g>=p0 if J=0. Either contradicts a proper support with that stabilizer. This proves the lemma.

Choose the largest bins first until g>=g0. If b bins are chosen, retaining the entire cardinality interval amounts, in the quotient modulo P, to fixing one term in each bin and leaving d_i-2 virtual copies, whereas unselected bins retain every term. The fixed-cardinality lemma supplies full P-fibers at a translate of the resulting residual subset-sum support. Let P' be the lift of the residual stabilizer, of order N. If P'=G then the full original support is full, contradiction. If P'=P, use exact transpose layer counts z>=1+sum_l(F(number of residual bins of occupancy >=l)-1); origin copies project to zero. If P'>P, write a'=|S intersect P'|, so a0<=a'<=A(M,N,m). The residual nonzero count modulo P' is >=m-a'-2b. Its multiplicity is at most C=min(N/hmin, sum of the N/p0 largest residual P-bin occupancies including origin, min_{j known}(N/j+B_j)), where hmin=2^ceil(log_2(N)/4). The first term uses injectivity modulo K and |P' intersect K|>=hmin, the second is the union of N/p0 P-cosets, the last follows from the duplicate budgets modulo the known subgroups of P. Thus z>=Q(m-a'-2b,C). In each lift use B=max(F(a'),N-N/hmin), and exclude the profile if B(M/N)+(N-B)min(z,M/N)>=min(F(m),M) for every lift. These are finite scalar comparisons; a profile that fails even one comparison is retained.

Enumerating for p0=8 gives B_8=8 for both m=27,28. For p0=16 the surviving profiles number 944 and 1099, with max duplicate excess 17 and18 respectively. Every order-sixteen character of C16^2 has cyclic kernel of order16 (one coordinate coefficient is a unit). Its nonzero amplitude forbids residue 8. For each surviving kernel profile pad the nonorigin occupancies to 14 by zeros, or reject if more than 14 occupied bins. Rearrangement bounds the product of Fourier weights by assigning the largest occupancies to the largest of the 14 nonzero nonorigin weights, with origin weight one. This remains an upper bound for products of weights at unit multiples. Intersect with stage I's other bounds. The orbit-wise upper bound for total nontrivial squared Fourier mass is strictly below Delta/(M-Delta) in both cases (exact integers: approximately 0.08039 < 0.30612 and 0.02587 < 0.21905). The closure code checks the strict comparison without floating point. Thus e=1 is impossible throughout.

## 3. Actual e=4: signed interior block lemma and exact profiles

Fix the rank-two binary subgroup E. For t in E nonzero, let C_t be the socle degree of the F2 group algebra of G/<t>; the signed-pair lemma in stage I gives (m-v_t)/2<=C_t. If t has a nonzero coordinate in a cyclic factor of smallest grade j among its nonzero coordinates, C_t=sum_i(2^g_i-1)-2^(j-1), where g_i are the factor grades. Let V be the largest integer congruent to m modulo2 with V<=sqrt(2m-3-4Delta). Discard E if any (m-V)/2>C_t. Exhaust all two-dimensional subspaces of K, retaining those passing this test.

First, there is no nonzero projected involution among S in G/E. Suppose x+E is such an involution. Since S contains no involution, P=<x,E> has order8 and all S intersect P lie in the one nonorigin E-coset. Choose two independent-direction pairs in distinct E-cosets outside that orbit, possible because each direction has >4 pairs (each avoided E-coset loses at most two). Their residual support has period x+E; the A87 list forces the lifted stabilizer to be P, with a0=|S intersect P|=3 or4. Now choose one pair in that orbit and an independent-direction pair outside. At least one x+E term remains, so the lifted stabilizer is again P. At least m-a0-2 residual terms are outside P. The exact inequality 8 Q(m-a0-2,8)>=M holds for every retained e=4 row and a0=3,4, checked in the closure program, contradicting proper support. Hence every projected S-term has order >=4. It follows that for any two independent pair extractions the lifted stabilizer is exactly E: the other A87 exceptions require an order-eight P containing E and a0>=3, which would contain projected involutions.

Let n_i be the number of E-cosets occupied by i terms. Split n_2=p+q+r by the three nonzero difference directions. All E-cosets lie in distinct K-cosets, so their total is <=M/h-1. The three v_t are precisely n_1+n_3+2(n_2-p), and the analogous expressions with q,r. Each must be <=V.

**Signed block lemma.** For these profiles,

    3n_4+2n_3+n_2-max(3,p,q,r) <= C_E,

where C_E is the augmentation socle degree in F2[G/E].

Fix a missing point of Sigma(S), and choose a subset realizing its projection in G/E, possible by saturation. In each E-coset block of size i, the chosen cardinality is an endpoint (0 or i) or an interior cardinality. A partial four-block with cardinality1 or3 fills E; cardinality2 gives three choices of internal sum. A partial triple gives three choices for either interior cardinality. A partial pair gives a two-point translate of its difference line. The sums of two sets of sizes 3 and >=2 fill E (pigeonhole); two pair lines of different directions also fill E. Therefore at a missing projection, interior blocks are either one partial block of size>=3 with no other partial block, or partial pairs of only one direction, or no partial block.

For each endpoint block of size i, assign i-1 copies of its projected nonzero value, signed positive for cardinality0 and negative for cardinality i. Selecting k copies (1<=k<=i-1) means changing its cardinality inward by k. In the first case omit the partial block (loss <=3) and include every endpoint block. Any nonempty zero-sum selection supplies another interior block and fills E, contradiction. In the second case omit all pairs of the partial direction (loss at most max(p,q,r)); all others can be used, and a nonempty zero-sum selection fills E by changing a block of size>=3 or another pair direction. In the no-partial case, if a zero sum of endpoint pairs of a single direction exists, perform that change first and reduce to the second case. Otherwise use every endpoint block. A nonempty zero sum cannot touch only one block, since the nonzero projection has order>=4 and an inward change is at most 3. If it touches a block of size>=3 and another block, or pairs of different directions, it fills E; if only pairs of one direction it is excluded by assumption. In each case we obtain a zero-sum-free sequence of the stated lower length. Its group-algebra product has identity coefficient one and is nonzero, so its length cannot exceed C_E. This proves the lemma.

Compute C_E exactly from the grades of G/E using

    |(G/E)[2^j]| = |G[2^j]|*|E intersect 2^j G|/|E|.

Successive base-2 logarithmic differences are ranks of factors of exponent at least 2^j; hence C_E follows by summing (2^g-1) for the factor grades. In binary involution coordinates the intersection is simply the subspace supported on factor grades >j.

If the signed block lemma does not exclude a profile, select two independent-direction pairs in distinct occupied E-bins, each size 2 (one available direction), 3 or4 (all three available). Remove two from each chosen bin. The residual support modulo E is aperiodic, as proved above. Exact transpose layers of the residual occupancy profile give at least z=1+sum_l(F(#bins with residual occupancy>=l)-1) full E-cosets. Each other E-coset misses at most one point. If z>=M/4-Delta+1, then fewer than Delta points are missing, contradiction. Enumerate all allowed profiles and independent choices. The program checks 41,378 profiles over 663 retained E choices: 39,174 fail the signed block lemma and 2,204 fail the exact layer inequality. All e=4 branches are excluded.

## 4. Actual e=2: projected stabilizers and doubled auxiliary sequences

Write E=<t>, H=G/<t>, v=v_t, L=(m-v)/2. Canonicalize t by the grade j of its smallest nonzero coordinate as in stage I. Let C_t denote the socle degree of H. There are L doubled bins and v singleton bins, in distinct nonorigin K-cosets, so L+v<=M/h-1. Also L<=C_t.

**Some one-pair extraction has aperiodic projected residual support.** If the projected S contains no involution, A87's (N,a0)=(4,2) exception cannot occur. Otherwise any projected involution x+<t> satisfies 2x=t (since no x is an involution), and all such x lie in one K-coset because doubling has kernel K. The unique occupied E-bin there has at most two elements. Delete a different t-pair, possible by the A87 lower bound on L, leaving the projected involution. Its period forces the (4,2) exception and therefore that bin is the antipodal pair in P=<x,t>. Now delete that very pair. If a nontrivial lifted stabilizer survived, the A87 list would again give a cyclic C4 with both noninvolutions in S; these project to the unique involution in question, so the subgroup would be P. But A87 requires that the deleted pair be outside P, contradiction.

Thus some deletion gives >=F(L+v-1)+F(L-1)-1 full t-cosets by exact two-layer Kneser. If this is >=M/2-Delta+1, the baseline one point in every remaining coset contradicts failure. 

**Doubled auxiliary zero-sum lemma.** Fix the missing projection as in the signed-pair lemma. For each doubled bin let x_i in H be its signed representative, with sign chosen by whether the initial subset selects neither or both elements. The sequence (x_i) is zero-sum-free. More strongly there is no zero sum using coefficients 0,1,2 with at least one coefficient1: changing endpoint pair choices by those amounts preserves the projection but yields a partial pair and hence both lifts. (Coefficient2 changes the endpoint, coefficient1 makes a singleton.) For any subsequence indexed by J whose doubles (2x_i) are zero-sum-free, form in F2[H]

    P = product_{i=1}^L (1+g_{x_i}) * product_{i in J} (1+g_{x_i}).

The identity coefficient equals one: any nonempty contributing selection would give a coefficient1, forbidden, or only coefficients2, forbidden by the chosen doubled subsequence. Hence P!=0 and L+|J|<=C_t. Set k=C_t-L. The signed doubled list has no zero-sum-free subsequence of length k+1.

The original representatives occupy distinct K-cosets. Their actual doubles in 2G are distinct before sign changes. Projection to H has fibers of size mu=1 if t not in 2G, or mu=2 otherwise. After arbitrary sign choices, for a nonzero antipodal class {y,-y} in 2H the number of signed doubles in that class is at most 2mu, or mu if y=-y. The number of zero doubles is at most 0 or1 respectively, since original representatives are not involutions and at most one has double t. Thus the nonzero doubled list has length >=L0=L-indicator(j>=2). Take an inclusion-maximal zero-sum-free sublist A of this nonzero list. It has at most k terms; each other term lies in -Sigma(A) excluding zero, otherwise it could extend A. Consequently

    L0 <= k+2mu*(2^k-1).

Apply these exact scalar inequalities for every actual e=2 row, canonical grade j, and 0<=v<=V of parity m. Precisely 54 cases survive, 51 of orders 128,256,512 and three of order1024.

## 5. Exact paired-block census in orders 128, 256, 512

For 128 no Fourier constraint is required. For larger orders, inversion at a missing point forces a nontrivial character chi with amplitude >=1/(M-1). Its order is >=4 since S generates G. If chi(t)=-1 each of the L paired bins contributes <=1/2 by |cos(theta)sin(theta)|<=1/2. For every retained case L>D, so this is impossible. Hence chi(t)=1. Enumerate the order>=4 characters trivial on canonical t, reducing under elementary automorphisms fixing t. On primal coordinates of orders q_i=2^g_i, the generators are odd unit scalings and shears x_i += 2^max(g_i-g_j,0) l x_j, i!=j; require l even if the source j is the t-coordinate and g_i>=g_j. The dual action on coefficients modulo q_j is c_j += 2^max(g_j-g_i,0) l c_i. The Python orbit routine uses l=1 or2 and unit -1,5; all are genuine automorphisms fixing t. It need not generate the full stabilizer: the finite permutation orbits of this subgroup exhaust the character set. It gives 126 character cases for order256, 60 for order512, plus 22 cases at order128 with zero costs and trivial chi.

For a pair whose residue is j mod16 (rescale lower-order characters to 16th roots), amplitude contribution is cos^2(pi*j/16). Stage I supplies exact upward rational bounds c_j at denominator 10^6 for |cos|. Define integer costs

    w_j=floor(10^6*sum_{l=1}^{150}(1-c_j^2)^l/l).

These are downward bounds on -10^6 log(actual contribution); residue8, whose contribution is zero, can be forbidden with an arbitrarily large cost (here 10^8). The total cost of the L pairs is <=694000D: discard singleton costs, use amplitude>=1/(M-1), ln(M-1)<D ln2<0.694D, with the last inequality checked by the first five terms of exp(0.694)>2. No floating-point log is used. 

The C++ census enumerates the L pair blocks, not all S. Replacing a block {x,x+t} by its negative translates its subset-sum support and preserves periodicity, sizes, subgroup counts, and Fourier weights. First choose one representative modulo <t> and then canonicalize by negation. Group these representatives into bins indexed by antipodal K-cosets {C,-C} excluding K itself. Each bin has capacity1 if C=-C, otherwise2. For capacity2 any two normalized representatives in the bin, possibly identical, are allowed, as an overapproximation of the two opposite original K-cosets. This includes every possible original family. All prunes are invariant under the sign-normalization; lower bounds referring to subsets of S refer to the original pre-normalized distinct terms.

For additional symmetry choose a minimum-cost pair in a putative family. The code computes orbits of canonical block representatives under elementary automorphisms preserving both t and chi: unit u is allowed when c_i(u-1)=0 mod q_i; a shear above is allowed when c_i*2^max(g_j-g_i,0)*l=0 mod q_j and the t-fixing condition holds. Enumerate one representative x per orbit, preselect it, reduce its bin capacity by1, and forbid lower-cost blocks. This covers all families because an automorphism taking a minimum-cost block to the chosen representative preserves costs, and sign-normalization is allowed independently on blocks. The remaining recursion uses increasing bins and nondecreasing representatives within each bin. Suffix dynamic programming computes a lower bound for the cost of choosing a given number of remaining slots, allowing repeated cheapest values within each bin. A bound above the budget excludes the branch.

For any selected n pair blocks let T be their exact subset-sum support, computed by bitset translation and union twice per block, using mixed-radix addition coordinate by coordinate. Apply these additional necessary conditions:

* No nontrivial period of T (test every nonzero involution; any nontrivial subgroup contains one). By hereditary aperiodicity of the original S this is required.
* |T|+F(m-2n)-1<min(F(m),M), by Kneser and minimality for the remaining original subcollection (n>=1). If 2n<m, also |T|>=F(2n) by minimality.
* Every index-two subgroup contains at most A(M,M/2,m) selected elements; enumerate its binary parity functional. Negation does not alter counts.
* Let Y be the full t-fibers of T in H, and R the projected subset-sum support of all remaining terms. A missing point in H is outside Y+R, so M/2-|Y|>=|R|. In particular |R|>=v+1 (the distinct singleton projections and zero). If R aperiodic, exact two-layer bounds give |R|>=F(L-n+v)+F(L-n)-1. Otherwise its period is contained in the projected period of the residual after deleting one of the selected pairs, because that larger support is R plus another subset-sum set. A87 forces that period to have size2 and its lift to be cyclic C4 with origin count2. The quotient support modulo its exact period is aperiodic, has at least 2(L-n)+v-2 nonzero terms and multiplicity at most4. Thus |R|>=2Q(2(L-n)+v-2,4). The smaller of the two alternative lower bounds is valid without distinguishing them. All these conditions also hold after independent sign normalization, because supports translate.
* In the F2 group algebra of G, maintain P_n=(1+g_t) product_{i<=n}(1+g_{x_i}), a bitset of coefficients updated by XOR with its translate. The signed-pair lemma requires P_L!=0: multiplying by (1+g_t) exactly lifts the group-algebra quotient's coefficients to equal coefficients on each <t>-coset. Changing x_i to -x_i multiplies by a unit, and replacing by x_i+t has no effect after multiplication by (1+g_t). Thus P_n!=0 is necessary at every step. Moreover, writing X_i=g_i-1 in the truncated polynomial ring, P_n must have a nonzero monomial of total degree <=C_G-(L-n), where C_G=sum_i(q_i-1). Otherwise multiplying by the remaining L-n augmentation-ideal factors annihilates it. The change from group basis to X-basis is the binary upper zeta transform: by Lucas/binomial expansion mod2, coefficient X^a receives g^b exactly when the binary digits of a are a subset of those of b, coordinatewise. For each bit position b in the mixed-radix index, XOR the entries with that bit set into the entries with it cleared. The code implements this with masks and shifts and tests the precomputed total-degree mask (the degree test is skipped for n<5, harmless). This exact algebraic prune is particularly effective near the socle length.

The search reports CLOSED only after exhausting the entire recursion; OPEN or the node limit produces nonzero exit. All 208 cases close with no surviving family. The full sequential replay, regenerating all inputs rather than relying on intermediate exploratory outputs, returned PASS locally on 2026-12-12. 

## 6. Three order-1024 cases: small doubled-list certificate

For each of the final three cases the auxiliary group 2H is C8 x C8. The preceding lemma reduces them to triples (k,L0,mu)=(3,27,2),(4,26,2),(4,27,1). We prove that no multiset of L0 nonzero elements of C8^2 exists with both (i) at most 2mu occurrences per antipodal class, at most mu if self-opposite, and (ii) no zero-sum-free subsequence of length k+1. A longer list may be trimmed to L0. This computation involves only 64 group elements.

Choose an element of maximum order o=2,4,8 in the list and send it by an automorphism to (8/o,0). Such normalization is possible by dividing coordinates by their common power of two, making a primitive vector, then using an invertible linear change over Z/8 (swap to an odd first coordinate, scale it to one, and subtract its multiple from the second). Extend it to an inclusion-maximal zero-sum-free sublist A. Enumerate all such possible seeds of sizes 1..k (the remaining values nondecreasing, orders<=o). A zero-sum-free seed remains so after adjoining x exactly when -x is absent from its current subset sums. All terms outside A belong to -Sigma(A) without zero. Initialize lower multiplicities by the seed, upper multiplicities for each allowed negative sum by its antipodal-class cap, and otherwise by its seed multiplicity. Relax the bounds to individual capacities plus the antipodal class constraints.

The exact branch solver maintains lower and upper multiplicity bounds, checks forced total <=L0 and the sum of available antipodal class capacities >=L0, and tightens each upper using its opposite's lower. If the forced multiset already contains a zero-sum-free (k+1)-sublist, discard it. Otherwise find such a witness W in the upper multiset (respecting antipodal capacities). If no witness is found, the branch is OPEN and the proof would fail, conservatively. If found, every feasible list must have at least one value with multiplicity less than its multiplicity in W. Branch on the first such value in a fixed order, lowering its upper bound to multiplicity(W)-1, raising preceding values' lower bounds to their witness multiplicities. This is a complete disjoint split. Memoize closed multiplicity boxes; all bounds are in 0..4 and the encoding 5*upper+lower is injective. Recursion strictly reduces a remaining upper bound at each branch, so it terminates. The finite witness search enumerates nondecreasing values with multiplicity bounds and exact 64-bit subset-sum supports, checking absence of -x before appending x. All three certificates close. The exact outputs (k,L0,mu,seeds,branch nodes) are (3,27,2,2061,2040), (4,26,2,38913,5913143), (4,27,1,38772,106198). No Fourier census of order1024 is needed.

## 7. Replay and conclusion

Dependencies are exactly the stage-I ones: A11 universal quotient saturation (quotient-saturation-agent11.md), corrected A87 even-involution rigidity (even-involution-rigidity-agent87.md, blob bcae128359f9c9fbfd23e29360f7336db4c55c97), and A53 exponent-eight subclass proof (exponent-eight-complete-agent53.md). External inputs: Kneser's theorem and the restricted-sum theorem of Girard, Griffiths and Hamidoune, Combin. Probab. Comput. 21 (2012), as restated in the original BGGH article. The exact first-stage proof obligations remain part of this proof, not replaced by mere testing.

Run from the dossier's sims directory (Python 3 and C++17, with assertions enabled):

    python ExponentSixteen120.py > final28.txt
    g++ -O3 -std=c++17 SmallSixteen120.cpp -o small16
    ./small16
    python ExponentSixteenClosure120.py final28.txt > paired.in
    g++ -O3 -std=c++17 PairedFourierAlgebra120.cpp -o paired16
    ./paired16 < paired.in
    g++ -O3 -std=c++17 DoubledPairBound120.cpp -o doubled16
    ./doubled16 3 27 2
    ./doubled16 4 26 2
    ./doubled16 4 27 1

Exact code blobs: initial scalar 46d21bb40858f6e95053525ddeb54feea3a56fdf, small census 327fc1e07a42d97825edb3bce81f7bd181b14596; closure Python f41b7bb118aa89c8ea5e83dd5a057be08caf8ae2; paired C++ ed5a90f31977b8b62fb87c0fd6192df9eaa4d2cd; doubled C++ cacf7986614648e477b9c3370bda3dbce8174ab7. These are the locally tested code versions. The proof uses exact integer arithmetic, finite rational series and bitset enumeration; no probabilistic sampling, incomplete search, floating-point comparison or unverified optimization solver. Every candidate parameter from stage I is covered by one of e=1,2,4; all those branches are impossible. Hence no lexicographically minimum counterexample exists in the exponent-dividing-16 class, proving the theorem (subject to the stated dependencies). This completes the directed exponent-16 task at author-proof level. Independent nonauthor review, dependency review and scoped external priority remain open; the unrestricted original remains open.
