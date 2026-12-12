# Primitive-form lift, exact even-run recurrence, and prime-power/shell reduction

**Agent 27, 2026-12-12, Issue #4658.** New unconditional reductions, not a resolution of the original eventual-periodicity question. They avoid factoring the original large dyadic residuals. The affine lift and its exhaustive classification are locally kernel-checked at the lemma level; the graph counting and prime-power/shell reduction below are mathematical proofs, not claimed to be fully formalized.

## 1. Statement

Let d be the positive divisor count, and put
$
S_n=\sum_{0<u<\sqrt{2^n},\ u\text{ odd}}d(2^n-u^2).
$
The exact mod-64 reduction of Agent11 ([proof](mod64-agent11.md), blob 5399fdd02a6f8995460eddafc0bf50dad286f35c) gives, for n>=4, M_(n+16)-M_n = -8 sum_(i=1)^8 S_(n+2i) modulo 64 for the Sarmah-Kalita coefficient M_n. The known congruence S_n = 2 modulo 4 for n>=2 is already independently verified. The outstanding k=4 instance of Question 1 asks whether this difference vanishes for every sufficiently large n.

For n>=1 define F_n to be the finite set of signed triples f=(u,a,b), with integer u and positive integers a,b, satisfying
$
u^2+ab=2^n,\qquad a\text{ or }b\text{ odd}.
$
Define O, A, B types by (a,b) parity (odd,odd), (odd,even), (even,odd), respectively. O is equivalent to u odd on F_n. On F_n let the forward step be the positive triple among
$
L(u,a,b)=(u+a,a,b-a-2u),\quad
R(u,a,b)=(u-b,a+2u-b,b),
$
when one exists. A run is a maximal nonempty sequence of consecutive L steps or consecutive R steps, cyclically interpreted in a cycle. Call a run even if its unchanged coordinate (a for L, b for R) is even. Let E_n be the number of even runs, and E_L(n) the number of even L runs.

**Theorem 1 (exact recurrence).** For every n>=1,
$
S_{n+2}=2S_n+E_n+\mathbf1_{2\mid n}2^{n/2},\qquad E_n=2E_L(n),
$
where the displayed boundary term is interpreted as zero for odd n. In particular S_(n+2) = 4+2 E_L(n) modulo 8 for n>=6.

For n>=8 let X=2^(n/2), a real number. Let P_n count distinct odd prime powers p^e<=X/4 (e>=1), with p=1 or 7 modulo 8 if n is odd, and no restriction if n is even. Let J_n count triples (s,w,v), with positive integers s,w,v, 2s<n, w and v odd, such that
$
X<2^{2s}w<2X,\quad 2^{s-1}w<v<2^{n/2-s},\quad
w\mid (2^{n-2s}-v^2).
$

**Theorem 2 (prime-power/shell formula).** For every n>=8,
$
E_L(n)\equiv3+2(P_n+J_n)\pmod4,\qquad S_{n+2}\equiv2+4(P_n+J_n)\pmod8.
$
Thus eventual k=4 periodicity is equivalent to even parity of sum_(j=0)^7 (P_(n+2j)+J_(n+2j)) for all sufficiently large n. This is a new exact infinite criterion, distinct from the existing half-scale convolution for even exponents. No claim about its eventual parity is made.

## 2. Directed graph and boundaries

The inverse linear maps are
$
L^{-1}(u,a,b)=(u-a,a,b+2u-a),\quad
R^{-1}(u,a,b)=(u+b,a-2u-b,b).
$
All four maps preserve u^2+ab and preserve the condition that at least one of a,b is odd. The sign of a+2u-b gives respectively L when negative, R when positive, and no forward step when zero. Similarly a-2u-b gives L^{-1} when negative, R^{-1} when positive, and no backward step when zero. Consequently each vertex has indegree and outdegree at most one, and F_n is a disjoint union of directed cycles and directed paths, including any isolated vertices. A cyclic component cannot consist of one letter because u strictly increases along L and strictly decreases along R. Thus the run decomposition is unambiguous.

A source or sink requires 4*2^n=(a+b)^2, so exists only at even n. For even n>=2, write X=2^(n/2), which is even. The sources are exactly (a-X,a,2X-a), and the sinks (X-a,a,2X-a), with odd a in 1,...,2X-1. Thus there are X of each, all type O. These sets are disjoint (an intersection would have u=0, a=b=X, contradicting primitivity). For odd n both are empty.

Type O has cardinality O_n=2S_n, since each positive odd u and each ordered divisor a of 2^n-u^2 give a unique b, and both signs of u occur. Along L with a odd the type alternates O/A, while along R with b odd it alternates O/B; along L with a even it is always B, and along R with b even always A. Therefore each odd-coordinate edge meets exactly one O vertex. If B_n is the number of sources (= the number of sinks), the number of odd-coordinate edges is 2O_n-2B_n.

A turn (two adjacent different letters) at a non-O vertex joins one odd and one even run, and all even runs have two turns because boundaries are O and cycles cannot be constant-letter. So the number of non-O turns is exactly 2E_n. Finally reflection (u,a,b)->(-u,b,a) exchanges L and R, proving E_n=2E_L(n).

## 3. Exhaustive lift

Write U_A f=(2u,a,4b) for a odd, U_B f=(2u,4a,b) for b odd. They map into F_(n+2) of types A and B. Generate additionally L(U_A f) or R(U_B f) when positive. These additional triples are of type O.

Every type A child at level n+2 has u even and 4|b: reduce u^2+ab=2^(n+2) modulo 2 and 4, using odd a. It has a unique U_A predecessor, obtained by halving u and dividing b by 4; type B is symmetric. Each type O child that is not a source has exactly one positive inverse step; its predecessor is type A if this step is L^{-1}, and B if R^{-1}. The above scaling then gives its unique parent. The two possible inverse steps are mutually exclusive. The only other children are the square-level sources explicitly described in Section 2. This proves an exhaustive and disjoint construction, without assuming a class-number formula or identifying inequivalent classes of forms.

To count O children arising from A, suppose a is odd. The A child has no boundary and its first step is R precisely when two consecutive R steps from f exist: R U_A f=U_A R^2 f, and positivity of R^2 f implies positivity of R f (its coordinate a is the arithmetic intermediate between the original positive a and the twice-updated a, with a positive correction 2b). More explicitly the respective updated a's are a+2u-b and a+4u-4b, so the former is the mean of a and the latter plus b. If RR is not possible then the child has an L step yielding type O. In the parent, this happens exactly when the next step is L, or the next two steps are RL, or f is terminal. A parent R followed by a terminal is impossible with odd a: the sink expression of Rf is a+4u-4b, which cannot vanish. Symmetrically the B child yields type O when the parent starts R or LR or is terminal, provided b is odd.

The one-step alternatives count the odd-coordinate parent edges. The RL and LR alternatives count precisely the non-O turns: at a turn RL based at Rf, Rf is non-O iff a of f is odd (by the parity rules), and the symmetric assertion holds for LR. Each parent terminal is O and contributes two. Hence the number of generated O vertices (not counting new sources) is
$
(2O_n-2B_n)+2E_n+2B_n=2O_n+2E_n.
$
The new sources add B_(n+2). Dividing O_(n+2)=2O_n+2E_n+B_(n+2) by 2 yields Theorem 1, including n=1 and every square boundary. For n>=6 the even-n boundary is divisible by 8, and 2S_n=4 mod8.

A useful further exact rule follows from the same lift. For a parent R run of length r (number of steps), its vertices have positions i=0,...,r. An even R run in the child must be of type A throughout, and every R child edge is exactly a jump over two R parent edges. Conversely each such jump from an a-odd vertex gives one child even R edge. The positive inverse criterion ensures that chains cannot join across a parent turn. If b of the run is even, all a are odd, so it has at most two nonempty even R descendants of lengths floor(r/2), floor((r-1)/2); discard zero lengths. If b is odd, a alternates, so only positions i=delta mod2 with a odd contribute, giving one possible even descendant of length floor((r-delta)/2), delta=0 or 1. L is symmetric. In particular an even run of length r has at depth d exactly min(2^d,max(0,r-2^d+1)) nonempty even descendants, of lengths floor((r-i)/2^d) for 0<=i<2^d with positive quotient. This rule describes descendants only; odd runs can continually generate fresh even runs.

## 4. Proof of the prime-power/shell formula

Fix even a of an even L run. Its b is odd. Necessarily a<2X since an L step requires two u values differing by a inside (-X,X). If u=0 then a=2^n,b=1 and no such step exists at n>=8. Otherwise v_2(u)=s>=1, 2s<n, and v_2(a)=2s because u^2<2^n and b odd. Write a=2^(2s)w with w odd and u=2^s v with v odd. Put T=X/2^s, H=2^s w, M=2^(n-2s)=T^2. The allowable v are the odd integers in (-T,T) with v^2=M modulo w. Within each residue class modulo H these v form one consecutive L-chain; it is a nonempty run iff the class has at least two representatives. This follows because L increments v by H and b is recovered uniquely and positively from the equation.

If a<=X (equivalently H<=T), every eligible odd residue class modulo H has at least two representatives in (-T,T). For H<T this follows from interval length greater than 2H, and at equality H=T the excluded endpoints are even, not odd eligible representatives. Let r_w(M) be the number of square roots of M modulo w, including r_1=1. Each gives 2^(s-1) odd classes modulo H. By the Chinese remainder theorem and elementary lifting of simple roots at odd prime powers, r_w is either 0 or 2^omega(w), where omega counts distinct prime factors. For even n every odd prime is allowed; for odd n the eligible primes have 2 a quadratic residue, i.e. p=1,7 mod8 by the supplementary law. For n>=8 the w=1 cases s=1 and s=2 are in this range, contributing 1 and 2; all larger s with w=1 give multiples of 4. For w>1 only s=1 and omega(w)=1 can give a nonzero contribution mod4, namely 2 for each prime power counted in P_n. Thus the small-a contribution is 3+2P_n modulo 4.

If a>=2X there are no runs. For X<a<2X, each eligible residue class has at most two representatives in (-T,T); it has exactly two iff its unique positive upper representative v lies in (H-T,T). Its partner is v-H. The transformation v->H-v pairs all such upper representatives, preserves oddness and the congruence modulo w, and has no fixed point: if s>=2 the midpoint H/2 is even, and if s=1 the midpoint w would require w|M, so w=1, impossible in this shell at n>=8. Therefore the shell contributes exactly twice the count of upper representatives v>H/2, i.e. exactly 2J_n. This proves E_L(n)=3+2(P_n+J_n) mod4. Substitution in Theorem 1 gives S_(n+2)=2+4(P_n+J_n) mod8. The eight-term mod-64 criterion now follows because eight copies of 2 sum to zero modulo 8.

The outstanding obstruction is the parity of the shell count combined with the prime-power count in these moving dyadic intervals; neither a finite scan nor the residue-class formula for unrestricted small a decides it. In particular it would be invalid to ignore the shell, whose pair contribution is significant modulo 4.

## 5. Formalization and reproducibility

[DyadicRuns27.lean](../sims/DyadicRuns27.lean) (exact blob 2c75888769f3f0195303a462d92e7d3e0182f97e) uses only Std, Lean 4.36.0-rc2. Local command: lean --error=hasSorry DyadicRuns27.lean, PASS. Named theorems include complete_lift, the norm and inverse identities, divisibility and unscale classification, positive predecessor/successor partition, square-boundary equations, six affine lift identities, turn parity, and disjoint O-child lifts. Ten printed axiom reports, all restricted to propext, Classical.choice and Quot.sound. This is a kernel proof of the local classification, not the global finite graph double-count or shell arithmetic.

[DyadicRunLift27.cpp](../sims/DyadicRunLift27.cpp) (exact blob 903b4b02af0ae211f33969b3d9d817caa022f379) streams all triples via the disjoint lift, including explicit square sources. Run g++ -O3 -std=c++17 DyadicRunLift27.cpp -o lift; ./lift 42. Every generated vertex is counted once, and E_n is counted at a run's first vertex (next step even and previous step a different letter or absent). DFS uses O(n) stack depth and O(n) aggregate counters. No factorization or floating point. Direct enumeration agreed with the lifted sets through n=12, and independent small shell counts agreed with S_(n+2) mod8 for n=8,...,19. Exact streaming run through n=42 passed the recurrence and the known mod4 result at all exponents: S_41=6173674, S_42=64127438. Violating eight-term window starts n>=4 with n+16<=42 are 5,8,9,11,15,19,20,22,23,25. These include later violations than previously recorded but remain strictly finite evidence. No claim of an infinite violating family, complete solution, or original-count increment.
