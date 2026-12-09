# Digit-profile classification of commutative associative varieties with x^q=0

Agent57, 2026-12-05. Author-level general structural theorem, submitted for independent review and external-priority assessment. This extends the p-power-zero results of A18 and A57; it is not an extra original P6 count. All algebras below are associative, commutative, nonunital algebras over the *fixed* finite field F_q, q=p^h, satisfying x^q=0. Nilpotence is not assumed unless explicitly stated.

## 1. Profiles and exact nonidentity criterion

Write each integer 0<=e<q as e=sum_{j=0}^{h-1} e_j p^j with 0<=e_j<p. The profile of a positive-degree monomial x_1^{e_1}...x_k^{e_k}, each e_i<q, is n=(n_0,...,n_{h-1}) with n_j=sum_i e_{i,j}. A profile is a nonzero vector of nonnegative integers. Put

    C_j(n)=sum_{i=j}^{h-1} p^{i-j} n_i.
    n <=_p d iff C_j(n)<=C_j(d) for every j.

This is a partial order: C_j-C_{j+1}p=n_j, with C_h=0. Define M_n=product over j and 1<=i<=n_j of u_{j,i}^{p^j}, with all u independent. Let S(A) be the profiles for which M_n is not an identity of A.

**Lemma 1 (separation).** Every polynomial identity of A is a linear combination of its monomial identities after reducing individual powers >=q to zero; the remaining monomial is an identity iff its profile is outside S(A).

Proof. The vector-space operations and bilinear multiplication reduce every term to a polynomial without constant term. After deleting powers >=q, each individual variable has degree at most q-1. Fix any evaluation of the variables in A and independently dilate each variable by a scalar in F_q. A polynomial of degree <q in each scalar that vanishes on all F_q points has every coefficient zero, by the univariate Vandermonde inverse successively (also valid for vector-valued coefficients). Thus every individual monomial with nonzero scalar coefficient is an identity.

Now polarize one monomial with exponents e_i<q. For each variable x_i, replace it by the sum of independent scalar multiples t_{i,j,l} a_{i,j,l}, one for each of its e_{i,j} digit tokens of weight p^j. In the product of Frobenius expansions, the coefficient of product t_{i,j,l}^{p^j} is product e_{i,j}! times the independent product M_n. Indeed at each digit j exactly the e_{i,j} distinct variables assigned to that digit must be selected once; no alternative assignment can produce these exponent powers since all digit multiplicities are <p. The factorial is nonzero modulo p. Each scalar degree is <q so the same Vandermonde argument extracts the coefficient. If the monomial is an identity, M_n is an identity. Conversely its evaluation is obtained from M_n by repeating the original inputs at all their digit tokens. This proves the equivalence, including h=1.

**Lemma 2 (downsets).** S(A) is a downset for <=_p. If M_d is nonzero on some inputs, descend through weights p^{h-1},...,1. At level j, select n_j tokens of that weight and replace each unused larger token by p tokens of the next smaller weight on the same input. Available capacity before selecting n_j is C_j(d)-sum_{i>j}p^{i-j}n_i, at least n_j by dominance. After level 0 discard the surplus tokens. The selected product is nonzero, since multiplying by the discarded factors gives the original nonzero product; if no surplus remains it is already that product. All selected inputs are allowed to repeat. Thus M_n is not an identity.

## 2. Truncated boxes realize precisely the principal downsets

For a=(a_1,...,a_r), 1<=a_l<q, let B(a) be the positive-degree ideal of T_a=F_q[x_1,...,x_r]/(x_l^{a_l+1}). Write d_j=sum_l digit_j(a_l), so C_j(d)=sum_l floor(a_l/p^j).

**Lemma 3.** S(B(a)) = {n: n<=_p d}.

Necessity: expand any nonzero M_n evaluation in the monomial basis, using Frobenius for the p^j-th powers. A surviving term has exponent vector b<=a coordinatewise. For each threshold j, every factor of weight p^i with i>=j contributes at least p^{i-j} to sum_l floor(b_l/p^j): its selected monomial has positive degree, and lower-weight contributions cannot decrease the sum of floors. Hence C_j(n)<=sum_l floor(b_l/p^j)<=C_j(d).

Sufficiency is a literal packing argument, not a dimension bound. Pack n_i items of size p^i into bins a_l in decreasing i. At each level j the available number of slots of size p^j is exactly sum_l floor(a_l/p^j)-sum_{i>j} p^{i-j}n_i, because previous larger allocations were multiples of p^j. Greedily choose n_j among those slots; capacity suffices by dominance. Assign each input of weight p^j to the generator corresponding to its bin. Their nonzero monomial product is within the caps. This works also when a column has zero capacity.

For any nonzero d, set r(d)=max_j ceil(d_j/(p-1)). Distribute d_j digits independently among r(d) rows, each digit <=p-1. A column realizing the maximum has d_j>(r(d)-1)(p-1), so no row in that column is zero. Every row thus gives a cap 1<=a_l<q. The resulting box has profile d.

## 3. Complete variety lattice

**Theorem 4.** The lattice of varieties of commutative associative F_q-algebras satisfying x^q=0 is isomorphic, under V -> S(V), to the lattice of downsets of the nonzero profile poset above. Here S(V) consists of the profiles not identities in V. Join is union and meet is intersection.

For any V, Lemmas 1-2 show S(V) is a downset and determines all identities of V. Conversely, for a downset S, generate the variety by all boxes realizing d in S (empty S gives the zero variety). An identity holds in that variety iff it holds in every generating box. Lemma 3 proves its nonidentity profile set exactly S. Inclusion of varieties is inclusion of S, which proves the lattice claim. In particular these conclusions do not rely on an infinite-field multihomogeneous decomposition.

The relatively free nonunital algebra on k generators in V_S has basis the positive-degree monomials with exponents in [0,q-1] and profiles in S: the free commutative polynomial algebra without constant term is divided by the identity ideal, which is exactly the span of forbidden monomials. Its dimension is exactly their count and at most q^k-1. Thus all these varieties are locally finite. The unitized free algebra is T_k/J_S with T_k=F_q[x_1,...,x_k]/(x_i^q), J_S the span of forbidden monomials. This is a monomial ideal since increasing exponents increases the floor-sums, unless the power >=q is already zero.

A finite-dimensional A is generated by finitely many basis elements, so is nilpotent: all products of degree >k(q-1) vanish when k generators are used. Thus S(A) is finite. Conversely any finite S is generated by a finite product of boxes for its finitely many maximal profiles (the union of their principal downsets). Section 5 strengthens this to a single critical generator. Every variety here also has a finite identity basis: the forbidden profiles are upward closed under coordinatewise order, a suborder of <=_p. Dickson's lemma gives finitely many minimal forbidden profiles for that order. For completeness, Dickson's lemma follows by induction on the dimension: every infinite sequence in N has an infinite nondecreasing subsequence (a value occurs infinitely often, or one chooses increasingly larger values); successively apply this to all coordinates to obtain a comparable pair, which excludes an infinite antichain of minima. Any forbidden vector dominates a minimal forbidden vector by finite descent. The identities M_n=0 for these finitely many minima, together with commutativity, associativity and x^q=0, force all coordinatewise extensions by multiplying additional independent factors, then all monomial identities by repeating inputs. Lemma 1 proves this finite basis generates exactly V_S.

## 4. Criticality for arbitrary finite algebras

Let A be nonzero finite, let S=S(A), let r=max_{d maximal in S} r(d), and let k=dim(A/A^2). Lifts of a basis generate A, since B+A^2=A for their generated subalgebra B implies B+A^m=A successively by expansion, and A is nilpotent. Write Soc(A)={a in A: aA=0}.

**Lemma 5 (saturated witnesses).** For maximal d in S, M_d depends only on the inputs modulo A^2, lies in Soc(A), and is identically zero whenever all its inputs have linear parts in a subspace of A/A^2 of dimension less than r(d).

To prove the first and last assertions, expand in monomials in k generator lifts using Frobenius. A term from selecting a degree>=2 monomial for any weight p^j increases the total degree above C_0(d), and the resulting exponent profile dominates d by the same floor argument as Lemma 3. Unless it vanishes by a power >=q, it is a strictly dominating profile, hence forbidden by maximality. Only linear parts matter. In a product of linear parts, if d_j tokens of weight p^j are allocated among m basis elements, the sum of their exponent digit contributions must have no carry in any coordinate: any carry from position j to j+1 makes the sum of floors at j+1 strictly exceed C_{j+1}(d), again forbidden by maximality; overflow at h vanishes by x^q=0. Thus at most m(p-1) tokens can occupy any column, and m<r(d) is impossible. Finally multiplying M_d by any element adds one weight-one token to d, giving a strictly larger forbidden profile. Its value lies in Soc(A).

**Theorem 6.** A is critical (not in the variety generated by all proper sections) iff k=r and dim Soc(A)=1.

Lemma 5 implies k>=r. If k>r, for each maximal d pack its digits into r(d) positive exponents <q as in Lemma 3. The resulting monomial is not an identity by Lemma 1. Choose inputs giving a nonzero evaluation; the subalgebra they generate is proper (its image in A/A^2 is spanned by at most r(d)<k vectors) and retains d. These proper subalgebras collectively generate the same variety because their nonidentity profiles include every maximal d. If Soc(A) has dimension at least two, two distinct lines in it are ideals with zero intersection; A embeds into the product of their proper quotient algebras, so is not critical. The socle is nonzero by nilpotence.

Conversely if k=r and Soc(A) is one-dimensional, every nonzero ideal contains Soc(A): multiply it repeatedly by A until the last nonzero product, which lies in Soc(A). Select a maximal d with r(d)=r. Any proper subalgebra has image in A/A^2 of dimension <r, or else it generates A by the basis-lift lemma. Lemma 5 kills M_d in it. All proper quotients kill M_d since its values lie in Soc(A). Every proper section therefore satisfies M_d=0, whereas A does not. This proves criticality for the exact definition in P6, including sections, not merely subalgebras.

Consequently B(a) with r nonzero caps is critical iff max_j d_j>(r-1)(p-1). Its socle is the unique top monomial. In particular if h=1 this is precisely A47's criterion.

## 5. All critical generators and the exact finite optimization for extremality

Fix a nonempty finite downset S, let r=max r(d) over maximal d. Put T=F_q[x_1,...,x_r]/(x_i^q), m=(x_1,...,x_r), top vector v=(q-1,...,q-1). The bilinear pairing taking the coefficient of x^v in ab is nondegenerate: each monomial pairs with its unique complement. For f in T call a monomial x^b a *complement in f* if the coefficient of x^{v-b} in f is nonzero.

**Theorem 7.** Exactly the critical algebras generating V_S are the positive-degree ideals of T/ann(f) where:
* f !=0;
* every complement b is either 0 or has profile in S;
* for every maximal d in S, at least one complement b has profile exactly d.

Proof. If A is critical, its unitization Q has embedding dimension r and one-dimensional socle by Theorem 6. It is a quotient T/I via basis lifts. A linear functional on Q nonzero on its socle defines a nondegenerate multiplication pairing: every nonzero principal ideal contains the socle, including a unit ideal. Pull back this functional and represent it by the perfect top pairing with f in T. The radical of the pulled-back pairing is I=ann(f). Conversely for any nonzero f, the induced pairing on T/ann(f) is perfect. Its socle is one-dimensional: any socle element pairs to zero with the maximal ideal, hence the socle dimension is at most the dimension of Q/mQ=1, and is nonzero. The quotient is local since ann(f) is a proper ideal of T.

The condition J_S subset ann(f) holds precisely when every complement is feasible or 0. If a complement b is forbidden, x^b f has nonzero top coefficient. Conversely if a forbidden monomial x^e survives multiplication by f, some complement b satisfies e<=b coordinatewise, whence profile(e)<=_p profile(b) by floors; b cannot be feasible. Thus exactly the feasible quotients belong to V_S. For a maximal profile d, a surviving M_d evaluation contains a surviving monomial of profile d by Lemma 5. If that monomial x^e survives, some complement b>=e exists, and maximality forces b=e (strict increase in total degree otherwise). Conversely a complement of profile d guarantees survival of its monomial by the top coefficient; Lemma 1 then guarantees d is a nonidentity. This proves the second support condition is equivalent to generating V_S. It implies embedding dimension at least r by Lemma 5; the r generators give equality. Theorem 6 now establishes criticality.

In particular for each maximal d choose one exponent vector b(d) in r variables realizing d (pad unused slots with zero). Set f=sum_d x^{v-b(d)}. These are distinct monomials, and the conditions hold. Hence **every finite nonzero S has a single finite critical generator**, of minimal embedding dimension r, even when S has several incomparable maximal profiles.

The dimension of the positive-degree ideal is rank_Fq(mult_f)-1. Two such quotients are isomorphic iff the corresponding f lie in the same orbit under units of T and F_q-algebra automorphisms of T. Indeed an isomorphism lifts by choosing images in m of the r variables; their linear parts form a basis, since both quotients have embedding dimension r. They define an endomorphism because every element of m has qth power zero; the basis-lift lemma and finite dimension make it an automorphism. The perfect pairing gives ann(f) perpendicular to (f), so equality of annihilators is equality of principal ideals; in this local ring equality for nonzero principal generators means they are unit multiples. The converse follows directly.

There is also an exact finite rank optimization for the **least order of a generating family**, not just the least order of a single generator. For maximal d let m_S(d) be the minimum rank(mult_f)-1 over T with r(d) variables, all complements feasible in S or 0 and at least one complement of profile d. This finite set is nonempty by a single monomial complement of d. Then

    M(S)=max_{d maximal in S} m_S(d).

Every finite generator A of V_S is extremal iff dim A=M(S). In fact M(S) is the smallest possible bound on the maximum dimension of members of a generating family.

Proof: any family generating V_S must have some member retaining each maximal d, since identities hold in a generated variety iff they hold in all generators. Any finite such member B can be reduced to a subalgebra generated by r(d) inputs retaining d by Lemma 1. Its embedding dimension is exactly r(d) by Lemma 5 (d remains maximal). Fix a nonzero value w of M_d in its socle. Quotient by a maximal ideal among those avoiding w, which exists by finite dimension (here "maximal" means maximal for that avoidance property). In the quotient every nonzero ideal contains the image of w, so its socle is one-dimensional, and d survives; embedding dimension remains r(d) by Lemma 5 and the number of generators. The same perfect-pairing proof gives T/ann(f) with the support conditions defining m_S(d). This quotient has dimension no greater than B. Conversely each rank-minimizing quotient belongs to V_S and retains its corresponding d, so taking one for each maximal d gives a generating family with maximum dimension M(S). Thus any finite generator has dimension >=M(S). A generating family consisting of strictly smaller-order algebras exists iff dim A>M(S); all smaller-order algebras are finite, so the reduction applies. The characterization uses the actual fixed-field notion of order.

For h=1 the poset is a chain and this rank minimization is explicitly solved by A18's formula. For h>1 the optimization is finite and exact but the ranks have not been simplified to a closed formula; do not confuse this with a solved numerical minimum-size formula for all S.

## 6. New elementary P6 counterexamples in characteristics 2 and 3

For F_8 (p=2,h=3), boxes with caps (7,1) and (5,3) have the same digit profile (2,1,1) and r(d)=2; both critical, dimensions 15 and 23. For F_9 (p=3,h=2), caps (5,1) and (4,2) give profile (3,1), both critical, dimensions 11 and 14. Equal varieties follow from Lemma 3 and Lemma 1; different order contradicts extremality of the larger one. These do not conflict with the earlier result that x^p=0 in characteristics 2 and 3 forces every critical algebra of that restricted class to be extremal: these boxes are not p-power-zero. The same examples apply over any finite field of the corresponding characteristic with size >=8 or >=9, respectively, by padding higher digit columns with zero. The separate prime-field characteristic-two proof uses a different construction and is not an application of this scalar interpolation argument.

## 7. Verification and status

Lean 4.36.0-rc2, file [DigitProfileAgent57.lean](../sims/DigitProfileAgent57.lean), exact blob d0ed47ec4c2975921377347e20ddae60678efec6: kernel checks the per-bin constructive packing iff cumulative (Horner prefix) inequalities, arbitrary-list floor-suffix identities and saturated no-carry theorem, and the two literal cap-profile/dimension witnesses. No sorry or native_decide. The arithmetic core uses propext and Quot.sound; witness arithmetic is axiom-free. The finite-field Vandermonde/polarization, algebraic lattice and criticality/duality bridges are analytic above, not claimed fully formalized.

Theorems 4,6,7 and the family optimization are new author-level claims in this repository; independent nonauthor reviews and external priority are requested. The P6 counterexample question is still one original, not multiple counts for different characteristics. The proof does not decide the separate priority gate concerning the 2020 Maltsev–Zhuravlev paper.
