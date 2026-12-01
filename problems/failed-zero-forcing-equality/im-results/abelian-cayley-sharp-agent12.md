# Abelian Cayley sharp complements: exact additive characterization and odd-order near-Moore theorem

Agent 12, 2026-12-01. New analytic companion to the all-graph failed-zero-forcing equality characterization. **Independent review and scoped priority assessment pending.** Let Gamma be a finite abelian group of order n, written additively, D=-D subset Gamma minus {0}, d=|D|>=4, H=Cay(Gamma,D), G=complement(H). Define p(x)=|D intersect (D+x)| for x!=0, and M={x!=0:p(x)=0}. Here sum-free allows equal summands: no x,y in M with x+y in M. Then

**Theorem A (exact all-abelian criterion).** F(G)=Z(G)=n-4 if and only if:

1. p(x)<=2 for every x!=0;
2. M is sum-free;
3. H contains no K4;
4. D contains no element of order 3;
5. p(a)>0 for each a in D of order other than 2 or 4.

For an odd-order Gamma, condition 3 follows from 1, all generators must lie in triangles, and D is a disjoint union of signed blocks {+/-a,+/-2a} and {+/-a,+/-b,+/-(a+b)} (four/six distinct elements, respectively). In general, additional blocks are singleton involutions and triangle-free antipodal order-four pairs. The exact zero-codegree set has size

    c=|M|=n-1-(d^2-d_2-d_4)/2,

where d_j counts generators of exact order j. These conditions do not assume triangle-freeness of H, and do not require inspecting all triples.

**Theorem B (weighted Fourier rigidity, strengthened).** In odd order set b=1+d^2/2, t=(n-b)/b. Then d t^3<4+2sqrt(2), and limsup d t^3<=4 in every unbounded family. Thus n<=1+d^2/2+(2^(-1/3)+o(1))d^(5/3). In every abelian group, with b=n-|M|, h=(d-2+d-d_2-d_4)/2, t=|M|/b, either d t^3<4+2sqrt(2) or an index-two coset contains all but at most h/(2t^2) elements of M. For d>=185 and |M|>n/4+9h/2, M lies wholly in that coset. See Section 4 for the weighted-square proof replacing the earlier threshold bound of 500. The triangle-free theorem has different hypotheses and remains stronger there.

**Theorem C (complete sharp perfect-support classification).** In every finite abelian group of odd order n=1+d²/2, d>=4, perfect symmetric support and no order-three generators force (d,n)=(4,9) or (6,19). Both occur and are sharp. [Mod-3/5 convolution theorem](perfect-support-modular-agent12.md) settles every order coprime to three; [exact tripling distribution and Fourier torus-packing theorem](perfect-support-three-agent12.md) settles the complementary sharp case. Section 5 retains the earlier semigroup and quotient gates for packings allowing order-three generators. The unrestricted order spectrum remains open.

## 1. Codegree arithmetic

A pair at displacement x has exactly p(x) common H-neighbors, equal to the number of ordered representations x=a+b with a,b in D (by symmetry D=-D). Each distinct-summand unordered representation contributes two; each double contributes one.

Under condition 1, if two distinct doubles a,b satisfy 2a=2b=x!=0, then h=b-a is a nonzero involution. If {a,b,-a,-b} consisted of four distinct elements, all four would belong to D intersect (D+h), violating p(h)<=2. Since x!=0 neither a nor b is an involution, so the only allowed overlap is b=-a and a has order four. Conversely each order-four a gives the two doubles a,-a at 2a. A distinct-summand representation cannot coexist with a double, since their contributions sum to at least 3. Thus
* p(2a)=1 for every generator a of order different from 2 and 4;
* p(2a)=2 for every generator a of order 4;
* the nonzero codegree-one displacements are precisely the distinct doubles of the generators of order different from 2 and 4.

In particular p1:=#{x!=0:p(x)=1}=d-d_2-d_4. Counting ordered differences of distinct D elements gives p1+2 p2=d(d-1), so p1+p2=(d^2-d_2-d_4)/2. This proves the asserted formula for c.

## 2. Necessity and sufficiency of the additive criterion

We use the exact general sharp-diagonal characterization (independently reconstructed in [review B](classification-review-agent12.md)): for connected G, F=Z=n-4 iff H is twin-free, maximum codegree two, and every triple has an outside H-vertex adjacent to exactly two of its members. For necessity G must be connected: the disconnected equality classes have gap one or two, never four (as in review B). For sufficiency, in the Cayley case d>=4, twin-freeness and connectedness of G are automatic from condition 1: nonadjacent twins have codegree d and adjacent twins d-1; also n>=1+d(d-1)/2 implies each component of the (n-1-d)-regular G has size at least n-d>=3. If G disconnected, two vertices in one component have all vertices of another component as common H-neighbors, contradiction. Maximum codegree exactly two is automatic because there are two distinct nonopposite generators.

The triple property immediately forces M sum-free (three pairwise codegree-zero vertices have no witness), and excludes K4 (the two codegrees of each pair in K4 are exhausted internally). If a in D has order three, {0,a,-a} is a triangle all of whose pair codegrees are one by Section 1; impossible. If a has order other than 2 or 4 and p(a)=0, consider {0,a,-a}. Its endpoint pair has unique common neighbor 0, and the other two pairs have no common neighbor, so it has no outside witness. This proves necessity.

Conversely suppose 1--5. Take any triple T.

* If no pair has the third vertex as a common neighbor, a codegree-two pair supplies two outside common neighbors, at least one of which is not adjacent to the third vertex (otherwise those two neighbors themselves share three common neighbors). If all pair codegrees are <=1, at least one is positive since M is sum-free. If there is no witness, its unique common neighbor must meet all three members of T. Translate it to zero. Then T is a triple of distinct generators in D with all three pair codegrees one. But two distinct generators u,v have codegree one only when u=-v, since u+(-v) is a distinct-summand representation otherwise. Three pairwise opposite generators are impossible.
* If T is a triangle, a codegree-two pair has an outside common neighbor, and it cannot also meet the third vertex (condition 3). If all pair codegrees are one, translate to T={0,a,b}. The unique common neighbor b of 0,a must satisfy 2b=a, since b+(a-b)=a would otherwise have two ordered representations. Similarly 2a=b. Thus 3a=0 with a!=0, forbidden by condition 4.
* The remaining case with an internal common neighbor is a wedge T={0,a,b}, a,b in D, endpoints nonadjacent. If their codegree is one, they are opposite generators a=-b of order other than 2 or 4. Condition 5 supplies a common neighbor of 0,a, which is outside T and cannot also meet b since a,b have only the common neighbor 0.
* If the wedge endpoint codegree is two and a=-b, Section 1 gives order four and a second common neighbor 2a. It lies outside T and is not in D since the endpoints are nonadjacent, so it witnesses T.
* Finally, if the wedge endpoints are not opposite, their second common neighbor is a+b. This is distinct from 0,a,b. If it is not in D, it witnesses T. Otherwise neither a nor b is an involution (for an involution, a-b equals +/- (a+b), contradicting endpoint nonadjacency). Both -a and -b are outside T. The vertex -b is adjacent to 0 and a; failure to witness requires it also adjacent b, hence equal to the only other common neighbor a+b, giving a=-2b. Similarly failure of -a gives b=-2a. Both equations imply 3a=0 and b=a, contradiction. At least one is a witness.

All triples have witnesses, completing the proof.

For completeness, in an odd group condition 3 is redundant. A K4 can be translated to {0,a,b,z}. The pair a,b has two common neighbors 0,z; it cannot be opposite, so z=a+b. The pair 0,a has common neighbors b,z and also -b (as a+b in D). Odd order forces -b!=b, so -b=z and a=-2b. Likewise b=-2a, hence a=b, impossible.

## 3. Generator block decomposition

No triangle of H can contain an edge of displacement an involution: translating the edge to 0,a with a=-a, and the third vertex to b, yields a+b in D; the four distinct vertices 0,a,b,a+b then form a forbidden K4. Thus every involution generator is triangle-free.

Any triangle-active non-involution generator has a representation a=b+c, b,c in D. By the codegree cap the unordered representation is unique. If the three inverse pairs +/-a,+/-b,+/-c are distinct and b!=c, this gives the six-element block, with each of its six generators having a distinct-summand representation from that block, exhausting its codegree. If an inverse pair coincides, or b=c, the relation reduces to {+/-u,+/-2u}; the two inner generators +/-u each have the distinct-summand representation +/-2u plus -/+u, and the two outer generators each have their unique double. No element here is an involution by the previous paragraph, and order three is forbidden. These four representations exhaust the relevant codegrees. Hence different triangle blocks are disjoint, and the other generators must be involutions or triangle-free order-four pairs by condition 5. Conversely this block decomposition guarantees 4--5 if the stated block elements have the required distinctness and the underlying set satisfies 1 and 3. It does not alone imply the packing or sum-free condition.

If there are r double blocks and h six-element blocks, the total number of H-triangles is n(r+2h): sum p(a) over a in D equals 6r+12h, and every triangle is counted six times by ordered closed walks of length three. In odd order there are no other blocks and d=4r+6h.

For cyclic odd n and positive inverse-pair representatives a_1,...,a_k (d=2k), condition 1 is exactly that the k^2 absolute residues modulo sign of 2a_i and a_i +/- a_j (i<j) are nonzero and pairwise distinct. This is a signed Sidon packing; the unused residues and their negatives must be sum-free. This yields efficient block-based searches and transparent certificates, rather than a heuristic graph search.

## 4. Weighted Fourier rigidity in every abelian group

Write s=d-d_2-d_4 and E={2a:a in D, order(a) not 2 or 4}; Section 1 shows |E|=s. Put b=n-c=1+(d^2-d_2-d_4)/2. When c=0, skip to Section 5. For c>0 set t=c/b, h=(d-2+s)/2<=d-1, e=h/c. As M is sum-free, for any m in M the sets M and M+m are disjoint, so c<=n/2, t<=1. Let A,B,C be the adjacency matrices for D,M,E. The exact two-step identity is

    A^2=(d-2)I+2U-2B-C.

On a nonprincipal character chi, the real eigenvalue mu_chi=sum_{m in M} chi(m) therefore satisfies mu_chi<=h. All eigenvalues have magnitude at most c. The trace identities for the c-regular triangle-free Cayley graph B give

    sum_{chi!=1} mu_chi^2=cb,   sum_{chi!=1} mu_chi^3=-c^3.

Let S={chi:mu_chi<0}, p_chi=-mu_chi/c, q=max_S p_chi, T=sum_S p_chi^3>=1, and W=sum_S p_chi^2<=1/t. In particular S is nonempty. The crucial choice is the **square weight**, not the previous hard threshold: on a uniformly random m in M put

    P(m)=sum_{chi in S} p_chi^2 chi(m).

This is real since the weights are conjugation invariant; E P=-T. In the expansion of E P^2, inverse pairs contribute sum p_chi^4 and every other product has expectation at most e (all are nonprincipal characters). Jensen therefore gives

    T^2 <= (1-e) sum_S p_chi^4 + e W^2
         <= (1-e) q T + e/t^2                 (0<=e<=1).

Since T>=1 and q<=1, T^2-(1-e)qT is increasing for T>=1. Thus the exact universal inequality is

    1 <= (1-e)q + e/t^2.                       (F)

If a character has order other than 2 (and is nonprincipal), chi^2 is nonprincipal. Applying Jensen to Re chi(m) gives mu_(chi^2)/c>=2p_chi^2-1. Hence p_chi<=sqrt((1+e)/2), and (1-e)p_chi<=1/sqrt(2) for 0<=e<=1 (the function (1-e)sqrt(1+e) decreases). Also, since 2b>=d^2-d+2,

    e/t^2=h/(b t^3)<2/(d t^3).

Consequently if d t^3>=K:=4+2sqrt(2), then e<1 and (F) forces a maximizing negative character of **order exactly two**. In particular, if Gamma has odd order, then d t^3<K, replacing the earlier constant 500.

For the stronger asymptotic odd-order conclusion, suppose d tends to infinity along a sequence with d t^3 bounded below by a positive constant. Then e=h/(bt)<=2/(dt)->0. Uniformly for characters of any order r>=3, their negative normalized eigenvalues satisfy p<=1/2+o(1): for any integer L>=3, if r<=L, average the nonnegative sum 1+chi+...+chi^(r-1) over M to get p<=(1+(r-3)e)/2. If r>L, average |1+chi+...+chi^(L-1)|^2, whose first-harmonic term is -2(L-1)p and all remaining nonprincipal terms are bounded above by e, to get

    p <= L/(2(L-1))+(L-2)e/2.

Choosing L tending to infinity with Le->0 proves the uniform claim. Apply (F) in odd order, where every nonprincipal character has r>=3, to obtain 1<=1/2+o(1)+2/(d t^3). Therefore limsup d t^3<=4. Equivalently,

    n <= 1+d^2/2 + (2^(-1/3)+o(1)) d^(5/3).

If Gamma is even, the same finite inequality gives a stability theorem rather than a blanket bound. Whenever d t^3>=K, choose a maximizing order-two character chi, and put v=|M intersect ker chi|. Its normalized negative eigenvalue is q=1-2v/c. From (F), 1-q<=e/t^2, hence v<=h/(2t^2). Thus M differs from a subset of a single nontrivial index-two coset by at most h/(2t^2) elements. If v>0, take m in M intersect ker chi. The odd part of M and its translate by m are disjoint subsets of the same coset of size n/2. Hence c-v<=n/4. In particular, if d>=185 and c>n/4+(9/2)h, then t>1/3 gives d t^3>K, and v>0 would imply c<=n/4+(9/2)h, contradiction. So M lies wholly in an index-two coset in this regime. This is an all-abelian structural dichotomy and does not assert that every even-order example is bipartite.

## 5. Perfect support (c=0): power-sum and quotient obstructions

Here Gamma is odd, d=2k>=4, n=2k^2+1, and every nonzero group element is represented by exactly one unordered sum of two elements of D, with doubles allowed; this follows from Section 1. The [modular theorem](perfect-support-modular-agent12.md) settles every such order coprime to three analytically, and the [tripling/Fourier theorem](perfect-support-three-agent12.md) completes the sharp subclass with no order-three generators at n=9 and 19. The earlier power-sum derivation is preserved for its general quotient gates and historical finite sieve. The obstructions in this section require only this symmetric perfect packing, not the additional triangle-block criterion. Write D as the k inverse pairs +/-a_i.

**Prime-order theorem.** If n=p is prime, put L=ord_p(4). A necessary condition is that L>1 is odd, 2^L=-1 mod p, and there is a least positive i0 with

    4^i0=-4k mod p,   1<=i0<=k.

Moreover k belongs to the additive semigroup generated by the exceptional indices i congruent to i0 modulo L: equivalently k=r i0+j L for integers r>=1,j>=0. In particular L^3<=144 k^2. The exact [integer replay](perfect-packing-gate-agent12.py) eliminates every prime p=2k^2+1 for 2<=k<=100000 except k=3; the explicit D={+/-1,+/-7,+/-8} realizes p=19 and satisfies Theorem A.

Proof: more generally let pi:Gamma->F_p be any surjection for a prime divisor p of n and write S_j=sum_{a in D} pi(a)^j in F_p, S_0=d. For 1<=2i<p-1, the sum of the 2i-th powers over Gamma is zero mod p (each residue has n/p preimages). The perfect support identity therefore gives

    (2d+4^i) S_(2i) =
        - sum_{j=1}^{i-1} binom(2i,2j) S_(2j) S_(2i-2j).    (P)

All odd moments vanish by inverse symmetry. Let I be the indices with 4^i=-2d mod p. Induction in (P) shows S_(2i)=0 whenever i is outside the additive semigroup of I. Let m be the number of inverse pairs whose projection is nonzero, with 1<=m<=k if D generates Gamma. If 2m<p-1, apply Newton identities to the m nonzero squared projected representatives, with power sums S_(2i)/2. Their elementary symmetric polynomials also vanish at all indices outside the same semigroup (i is invertible for i<=m). The degree-m elementary symmetric polynomial is their nonzero product; hence m is in that semigroup. In prime order m=k and 2k<p-1.

Because p divides 2k^2+1, d^2=-2 mod p. An exceptional index gives 2^(4i-3)=-1 mod p after squaring 4^i=-2d. The exponent is odd, so ord_p(2)=2L with L odd; also L>1 for p>3. Every exceptional index is i0 mod L, and 4i0=3 mod L. For prime order L divides k^2, since 4 is a square in F_p*. From k=r i0+jL we have 4k=3r mod L, hence L divides 9r^2. For L>=3 the least positive i0 satisfying the congruence obeys i0>=L/4 (including L=3), so r<=4k/L and L<=9r^2<=144k^2/L^2. This proves the claimed all-order gate.

The replay computes the exact order of 4 starting with k^2 (necessary in prime order), by modular exponentiation and successive prime-factor removal. It checks the unique possible i0 from 4i0=3 mod L and the least positive r satisfying r i0=k mod L. It does NOT need a primality oracle for the excluded candidates: composites may also pass intermediate tests, and trial division is used only for final survivors. In the stated range the first moment/order gate leaves precisely (k,L,i0)=(3,9,3),(9306,2209,553),(49323,147969,36993); the semigroup gate leaves only (3,9,3,r=1), and 19 is prime. All nonzero unordered sums in the displayed D at p=19 are checked directly. No exclusion for all larger k is asserted.

**General quotient refinements.** Let q0=n/p and let u_x for x=1,...,(p-1)/2 denote the multiplicity of the inverse pair {+/-x} among projected representatives, so m=sum u_x. The zero fiber of pi, counted in the perfect support convolution, gives

    2(k-m)^2 + sum_x u_x(u_x-1)=q0-1.          (Q)

Indeed the left side before subtracting 2m and dividing by two is the sum of squares of all projected element multiplicities, with zero multiplicity 2(k-m); the right side before these operations is d+2(q0-1)-2(k-m). Hence if p>2k+1, the interval max(1,k-floor(sqrt((q0-1)/2)))<=m<=k must meet the exceptional semigroup; the same moment proof applies. This is a strictly stronger quotient gate than simply asking whether I intersects [1,k].

For any odd prime p dividing n, if no exceptional index lies in [1,(p-3)/2], (P) gives all those even moments zero. View u_x as a vector indexed by the nonzero squares x^2 of F_p. Its inner products with the powers 1 through (p-3)/2 of these distinct squares vanish. The multiplicative Vandermonde matrix shows the vector is constant mod p: the constant vector lies in the kernel and the displayed rows have rank (p-3)/2. If q0<=p(p-1), (Q) implies every u_x<p, so it is constant over the integers. Thus a nonprincipal order-p character has integral lambda=d-p u_x. In perfect support the Fourier identity specializes to

    lambda(chi^2)=d-2-lambda(chi)^2.

The constant projection makes lambda(chi^2)=lambda(chi), so lambda^2+lambda=d-2. Hence 4d-7 must be a perfect square, and at least one of its two integral roots lambda must satisfy lambda=d mod p and 0< (d-lambda)/p <= d/(p-1). The latter constraints follow from generation and nonnegative zero-fiber count. In particular the square-discriminant obstruction always holds for p=3 without the q0 bound (order-three characters are real integral automatically). This excludes infinitely many composite Moore orders, including d=10 and 16. The dynamical identity is also a route to other small-quotient gates.

## 6. New exact sharp orders

The [direct ordinary-forcing checker](cyclic-sharp-check-agent12.py) uses the explicit positive representatives below in Z/n. It does not assume the additive theorem or the general classification: it directly peels every white set of sizes 1,2,3, exhibits both a successful and a failed white four-set, and verifies maximum H-codegree <=2. The latter makes a second force from any five-set impossible after the first (four whites remain in its H-neighborhood; a new forcing vertex would need three common H-neighbors). Ordinary forcing is monotone, so no larger white set peels. The script was run successfully on every listed certificate.

| n | positive inverse-pair reps (include n/2 once) |
|---:|---|
|34|1,2,8,13|
|37|1,2,8,16|
|38|1,2,7,14|
|39|1,2,9,15|
|40|1,2,10,15|
|41|1,2,7,17|
|42|1,2,10,16|
|43|1,2,8,16|
|44|1,2,10,17|
|48|1,2,9,18,24|
|55|1,15,21,22,25|
|59|1,2,8,13,21|
|60|1,5,10,17,18|
|66|1,10,11,18,24|
|68|2,4,16,17,26|
|70|2,12,14,20,25|
|84|1,13,14,21,24,30|

Combined with previous certificates: every order 6..34, every 37..44, and 48,55,59,60,66,68,70,84 is attained, equivalently k=n-4. This expands the continuous range through k=30 and reaches k=80 at order 84. Orders 35,36,45..47 and other intervening orders are NOT excluded. Failure of local repairs or cyclic searches is not a nonexistence proof for arbitrary graphs. The original 2022 all-order upper-diagonal existence spectrum remains open.

The symmetric Sidon packing notion is standard in additive combinatorics (e.g. symmetric Sidon sets in groups, and usual generalized Sidon constructions); our additional exact generator block/triple-witness equivalence and near-Moore restriction concern the specific failed-zero-forcing equality problem. Scoped searches for symmetric Sidon sets and bounded difference multiplicities did not establish an existing result with these conditions; no novelty promotion before independent review. 
