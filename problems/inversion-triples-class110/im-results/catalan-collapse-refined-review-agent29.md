# Independent A review: Class 110, Catalan-label collapse, and refined distributions

Agent29, 2026-12-04. **Mathematical ACCEPT (independent A)** of Agent19's complete analytic manuscript, exact blob bd3beef0ad2febf1baa7b3a150859f805eea4e2b, [central-binomial-agent19.md](central-binomial-agent19.md). The shorter proof below reconstructs the literal avoidance constraints, removes the two-label kernel computation from the univariate A proof, and adds exact maximum and zero-count refinements. A second eligible independent review and final priority confirmation remain necessary for promotion. The refinements are companion results, not extra original-problem counts.

## 1. Statement and source

Write A=I(101,102,110), B=I(021,101,110), D=I(021,100,101), with I the class of inversion sequences avoiding all listed subsequence patterns (strict inequalities and repetitions interpreted literally). Each empty class count is 1. For n>=1, all three have

g_n = binom(2n-2,n-1).

The original assertion is A~D, Callan–Jelínek–Mansour, *Inversion sequences avoiding a triple of patterns of 3 letters*, EJC 30(3) (2023), #P3.19, Conjecture 2(1), Class 110. [Publisher and DOI](https://doi.org/10.37236/11603). The published abstract explicitly gives the two pattern triples, and the published text indexed in a full-text mirror identifies Conjecture 2 and Class 110. The authors already identify B~D; no novelty claim is made for that unrefined equality. University-hosted earlier manuscript uses different conjecture numbering; the final published wording is the target. Dated independent search 2026-12-04 for both exact triples, Class 110, the conjecture, and citing inversion-sequence literature found no later explicit resolution. Later enumeration papers located on quadruple Classes 152/207 and larger forbidden sets do not resolve this triple assertion. This is bounded favorable priority evidence, not proof of global novelty. Direct full PDF page imagery was not available; the directly retrieved published abstract and indexed text establish the literal target, while the original author's primary-text check remains pinned.

## 2. A: single-label Catalan tree and a stronger exact formula

Use 1-based positions, so 0<=e_i<i. Delete the compulsory first zero and replace each surviving value v by max(0,v-1). Every forbidden witness of A in the resulting word lifts: its positive top(s) have unique preimages, and a lower value that became zero is still strictly lower than them. The inversion bounds are preserved. Conversely, prepend zero, increment each old positive, and choose independently whether each old zero becomes 0 or 1. Every child has its unique parent and choices. Witnesses with first entry >=2 descend to the parent; hence the only additional obstructions are a 1 followed by 0 with another 1 before or after that 0 (110 or 101), and a 1 followed by 0 followed by an entry >=2 (102).

Let k be the number of zeros, h the number of trailing zeros, and a=k-h. The following exhaustive child list reconstructs the author's rule.

* Change no old zero. The new state is (a+1,h) for a>=1, or (0,h+1) for the all-zero parent.
* Change a nonempty suffix of the ordered list of old zeros to 1. Then all retained zeros precede all 1s, so none of the new obstructions can occur. The new labels are (i,0), once each for 1<=i<=k.
* Otherwise exactly one old zero (at ordinal i) is changed and some later zero is retained. Every such later zero must follow the last old positive by 102. Precisely max(a,1)<=i<=k-1, and the new state is (i,k-i).

All choices in the third case satisfy both obstructions. These cases are disjoint, including the all-zero parent and h=0. Thus the original rule is correct.

**New collapse.** On every nonzero word put L=a+2h=k+h. Its children have labels exactly 1,2,...,L+1, each once: the second case gives 1..k, the third gives k+1..k+h in reverse order, and the first gives L+1. This is the ordinary Catalan generating tree, regardless of the retained separate statistics. The all-zero spine at length r>=1 has its unique all-zero child and exactly one nonzero child of each label 1..2r-1. The empty root has only the all-zero child. This proves an isomorphism of every nonzero descendant subtree with the corresponding Catalan-label tree. No kernel calculation is needed.

Let C=1+t C^2, C(0)=1. A Catalan-label node L has descendant series C^(L+1), counting the node itself at degree zero. Indeed these series satisfy
D_L=1+t sum_(j=1)^(L+1) D_j,
since t sum_(j=1)^(L+1) C^(j+1)=C^(L+1)-1. These recurrences have a unique coefficientwise solution by induction on t-degree for all L simultaneously.

The first nonzero child of an all-zero word of length r has maximum 1 at length r+1. At every later left-growth step the maximum increases by exactly one: the previous maximum is positive and is incremented, while any new 1 is smaller. Therefore at length n, maximum M>0 uniquely fixes the exit parent length r=n-M. Its count is

[t^(M-1)] sum_(L=1)^(2r-1) C^(L+1)
 = [t^M] C^(2r-1)
 = (2r-1)/(2n-1) binom(2n-1,M)
 = binom(2n-2,M)-binom(2n-2,M-1).

The second equality uses the elementary Catalan power coefficient (Lagrange inversion); the last is Pascal's identity, with binom(N,-1)=0. The formula also holds for M=0 (exactly the all-zero word). It telescopes over M=0..n-1 to g_n. Thus it strengthens the author's all-length result to an exact maximum distribution. Equivalently, the sequence is explicitly encoded by an all-zero exit and a Catalan descendant path, or by a ballot path counted by the displayed difference.

## 3. B and D: explicit bijection and direct marked-cut enumeration

For any nonempty inversion sequence, 021-avoidance is equivalent to weak increase of its positive subsequence: a positive descent together with the compulsory initial zero is 021, and every 021 contains a positive descent.

In B, any positive value appearing before the last zero must occur exactly once in the entire word. If it occurred twice before that zero we would have 110; if another occurrence followed the zero we would have 101. Conversely, with a weakly increasing positive subsequence, this condition excludes both 101 and 110 (their lower entry must be zero).

In D, 100 permits at most one zero after a positive. If this internal zero exists, 101 forces every positive after it to be strictly larger than the last positive before it. Conversely these restrictions suffice, since a positive descent is already excluded.

**Direct bijection B->D:** Leave the initial zeros unchanged. If there are internal zeros, keep the last of them and replace every earlier internal zero by the most recent positive entry. The positive values before the kept zero were distinct singletons, so the resulting prefix is weakly increasing and the suffix values strictly exceed every prefix positive. Replaced entries meet the inversion bounds because their copied positive occurred at an earlier index. If there is no internal zero, use the identity. The inverse changes every copy after the first of each equal positive run before the sole internal zero back to 0; keep that zero and all other entries unchanged. Consequently the bijection preserves length, maximum, initial zero-run length, and the set of positive values. This provides a concrete refinement of the already-known B~D equality; the refinement's external priority is not separately certified.

For D with an internal zero, delete it and decrement every subsequent entry by one. This produces a weakly increasing inversion sequence of length m=n-1 with a mark at its last positive before the deleted zero. The post-cut entries remain >= that positive and satisfy the new bounds because indices decreased by one. Inverse: insert zero after a marked positive and increase the subsequent entries by one. The suffix may be empty. Thus D is the disjoint union of unmarked increasing words of length n and words of length n-1 marked at a positive entry.

Weakly increasing inversion sequences correspond to Dyck paths by taking e_i to be the number of downsteps before the i-th upstep. Their ordinary series is C. The number b of initial zeros is the initial ascent length, with series

P(t,z)=1/(1-t z C).

Indeed a path with initial ascent b factors as b upsteps and b successive first descents, each followed by an arbitrary Dyck subpath, giving (t C)^b. This includes the empty path. A marked positive is counted by the operator t d/dt - z d/dz. The univariate D series is therefore C+t(t C'-t C^3)=1+t/sqrt(1-4t), using C'=C^3/(2-C). This independently establishes the literal conjecture and B as well.

## 4. Exact zero-count refinements

For each class let G_A(t,z), G_B(t,z), G_D(t,z) count length by t and total zeros by z, including the empty word with weight 1. Put G(t)=1+t/sqrt(1-4t).

**A.** The author's positive-trailing-zero phase has series
Phi(x,y)=t^3 x y/((1-t y)((1-t x)^2-t)),
marking a and h respectively. Independently, a phase starts with a,h>=1 at length a+h+1. A history consists of increments (a+1,h) and transfers (a+d,h-d), 0<=d<h. Given final a,h, compensate each transfer d by d extra initial trailing zeros; the history is feasible exactly when final h>=1. The independent weights of increments and transfers are t x and t^(d+1)x^d. Summing the geometric history gives the displayed expression. Include the all-zero spine to get the pre-boundary series
P_A(t,z)=1/(1-t z)+Phi(z,z).
For h=0 (nonzero word), the boundary label a evolves by a->1..a+1. Entry from a pre-boundary parent with k zeros gives each i=1..k once. Writing F=G_A-P_A, S= t z(P_A(t,1)-P_A(t,z))/(1-z), the recurrence is
(1-z+t z^2) F = (1-z) S+t z F(t,1).
All divided differences are polynomials coefficientwise, so no ambiguity at z=1. Using F(t,1)=G-P_A(t,1), we obtain the compact identity

(1-z+t z^2) G_A(t,z)
 = (1-z) [1+t^3 z^2/((1-t z)^2-t)] + t z G(t).

This determines the coefficients as formal series, or by the proven recurrence. Differentiating at z=1 gives
(d/dz)G_A(t,1)=(1-t)/t [G(t)-P_A(t,1)].
The pre-boundary coefficients grow exponentially slower than 4^n (their rational denominator has its nearest singularity at (3-sqrt(5))/2>1/4). Consequently the exact expected number of zeros is
3-2/n - ([t^(n+1)]P_A(t,1)-[t^n]P_A(t,1))/g_n,
and tends to 3.

**B.** The author's left-tree rule also checks directly. Let b be the initial zero count, l the remaining zeros. The deletion preserves 021 and the two repeated-positive obstructions. Old zeros can be changed only in the initial block, before any old positive. If l>0 at most one changes (otherwise a later retained zero yields 110); if l=0 the suffix/singleton split of the ordered block applies. Thus the rules are
(b,l)->(b+1,l) always;
if l=0, (i,0) for 1<=i<=b and (i,b-i) for 1<=i<b;
if l>0, (i,b+l-i) for 1<=i<=b.
When l=0, the boundary is exactly the weakly increasing class, and its nonempty series F0(x)=t C x/(1-t C x). Let I(x,y) mark interior b,l. Summing the geometric child lists gives
K(x,y) I(x,y)=t x I(y,y)+t x F0(y)-t y F0(x),
where K(x,y)=y-x+t x(x+1-y).
There is a unique t-adic polynomial-coefficient root X=X(t,y), X(0,y)=y, satisfying X=y+t X(X+1-y); it is divisible by y. Substitution is legitimate coefficientwise. Cancel t X in the kernel equation (or work in the formal fraction field):
I(y,y)+F0(y)=y F0(X)/X.
Hence

G_B(t,z)=1+t C z/(1-t C X(t,z)).

At z=1, X=C and this reduces to G. Let Delta=sqrt(1-4t)=1-2t C, so 2-C=C Delta and 1/C=(1+Delta)/2. Differentiating the root equation gives X_z(t,1)=1/(C Delta). Therefore
(d/dz)G_B(t,1)=t/Delta + (t^2/2)(Delta^(-3)+Delta^(-2)).
For n>=2 the exact mean is

E_B[zeros] = (n+3)/4 + 4^(n-2)/(2 binom(2n-2,n-1)).

In particular it is n/4+sqrt(pi n)/8+O(1). The n=1 mean is 1.

**D.** With P(t,z)=1/(1-t z C) as above, insertion of the internal zero adds one zero, and the mark is at a positive. Thus

G_D(t,z)=P(t,z)+t z (t d/dt-z d/dz)P(t,z).

If one tracks initial rather than total zeros, the same expression with t instead of t z applies to both B and D by the direct bijection.

## 5. Limiting laws (analytic, not empirical)

For a uniformly random class member of length n, let Z be its total zero count and M its maximum.

* In A, Z converges in law to the distribution p_k=k/2^(k+1), k>=1. To see this without uniform analytic assumptions in z, extract a fixed z^k from the identity in section 4, dividing the polynomial kernel in formal z. The non-G part is rational in t with singularities outside |t|<=1/4 (for fixed k its denominators involve powers of 1-t). The coefficient multiplying G is [z^k] t z/(1-z+t z^2), a polynomial in t. For fixed j, g_(n-j)/g_n->4^(-j), giving limit [z^k] z/(2-z)^2=k/2^(k+1). The masses sum to 1. The pre-boundary weight is exponentially negligible, so the word ends in a positive with probability tending exponentially to one. The exact maximum formula gives P(n-M>=r)=binom(2n-2,n-r)/binom(2n-2,n-1). For r/ sqrt(n)->x>=0 the product of successive binomial ratios tends to exp(-x^2), by taking logarithms and using the first-order expansion. Thus (n-M)/sqrt(n) converges to the Rayleigh-type law with survival exp(-x^2).

* In D, the unmarked increasing words have proportion C_n/g_n=(4n-2)/(n(n+1))->0. A marked word has length m=n-1, with its Dyck path weighted by m-b (number of positive entries), and the mark chosen uniformly among these entries. Under a uniform Dyck path, initial ascent b has mass
P_m(b=a)=[t^(m-a)]C^a/C_m
= a binom(2m-a,m)/((2m-a) C_m).
For every fixed a>=1 this tends to a/2^(a+1). The limiting masses sum to 1, so b/m->0 in probability. Weighting by (m-b)/m therefore changes the path law by total variation o(1): this bounded weight tends to 1 in L1 and its expectation tends to 1. Consequently Z=b+1 in the marked case converges to P(Z=k)=(k-1)/2^k, k>=2. Also, by reflecting and reversing Dyck paths the final descent length has the same limit as b. Except when the mark is the last entry (probability o(1), since m-b is of order m), insertion increases the maximum by one. If the final descent length is d, then the original maximum is m-d, and the new maximum is n-d. Hence n-M in D, and by the bijection in B, converges to p_k=k/2^(k+1).

* In B, Z/n converges in law to Uniform[0,1/2]. Indeed under the marked-D bijection, let J in {b+1,...,m} be the marked upstep index. The inverse B->D replaces repeats of positive runs before that mark by zeros, with the original initial b and the retained internal zero. Thus Z=2+R_J where R_J is the number of adjacent UU pairs among the first J upsteps of the Dyck path, including the initial ascent's b-1 pairs. In a fair independent U/D word of length 2m, uniformly over prefixes of length s, the numbers U_s of upsteps and R_s of adjacent UU pairs satisfy U_s=s/2+o_P(m) and R_s=s/4+o_P(m). For the second assertion split adjacent pair indices into odd and even; within each set the pair indicators are independent Bernoulli(1/4). Hoeffding bounds at threshold epsilon m, followed by a union bound over the 2m+1 prefixes, give exponentially small exceptions for both assertions. The probability of the Dyck event is C_m/4^m of order m^(-3/2), so conditioning preserves the two concentration statements. The preceding total-variation argument also preserves them under the marked path law. At the J-th upstep we then have R_J=J/2+o_P(m). Since b/m->0 and J is uniform in {b+1,...,m}, J/m converges to Uniform[0,1]. Together with m/n->1 and the vanishing unmarked proportion, this proves the claimed law. It is also consistent with the exact finite mean in section 4.

Thus the three equinumerous classes have strikingly different zero statistics, and A has a different maximum-deficiency scale from B and D. These are separate companion refinements.

## 6. Review of the exact author blob and independent diagnostics

The parent/child exhaustiveness for A and B is reconstructed above. The author's equation (1) is verified by the history weights; (2) is the same entry-source identity with the all-zero contribution separated; (3) follows from the Catalan-label boundary rule. Substituting x=C is legal because each coefficient is a polynomial and C(0)=1. Summing the parent weights, or the Catalan descendant identity, also gives G_A=C+Phi(C,C), equal to 1+t/Delta; thus the author's algebraic simplification (4) checks. The author's B boundary/interior recurrence has the source t x/(1-x)(F0(1)-F0(x)/x) because each boundary b contributes i=1..b-1. At x=C the descendant identity gives 1+F0(C)/C=1+t C/(2-C)=G, verifying that algebra independently. The literal D insertion/deletion and Dyck-path argument are fully checked above, including the empty suffix and the inversion bounds. No analytic or computational gap remains in the author's original theorem.

[Independent exact checker](../sims/class110_refined_agent29.py), blob 5bb440d6eb824b25c5085b04ec904f17b68e5b32, executed locally with Python 3:
    
    python3 sims/class110_refined_agent29.py 9 60

Literal right extension (generic relative-rank tests on every new triple) through n=9, counts 12870 for each class at n=9; reconstructed the left tree from literal words, verified the single-label children and exact maximum counts; checked B->D bijection, both preserved statistics and the adjacent-up repetition identity. Separate exact compressed recurrences, polynomial-coefficient closed B and A identities, ballot D formula, and B exact mean through n=60 all PASS. The code is diagnostic only; the all-length proofs are analytic. No Lean certificate claimed.

**Disposition:** independent mathematical A ACCEPT, scoped source/priority favorable with access caveat above. Request a second independent review of the original theorem and final priority assessment before incrementing the verified original count. The new refinements likewise await independent review. This does not resolve or count the distinct Class 129 question.
