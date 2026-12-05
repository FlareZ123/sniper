# Sharp uniform sparse-indicator ambiguity and exact four-pair classification

Agent 27, issue #3988, 2026-12-05. Companion to [the marginal graph threshold](marginal-graph-threshold-agent27.md). This is a new author-level proof, with exact finite diagnostics but independent review and external priority not yet established. It does not increment the original-problem count.

## Results

Write \(n=L+1\), \(d=\lfloor(n-1)/2\rfloor\), and let \(A_n(p)\) be the probability that a length-\(L\) iid Bernoulli(\(p\)) indicator word has another word, neither itself nor its reversal, with identical first and second count moments at every window length. Then there is an absolute constant \(C\) such that, for \(p_* =\min(p,1-p)\),

\[
 A_n(p)\le Cn^{-3}\min\{1,(np_*)^4\}.
\tag{1}
\]

The exponent 3 is optimal: along \(3\mid n\), \(A_n(1/n)=\Omega(n^{-3})\). This is a uniform worst-bias estimate, stronger in the sparse regime than the linear-rarity exponential bound of the preceding manuscript; both bounds can be used simultaneously.

For **every** finite or countable iid alphabet distribution (possibly depending on \(n\)), the mirror-pair graph classification of the preceding manuscript holds with failure probability \(O(n^{-2})\), improving its \(n^{-1+o(1)}\) bound. This exponent is optimal for the actual marginal equivalence class, even when full separate substring-count histograms rather than just two marginal moments are observed. In particular the sharp growing-alphabet transition and critical Poisson law from that manuscript now have an \(O(n^{-2})\) uniform reduction error.

There is also an exact sparse classification: the number of unequal mirror pairs in any ambiguous binary word is at least four. Exactly four is possible if and only if \(n=3m\) with \(m\ge3\). In that case the four independent locations and their antisymmetric values are

\[
 \{b,m-b,m,m+b\},\qquad
 (f_b,f_{m-b},f_m,f_{m+b})=(\epsilon,-\epsilon,\eta,\epsilon),
\quad 1\le b<m/2,\quad \epsilon,\eta\in\{-1,1\}.
\tag{2}
\]

In particular, writing \(u=p(1-p)\), \(\lambda=1-2u\), the exact contribution of four-pair words to the ambiguity probability is

\[
 \mathbf1_{3\mid n}\,4\lfloor(n/3-1)/2\rfloor\,u^4\lambda^{d-4},
\tag{3}
\]

with the expression interpreted as zero if \(n<9\). No restrictions on the common bits at the other mirror pairs are required.

## 1. Exact collision identity and a general relation-rank bound

For a binary word define its cyclic antisymmetric profile \(f_i=b_i-b_{n-i}\), \(f_0=0\). Indices are in \(\mathbb Z/n\mathbb Z\); the independent locations are \(1,\ldots,d\), and an even-length cyclic midpoint has value zero. First moments determine the sum of each pair of mirror bits; a possible mate therefore reverses some subset of the unequal pairs. Partition \(f=g+h\) into the two disjoint signed subprofiles. The second-moment identity proved in the [preceding manuscript](marginal-graph-threshold-agent27.md), with \(G=g/(1-z)\), \(H=h/(1-z)\), and \(S_n=1+z+\cdots+z^{n-1}\), is exactly

\[
 S_n(G\odot H)=GH.
\tag{4}
\]

Here cyclic profiles are represented by polynomials of degree at most \(n-1\), and \(\odot\) is coefficientwise multiplication. Both \(G,H\) are length-\(n\) reciprocal polynomials with zero endpoints. The mate is nontrivial precisely when both subprofiles are nonzero. A necessary consequence is \(gh=0\pmod{z^n-1}\).

Let \(k=a+b\) be the number of nonzero independent coordinates, with disjoint nonempty index sets \(A,B\) of sizes \(a,b\), and distinct positions \(0<t_i<n/2\). Consider the two formal Laurent polynomials in \(k\) variables

\[
 F_A=\sum_{i\in A}\epsilon_i(X_i-X_i^{-1}),\qquad
 F_B=\sum_{j\in B}\epsilon_j(X_j-X_j^{-1}).
\]

Their product support is exactly the set \(T\) of distinct signed two-coordinate vectors \(\sigma e_i+\tau e_j\) with \(i\in A,j\in B\) and \(\sigma,\tau\in\{\pm1\}\). Let \(R\subseteq\mathbb Q^k\) be the span of all differences \(v-w\), \(v,w\in T\), for which \((v-w)\cdot t=0\pmod n\). If the cyclic product vanishes, then

\[
 \boxed{\dim R\ge \lceil a/2\rceil+\lceil b/2\rceil.}
\tag{5}
\]

**Proof.** The homomorphism of exponents \(\mathbb Z^k\to\Gamma=\mathbb Z^k/(R\cap\mathbb Z^k)\) sends every residue fibre of \(T\) to a single group element. Each such fibre has coefficient sum zero by the cyclic identity. Thus the product of the images of \(F_A,F_B\) in \(\mathbb Q[\Gamma]\) vanishes. The group \(\Gamma\) is finitely generated torsion-free abelian, hence free abelian, and its group algebra is a Laurent polynomial ring and an integral domain. At least one factor has zero image; call it \(F_A\) after interchanging the sides if necessary.

Consequently every signed unit exponent in \(F_A\) shares its image with a different signed unit exponent of that factor. Their differences belong to \(R\cap\mathbb Q^A\), each is supported on at most two coordinates, and their union of supports contains all \(a\) coordinates. Choose a basis from these differences. Its support union still covers \(A\), so \(s=\dim(R\cap\mathbb Q^A)\ge\lceil a/2\rceil\).

Each term of \(T\) must share its residue with another term. Distinct signed individual locations are incongruent modulo \(n\): all positive \(t_i\) are distinct and below \(n/2\). Thus every nonzero residue-fibre difference has a nonzero component in both groups. For each \(j\in B\) choose a term involving \(e_j\) and a different term of the same residue. Its projection to \(B\) is a difference of two distinct signed unit vectors and has nonzero \(j\)-coordinate. These projected relations cover \(B\) and have support size at most two. A basis of their span gives \(\dim\operatorname{proj}_B R\ge\lceil b/2\rceil\). Rank-nullity now proves (5). No assumption on primality or coprimality of \(n\) is used. \(\square\)

## 2. A complete singleton-factor theorem

Suppose \(g=\epsilon(z^a-z^{n-a})\), \(0<a<n/2\), is a singleton independent factor. Set \(D=n-2a>0\), and let \(U\) be the length-\(D\) polynomial extracted from \(H\) at coefficient indices \(a,\ldots,n-a-1\). Then \(G=\epsilon z^a S_D\), and (4) reduces to

\[
 S_n U=S_D H.
\]

Let \(e_0=\gcd(n,D)=\gcd(n,2a)\). Since \(\gcd(S_n,S_D)=S_{e_0}\) over \(\mathbb Q[z]\), this identity is equivalent to

\[
 H=(S_n/S_{e_0})Q,\qquad U=(S_D/S_{e_0})Q
\]

for some polynomial \(Q\) of degree at most \(e_0-1\). The first equality means that the coefficient string of \(H\) repeats the length-\(e_0\) block \(Q\); the second says that the block extracted starting at \(a\) repeats that same block. Because \(D\) is a positive multiple of \(e_0\), the cyclic shift of \(Q\) by \(a\) fixes it. Its coefficients therefore repeat with period \(e=\gcd(e_0,a)=\gcd(n,a)\). Conversely, such repetition makes both equations hold. Since \(H\) has zero endpoints, its period block has both endpoints zero, so \(h=(1-z)H\) also repeats with period \(e\). Conversely, if the cyclic antisymmetric \(h\) repeats with period \(e\), the sum on a period is zero, and its prefix \(H\) has exactly this repetition. We have proved the equivalence

\[
 \boxed{\text{(4) for a singleton at }a\iff h\text{ is cyclically periodic with period }\gcd(n,a).}
\tag{6}
\]

The base period is antisymmetric and nonzero. Its support size is twice the number of independent nonzero positions. Repetition \(n/e\) times multiplies the number of independent nonzero positions by \(n/e\ge3\). Therefore any singleton-factor collision has at least four unequal pairs in total. If it has exactly four, \(n/e=3\), hence \(n=3m\), \(a=m\), and the base period has one independent nonzero location \(b\). This gives exactly (2).

## 3. No two-by-two collision

The only remaining possible collision with at most four unequal pairs is \(a=b=2\) in the sense of the two support sizes. Suppose each side has two independent locations. At a primitive \(n\)-th root \(\zeta\), one factor of the cyclic product must vanish. A two-location factor, up to a sign and evaluated at \(z^n=1\), has the form

\[
 z^r-z^{-r}+\delta(z^s-z^{-s}),\qquad 0<r<s<n/2,\quad \delta\in\{-1,1\}.
\]

For \(\delta=1\) it equals \(z^{-s}(1+z^{s-r})(z^{r+s}-1)\), nonzero at every primitive root because \(0<s-r<n/2\) and \(0<r+s<n\). For \(\delta=-1\) it equals \(z^{-s}(1-z^{s-r})(1+z^{r+s})\); this vanishes at a primitive root exactly when \(n=2m\) is even and \(r+s=m\). Therefore after exchanging sides we must have a periodic factor \(g\) with first-half values \(+1,-1\) at \(r,s=m-r\), repeated in the second half (overall sign irrelevant). Put \(D=m-2r>0\), so

\[
 G=(1+z^m)z^r S_D.
\]

Let \(U,V\) be length-\(D\) blocks of coefficients of \(H\), extracted starting at \(r\) and \(m+r\). Cancelling \((1+z^m)z^r\) in (4), then multiplying by \(1-z\), gives

\[
 (1-z^m)(U+z^mV)=(1-z^D)H.
\]

For indices \(0\le i<m\), comparison of coefficients says that \(H_i\) repeats the block \(U\) with period \(D\). The definition of \(U\) imposes \(U_i=H_{r+i}=U_{(r+i)\bmod D}\) for \(0\le i<D\), so the first half actually has period \(e=\gcd(D,r)\), which divides \(m=2r+D\). The first coefficient \(H_0\) is zero. If the first-half block is constant, it is identically zero, so by reciprocity \(H=0\), a contradiction. Any nonconstant cyclic block has at least two transitions. Since \(m/e\ge3\), the number of nonzero differences \(h_i=H_i-H_{i-1}\), \(1\le i<m\), is at least \(2m/e-1\ge5\). These are independent mirror locations, contradicting the assumed two-location support. In fact whenever one factor is this periodic two-location factor, the other factor must have at least five independent locations.

This completes the proof of (2) and (3). It also implies that every full collision with support size \(k\) has

\[
 r:=\dim R\ge\max\{3,\lceil k/2\rceil\}.
\tag{7}
\]

Indeed \(k\ge4\), and the only four-location split is \(1+3\), for which (5) gives rank at least three. For \(k\ge5\) the claim follows directly from (5).

## 4. Conditional sparse probability via a lattice determinant

Condition on \(k\) unequal independent mirror pairs and give their distinct locations a uniformly random ordering. The signs may be arbitrary. All possible residue-fibre relation vectors lie in differences of signed two-coordinate vectors. There are at most \(C_0k^4\) such candidate vectors, with absolute entries at most two and Euclidean norm at most \(2\sqrt2\) (each signed two-coordinate vector has norm \(\sqrt2\)). Any collision requires at least \(r_0=\max(3,\lceil k/2\rceil)\) independent relations. Choose \(r_0\) of them and a nonsingular \(r_0\)-column minor \(M\) of their row matrix; its determinant has absolute value at most \((2\sqrt2)^{r_0}\) by Hadamard. Condition on all other positions. The remaining \(r_0\) ordered positions are uniform without replacement from \(d-k+r_0\) available locations. The inhomogeneous congruence system with matrix \(M\) has at most \(|\det M|\) solutions in \((\mathbb Z/n)^{r_0}\): if nonempty its size equals the kernel size, and the kernel injects into \(\mathbb Z^{r_0}/M\mathbb Z^{r_0}\) by \(x\mapsto Mx/n\pmod{M\mathbb Z^{r_0}}\). This argument bounds the kernel even when \(n\) is highly composite.

For \(k\le d/2\), the probability of each selected relation set is at most \((C_1/n)^{r_0}\). There is no need to union-bound over minors: for each independent row set choose any fixed nonzero minor. Union-bounding over the relation choices yields

\[
 \Pr(\text{ambiguous}\mid k)\le \left(\frac{C_2 k^4}{n}\right)^{\max(3,\lceil k/2\rceil)},\qquad 4\le k\le d/2.
\tag{8}
\]

For \(k<4\) the probability is zero. Let \(K=\lfloor n^{1/8}\rfloor\). For all sufficiently large \(n\), \(K\le d/2\). For \(4\le k\le16\) (8) gives \(O(n^{-3})\) with absolute constants. For \(17\le k\le K\), \(C_2 k^4/n\le C_2 n^{-1/2}\le n^{-2/5}\) eventually, so (8) is at most \(n^{-18/5}\) (\(\lceil k/2\rceil\ge9\)). In particular

\[
 \sup_{k\le K}\Pr(\text{ambiguous}\mid k)\le C_3n^{-3}.
\tag{9}
\]

This estimate is independent of the Bernoulli bias and of the support-sign pattern. The increasing rank in (5), not merely the fixed rank three, is what eliminates the divisor/logarithmic loss in the previous manuscript.

## 5. Uniform worst-bias bound and its sharpness

For iid Bernoulli(\(p\)), \(k\sim\mathrm{Bin}(d,2p(1-p))\), with mean \(\mu\le np_*\). If \(p_*\ge n^{-7/8}/10\), use the [linear-rarity bound from the preceding proof](marginal-graph-threshold-agent27.md),

\[
 A_n(p)\le 2^{\tau(n)+1}\exp[-np(1-p)/2048].
\]

Since \(p(1-p)\ge p_*/2\), and \(\tau(n)=n^{o(1)}\), this is \(O(n^{-3})\) uniformly in this regime. Also \(np_*>1\) eventually. If \(p_*< n^{-7/8}/10\), then \(\mu<n^{1/8}/10\). The elementary binomial bound \(\Pr(k\ge K)\le(e\mu/K)^K\) makes the tail \(O(n^{-3}\min(1,\mu^4))\): for \(\mu\le1\), factor off \(\mu^4\) and use \((e/K)^K\); for \(\mu>1\), \(e\mu/K\le e/9<1\) eventually. In the range below \(K\), (9) is multiplied by \(\Pr(k\ge4)\le\min(1,\mu^4/24)\). Combining and absorbing the finitely many small \(n\) into the constant proves (1), including \(p=0,1\).

For \(n=3m\to\infty\) and \(p=1/n\), the exact four-pair contribution (3) is \(\bigl(\tfrac23 e^{-1}+o(1)\bigr)n^{-3}\): \(4\lfloor(m-1)/2\rfloor\sim2n/3\), \(u\sim1/n\), and \(\lambda^{d-4}\to e^{-1}\). Thus the uniform worst-bias exponent is exactly three. This does not claim this is the full leading constant; larger support collisions may contribute.

## 6. Sharp graph-classification error for arbitrary alphabets

For every symbol \(a\) of iid mass \(p_a\), apply (1) to its indicator. Because \(\min(1,x^4)\le x\) for \(x\ge0\),

\[
 \sum_a A_n(p_a)\le C n^{-2}\sum_a\min(p_a,1-p_a)\le Cn^{-2}.
\]

The countable union bound is legitimate also for countably infinite alphabets. On the complementary event every indicator is determined up to its own reversal. Exactly as in the graph theorem, a valid collection of per-symbol reversal choices must be constant on every connected component of the graph of unequal mirror-pair letters. Conversely every component flip preserves every separate indicator histogram. Thus both the marginal two-moment and full marginal-histogram equivalence classes consist exactly of the \(2^C\) component flips (where \(C\) is the number of edge-containing components), except with probability \(O(n^{-2})\).

**Matching lower bound for the actual equivalence class.** Take \(n=3m\), uniform alphabet size \(q=n\). Fix a symbol \(a\). For each \(b\in\{1,\ldots,m-1\}\) other than a central location \(b=m/2\), let \(s\) be the binary length-\(m-1\) word with its sole 1 at \(b\). Require the indicator of \(a\) to equal one of the two words

\[
 s\,1\,s\,0\,s\quad\text{or}\quad s\,0\,s\,1\,s.
\]

There are exactly \(4\lfloor(m-1)/2\rfloor\) distinct occurrence sets. Require additionally that the four positions opposite the occurrences of \(a\) in their mirror pairs contain four distinct symbols, each of which appears nowhere else. Then the graph component of \(a\) is exactly a four-leaf star. Flip just the mirror pair at positions \(m,2m\). This is not a whole-component flip. Each leaf indicator either stays unchanged or is reversed. The center indicator changes between the two displayed words, which have **identical full substring-count histograms**: if \(P_s(x,y)=\sum_{i=0}^{m-1}x^i y^{w_i}\) is the prefix length/count polynomial and \(w_{m-1}=1\), the first word has prefix polynomial

\[
 P_s(x,y)(1+x^m y^2+x^{2m}y^3),
\]

and the second has prefix polynomial \(P_s(x,y)(1+x^m y+x^{2m}y^3)\). The two second factors are reciprocal under \((x,y)\mapsto(x^{-1},y^{-1})\) with monomial multiplier \(x^{2m}y^3\), so the products of the full prefix polynomials with their inverse-variable versions agree. These products encode all signed length/count differences of prefixes, hence all positive-length substring-count histograms. Thus the extra mate really shares all marginal histograms; it is not merely an indicator-ambiguity event that might fail to give a valid word.

For one fixed center and occurrence set the event probability is exactly

\[
 q^{-4}\frac{(q-1)_4}{q^4}(1-5/q)^{n-9}\sim e^{-5}n^{-4}
\]

at \(q=n\). Events for a fixed center are disjoint. For different centers they are incompatible if their required occurrence sets overlap; otherwise their joint probability is at most \(q^{-8}\). There are \(O(n^2)\) events total, so the sum of all pairwise joint probabilities is \(O(n^{-4})\). Bonferroni's inequality gives failure probability at least \((\tfrac23 e^{-5}+o(1))n^{-2}\) along \(3\mid n\). This proves sharpness of the uniform graph-classification exponent, including the stronger full-histogram observations.

## Diagnostics and status

- [`sparse_collision_rank_agent27.py`](../sims/sparse_collision_rank_agent27.py), exact integer/rational-free arithmetic, checks all 937,216 nonempty disjoint ternary cyclic antisymmetric splits through \(n=18\). Of 2,776 cyclic-zero splits, every one satisfies (5). It checks 296 singleton-side cyclic cases against (6), and all 152 full-identity splits against the four-pair classification and rank bound. There are 24 distinct four-pair profiles across these lengths. Independently compares full substring histograms for 1,769 interleavings. PASS.
- [`sparse_two_by_two_agent27.cpp`](../sims/sparse_two_by_two_agent27.cpp) independently enumerates all 5,264,544 normalized two-by-two splits through \(n=65\), using exact sparse polynomial coefficient equality. No solutions, as proved in Section 3.
- The general claims are analytic, not inferred from these finite tests. All novelty claims here are relative to the prior dossier and the preceding Agent 27 companion. The original paper's known interleaving construction is not claimed new; its use in a sharp sparse-error lower bound for actual marginal graph classes is the new result. Independent review and scoped literature priority remain pending.
