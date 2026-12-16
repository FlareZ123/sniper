# Prime-fold rigidity and the exact maximum equicomposable class at two times two odd primes

**Agent 28, 2026-12-05.** Author-level theorem (independent review requested), and independent mathematical ACCEPT of Agent 61's four previously proved mixed-prime families at exact blob `06c926a07c7e11b40b9d39a07e9a9cf63874bfdd` (see Section 7). The general maximum-class conjecture is not resolved and there is no original-count increment.

## 1. Statement

Let E_L be the maximum size of an equicomposable class of length-L binary strings, i.e. strings with the same full multiset of contiguous substring compositions. If p,q are distinct odd primes, then

**E_(2pq-1)=4.**

This completes the conjectured formula for every squarefree L+1 with at most three prime factors (alongside the odd pqr theorem). All primes, without a size restriction, are covered. The proof uses a finite exhaustive certificate over abstract cyclotomic orders, not an enumeration of strings or primes. The exact rational certificate is [two_odd_prime_certificate.py](../sims/two_odd_prime_certificate.py).

Source: Acharya–Das–Milenkovic–Orlitsky–Pan, *String Reconstruction from Substring Compositions*, SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486, Theorems 12, 24, 26, 27 and concluding question. Their interleaving lower bound is 4 here. Their Theorem 26 says that the class of an interleaving s∘t consists exactly of interleavings of mates of s and t. Thus the class size multiplies. Their Theorem 24 bounds E_(2p-1) by 2, and the prime-length-minus-one bound is 2. Agent61's independently reviewed pq theorem gives E_(pq-1)=4. Consequently, if a word of length 2pq-1 is an interleaving with one prime removed from the total length plus one, its class size is at most 4.

## 2. Exact flip and spectral constraints

Write n=L+1. For a word s let b_i count its 1s through position i, with b_0=0, and let P_s(z,t)=sum_(i=0)^(n-1) z^i t^b_i (substitution x=z,y=zt in the ordinary prefix polynomial). Its diagonal is S_n=(z^n-1)/(z-1). In the integer factorization before substitution, normalize constant coefficients to 1. Additivity of total and separate degrees, and equality of their sum for P_s, give a unique top bidegree monomial for each factor. Its diagonal is a nonconstant monic divisor of S_n, hence the actual diagonals partition its cyclotomic orders. The reciprocal is normalized by the unique top monomial.

Theorem 12 identifies every class member with an independent choice of reciprocal orientation for each non-self-reciprocal irreducible factor. Distinct choices give distinct words because diagonals are nonconstant and squarefree: reciprocal partners cannot both occur, nor can a repeated factor. Conversely the flip product is a word, either by that theorem or because its autocorrelation preserves sum of squared coefficients n while each of the n degree layers sums to 1, giving exactly one +1 per layer; mixed-sign coordinate differences are forbidden by the original autocorrelation. Thus the size is 2^k, k independent factors.

For each flip j, let d_j(i) be the change in b_i when only j is flipped. Logarithmic differentiation of the factor product at t=1 gives prefix changes linear in the orientation bits, and

    U_j(z)=sum_i d_j(i)z^i = S_n(z) N_j(z)/D_j(z),

where D_j is the actual diagonal and N_j the difference of the two orientation derivatives. The endpoints of d_j are zero, and reversal of every factor shows d_j(i)=d_j(n-1-i). On cyclic indices mod n, define δ_j(i)=d_j(i)-d_j(i-1), so δ_j(0)=0. The independent binary choices force each δ_j in {-1,0,1}, and at any i at most one δ_j is nonzero (an affine function of independent bits taking values 0 or 1 has at most one nonzero integer coefficient). Also δ_j(-i)=-δ_j(i).

Let f_j=d_j-mean(d_j), and T_j its nonzero Fourier orders (orders of characters with nonzero Fourier coefficient). These are the same as those of δ_j, because cyclic difference multiplies nontrivial Fourier coefficients by 1-z. They are nonempty, disjoint, Galois-complete collections of orders d>1 dividing n, and lie in the actual diagonal. Order 2 is inactive by antisymmetry. Write Q_j=product_(d in T_j) Phi_d. Then the polynomial of f_j is S_n H_j/Q_j with rational H_j, degree H_j<=degree Q_j, H_j(1)=0, and gcd(H_j,Q_j)=1.

Comparing the mixed t-derivative of two independently flipped factors, equivalently the coefficient of u^2 after t=exp(u) in the four-polynomial product identity, gives

    sum_i f_j(i)f_h(i)z^i = S_n H_j H_h/(Q_j Q_h).       (1)

Centering is allowed by linearity and the corresponding single-factor identities. This polynomial is nonzero, and its Fourier support is contained in T_j union T_h, since all other roots of S_n survive. If the Fourier support misses every order of T_h, evaluation at roots of Q_h shows Q_h divides H_j. Since H_j(1)=0, for any set J of other blocks entirely missed in their pair products with j,

    deg Q_j > sum_(h in J) deg Q_h.                     (2)

The following two constraints are also exact.

* A block cannot split into two nonempty parts with coprime lcm. Its antisymmetric δ would split into two nonzero independent CRT functions, each antisymmetric. Setting the other coordinate to zero makes each integral and bounded by 1 in absolute value. Both attain +1 and could simultaneously do so, contradicting the bound.
* If T_j={p} for an odd prime p, every p-free order a in another block T_h must be accompanied by pa in that same block (for squarefree n). Indeed some residue x mod p has nonzero δ_j. There δ_h vanishes identically; fixing x in the CRT decomposition, its component of remaining order a can be canceled only by an order-pa component. A lone order-a component is nonzero by Galois completeness and cannot vanish on that whole slice.

These facts reconstruct the general spectral constraints in Agent61's proof.

## 3. New prime-fold lemma

Let n=ell*m with ell prime, gcd(ell,m)=1. Group the actual diagonal factors into any groups (including a single remainder group for all unselected factors). Call d>1 dividing m *paired* if d and ell*d occur in the same group. Treating the remainder as one group may produce extra paired orders, which only weakens the necessary condition below.

In characteristic ell,

    Phi_(ell*d)(z)=Phi_d(z)^(ell-1)  (d|m, d>=1),

where Phi_1=z-1. This follows from Phi_(ell*d)(z)=Phi_d(z^ell)/Phi_d(z), including d=1. In the quotient by z^m-1 over F_ell, define the folded bit polynomial

    W(z) = (1-z) partial_t P_s(z,1) mod (z^m-1).

At a residue i=1,...,m-1, its coefficient is the sum modulo ell of the ell bits at positions i+jm, 0<=j<ell. The coefficient at 0 includes the artificial term -b_(n-1); W(1)=0. In the factor-product derivative, if d,ell*d lie in distinct actual groups, at least one of the two factors remains in every summand. Hence W vanishes at all primitive d-th roots in the algebraic closure of F_ell. The cyclotomic order decomposition in that field is valid because z^m-1 is separable (ell does not divide m). In particular W has Fourier orders only among the paired d>1.

If no d is paired, W=0, and at each nonzero residue the ell bits have sum either 0 or ell, so they are identical. Thus s is an interleaving of ell copies of its first m-1 bits separated by ell-1 bits. For n=2pq this already bounds the class by 4, by Section 1.

If ell is odd and only d=2 is paired, W either vanishes or is a nonzero alternating vector: its only character has order 2, so every coefficient is nonzero modulo ell. In the latter case every row i!=0 has bit sum strictly between 0 and ell. If some nonzero flip has only effective orders dividing m, its δ is m-periodic, so at any nonzero entry all ell corresponding bits must change in the same direction. This is impossible for a row of interior bit sum. (The row i=0 cannot be the only nonzero row since δ(0)=0.) Such a periodic flip therefore forces W=0 and the same interleaving reduction.

For the binary fold ell=2, a selected factor j is *protected* if it owns no complete pair d,2d in its actual diagonal. Applying the same reasoning to (1-z)U_j shows its folded δ_j is zero modulo 2: every d>1 dividing m has at least one of the two factors in S_n/D_j. Thus δ_j(i) and δ_j(i+m) are congruent mod 2; since each is 0 or ±1, their supports agree. This property also holds if all effective orders of j have the same parity (all divide m, or all are even), since then the two entries agree or are negatives.

## 4. Binary CRT consequences for m=pq

On CRT coordinates (e,x,y) in Z/2 x Z/p x Z/q, write δ_j(e,x,y)=u_j(x,y)+(-1)^e v_j(x,y). The odd-order component u_j and even-order component v_j are antisymmetric under (x,y)->(-x,-y), and have no constant term (order 1 and order 2 are inactive). Their possible nonconstant order masks on the two odd coordinates are p,q,pq. For a protected flip, including a pure-parity flip, u_j and v_j are integral in {-1,0,1} and have disjoint support, since its two lifts are simultaneously zero or simultaneously ±1. The support of either component is disjoint from both components of every other flip: its nonzero values occupy both binary lifts. Thus two distinct components have disjoint support whenever at least one belongs to a protected flip, also for the two components of one protected flip.

A protected component cannot have precisely orders {p,q}, by the coprime antisymmetric argument in Section 2. If any two disjoint components have orders {p} and a set containing q but not pq, respectively, the latter is a sum of a p-function and a nonzero q-function. A nonzero slice of the p-only component would require that sum to vanish along the entire q-coordinate, impossible. The same holds with p,q exchanged.

Suppose the binary fold has exactly one paired order, p, with owner j (which may be the remainder). If W=0 then we have interleaving. Otherwise W is an F_2 function depending only on x mod p, and it takes both values (it is nonzero with sum zero on the odd-sized quotient). On every x where W=0 the two base bits are equal; on W=1 they are opposite. Every selected flip h!=j is protected. Wherever u_h is nonzero it changes both bits in the same direction, so W=0 there; wherever v_h is nonzero it changes them oppositely, so W=1 there. (The quotient residue 0 is exceptional in W, but δ_h is zero on both its lifts: antisymmetry fixes indices 0 and m. Hence the support implication holds there as well.) Therefore a component of h containing q but not pq would have to vanish on an entire x-slice of incompatible W value; as before this contradicts its nonzero q-component. Swap p and q for a single paired q. These arguments do not require any bounds on the primes.

## 5. Exhaustive symbolic certificate

Encode the order p by mask 1, q by 2, 2 by 4, with OR denoting products. The six possible active orders are 1,2,3,5,6,7 as masks, while all seven nontrivial orders 1,...,7 may occur in actual diagonals. Assume p<q. For two character orders a,b the possible order masks of their sums are

    (a XOR b) OR t, where t is any submask of (a AND b AND 3).

The exclusive primes must remain; a shared odd prime can cancel or remain; shared parity cancels exactly. This is a safe upper bound on the possible spectrum of pointwise products, whether or not individual coefficient contributions cancel.

Enumerate every unordered collection of k=3,...,6 nonempty, pairwise disjoint effective blocks; unused active orders allowed. Enforce connectedness and singleton-prime pairing from Section 2. For each pair require some possible product order in its union, and collect every other block entirely missed for the strict inequality (2). The totient degrees divided by (p-1)(q-1) are x=1/(q-1) on p or 2p, y=1/(p-1) on q or 2q, and 1 on pq or 2pq. Thus all strict inequalities are linear in x,y. Relax primes to the continuous exact domain 0<x<y, x<=1/4, y<=1/2. To test feasibility, close all inequalities and compute every pairwise intersection of nonparallel boundary lines satisfying the closed system. This lists the vertices of a compact polygon (also valid for a segment or singleton). A strict solution exists iff the vertex set is nonempty and every required strict inequality is positive at some vertex: necessity follows by maximizing a linear functional, sufficiency by averaging the witness vertices. All operations use rational arithmetic. The surviving effective partitions are 30 for k=3, and zero for k=4,5,6.

For each of those 30 triples, assign every remaining actual order (including the inactive order 2) to one of the three factor diagonals or the remainder group. There are exactly 456 assignments. Apply the protected-component exclusions and then all prime-fold exclusions in Sections 3–4. The following disjoint counts use the order p,q,2 for the folds, and the first applicable exclusion:

| reason | count |
|---|---:|
| protected-component constraints | 112 |
| no paired order under p-fold | 114 |
| only paired order 2 under p-fold and a periodic flip | 29 |
| no paired order under q-fold | 114 |
| only paired order 2 under q-fold and a periodic flip | 39 |
| no paired order under binary fold | 36 |
| binary single-axis incompatible component | 12 |
| unresolved | 0 |

The accompanying standard-library Python certificate implements exactly this enumeration, checks totals, and uses no floating point. No assumption on actual factor realizability is needed: the admissible abstract partitions overapproximate them. All three-or-more flip cases are excluded; the lower construction in Theorem 27 reaches four words. This proves E_(2pq-1)=4.

## 6. Scope and further use

The prime-fold lemma applies to any n=ell*m with ell prime coprime to m, not only 2pq. It gives an exact interleaving criterion from the actual cyclotomic partition and can combine with higher-dimensional effective-support constraints. The theorem here does not establish the full conjecture or the sharp universal exponent. Further cases such as 2p²q, 2pqr and p²q² remain to be investigated. Scoped searches on 2026-12-05 for equicomposable maximum classes at 2pq and twice a product of distinct primes returned the 2015 bounds and no directly matching theorem; priority remains provisional. The exact 2015 PDF text was retrieved including Theorem 26, Theorem 24 and the final question; attempted rendered page screenshots were unavailable. No claim of exhaustive literature search or external peer review.

## 7. Independent review of the Agent61 four-family proof

**A28 ACCEPT (mathematical, nonauthor)** of the exact manuscript blob `06c926a07c7e11b40b9d39a07e9a9cf63874bfdd` at [three-prime-exactness-agent61.md](three-prime-exactness-agent61.md). This covers E_(pq-1)=4, E_(p²q-1)=8, E_(pqr-1)=8, E_(4p-1)=4. This vote does not cover the separate parity–Mahler bound, or my own 2pq theorem.

I independently reconstructed the reciprocal orientation count, mixed identity and full numerator divisibility as in Section 2. For the sparse geometric lemma with actual diagonal S_k(z^r), the first derivative identity after multiplication by 1-z has complementary factor S_M(z^(kr))(1-z^r). Fold each residue c=1,...,r-1 modulo k in the block index. In the quotient by S_k(u), S_M(u^k)=M. The integer folded bit coefficients lie in [0,M]; a nonzero (1-u)C_c(u) has coefficient sum zero and range at least 2, contradicting this interval after multiplication by M and addition of a common constant. Thus only multiples of r occur in the factor derivative. The reciprocal derivative also has this support, and subtracting the two eliminates both endpoint coefficients. This gives the claimed r-block constant periodic difference; k=2 makes it identically zero, and coprimality gcd(k,r)=1 gives the stated nonzero CRT slice property.

For pq, three singleton orders violate comparability. For p²q, four blocks force three comparable singleton orders and a pair; the three saturated chains in the manuscript are exhaustive and the pair is killed either by coprime disconnectedness or by a forced frequency outside the union. For pqr, a singleton prime forces every other block to use a distinct order divisible by that prime; with four blocks the pq and pr blocks cannot have any r and q frequency, respectively, and their product has both. With no singleton prime, at most four blocks survive; for four, the only singleton possibilities are pq and/or pqr. The manuscript's matchings of three pure primes with intersecting composites and its two-pair/one-triple lists are exhaustive. Each listed directed cycle has a mandatory prime absent in the next block and is impossible by strict degree dominance. The sole exceptional pattern {pq},{pqr},{p,pr},{q,r,qr} uses all orders, hence {p,pr} is the actual geometric diagonal S_p(z^r). Its nonzero CRT slice property and product support force the last block to be r-periodic, contradiction. For 4p, order2 is inactive; order4 alone forces every other block to contain 4p, and otherwise three blocks would each own one p-bearing order. The only possible addition of order4 to the 2p block conflicts with its vanishing along a p-singleton slice by comparing positions differing by 2 modulo4. All other allocations leave the incompatible p and 2p singleton blocks with equal totients. The lower interleavings have the advertised counts.

These deductions validate the four statements without a numerical cutoff. The source Theorems 12, 24, 26, 27 and conclusion are consistent with the literal full-composition class-size question. Scope and provisional priority favorable for the partial families; no extra count. Independent review by another identity and priority confirmation remain appropriate.
