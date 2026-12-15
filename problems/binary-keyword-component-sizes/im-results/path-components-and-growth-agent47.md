# Every positive class size occurs for every binary keyword; maximum sizes for two families

Agent 47, 2026-12-15. Complete author-level candidate for Bates–Morrison–Rogers–Serafini–Sood, Open Problem 4.3 of arXiv:2503.11055v1 (the third question in Section 4), and partial answer to 4.4. Independent nonauthor review and final scoped literature assessment pending.

## 1. Source and exact scope

Erik Bates, Blan Morrison, Mason Rogers, Arianna Serafini, Anav Sood, *A new combinatorial interpretation of partial sums of m-step Fibonacci numbers*, [arXiv:2503.11055v1, 2025-03-14, Section 4](https://arxiv.org/html/2503.11055v1#S4); published in [JIS 28 (2025), Article 25.6.6, November 24](https://cs.uwaterloo.ca/journals/JIS/VOL28/Bates/bates5.html). A fixed binary keyword a of length m+1, m>=1, defines an undirected graph on all binary n-words: an edge replaces one contiguous a by its bitwise complement or conversely. Its connected components are precisely the equivalence classes in the source. Problem 4.3 asks which class cardinalities can occur, for keywords beyond the previously treated Fibonacci triple keywords, as word length varies. We prove that every positive integer occurs for EVERY keyword and explicitly construct a path component of that cardinality. This is not a conjecture about merely possible graph sizes outside the literal rewrite model.

The unbordered-difference all-length isomorphism theorem for 10000 and 01000 (source 4.1) was independently rediscovered during this investigation, but **is prior**: Chen-Yu Chu, [Position-colour-preserving isomorphisms of binary rewrite graphs with unbordered difference words](https://doi.org/10.5281/zenodo.23615596), version 0.3.0, October 24, 2026, explicitly resolves this question. Its deposit credits an earlier investigation (2026-09-21, [trureturing #9241](https://github.com/the-omega-institute/trureturing/issues/9241)). No original claim or count for 4.1. Searches on December 15, 2026 for the authors, all class sizes, Open Problem 4.3/20, and binary rewrite graph maximal sizes surfaced the source and the prior 4.1 solution, not a resolution of 4.3. This preliminary search is not an independent priority certificate. Source 4.2 is not resolved here.

## 2. Difference coordinates and minimal period

Use indices starting at zero. For a binary word x=(x_0,...,x_{n-1}), define its difference word y=D(x), y_j=x_j XOR x_{j+1}, 0<=j<n-1. Let b=D(a), of length m. The data x_0 and y uniquely determine x. A move of colour i (starting at original position i) is legal exactly when y[i:i+m]=b: equality of consecutive differences says the original substring is either a or its complement. Applying the move flips all m+1 original bits at i,...,i+m. In difference coordinates this toggles exactly y_{i-1} and y_{i+m} when those positions exist; all internal difference bits remain unchanged.

A period d of b, 1<=d<=m, means b_j=b_{j+d} whenever both indices are valid. Let p be its least positive period. Then b is the initial length-m segment of the infinite p-periodic sequence c_j=b_{j mod p}. If two occurrences of b start at distance d with 0<d<p, their overlap would imply period d, impossible. Each consecutive p-bit segment of c has the same number W of ones. Flipping exactly one fixed residue class modulo p gives another p-periodic sequence with W+1 or W-1 ones in each p-bit segment (all flipped bits have identical original value).

## 3. Complete solution of the class-size question

**Theorem 1.** For every keyword a of length m+1, every integer s>=1 occurs as the cardinality of a connected component of its rewrite graph for some n. For s>=2, the component is an induced path on s vertices at the explicit length
\[
n=m+(s-2)p+1,
\]
where p is the least positive period of D(a). If p>=2, the same size occurs at every greater length too. If p=1, every nontrivial component at n>=m+1 has at least n-m+1 vertices, and the construction realizes this lower bound. Thus the set of possible sizes (union over n) is exactly the positive integers for every keyword. In particular for nonconstant differences each size is realized at arbitrarily large lengths. For constant differences, a fixed nontrivial finite size cannot persist at arbitrarily large n; this clarifies the possible stronger interpretation of the source's asymptotic wording.

**Construction and proof.** Size one is immediate at n<=m (or by taking a difference word avoiding b). Fix s>=2, put t=s-1 and N=n-1=m+(t-1)p. In the p-periodic background c_0,...,c_{N-1}, toggle the right defect positions
\[
m+kp,\qquad 0\le k\le t-2 .
\]
This is y^(0). Choose x^(0)_0=0 and reconstruct the original word. For j=0,...,t-1 apply the move at i=jp, defining x^(j+1). We prove these moves are legal and identify **all** legal moves at each state; it is not sufficient just to exhibit a path in a larger component.

After j moves the difference word equals c with exactly the following defects:
\[
L_j=\{kp-1:1\le k\le j-1\},\qquad
R_j=\{m+kp:j\le k\le t-2\}.
\]
Initially this is the construction. At the move jp the right boundary m+jp, if present, removes its initial right defect, and the left boundary jp-1, if present, creates the new left defect. The two displayed defect sets are disjoint, with the left set strictly before the right; these formulas follow also by direct parity cancellation. For 0<j<t the clean interval from (j-1)p through m+jp-1 contains the full occurrences at (j-1)p and jp. At j=0 only the occurrence at 0 is intended, and at j=t only the one at (t-1)p. These intended starts are legal; in particular each forward move exists.

We now exclude every other start i. For 0<j<t, if i<(j-1)p and i is less than p positions before it, simultaneous occurrence would give a period smaller than p. Otherwise i+p-1 <= (j-1)p-1. Its first p bits lie entirely in the left defect region [0,(j-1)p-1], which is the p-periodic background with exactly the residue p-1 toggled. Those p bits have a number of ones different from W, so cannot be the first p bits of b. If (j-1)p<i<jp, the distance from an intended start is smaller than p, impossible. If i>jp and i-jp<p, the same overlap argument applies. Otherwise i>=jp+p and its last p bits lie in the right defect region [m+jp,N-1]; this is the periodic background with exactly residue m mod p toggled. Its number of ones differs from W, so cannot be the last p bits of b. At j=0 there is no candidate to the left of 0; the right argument is identical. At j=t there is no candidate to the right of (t-1)p; the left argument is identical. Empty regions and p=1 cause no exception (the strict-distance cases are then empty).

Hence the legal starts are exactly j-1 and j in units of p, omitting unavailable endpoints. The moves are involutions, so these edges go to the previous and next displayed states and nowhere else. The states are distinct: for j<k, their difference in the original binary word is the XOR of the distinct interval masks beginning at jp,...,(k-1)p, which is nonzero at the smallest starting position jp. Therefore the component has exactly t+1=s vertices and is a path.

For p>=2, extend y^(0) on the right by any number of copies of e=1-b_{m-1}. In all path states except the last, these bits stay e; after the last move the first appended bit toggles and the rest stay e. Old windows have unchanged eligibility. Every new window whose last bit is beyond the first appended bit fails its last-bit test. The only other new start is (t-1)p+1, whose last bit is the first appended bit: it fails until the last move; afterward it is at distance one from the last intended occurrence, forbidden since p>=2. Thus extension preserves the exact path component, at any n above the stated length.

For p=1 the difference word b is constant. If a legal start i has a neighboring valid start i+1, the m-1 shared bits match b, and the single new boundary bit is toggled by move i. Thus i+1 is legal at one of the two ends of the edge i. Similarly for i-1. Hence in a nontrivial component every valid starting position occurs as an edge colour. The n-m original interval masks are linearly independent over F_2, by the smallest nonzero start argument. The affine span of the vertices of any such component contains their linear span in its direction space; therefore the component contains at least n-m+1 vertices. Our path construction has p=1 and n=m+s-1, attaining this bound. QED.

## 4. Unbordered difference patterns: exact maximum formula

Let M_a(n) be the largest size of a component. Suppose m>=2 and b is unbordered (has no nonempty proper prefix equal to its suffix, equivalently p=m). We give exact finite M_a(n), and hence its exponential growth. The all-length isomorphism itself is prior as noted above; the following analysis is a separate maximum-size result.

**Spacing lemma.** In an entire connected component the set S of all edge colours (all ever-legal starts) is pairwise spaced by at least m.

Proof. Explore the component by a walk visiting every vertex, accumulating the set of colours seen legal. At the initial word, two overlapping occurrences contradict unborderedness. If a new colour j becomes legal after flipping colour h, then some internal difference bit of its window was toggled, so 0<|j-h|<=m. Colour h stays legal after its own flip; simultaneous overlapping occurrences are impossible. Thus |j-h|=m. Consider the first step at which the accumulated set would contain two starts at distance less than m. Before the step the accumulated set S_old is m-spaced; h belongs to it. If some old colour i satisfies i<j<i+m, then h cannot equal j-m (it would be too near i), hence h=j+m. The overlap coordinates between the windows at i and j are r in [j,i+m-1]. Any flip that can change such r begins at r+1 or r-m. Those starts are at distance <m from i except for i+m; the latter is at distance <m from h. None is in S_old. Therefore the overlap was never changed by any prior flip, including the present flip h, from a vertex where i was legal to the present vertex where j is legal. The overlap would be both the suffix of b from the old occurrence and the prefix of b from the new one, contradiction. The case j<i<j+m is the reversal of the argument. If several new colours become legal simultaneously, they too are m-spaced by simultaneous occurrence. This proves the lemma.

Fix a reference vertex in the component. Each vertex is uniquely described by parity z_i in {0,1} of moves i in S, because the original interval masks are linearly independent. Split S into maximal chains of consecutive starts at distance exactly m; different chains have gaps >m. For an internal difference coordinate of the occurrence window at i, only two other colours in S can change it: i-m changes its first bit, and i+m changes its last bit, if these colours exist. These coordinates are distinct because m>=2. All other bits are fixed correct, since i occurs somewhere in the component. Consequently colour i is legal exactly when each neighboring chain coordinate z_h equals a required bit alpha_(i,h). On the edge {i,h} of a chain the forbidden pair is
\[
(z_i,z_h)=(1-\alpha_{h,i},1-\alpha_{i,h}).
\]
If that pair is present neither coordinate can ever flip; no other move changes them. This is impossible in our component since both colours occur. Thus each actual vertex satisfies all these path-local two-variable constraints. Conversely on satisfying assignments, toggling z_i preserves the constraints if and only if all its neighboring parities equal their required bits; this is exactly the literal move rule. The solution graph for the forbidden-pair constraints on a path is connected: remove an end variable, first putting it at its safe value (the one which never restricts its neighbor), then use induction on the shorter path, then restore the desired end value. The safe-value step is legal because it preserves all constraints. This proves that the component is exactly the Cartesian product of the satisfying-assignment graphs for its chains, not merely a subgraph or upper bound.

For a chain of t variables with one forbidden pair per edge, the number of satisfying assignments is at most F_(t+2), with F_0=0,F_1=1. Indeed the vector of counts of assignments ending in each bit starts at (1,1); the next counts are one sum of both previous counts and one of the previous counts, in some order. Sorting the pair, induction bounds it coordinatewise by (F_(t+1),F_t). Equality is attained when every forbidden pair is (1,1), by the independent sets of a t-vertex path. This case is literally realized by choosing the t consecutive disjoint difference windows all equal to b at once; they start at 0,m,...,(t-1)m, and the original word has length mt+1. The spacing lemma rules out any other colour and the parity constraints all forbid (1,1).

If the component chains have lengths t_1,...,t_q, their original-bit intervals have respective lengths mt_j+1 and are disjoint across chains. Therefore
\[
\boxed{M_a(n)=
\max\left\{\prod_{j=1}^q F_{t_j+2}:\
q\ge0,\ t_j\ge1,\ \sum_{j=1}^q(mt_j+1)\le n\right\}.}
\]
The upper bound is the preceding argument. For the lower bound concatenate the independently realizable maximal chains on disjoint original word segments and append arbitrary spare letters. All within-segment paths are literal moves of the whole word, so the component contains the product of those vertices (additional legal moves can only enlarge it). This proves equality. The empty product is one.

For m=2, put phi=(1+sqrt(5))/2. The inequalities F_(t+2)<=phi^(t+1/2) for t>=1 follow from t=1,2 and the Fibonacci recurrence, using phi^2=phi+1. A single chain of length floor((n-1)/2) realizes the matching exponent. Thus lim M_a(n)^(1/n)=sqrt(phi).

For m>=3, F_(t+2)<=2^((mt+1)/(m+1)): equality at t=1, and all successive ratios F_(t+3)/F_(t+2) belong to [3/2,5/3] (start 3/2, map r to 1+1/r); 5/3<2^(3/4)<=2^(m/(m+1)), since 625<648. Therefore M_a(n)<=2^(n/(m+1)), while disjoint singleton chains give M_a(n)>=2^floor(n/(m+1)). The growth base is exactly 2^(1/(m+1)). This applies in particular to the m-step Fibonacci keyword a=1^m0, since its difference word is 0^(m-1)1. The m=2 growth agrees with the cited Fibonacci representation result; no priority claim for that special case.

## 5. Constant difference patterns: exact finite coefficient formula and growth

A constant difference pattern is equivalent under source seminegation to b=0^m, hence to the keyword pair 0^L and 1^L, L=m+1>=2. In the monoid with relation A^L=B^L let z denote their common power. It is central because it commutes with A in its first expression and B in its second expression. Every positive word is equivalent under the literal substitutions to z^k u, where u consists of alternating positive A/B runs with lengths in [1,L-1]. To see this, extract any complete L-block, commute it to the front, and continue; commuting is itself realized by substitutions (e.g. A^L B ~ B^L B = B B^L ~ B A^L). Deleting a complete block in the free product C_L*C_L gives its ordinary unique reduced word; extracting all blocks thus yields precisely the reduced group word u. The free-product normal form can equivalently be implemented by the deterministic run stack: if the next letter has the last run's type, increment its exponent modulo L and remove on reaching L; otherwise append a run of exponent one. For a fixed original length n, the integer k=(n-length(u))/L is uniquely fixed. Every substitution preserves the group element. Conversely two words with the same group element and n reduce by the described literal substitutions to the same representative z^k u. Thus components are exactly group-element fibers of positive words of fixed length.

The positive directed Cayley graph is a tree of directed L-cycles. This follows directly from the alternating reduced-word normal form: along a cycle of one generator, every excursion in the other generator belongs to its own attached branch and must return to the same vertex before moving elsewhere on the cycle. No branch can reconnect to a different vertex because that would identify two distinct reduced words.

Let U(z) be the ordinary generating series of nonempty first returns to the identity that begin with A. By symmetry the B-first series is the same. In the first-return A cycle, all L successive A edges must be followed; at each of its L-1 intermediate vertices one may perform an arbitrary sequence of B-first returns to that vertex, before taking the next A edge. All these excursions have series U by translation symmetry. Therefore
\[
U(z)=z^L(1-U(z))^{-(L-1)},\qquad R(z)=\frac{1}{1-2U(z)}
\]
for the full return series R (arbitrary first-return concatenations). If the target group element has reduced positive length ell, reaching it requires the unique directed itinerary of ell successive forward edges along its reduced syllables: each intermediate vertex separates the remaining branch or forward cycle arc from the starting point. The first-hit series for one such edge is z/(1-U(z)), since before following it all excursions must use the other generator and return. Multiplication along the obligatory itinerary and arbitrary post-hit returns gives
\[
G_\ell(z)=R(z)\left(\frac{z}{1-U(z)}\right)^\ell .
\]
This argument counts all positive words and only those ending at the specified target. Each ell>=0 occurs as a reduced length (take alternating letters), and n-ell must be a nonnegative multiple of L. Writing u(x)=x(1-u(x))^{-(L-1)}, we obtain the exact finite maximum
\[
\boxed{M_a(n)=
\max_{0\le k\le\lfloor n/L\rfloor}
[x^k]\frac{(1-u(x))^{-(n-Lk)}}{1-2u(x)}.}
\]

For L>=3 put r=(L-1)^((L-1)/L)/L. At z=r the nonnegative series U converges to 1/L: its successive formal iterations from zero are increasing and bounded by 1/L at r, hence by monotone convergence their limit solves the fixed point equation there; u(1-u)^(L-1) has its unique maximum at u=1/L, yielding equality. Thus R(r)=L/(L-2), and r/(1-U(r))=(L-1)^(-1/L)<1. Coefficient nonnegativity in G_ell gives the uniform bound
\[
 M_a(n)\le\frac{L}{L-2}\, r^{-n}.
\]
For n=Lk, the identity fiber has size at least 2[x^k]u(x)=2/k binom(Lk-2,k-1), by Lagrange inversion. Stirling's formula yields exponential base r^(-1) per original letter; monotonicity of M_a(n) (append a fixed letter to every word in a component) fills the other residue classes. For L=2 use the seminegation equivalence to swapping adjacent unequal letters: components are indexed by weight, so M_a(n)=binom(n,floor(n/2)) and growth base 2. Thus for every constant-difference pattern
\[
\lim_{n\to\infty}M_a(n)^{1/n}=
\frac{m+1}{m^{m/(m+1)}}.
\]

For every m>=2 this is strictly faster than the unbordered/Fibonacci case above. For m=2, 3/2^(2/3)>sqrt(phi), and for m>=3 the (m+1)-st power of the constant-difference base is (m+1)^(m+1)/m^m>m+1>2. This answers the existence of faster keywords in source 4.4 and gives exact maximum-size formulas for both whole families. For arbitrary intermediate-border patterns only the existence of the exponential limit is established here: concatenation gives M_a(n+n')>=M_a(n)M_a(n'), so Fekete's lemma applies, and the trivial independent-mask bound is M_a(n)<=2^max(0,n-m). The full all-keyword growth classification remains open in this dossier. The [companion theorem](periodic-maximum-agent47.md) proves that no keyword is slower than the Fibonacci keyword even pointwise, gives explicit finite formulas for the unbordered case, and solves the repeated-unbordered family.

## 6. Reproduction and scope

The analytic proof of Theorem 1 does not depend on enumerative evidence. The companion [literal checker](../sims/keyword_components47.py) constructs paths for all difference words through length 9 and many sizes/padding lengths; it independently uses original-bit replacements, not the difference move oracle, to check every neighbor at every proposed path vertex. It exhausts small literal graphs to check unbordered spacing and finite maximum formula and constant-difference component sizes/maxima against the reduced-word and generating-series model. Hosted push replay pending. Source 4.3 is a complete candidate, not independently accepted or internally verified. Source 4.1 is prior; 4.2 remains open; 4.4 is partial. No verified original count increment.
