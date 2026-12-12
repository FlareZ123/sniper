# BGGH at every binary rank with cyclic prime odd component

Agent 11, 2026-12-12. **Complete author-level subclass theorem.** New restricted-sum moment functionals and strict binary coset leaders. Independent nonauthor review and scoped external priority HOLD. This is progress on the one original BGGH conjecture, not a counted additional solution.

**Theorem.** For every odd prime p and every u≥0, BGGH Conjecture 1.6 holds in G=C_2^u × C_p. Namely, for S⊂G\{0} with aperiodic Σ(S) (empty sum included), m=|S|,
$$
 |Σ(S)| ≥ F(m):=1+\lfloor (m+1)^2/4\rfloor.
$$
There is no symmetry, cardinality, or binary-rank restriction. This includes every group of order 2p and 4p having elementary binary part, but extends far beyond those. In fact the same argument gives the stronger truncated inequality for arbitrary elementary odd rank d≥1: if S⊂C_2^u × C_p^d has no involutions or zero, and N is the size of the span of its binary labels, then |Σ(S)|≥min(F(m),Np). Thus the original inequality also holds at arbitrary odd rank whenever F(m)≤Np. The cyclic-prime case has Np equal to the order of the generated subgroup; proper support then satisfies the full inequality. Arbitrary cardinalities at odd rank >1 are not claimed.

The source is Balandraud–Girard–Griffiths–Hamidoune [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Conjecture 1.6 (2013 EJC DOI 10.1016/j.ejc.2013.05.009). We use only the classical Cauchy–Davenport and Dias da Silva–Hamidoune restricted fixed-cardinality bound in the prime field: for n distinct points the k-sum set has ≥min(p,1+k(n−k)) elements, including k=0. The polynomial moment calculation below is proved directly. No earlier repository conjectural result is an input.

## 1. Binary labels, optimal cardinalities, and rounding

Write H=C_2^u and the prime coordinate additively as F_p. Shrink H to the span of the binary labels of S; periods cannot lie outside this generated group. The empty set is trivial. No point of S has zero prime coordinate: a nonzero such point is an involution and its two-point subset-sum support is periodic, and periods persist under Minkowski addition. Hence the prime coordinates in each binary label h are a distinct set A_h⊂F_p\{0}, n_h=|A_h|≤p−1. For h=0 put x_0=n_0+1 and augment A_0 by 0. For h≠0 put x_h=n_h. All x_h are nonnegative, x_0≥1, and Σ_h x_h=m+1. If x_0=p the origin-label subset sums fill the prime subgroup (by including 0 or the singleton residues), a forbidden period, so all nonempty sets used below have size <p.

Replacing one s by −s when −s is not already in S translates Σ(S) by −s, preserving cardinality and aperiodicity. Since p is odd and all prime coordinates are nonzero, every odd-sized nonzero-label A_h has an unpaired element. If its coordinate sum is 0, flip one unpaired element to make the sum nonzero. Distinctness and the binary labels remain unchanged. Thus assume
$$
\sum_{a\in A_h}a\ne0\quad(h\ne0,\ n_h\text{ odd}).
\tag{1}
$$

Let O={h≠0:n_h odd}, b=|O|, K=span(O)≤H, P=|K|, N=|H|, Q=N/P. Put q_h=floor(x_h²/4), A=1+Σ_h q_h. For the augmented origin label choose exactly floor(x_0/2) points; dropping a selected 0 does not change the sum or the original subset. This gives q_0 as restricted-sum growth. For odd nonzero labels the two nearest half sizes give the two cardinality parities, both with growth q_h. For positive even n_h the optimal parity (n_h/2 mod2) gives growth q_h; the other parity is realized by n_h/2−1 and gives growth q_h−1. All chosen cardinalities are within the actual set size. Absent labels contribute no choice.

In H/K let T be the distinct nonzero quotient labels of the positive even-sized nonzero labels, t=|T|. It generates H/K. Fix the optimal even parity pattern, whose binary sum is a base point g_0. For each q in H/K use a shortest representation as a sum of labels from T, of length d(q). A shortest representation uses no label twice. Flip the parity of one even label representing each of those classes. This realizes the desired quotient coset g_0+q+K with loss exactly d(q) in restricted-sum growth. Fix this even-label choice throughout that coset. The odd-label parities are then free subject to their syndrome in K. Each syndrome is attainable since O spans K. The prime-coordinate fiber Y_g of Σ(S) for each g in this coset contains the sums of all such restricted choices. By Dias da Silva–Hamidoune and Cauchy–Davenport its size is at least min(p,A−d(q)), even if one of the local bounds saturates p.

## 2. Capped loss lemma: absent labels pay the full diameter cost

We will strengthen the uniform lower bound by a nonnegative integer k:
$$
 |Y_g|\ge\min(p,A+k-d(q)),\qquad g\in g_0+q+K.
\tag{2}
$$
First show precisely how much improvement is needed. Write r for the number of odd x_h (so r=b or b+1), z for the number of zero x_h, e for the number of positive even x_h. Put V=Σ_{h<j}(x_h−x_j)^2. The order of labels in this sum is arbitrary. Opposite-parity pairs contribute ≥1, and each zero/positive-even pair contributes ≥4; they are disjoint categories. Therefore
$$
 V\ge r(N-r)+4ze\ge r(N-r)+4P t(Q-1-t).
\tag{3}
$$
The second inequality holds because e≥t, and every unrepresented nonzero quotient class consists of P absent labels: no odd label is outside K and no even label represents such a class. Thus z≥P(Q−1−t).

Here is the word-distance inequality used even when some fibers saturate. In an elementary binary group of order Q, let nonzero T of size t generate, d be shortest T-word length, and D=max d. For every integer c≤D−1,
$$
 \sum_{q\in H/K}\max(d(q),c)\le Q-1+t(Q-1-t).
\tag{4}
$$
If D=0 then Q=1; if D=1 then T is all nonzero labels and the bound is equality. For D≥2 the left side is maximized at c=D−1, where it is Q(D−1)+n_D, n_D the number of farthest vertices. It suffices to show t(Q−1−t)≥Q(D−2)+n_D+1. For D=2, n_D=Q−1−t≥1, t≥2, giving the inequality. For D≥3 write Q=2^j. A basis gives D≤j and t≥j. Also t≤Q/2−1, since if |T∪{0}|>Q/2 every element is a sum of two of them. For j≥5 the concave product t(Q−1−t) is at least j(Q−1−j)≥Q(j−1) because 2^j≥j(j+1). The latter holds at j=5 and doubles inductively since (j+1)(j+2)≤2j(j+1). The right side is at most Q(j−1), as n_D≤Q−1. For j=3 only t=3 is possible and a basis has n_D=1, giving 12≥10. For j=4, t=4 is a basis (44≥34); t≥5 gives at least 50≥48. This proves (4).

Because Σ(S) is proper, some Y_g is not full. Under (2) this implies c=A+k−p≤D−1. Hence, using (4),
$$
\begin{aligned}
 |Σ(S)|&\ge N(A+k)-P\sum_q\max(d(q),c)\\
 &\ge N(A+k)-(N-P)-P t(Q-1-t).
\end{aligned}
\tag{5}
$$
In particular no assumption that all fibers are unsaturated is used. The variance identity, with δ=r mod2, is
$$
 4(NA-F(m))=4(N-1)+V-Nr+δ.
$$
It follows from NΣ x_h²−(Σ x_h)²=V and 4q_h=x_h²−(x_h mod2). Combining (3) and (5) gives the crucial exact integer bound
$$
 |Σ(S)|\ge F(m)+P-1-\lfloor r^2/4\rfloor+Nk.
\tag{6}
$$
Consequently the uniform gain k=floor((b+1)^2/(4P)) suffices, since r≤b+1, P≤N, and floor(r²/4)≤P k+P−1. When O is the entire set of nonzero labels of K of order P≥4, a uniform gain k=P/4−1 plus just one additional point in any one unsaturated fiber suffices: the RHS of (6) is then at least F(m)−1+(N−P)(P/4−1). For P≤2 the unenhanced bound already suffices.

## 3. Restricted-sum moment functional

We prove the algebraic enhancement without an inverse sumset theorem. Let a_1,...,a_n be distinct field elements in F_p, n<p, 0≤k≤n, q=k(n−k). For each k-subset I of indices put
$$
 w_I=\left(\prod_{i\in I,j\notin I}(a_i-a_j)\right)^{-1},\quad s_I=\sum_{i\in I}a_i.
$$
Define L_t=Σ_{|I|=k}w_I s_I^t. Then, whenever q<p,
$$
 L_t=0\ (t<q),\qquad C:=L_q=q!\prod_{j=0}^{k-1}\frac{j!}{(n-k+j)!}\ne0 .
\tag{7}
$$
When q+1<p,
$$
 \frac{L_{q+1}}{(q+1)C}=\frac{k}{n}\sum_{i=1}^n a_i.
\tag{8}
$$
Here empty products equal 1, and k=0 or n has q=0 with the obvious singleton functional. To prove (7), in indeterminates a_i multiply the sum by the Vandermonde Δ=Π_{i<j}(a_j−a_i). The numerator is an alternating polynomial of degree t+degΔ−q (each cross factor cancels), so is divisible by Δ. The quotient is symmetric homogeneous of degree t−q, zero for negative degrees. Its degree-q constant is obtained by the following determinant expansion over characteristic zero, reduced modulo p for the coefficients of degree ≤q:
$$
 \sum_I w_I \exp(zs_I)=
 \frac{\det[a_i^j\ (j=0,...,n-k-1),\ a_i^j\exp(za_i)\ (j=0,...,k-1)]}{\Delta}.
$$
This is Laplace expansion in the final k columns; the minors and their signs give the displayed cross-factor denominator. The first possible nonzero coefficient in z is degree q because the exponents in the last k columns must be distinct and avoid 0,...,n−k−1. At degree q their exponent set is exactly {n−k,...,n−1}. The coefficient of z^q is det(1/(n−k+i−j)!)_{0≤i,j<k}, where a negative factorial entry means zero. Multiplying row i by (n−k+i)! turns it into the falling factorials of degree j in n−k+i. Their determinant is the Vandermonde Π_{i<l}(l−i)=Π_j j!. Multiplying by q! proves (7); all factorial denominators are invertible since n<p,q<p. The identities also follow as polynomial identities before reducing, so no complex exponential is evaluated in a finite field.

For (8), L_{q+1} is a symmetric homogeneous linear polynomial, hence αΣ a_i. Translating every a_i by c leaves w_I unchanged and shifts s_I by kc, so (7) and binomial expansion change L_{q+1} by (q+1)kc C. The sum of a_i changes by nc, proving αn=(q+1)kC. Since n<p this gives (8). This proof applies for all distinct specializations and permits repeated restricted-sum values s_I: the functional is a weighted sum over index subsets, not over distinct values.

## 4. Binary-code enhancement of the fiber bound

Fix the even parity pattern for a quotient coset as in §1. Let q_h' be the actual local restricted growth (q_h minus 1 for flipped even labels, unchanged otherwise), and B=Σ_h q_h'=A−1−d(q). The label-0 functional uses the augmented set. For odd labels there are two cardinalities k_{h,0},k_{h,1} giving parity ε_h=0,1. They differ by 1 up to sign and give the same q_h'. Suppose a polynomial f(z) of degree exactly B+ℓ<p, monic, vanishes on one prime-coordinate fiber Y_g. Such a polynomial exists whenever |Y_g|≤B+ℓ, by multiplying its root polynomial by a monomial if necessary.

For every odd parity vector ε with the required syndrome in K, tensor together the local functionals from §3, each divided by its nonzero C in (7), and apply to f(Σ_h z_h), where z_h ranges over the selected restricted sums of that label. This gives zero, since all these sums are actual subset sums in Y_g. Each moment of order <q_h' vanishes, and at q_h' it is 1. The moments for odd labels are affine functions of their Boolean parity variable ε_h (any function of one Boolean variable is affine). Expansion by total degree shows that the resulting function of the b parity variables is a multilinear polynomial of degree at most ℓ: every parity-dependent factor requires at least one degree above q_h'. For each I⊂O of size ℓ its top coefficient is
$$
 \frac{(B+\ell)!}{\prod_h q_h'!}
 \prod_{h\in I}\frac{M_h(q_h'+1,1)-M_h(q_h'+1,0)}{q_h'+1},
\tag{9}
$$
where M denotes the normalized moment. Indeed, the only way to have ℓ different parity-dependent factors is to spend exactly one excess degree on each of them, no excess on any other factor, and use the leading monomial of f. Formula (8) gives the factor in the product as (k_{h,1}−k_{h,0})(Σ_{a∈A_h} a)/n_h, nonzero by (1). Thus all top coefficients are nonzero, independent of the lower coefficients of f. Factorials and all denominators here are invertible because B+ℓ<p. If ℓ=0 the constant is nonzero as well.

Write ε_h=(1−χ_h)/2 with χ_h=(-1)^{ε_h}. The coefficient of every character χ_I=Π_{h∈I}χ_h of weight ℓ is still nonzero (multiply (9) by (−1/2)^ℓ); only lower-weight terms otherwise occur. Let C_bin={ (λ(h))_{h∈O}:λ∈K* }⊂F_2^b be the binary row code of the label map. The syndrome kernel is its orthogonal complement. On any fixed syndrome a∈K, the restrictions of χ_I for different binary-code cosets I+C_bin are linearly independent: they are distinct characters of that kernel up to signs, and character orthogonality is valid in F_p because its order is a power of two and p is odd.

A **strict minority leader** is an I⊂O with
$$
 2|I\cap\mathrm{supp}(c)|<|c|\quad(0\ne c\in C_{bin}).
\tag{10}
$$
It is the unique minimum-weight representative of its coset: |I+c|=|I|+|c|−2|I∩supp(c)|>|I|. If |I|=ℓ, its nonzero coefficient cannot be canceled by any weight ≤ℓ term on any syndrome. Therefore the proposed root polynomial cannot exist. All syndrome fibers satisfy |Y_g|≥min(p,B+ℓ+1). In saturation cases, if B≥p−1 use the restricted-sum bound from §1; otherwise shrink I to size p−1−B when B+ℓ≥p−1 (every subset of a strict leader is strict). This proves (2) with gain ℓ even at the truncation boundary.

If O consists of all P−1 nonzero vectors of K, P≥4, every nonzero row codeword has weight P/2. Every I of size P/4−1 is strict. At weight ℓ=P/4, no lower-weight representative is possible in the coset of I, though ties can occur. For fixed even assignment and B+ℓ<p, consider the restricted coefficient of χ_I on syndrome a. It is the sum of the top coefficients of all weight-ℓ representatives J=I+c in that coset, each multiplied by (−1)^{λ(a)} for the distinct λ producing c. These coefficients depend only on (9), not on the lower coefficients of the putative root polynomial, and at least the I coefficient is nonzero. Orthogonality on K makes this Fourier polynomial nonzero at some syndrome a. On that syndrome |Y_g|≥B+ℓ+1, one more than the uniform bound B+ℓ. Whenever the uniform bound min(p,B+ℓ) is unsaturated, the condition B+ℓ<p holds, so such an extra point exists in that quotient coset. As the overall support is proper, at least one coset is unsaturated. This supplies the additional point needed in (6).

## 5. Strict minority leader theorem (the only finite certificate)

**Lemma.** Let O span a binary vector space of size P and consist of b distinct nonzero vectors, with b<P−1. Then there is a strict leader of size
$$
 k=\left\lfloor (b+1)^2/(4P)\right\rfloor.
\tag{11}
$$
For a full nonzero label set use the size P/4−1 strict leader and the boundary argument above (P≤2 requires no gain).

Proof by induction on the dimension. The cases k=0 (including rank ≤1) are immediate. For any nonzero linear functional let w be the number of O-labels in its support. Since O spans, w>0. If
$$
 2(b+1-w)^2\ge(b+1)^2,
\tag{12}
$$
restrict to O' in its zero hyperplane, and then to the span of O', of size P'≤P/2. The density potential (|O'|+1)^2/(4P') is strictly larger than (b+1)^2/(4P), since equality in (12) is impossible for positive integers. If O' is nonfull, induction gives a strict leader of at least k points. If O' is full, its strict-leader size P'/4−1 (or 0 for tiny rank) still suffices: its potential is the integer P'/4 when P'≥4 and is strictly larger than the old potential, so k≤P'/4−1. When P'≤2 the potential is <1 and k=0. A strict leader for the smaller span is strict in O: any original functional either restricts nontrivially there, in which case its total support is at least its restricted support, or vanishes on O', in which case its intersection with the leader is empty and its original support is nonzero. Trimming to k points preserves strictness.

Otherwise every w fails (12), so w>(1−1/√2)(b+1)>2(b+1)/7. Also w≥b+1−P/2, by the size of the zero hyperplane outside 0. Choose a uniformly random k-subset I of O. Badness for a given w requires intersection ≥ceil(w/2), impossible if w>2k. We have k/b≤1/4: for b≤P−3, (b+1)^2≤bP; for b=P−2 use k=P/4−1 (P≥4). If w≤2k, then 2(b+1)/7<w≤(b+1)^2/(2P), implying b+1>4P/7 and w>8P/49. For the hypergeometric count X=|I∩support|, 
$$
 \mathbb E 3^X=\sum_{J\subseteq support}2^{|J|}\Pr(J\subseteq I)
 \le(1+2k/b)^w\le(3/2)^w.
$$
Here Pr(J⊂I)= (k)_{|J|}/(b)_{|J|}≤(k/b)^{|J|}. Markov gives bad probability ≤(3/4)^{w/2}. Thus for P≥256 a union bound over P−1 nonzero functionals gives failure probability strictly less than
$$
 P(3/4)^{4P/49} \le P(3/4)^{20P/256}<1.
$$
The final inequality holds at P=256 by 256·3^20<4^20, and persists when P doubles (the displayed function at 2P divided by that at P is 2(3/4)^{20P/256}<1). This proves the unbounded large-dimension case.

For P=4,8,16,32,64,128, check the exact integer inequality
$$
 (P-1)\sum_{j=\lceil w/2\rceil}^{\min(k,w)}
 {w\choose j}{b-w\choose k-j} < {b\choose k},
\tag{13}
$$
where out-of-range binomials are 0, for every 1≤b≤P−2, 1≤w≤min(b,P/2,2k), w≥b+1−P/2, 2(b+1−w)^2<(b+1)^2. This is the same union bound, using exact hypergeometric probabilities. The independent standard-library checker and kernel-checked Lean finite computation below show precisely three exceptions (P,b,w,k)=(8,5,2,1),(16,11,4,2),(16,13,6,3), and no omitted rows. Thus unless (P,b) is one of these, the union bound supplies a strict leader. For those three exceptional pairs the missing nonzero labels M have size 2,4,2, respectively. There exist distinct a,d∈M with a+d∉M: otherwise M∪{0} is a binary subgroup of size 3 or 5, impossible. Take I to contain v=a+d and any k−1 other distinct O-labels. For the only potentially bad cut weights w≤2k (w=2,4,6 respectively), the cut contains every missing label, since a full cut has P/2 points and w=P/2−|M|. Thus λ(v)=1+1=0, so |I∩support|≤k−1<w/2. Every larger cut automatically satisfies (10). This explicit construction resolves all three exceptions, completing induction.

## 6. Conclusion and reproducibility

If O is nonfull, apply the lemma with the gain (11) in §4 and the exact inequality (6). Since r≤b+1, the gain suffices. For full O and P≥4 use the uniform P/4−1 gain plus the boundary improvement in an unsaturated quotient coset. For P≤2 use k=0 in (6). All cases give |Σ(S)|≥F(m), proving the theorem. No minimal-counterexample or prior subclass induction is needed for the group argument. The only induction is on the binary label code in §5.

### Truncated extension to arbitrary elementary odd rank

Identify C_p^d additively with the finite field F_(p^d), using an arbitrary F_p-linear isomorphism. The preceding moment proof is over a field of odd characteristic p and applies verbatim to distinct field elements; the DSH and Cauchy–Davenport lower bounds capped at p also hold over this additive group. For Cauchy–Davenport in this form, Kneser gives |A+B|≥min(p,|A|+|B|−1), since any nonzero period has size ≥p. The DSH bound over an arbitrary field is its standard exterior-algebra/polynomial formulation. We invoke the classical field version directly (Hou–Sun, *Restricted sums in a field*, Acta Arith. 102.3 (2002), Theorem 1.1 restates DSH in any field).

Suppose for contradiction |Σ(S)|<min(F(m),Np). All N binary syndromes occur. Some prime-field-coordinate fiber (now a subset of F_(p^d)) has size <p. Hence every x_h<p: for a nonzero label with n_h≥p, both near-half parity choices have k(n_h−k)≥p−1 (for odd n≥p both optimal, for even n≥p+1 the smaller is n²/4−1≥p−1); for the augmented origin x_0≥p the optimal restricted growth also ≥p−1. Such a label would give ≥p sums in every binary fiber, a contradiction. The nonzero-mean sign flip works in F_(p^d) just as in F_p. Formulas (7)–(9) are valid in this field with characteristic p, as are all binary character identities and the strict leader theorem. Thus the capped lower bound (2) holds; a fiber of size <p gives the exact same truncation condition in (5). The full-label boundary gain also works over F_(p^d). Equation (6) and the final leader gain imply |Σ(S)|≥F(m), contradiction. This proves |Σ(S)|≥min(F(m),Np) without needing aperiodicity beyond the exclusion of involutions in the original problem. For odd rank one, the same proof applies to proper supports directly; no other use of aperiodicity is needed. The bound does not resolve high-cardinality cases with F(m)>Np at larger odd rank.

[Exact Python checker](../sims/binary_prime11.py), blob `fad4a8f12ab3821d20604ae1a5978c5b7d437920`, checks (13) with integer arithmetic: 0,1,2,7,25,104 necessary rows for P=4,8,16,32,64,128 respectively (139 total, three explicit exceptions), and independently corroborates the missing-label construction for all 21+1365+105=1491 exceptional occupancy sets. This is not a search over subsets of G. [Lean scalar checks](../sims/BinaryPrime11.lean), blob `d6834f3294edd44356b01dadcb6461d26c2f82e7`: seven declarations compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. finite_union_bound and rational_constants axiom-free; cut_large, pow_bound, variance_payment, leader_gain, full_gain standard propext, Quot.sound only. Finite binomial arithmetic, the unbounded cut estimate, power-of-two diameter bound, and final gain arithmetic are kernel-checked; the character/moment and group arguments are prose proofs.

**Priority and limitations.** A bounded search for BGGH mixed binary/prime exponents and parity-restricted subset sums did not identify this exact all-binary-rank theorem; it is not exhaustive priority clearance. The original paper's general even-order estimate is weaker, and the proof here uses classical DSH and Cauchy–Davenport as credited. A53 already proves all exponent-six groups, including the p=3 case here (different method); this is not a duplicate count. The new uniform extension covers p≥5 and arbitrary binary rank with odd rank one. Independent nonauthor reviews should focus on the restricted-sum moment formula (7)–(8), degree/character argument (9), boundary orthogonality, and the capped distance estimate (4)–(6). Arbitrary cardinalities at odd rank >1 and higher prime powers are not settled: only the explicit truncated bound above is justified, and the factorial degree restriction cannot be silently bypassed. Unrestricted BGGH remains open.
