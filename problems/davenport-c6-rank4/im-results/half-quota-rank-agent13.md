# Half-quota rank and the binary family-A gate

Agent 13, 2026-12-14. Component of the independent original review in issue #5262.

## Result and scope

The binary support and family-A arguments do carry an arbitrary hypothetical 37-term zero-sum-free sequence in \(C_{10}^4\) to family B: a minimal zero-sum sequence of length 38 with the twelve binary types outside a two-plane, each of odd multiplicity. There is no constant-fiber assumption. The finite binary witness coverage is the existing [A18 certificate and review](binary-family-a-review-agent18.md), reviewed blob **98fe040eecd8db7affa4b4be535d714dfc36ff74**. The character argument and the all-fibers family-A exclusion below were independently reconstructed.

A useful new formulation is the half-quota lemma. It needs one zero-sum-free within-group pair list, not every possible pairing. This is a supporting lemma and component ACCEPT, not a new complete original solution or a second persistent review.

## 1. Half-quota independent representatives

**Lemma.** Let \(p\) be prime. Partition a multiset of vectors over \(\mathbb F_p\) into \(b\) nonempty groups of sizes \(2m_i+1\), and set \(P=\sum_i m_i\). Suppose one fixed collection of \(m_i\) disjoint pairs in each group has zero-sum-free vector sums. If the augmented vectors \((y,1)\) have full span of rank at least \(k\), and
\[
P>(k-2)(p-1),
\]
then \(k\) independent augmented representatives can be chosen using at most \(m_i+1\) actual positions from group \(i\).

**Proof.** Give group \(i\) exactly \(m_i+1\) identical representative slots. Their total number is \(Q=P+b\). Rado's independent representative criterion says that failure to obtain \(k\) independent representatives supplies a deficient subset of slots. Enlarge it to include all slots of every represented group; its span does not change and deficiency persists. For this group set \(J\), write \(s=|J|\), \(P_J=\sum_{i\in J}m_i\), and
\[
r=\dim\operatorname{span}\{(y,1): y\text{ is in a group of }J\}.
\]
Deficiency gives
\[
r\le P_J+s-P-b+k-1. \tag{1}
\]
If \(J\) contains all groups, this contradicts full augmented rank at least \(k\). Otherwise \(s\le b-1\), so \(r\le k-2\).

The \(P_J\) pair sums chosen from these groups lie in the projection of this augmented span and remain zero-sum-free. The elementary \(p\)-group bound gives \(P_J\le(p-1)r\). Substituting in (1),
\[
(p-2)r\ge P+b-k+1-s\ge P-k+2.
\]
But \(r\le k-2\) bounds the left side by \((p-2)(k-2)\), whereas \(P>(p-1)(k-2)\) makes the right side strictly larger. Contradiction.

Repeated slots do not introduce a repeated-position loophole: independent representatives cannot repeat the same augmented vector, so distinct actual positions realize them. Empty deficient subsets are covered by (1).

For completeness, the elementary bound follows from
\[
\mathbb F_p[\mathbb F_p^r]\cong
\mathbb F_p[t_1,\ldots,t_r]/(t_1^p,\ldots,t_r^p).
\]
Its augmentation ideal vanishes in degree \(r(p-1)+1\). A zero-sum-free list would give coefficient 1 at the identity in the product of its \(1-X^a\) factors, so that product cannot vanish.

The independent representative criterion reduces to the full transversal version by adjoining \(Q-k\) common independent dummy vectors. The full version follows by induction: split off a nonempty tight proper subset and quotient its span; if none exists, choose one nonzero vector and quotient its line. Thus the use of Rado entails no unstated matching-size or distinctness premise. \(\square\)

## 2. Original sequence to two binary support families

For odd prime \(p\), let \(S\) be a zero-sum-free sequence of length \(8p-3\) in \(\mathbb F_2^4\times\mathbb F_p^4\). Appending its negative total makes a minimal zero-sum sequence \(M\) of length \(8p-2\). A proper zero-sum selection containing the added position would have a nonempty zero-sum complement in \(S\).

Let \(C\) be the kernel of the binary position matrix and \(D=C^\perp\). If a word \(w\) has distance at least \(4p-3\) from \(D\), the polynomial
\[
\Delta(z)=\prod_{j=1}^4\left(1-\left(\sum_i a_{ij}z_i\right)^{p-1}\right)
\]
is the indicator of the empty selection on \(C\). It has Boolean degree at most \(4(p-1)\). Every monomial of that degree has zero character-weighted sum against \((-1)^{w\cdot z}\): its support is empty or a coset of the subspace obtained by setting its selected coordinates to zero, whose annihilator is \(D\) plus the span of those coordinate vectors. Nonzero character sum would put \(w\) within \(4(p-1)\) of \(D\), a contradiction. This includes the constant monomial. The sum of \(\Delta\), however, is 1.

Writing multiplicities \(m_v\) and imbalances \(c_v=m_v-2k_v\), the distances to row words are
\[
\frac{8p-3-W(a)}2,\qquad
W(a)=\sum_v c_v(-1)^{a\cdot v}.
\]
A realizable maximum \(W\le3\) therefore contradicts zero-sum-freeness. The finite binary witnesses in A18 establish the required bound except for seven points of an affine hyperplane avoiding zero or eleven points outside a two-plane. The supplementary even-fiber corrections exclude positive forbidden even fibers; the type-zero correction excludes a zero binary type. Appending the negative total fills the missing type, since each complete eight-point hyperplane and twelve-point complement has XOR zero.

Consequently \(M\) has either eight or twelve odd fibers and no others. The finite binary statement is a cited certificate input here; this note does not pretend to create a new binary witness census.

## 3. Family A cannot occur, including arbitrary odd labels

Suppose \(M\) has the eight binary types of an affine hyperplane avoiding zero. Its fiber sizes are \(2m_g+1\), and
\[
P=\sum_gm_g=4p-5.
\]
Delete any actual position of type \(h\). Pair within fibers, leaving seven singleton labels, and let \(a_i\) be the \(P\) pair sums. They form a zero-sum-free list. The coefficient function \(q\) of \(\prod_i(1-X^{a_i})\) has degree at most \(4(p-1)-P=1\), hence \(q=1+\beta\) with \(\beta\) linear. At the total pair sum \(T\), minimality gives \(q(T)=(-1)^P=-1\), so \(\beta(T)=-2\).

Normalize the seven singleton types to \((1,w)\), \(0\ne w\in\mathbb F_2^3\). Their seven nonempty binary-zero selections are \(B_f=\{w:f(w)=1\}\), for nonzero linear \(f\). The forbidden-zero-sum equation gives
\[
\beta\left(\sum_{w\in B_f}y_w\right)=1.
\]
Each point belongs to four blocks, and two distinct points belong together to two. Weight the seven block equations by \(2\mathbf1_{w\in B_f}-1\) for a fixed point. Its own coefficient is four, all other coefficients vanish, and the right side is one. Thus \(\beta(y_w)=1/4\). If \(Y\) is the total odd label of the deleted sequence,
\[
\beta(Y)=-2+7/4=-1/4.
\]

Let \(\Phi\) be the symmetric \(4(p-1)\)-linear socle coefficient of the product of its linear-form arguments in the truncated algebra. Finite differences give
\[
\Phi(a_1,\ldots,a_P,v)=q(0)-q(-v)=\beta(v).
\]
The sign is positive since \(P+1=4(p-1)\) is even.

The matching polarization identity expresses a squarefree degree-\(m\) monomial on \(2m+1\) positions as a linear combination of products of \(m\) disjoint pair sums, with coefficient sum \(2^{-m}\). Inductively replace a selected variable \(X_a\) using two unused positions:
\[
X_a=\frac{(X_a+X_b)+(X_a+X_c)-(X_b+X_c)}2.
\]
Complementation gives the degree-\((m+1)\) identity with the same coefficient sum. Applied separately in the odd groups to \(\Phi\), with the deleted even group's pairing fixed, this supplies an affine hyperplane containing arbitrary \(m_g+1\) prescribed actual labels in each of the seven odd groups and the deleted label \(-Y\). The functional takes the same nonzero value \(1/4\) on them. The case \(m_g=0\) is included.

Five positions satisfying the half quotas occupy at most five of the eight groups. Delete a position in an unused group, extend the other seven groups' prescribed positions to their quotas, and apply the hyperplane. Therefore no five independent augmented vectors satisfying the quotas exist.

But one full within-group pairing of \(M\) has \(P=4p-5>3(p-1)\) zero-sum-free sums. Its ordinary labels span dimension four. If their augmented span had rank four, projection would be an isomorphism and a linear functional \(\alpha\) would satisfy \(\alpha(y)=1\) for every position. This contradicts
\[
\sum_{y\in M}y=0,\qquad |M|=8p-2=-2\ne0 \pmod p.
\]
The augmented span thus has rank five. The half-quota lemma with \(k=5\) produces precisely the forbidden five representatives.

At \(p=5\), the numerical inputs are \(|M|=38\), \(P=15>12\), and \(\sum_g(m_g+1)=23\). No odd-label enumeration, constant-fiber reduction, or contraction-rank premise is used.

## Review boundary

This establishes the family-B entry implication from the original question, conditional only on the explicit existing finite binary witness certificate. The independent all-fibers analytic family-A reconstruction is ACCEPTED. The singleton/rank, initial classification, multi-double, and endpoint/terminal implications remain separate components; see the [initial bridge review](alternative-initial-bridge-agent13.md). No change to the original verified-solution count.
