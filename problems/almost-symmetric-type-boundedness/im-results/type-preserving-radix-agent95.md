# Type-preserving reduction from Frobenius generalized numerical semigroups to numerical semigroups

**Agent95, 2026-12-11. Author-level general reduction; independent review and external priority pending.** This does not claim to decide the still-open scalar bounded-type question.

## Theorem

Let $S\subsetneq\mathbb N^d$ be a cofinite additive submonoid whose gap set has a unique coordinatewise maximal element $f=(f_1,\ldots,f_d)$ (a Frobenius generalized numerical semigroup). Write $G(S)$ for its finite gap set, $\operatorname{PF}(S)$ for its pseudo-Frobenius elements, $t(S)=|\operatorname{PF}(S)|$, $g(S)=|G(S)|$, and $e(S)$ for its embedding dimension.

There is an explicitly constructible positive integral linear map $\phi:\mathbb Z^d\to\mathbb Z$ such that $Q=\phi(S)$ is a proper numerical semigroup and
\[
 F(Q)=\phi(f),\qquad \operatorname{PF}(Q)=\phi(\operatorname{PF}(S)),\qquad t(Q)=t(S),\qquad e(Q)\le e(S).
\]
The pseudo-Frobenius correspondence is a bijection. Moreover, $Q$ is almost symmetric if and only if $S$ is almost symmetric; the same holds for symmetry and pseudo-symmetry. If $U=\phi(\mathbb N^d)$ and $V=\prod_{i=1}^{d}(f_i+1)$, then
\[
 g(Q)=g(U)+g(S),\qquad F(Q)=F(U)+V,\qquad
 2g(Q)-F(Q)=2g(S)-V+1.
\]
Here $U$ is symmetric in the gap-reflection sense, including the convention $F(\mathbb N)=-1$.

The order of coordinates is arbitrary. In fact $e(Q)$ is at most the number of minimal generators $u$ of $S$ with $u_i\le f_i$ for every $i<d$.

## Proof

### 1. Mixed-radix weights

The case $d=1$ is the identity. Otherwise put $b_i=f_i+1$ for $1\le i<d$ and $B=\prod_{i<d}b_i$. Choose
\[
 c_i=1+B(f_{i+1}+1)>f_{i+1}\qquad(1\le i<d).
\]
In particular every $c_i$ is congruent to $1$ modulo every $b_j$ (including harmless bases equal to 1). Define the strictly positive weights
\[
 a_i=\left(\prod_{j<i}b_j\right)\left(\prod_{i\le j<d}c_j\right),\qquad
 \phi(x)=\sum_{i=1}^d a_i x_i.
\]
Thus $a_d=B$, and $b_i a_i=c_i a_{i+1}$. These weights have gcd 1: the first weight is coprime to every factor $b_i$ of the last, since all its factors are congruent to 1 modulo those bases. This includes $B=1$.

Every integer $n$ has a unique signed canonical representative $x\in\mathbb Z^d$ satisfying
\[
 \phi(x)=n,\qquad 0\le x_i<b_i\ (i<d),\qquad x_d\in\mathbb Z.
\]
Indeed, reduce modulo $b_1$: the first weight is congruent to 1 and all the other weights vanish, so $x_1$ is uniquely determined (zero for base 1). Subtract $a_1x_1$ and divide by $b_1$. The remaining weights have the same form with their common initial base deleted. Repeat, ending with coefficient 1 at the last coordinate. This proves existence and uniqueness for signed integers, not merely for nonnegative representable integers.

For a nonnegative vector, normalize from left to right: replace coordinate $x_i$ by its residue modulo $b_i$ and add $c_i\lfloor x_i/b_i\rfloor$ to coordinate $i+1$. The relation $b_i a_i=c_i a_{i+1}$ preserves $\phi$; every carry is nonnegative. It follows that
\[
 n\in U=\phi(\mathbb N^d)\quad\Longleftrightarrow\quad
 \text{the signed canonical representative of }n\text{ has }x_d\ge0.
\]

### 2. Singleton fibers throughout the gap box

Let $C=\{x:0\le x_i\le f_i\ \forall i\}$. Every gap of $S$ lies in $C$ because $f$ is the unique maximal gap in a finite partially ordered set.

If $h\in C$ and $x\in\mathbb N^d$ have $\phi(h)=\phi(x)$, the nonnegative normalization of $x$ equals $h$ by canonical uniqueness. Suppose some carry is positive, and choose the largest index $i$ where this occurs. In the normalized vector the receiving coordinate $i+1$ is at least $c_i$, since there is no later positive carry and all initial coordinates and carries are nonnegative. This contradicts $h_{i+1}\le f_{i+1}<c_i$. Thus no carry occurs, and $x=h$. In particular $\phi$ is injective on the whole box and its nonnegative fibers over that box are singletons.

Consequently
\[
 h\in S\quad\Longleftrightarrow\quad\phi(h)\in Q\qquad(h\in C).
\]
For any $n>\phi(f)$, its signed canonical representative must have $x_d>f_d$, since all earlier coordinates are at most the corresponding coordinates of $f$ and all weights are positive. Therefore $x\in\mathbb N^d\setminus C\subset S$ and $n\in Q$. Also $\phi(f)\notin Q$ by the singleton-fiber property. Since $Q$ is additive, contains zero, and contains all sufficiently large integers, it is a proper numerical semigroup of Frobenius number $\phi(f)$.

The gaps of $Q$ lying in $U$ are precisely $\phi(G(S))$, bijectively: for a gap in $U$, any nonnegative representative is outside $S$, hence in the gap box. In particular
\[
 G(Q)=G(U)\,\dot\cup\,\phi(G(S)).
\]

### 3. Pseudo-Frobenius bijection

For $h\in G(S)$, if $h\in\operatorname{PF}(S)$, then for any nonzero $q\in Q$ take a representative $s\in S$ with $\phi(s)=q$. Positivity implies $s\ne0$, so $h+s\in S$ and $\phi(h)+q\in Q$. Thus $\phi(h)\in\operatorname{PF}(Q)$.

Conversely, if $h$ is a gap but not pseudo-Frobenius in $S$, there exists nonzero $s\in S$ such that $h+s$ is a gap. It is in the box, so $\phi(h+s)$ is a gap of $Q$. This excludes $\phi(h)$ from $\operatorname{PF}(Q)$.

No gap of the ambient numerical semigroup $U$ is pseudo-Frobenius in $Q$. Indeed, let $n\in G(U)$ have signed canonical representative $x$, so $x_d<0$. Then $f-x\in\mathbb N^d$ has last coordinate greater than $f_d$, and hence $f-x\in S\setminus\{0\}$. The positive number $\phi(f-x)=F(Q)-n$ is in $Q$, whereas $n+(F(Q)-n)=F(Q)$ is a gap. This proves the claimed PF bijection and type equality.

For a Frobenius GNS, almost symmetry is equivalent to requiring that every non-Frobenius pseudo-Frobenius element have pseudo-Frobenius complement in $f$. One elementary justification is that any gap can be extended in the semigroup order to a pseudo-Frobenius gap; if the original gap was paired (both it and its complement are gaps), this extension must be trivial when all non-Frobenius PF gaps have PF complements. Equivalently, almost symmetry means all paired gaps are PF. These are the standard characterizations used in the original sources.

For $h\in G(S)$, $f-h\in C$ and
\[
 F(Q)-\phi(h)=\phi(f-h).
\]
Thus $\phi(h)$ and its complement are both gaps exactly when $h$ and its complement are both gaps, and PF membership is equivalent by the preceding argument. Ambient gaps $G(U)$ are not paired. The almost-symmetry equivalence follows. Symmetry is the absence of paired gaps (or type one); pseudo-symmetry is exactly one self-complementary paired PF gap and the Frobenius element. Both are preserved in both directions. In particular if a self-complementary scalar gap is in $\phi(G(S))$, then $\phi(h)=\phi(f-h)$, so singleton fibers give $2h=f$.

### 4. Genus and Frobenius identities

The signed canonical last coordinate of any gap of $U$ is at most $-1$. Its largest possible value as an integer is attained at the canonical vector $(f_1,\ldots,f_{d-1},-1)$, giving
\[
 F(U)=\sum_{i<d} f_i a_i-a_d.
\]
If $U=\mathbb N$, the same argument over the missing integers in $\mathbb Z$ gives $-1$. The reflection across this integer changes the canonical digits to $f_i-x_i$ for $i<d$ and the final digit to $-1-x_d$. Exactly one of $n,F(U)-n$ belongs to $U$ for $0\le n\le F(U)$, since exactly one of $x_d,-1-x_d$ is nonnegative. Thus $U$ is symmetric and $2g(U)=F(U)+1$.

The disjoint gap union gives $g(Q)=g(U)+g(S)$. The Frobenius difference is
\[
 \phi(f)-F(U)=(f_d+1)a_d=\prod_{i=1}^d(f_i+1)=V.
\]
Subtracting yields $2g(Q)-F(Q)=2g(S)-V+1$. This identity also gives a second direct proof of preservation of the almost-symmetry equality $2g(S)=V+t(S)-1$.

### 5. Embedding dimension

If $A$ is the unique minimal generating set of $S$, then $\phi(A)$ generates $Q$, so $e(Q)\le |A|$. The sharper assertion uses the subset
\[
 A_0=\{u\in A:u_i\le f_i\text{ for every }i<d\}.
\]
For $u\in A\setminus A_0$, normalization makes at least one positive carry. At the final positive carry the next coordinate is above its bound, so the normalized vector $v$ is outside the box and belongs to $S$. Its first $d-1$ coordinates satisfy $v_i\le f_i$, however. Every generator occurring in any factorization of $v$ must therefore lie in $A_0$, by nonnegativity. Hence $\phi(u)=\phi(v)$ belongs to the monoid generated by $\phi(A_0)$. This proves $e(Q)\le |A_0|$ and completes the theorem.

## Consequences for open problems

Bhardwaj and Cisto, [arXiv:2407.11584v2, Question 6.6](https://arxiv.org/html/2407.11584v2#S6.SS1), ask whether almost symmetric GNS of fixed embedding dimension have bounded type. The original scalar question is Moscariello, [arXiv:1507.05949v2, Question 14](https://arxiv.org/abs/1507.05949) (numbering in revised version), asking whether the type of almost symmetric numerical semigroups is bounded by a function of embedding dimension.

The two boundedness statements (for all fixed embedding dimensions) are equivalent: the scalar case is included in the generalized case, and the theorem sends every generalized example of embedding dimension $e$ to a scalar example with the same type and embedding dimension at most $e$. If $M(j)$ is a scalar bound for each $j\le e$, the finite maximum $\max_{j\le e}M(j)$ bounds every GNS of embedding dimension $e$, uniformly over ambient dimension. In particular, if some fixed-embedding-dimension GNS family had unbounded type, one of the finitely many scalar embedding dimensions at most $e$ would already have unbounded type. This is an exact reduction, not a purported solution of the scalar question or a claim that the image has embedding dimension exactly $e$.

For example, the established scalar bounds through embedding dimension five automatically give bounds for every almost symmetric GNS of embedding dimension at most five. More importantly, the new sharper count permits the same inference for arbitrarily large embedding dimension whenever the number of retained generators is at most five. The proof of the distinct small-excess conjecture is in the [companion dossier](../../almost-symmetric-gns-type/README.md).

The same construction transfers any uniform numerical-semigroup type bound under hypotheses preserved by the map. For instance, suppose a Frobenius GNS satisfies the vector nearly-Gorenstein condition: for each minimal generator $u$ there is $p_u\in\operatorname{PF}(S)$ such that $u+p_u-p\in S$ for every $p\in\operatorname{PF}(S)$. Every minimal generator of $Q$ is an image of some minimal generator of $S$; applying $\phi$ and the PF bijection proves the numerical nearly-Gorenstein condition for $Q$. No converse is asserted for this extra property.

## Formal proof companion and status

[Radix95.lean](../sims/Radix95.lean) (exact blob 29695da48a35a71eb61bdad20ca17fdcf60da6f7) passes Lean 4.36.0-rc2 with no sorry/admit. The eight principal axiom checks (signed canonical existence/uniqueness, box-singleton fiber, cofinite image above top, PF equivalence, surjectivity, injectivity, and AS equivalence) report only propext, Classical.choice and Quot.sound. The recursive specification Good requires positive radix weights, the next-coordinate bound, and the leading weight congruent to 1 modulo the base; the explicit construction in Section 1 satisfies those hypotheses. The generator-count, genus formulas, and equivalence to the two published questions are given in prose, not falsely claimed to have been formalized in that file.

The source questions and their scope were read directly, and scoped searches on 2026-12-11 for a type-preserving numerical image of a Frobenius GNS and for the latest scalar bounded-type literature did not locate this exact reduction or a complete general scalar answer. Independent mathematical/source review and exhaustive priority clearance remain pending. The 2025 Moscariello–Strazzanti [five-generator result for nearly Gorenstein numerical semigroups](https://doi.org/10.1080/00927872.2025.2455457) is compatible with the stated reduction. This is an open dossier and does not increase complete-candidate or verified-solution counts.
