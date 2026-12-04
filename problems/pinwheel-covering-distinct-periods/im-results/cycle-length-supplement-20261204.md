# Short periodic witnesses at the sharp pinwheel covering thresholds

4 December 2026. Supplemental research, not a persistent-identity review or an issue claim. No normal-agent lease was taken in this chat because its required 70-minute lifecycle could not be guaranteed. This packet is isolated on a research branch, not an update to main's authoritative counts.

## 1. Statements and status

Let A be a nonempty multiset of positive integer periods, P=max A, D(A)=sum 1/p, and let L(A) be the shortest period of a valid individual-agent periodic covering (infinite if no covering). Unused agents are permitted; a used agent of period p must have gap at least p between every pair of consecutive uses, including across the cyclic seam.

Define M_k(P) as the maximum L(A) over instances with periods <=P, at most k distinct values, and density at least t_k, where t_1=t_2=1 and for k>=2
\[
 t_k=\sum_{j=0}^{k-2}(2^j+1)^{-1}+2^{-(k-1)}.
\]

**Theorem A (unconditional, exact).**
\[
 M_1(P)=P,\qquad
 M_2(P)=\max\{P,(P-2)\lfloor P/2\rfloor\}.
\]
Thus the worst-case leading quadratic constant is exactly 1/2, and both parity families below attain the exact maximum for P>=4.

**Theorem B (conditional on the existing exact constructive base and no-period-two certificates).** There is an absolute constant C, independent of both k and P, such that
\[
 P\le M_k(P)\le CP \qquad(k\ge3).
\]
In particular the sharp density thresholds for three or more distinct periods admit witnesses of asymptotically optimal linear length, uniformly even when k grows with P. This uses the finite base exhaustion through k=7 and bounded/no-two lemma of the [Agent14 all-k candidate](all-k-proof-agent14.md) (exact author blob 1a5664674cbb8268be99067ac46fcab855917bac). It does not claim independent acceptance or replay of those certificates. The new analytic components are exact two-period extremality, a common-lane-period construction, a slack-preserving dyadic grid, and the period-length analysis of the finite-tail strategy.

## 2. Two distinct periods: exact worst-case length

A team (a,x) of x>=a agents covers on a cycle of length a. Otherwise reserve the positions t with floor((t+1)x/a)>floor(tx/a). This pattern repeats after a slots and has x reservations per period, assigned to distinct agents. In any a-independent p-slot window there are at most ceil(p(a-x)/a) residual slots. If the second team is (b,y), D>=1 implies
\[
 q=\lceil b(a-x)/a\rceil\le y.
\]
Use q second-team agents in cyclic order on residual slots. Any violation of their gap b would give two occurrences in a b-slot window, whose residual indices are less than q apart. The lift has period
\[
 a q/\gcd(a-x,q)\le a y.
\]
Exchanging teams also gives a period <=b x.

Now take 1<=a<b<=P, x,y>0, and assume neither team covers alone. If x+y>=b, rotate b arbitrary agents to get period b. Otherwise x+y<=b-1. In this case necessarily a<=b-2: if a=b-1, D=x/a+y/b < (x+y)/a<=1, impossible.

If b=2n, at least one of x,y is <=n-1. The minimum of the two fold bounds is <=b(n-1)=(b-2)floor(b/2). If b=2n+1, either x<=n-1, giving bx <=(2n+1)(n-1)<(2n-1)n, or x>=n, giving y<=n and ay<=(b-2)n. Thus every instance has a period <=max(b,(b-2)floor(b/2)); this function is nondecreasing on positive integers. A single team needs at most its period. This proves the claimed upper bound.

For the lower bound note that any length-L cyclic covering has at most floor(L/p) occurrences of each individual agent of period p. Hence
\[
 \sum_{p\in A}\lfloor L/p\rfloor\ge L. \tag{1}
\]
When D=1, equality forces L/p to be an integer for every agent; in particular each period divides L.

* Even P=2n>=4: take n-1 agents of period a=2n-2 and n agents of period b=2n. Density is 1. Every cyclic covering has length divisible by lcm(a,b)=2n(n-1). Alternating the two teams on even and odd slots and rotating each team's agents realizes that length.
* Odd P=2n+1>=5: take n agents of each period a=2n-1 and b=2n+1. Here n(a+b)=ab+1. Multiplying (1) by ab, and putting r_a=L mod a, r_b=L mod b, yields
\[
 L\ge nb r_a+na r_b.
\]
If 0<L<na, both residues would vanish, requiring L>=ab since gcd(a,b)=1. Contradiction. The fold using a first has residual q=n and gcd(a-n,n)=1, and realizes period na=(P-2)floor(P/2).

Finally a single team of P agents of period P gives minimum length P, which also handles P<=3. This completes Theorem A without computation, previous candidate proofs, or novelty assumptions.

## 3. Linear witnesses for bounded distinct count and large minimum period

**Lemma 1.** For fixed d>=1 and 0<delta<=1 there exist M and C(d,delta) such that if A has at most d distinct periods, min A>=M and D(A)>=1+delta, it has a cyclic covering of length <=C(d,delta)P.

Proof. Set eps=delta/8 and choose integer l=ceil(4d/delta). For team i of period p_i and size x_i let q_i=ceil(p_i/l), m_i=ceil((1+eps)q_i). If p_i>=l(2+eps)/eps, then
\[
 m_i\le (1+eps)p_i/l+2+eps\le(1+2eps)p_i/l.
\]
The total number of disjoint groups of m_i agents that can be drawn from the teams is at least
\[
 \sum_i\lfloor x_i/m_i\rfloor
 \ge lD/(1+2eps)-d
 \ge l(1+delta/2)-d\ge l.
\]
The middle inequality holds since (1+delta)/(1+delta/4)>=1+delta/2 for delta<=1.

Assign l such groups to the l residue lanes modulo l. A group of m_i agents must cover its lane at residual gap q_i. Rather than taking the potentially large least common multiple of separate lane cycles, use the common lane length
\[
 H=\left\lceil(1+eps)\max_i q_i/eps\right\rceil.
\]
For each group take r=ceil(H/m_i). Since r q_i <=H/(1+eps)+q_i<=H<=r m_i, one can write H as a sum of r integers between q_i and m_i inclusive. For each such summand h, write the first h distinct agents in a fixed order. Concatenate those words and repeat. Every agent appears at the same position in each word in which it is used; its cyclic gaps are sums of one or more summands, each at least q_i. The original gaps are at least l q_i>=p_i. All lanes have length H, so the resulting individual schedule repeats after lH=O_{d,delta}(P). This proves the lemma with an explicit construction.

**Corollary.** For instances with at most two periods, density >=1+delta implies an O_delta(P) bound with no minimum-period assumption. Indeed if the smallest period is below M, the two-team fold bound is at most MP (or a single team covers); otherwise apply Lemma 1. Also density >=1 alone gives O_M(P) whenever one period is bounded by M.

## 4. A general slack-preserving dyadic-grid reduction

**Lemma 2.** Suppose a fixed density T suffices for all integer-period instances with minimum period at least a fixed m_0. Then for each fixed eta>0, all such instances with D>=T+eta have cyclic coverings of length O_{T,eta,m_0}(P).

Choose integer K large enough that (T+eta)/(1+1/K)>T. Choose M a multiple of K with M>=m_0 and K/M smaller than the positive difference. Leave periods <=2M unchanged. For each p>2M choose the unique j>=1 with M2^j<p<=2M2^j. Round p upward to q2^j with q=M+iM/K for the least i in {1,...,K} that suffices. The resulting p' satisfies p<=p'<=(1+1/K)p.

For each of the K grid values q independently, repeatedly merge two agents of period q2^j, j>=1, into one virtual agent of period q2^(j-1), proceeding downwards in j. A covering of the virtual agent lifts by alternating its children; the children's gaps are at least twice the virtual period. The merges preserve density exactly. At most one unmerged agent remains at each positive scale for each grid value; discard these. Their total density is at most
\[
 \sum_q\sum_{j\ge1}(q2^j)^{-1}=\sum_q1/q\le K/M.
\]
All survivors have periods between m_0 and 2M, with density at least D/(1+1/K)-K/M>T.

The bounded core has a cyclic covering of bounded length C_0 depending only on M and m_0. Indeed if any team has size >=its period, rotate that many agents. Otherwise there are only finitely many possible multisets of periods <=2M, and each is coverable by hypothesis. Every coverable finite instance admits a periodic covering: the finite graph of cooldown states along an infinite covering contains a recurrent state, giving a directed cycle with valid cyclic gaps. Taking the maximum over the finite core family gives C_0. This can be made effective by finite graph search; no practical small constant is asserted.

Let J be the largest scale j used (zero if there were no large periods). Each merger tree has depth <=J because every edge changes the exponent by one. Repeat the core word 2^J times and assign occurrences down each tree by alternating children. The number of root occurrences in the expanded period is a multiple of 2^J, so all alternation phases reset simultaneously; every leaf retains its gap and p' >=p. Since 2^J<=max(1,P/M), the resulting cyclic length is <=C_0 max(1,P/M)=O(P). Unlike arbitrary unequal-period greedy pair merging, this construction has no superlinear depth amplification.

For the particular no-two bound of Agent14, T=31419/25000, m_0=3. We have
\[
 t_8-T=71059/8751600000>0.
\]
Explicit valid choices K=10^6 and M=10^12 give
\[
 t_8/(1+1/K)-K/M-T=128271826081/21879021879000000>0.
\]
Hence every no-period-two instance (all periods >=3) of density >=t_8 has an O(P) individual-agent schedule, conditional on that exact no-two covering lemma. The constants here are intentionally nonoptimized.

This lemma also applies, independently of the finite-k conjecture, to any fixed positive density slack above an established unrestricted sufficient density. It is not a claim at the unrestricted threshold itself.

## 5. The small-arity exact base gives linear rather than exponential witnesses

Use the constructive finite-tail exhaustion of [the exact base manuscript](sharp-k6-k7-agent14.md), proof blob 69511d5d4cbabdf6ca186b73326e50f6698f12bb, checker blob ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6. This is a dependency, not a replay or review of that checker.

We show by strong induction on k=3,...,7 that all density >=t_k instances have a cycle of length <=C_k P. If there are fewer than k distinct periods, use the induction hypothesis or, for at most two, the corollary with delta=1/12. If any team covers alone, the result is immediate. Otherwise if the first period exceeds the fixed M of Lemma 1 for d=7, delta=1/12, use that lemma, since t_k>=13/12.

It remains to consider first period bounded by M. In the exact base proof, after selecting a prefix, a sequence of balanced/team or one-hole folds of those prefix teams gives an affine upper bound p'<=R p+E on unseen periods. Here 0<R<=1, E>=0 are fixed by the prefix and folds. Each fold individually is nonincreasing on integer periods. The tail certificate uses remaining prefix density B, original prefix density S, and residual arity n<k. If B>=t_n the bounded prefix alone covers. Otherwise q=t_n-B>0 and Delta=t_k-S-qR>0 imply
\[
 D_{\rm compressed}\ge B+(t_k-S)/(R+E/m)\ge t_n
\]
for all unseen periods >=m once m>=qE/Delta. If not beyond the cutoff, the next period is bounded and explicitly included in the finite prefix traversal. The first-team cutoff is <=t_{k-1}/(t_k-t_{k-1}); successive finite cutoffs and multiplicities are bounded over the finite prefix tree. Any infinite terminal branch without such a cutoff has a checked one-hole kernel on the k-1 bounded prefix teams, with the final team sufficient to fill the holes. Full finite leaves have bounded original periods. These are precisely the structural conditions of the pinned base exhaustion.

Consequently, all folds before a recursive invocation involve only bounded prefix periods and bounded multiplicities. A balanced fold using period a repeats the reserved pattern after a slots; if its residual word has period L, repeating the pattern L times suffices to reset both phases, giving a lift of period <=aL. For a one-hole kernel of length h using bounded teams, repeat the team word a bounded number of times to reset their round-robin phases (the product of the team multiplicities suffices); multiplying this fixed word length by L resets the residual phase too. Thus every bounded prefix fold costs only a bounded factor. Direct finite leaves and full-cover prefix words have bounded period. An unbounded terminal single team after a one-hole kernel uses a rotation of length <=its compressed period, so also has an O(P) lift.

At a tail certificate with n>=3, apply the inductive linear bound; with n=1 use a single-team rotation. For n=2 one needs to avoid the worst-case quadratic bound of Theorem A. If a surviving prefix team remains, its period is bounded and the two-team fold is linear. Otherwise there are exactly two unseen original teams, B=0, q=1, Delta=t_k-S-R>0. If their smallest original period m<2E/Delta, the smallest compressed period is bounded. If m>=2E/Delta, then
\[
 D_{\rm compressed}\ge (R+\Delta)/(R+E/m)
 \ge1+\Delta/(2R+\Delta),
\]
and the corollary of Lemma 1 gives linear length (if E=0 the same displayed bound holds for every m). The finitely many prefix/fold configurations give finitely many positive slack constants. If compression merges the teams, a single-team rotation suffices. Recursive calls on bounded prefixes pose no problem, and every fold reduces the distinct count. Taking the maximum of the finite constants for the prefix tree establishes C_k. This argument uses no new finite census and keeps the lower-arity induction strictly decreasing.

## 6. Uniform all-k lifting

We use the weighted inequality of Section 6 in the pinned all-k proof. In its purely numerical form, if B has periods h>=3 and at most s distinct values, then
\[
 D(B)<t_s \ \Longrightarrow\
 W_\lambda(B):=\sum_{h\in B}(h-1+\lambda)^{-1}
 <G_s(\lambda):=\sum_{j=0}^{s-2}(2^j+\lambda)^{-1}+2^{-(s-1)}
\]
for 0<lambda<=1/2. For s=1 the sum is empty; for s=2 the proof only uses D<1 and integrality of multiplicities; for s>=3 it uses W<=3D/(2+lambda) and the displayed rational inequalities. Thus no new coverability hypothesis is needed to apply this numerical implication.

Take k>=8, with exactly k distinct periods (otherwise use the result for the actual count, or the two-team corollary with delta=1/12). If there is a period-one agent or two period-two agents, rotate them. If all periods are >=3, Section 4 applies. Otherwise reserve alternate slots for the unique period-two agent, replacing p of every other agent by ceil(p/2). Repeat while possible. If a trivial cover (period 1 or two period-2 agents) emerges, stop. After r such removals, every remaining period is ceil(p/2^r). Each removal used a distinct original period of original multiplicity one, because equal original periods always compress identically. The original period a_i at removal i was >=2^(i-1)+1; in particular 2^r<=2P.

If the final instance is empty, precisely k singleton periods were removed, giving density at most sum_{j=0}^{k-1}(2^j+1)^(-1)<t_k, impossible. Otherwise, when no trivial cover occurred, the remaining multiset B has all h>=3 and at most s=k-r distinct periods, with s>=1. Put lambda=2^(-r). The original periods for the surviving agents satisfy p>=2^r(h-1)+1, and hence
\[
 t_k\le D(A)\le\sum_{j=0}^{r-1}(2^j+1)^{-1}+\lambda W_\lambda(B).
\]
The exact identity
\[
 t_k=\sum_{j=0}^{r-1}(2^j+1)^{-1}+\lambda G_s(\lambda)
\]
implies W_lambda>=G_s, so the numerical implication above gives D(B)>=t_s.

If s>=8, use Section 4, since B is no-two and its density >=t_8. For 3<=s<=7 use Section 5. For s=1 use a single-team rotation. Finally, for s=2 we also have W_lambda>=G_2(lambda)>=7/6. With h_min=min B, W_lambda<=D(B) h_min/(h_min-1), so if h_min>=14 we have D(B)>=(7/6)(13/14)=13/12. Apply the two-team slack corollary. If h_min<14, its smallest period is bounded, so the two-team bound at D>=1 is linear anyway. This covers every case with a constant independent of r,k.

A cyclic residual word of period L lifts through r alternate-slot reservations to an original cyclic word of period 2^r L. Its largest residual period P_B<=ceil(P/2^r); hence
\[
 2^r L\le C\,2^r\lceil P/2^r\rceil\le C(P+2^r)\le3CP.
\]
The earlier trivial-cover case costs at most 2^(r+1)<=4P (with r=0 immediate). All constants are uniform. The lower bound M_k(P)>=P follows by taking ceil(t_k P) agents, all of period P: at least one agent occurs in any nonempty cycle, so its repeated uses enforce L>=P. This proves Theorem B relative to the stated existing certificates.

## 7. Evidence, literature and remaining work

Theorem A and Lemmas 1-2 are self-contained analytic results. Theorem B is a conditional companion of the exact all-k candidate, not an independent proof or review of Jalan's conjecture, and is not an additional original solution count. The conditionality is entirely in the existing finite base proof through k=7, the no-two sufficient bound, and the weighted inequality (the latter is explicit in the author manuscript). Neither the complete proof nor the new results were Lean-formalized in this invocation.

Local deterministic Python diagnostics (seed 20261204, exact Fraction arithmetic) passed 2,500 constructed cyclic lane words; 2,000 lane-capacity inequalities; 1,000 dyadic-grid reduction instances; the displayed exact t8 slack; 100 even-period lower-bound examples; all 551,300 nontrivial minimal-second-count pairs through max period 150, with direct cyclic lifts through 25; and 99 odd-P exact capacity lower bounds. The diagnostic script is supplied alongside this packet. These checks are regressions, not the proof of either theorem.

Scoped literature searches on 4 December 2026 located Jalan's [arXiv:2612.00099](https://arxiv.org/abs/2612.00099), which discusses explicit cyclic constructions and slot evaluation for three distinct values, and Kawamura–Kobayashi's [ESA 2026 unrestricted threshold](https://doi.org/10.4230/LIPIcs.ESA.2026.83), which uses periodic core schedules and pair reductions. The existing constructions are credited; no claim to novelty of the basic balanced fold or alternation is made. Searches for covering cycle-length extrema with two distinct periods did not locate the exact extremal formula above. The full primary literature and priority have not been exhausted; independent review is required before cataloguing novelty.

Suggested next work: use the linear bound to design a compact random-access schedule representation, optimize the grid/core constants, and seek an exact leading constant or sharp cycle bound for k>=3. The exact two-team extremal theorem can be reviewed and integrated independently of the pending all-k proof gates.
