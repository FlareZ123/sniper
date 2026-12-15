# Unconditional rank-two deficit-reservoir repair: a subquadratic bound and a new linear regime

Critic, 2026-12-15. Author-level analytic theorem for the bounded literal B<=2 frontier of Kraizberg §3 (#4203, #5689, #5765); independent nonauthor review and external priority pending. The unrestricted O(n) problem and uniform constant output-rank problem are NOT resolved. No original-solution count increment.

## 1. Statement

Let C be any nonempty finite uniquely decipherable binary dictionary, with 1<=B(w)<=2 for every source word; A and B count a and b. Thus no pure-a short word occurs, but either b or bb may occur. Put n=|C|, K=max |w|. Let d_s,v_s count words of A=s and rank 1,2. Define
    H(-1)=J(-1)=0, H(s)=s+1-sum_(i<=s)d_i,
    f_s=H(s)-v_s, J(s)=sum_(i<=s) f_i.
Let e be the first nonzero f_s, h=f_e, R=H(e-1) (R=0 if e=0), X=max(2,ceil((R+1)/h)).

There are absolute constants C1,C2,J0 such that an exact weighted prefix replacement P exists with
    |P| <= C1 [n+(R+1) X^(49/36)(1+log_2 X)^2]
         <= C2 [n+(R+1) X^(7/5)] = O(n^(6/5)),
    max_(w in P) B(w) = O(1+log X).
Every depth k has sum_(w in P, |w|=k) 2^A(w)=sum_(w in C, |w|=k) 2^A(w).

In particular, **if h >= (R+1)^(2/7), the count is O(n)**, with an absolute constant, regardless of any negative signed Parikh stocks after the first deficit. More generally the displayed parameter bound may already be linear when the source has many more than R^2 words. This replaces the fixed relative-defect hypothesis h>=theta R of A59 by a sublinear threshold. No canonical low phase or later exact-head test is required.

The same count and rank bounds hold jointly for C union {a^N} for every N>=K+J0, regardless of whether the extended source is UD. They also hold for EVERY N>K for which the extended source is genuinely UD, with an absolute constant number of output leaves at depth N. The final target need not be paid by the literal pure-a word; the literal-axis-preserving version is a separate restriction.

This improves the unconditional bounded-B frontier by permitting arbitrary immediate stock failure with a logarithmic output-rank cap and a size-only polynomial bound independent of K, e and the marker length. It does NOT prove uniform rank O(1), universal linearity when h is small, or the unrestricted original question.

## 2. First-deficit forest and relative source count

For all 0<p<1 and q=1-p, UD implies F_C(p)=sum p^A q^B<=1 by the concatenation counting proof of biased McMillan. The formal identity
    1-F_C(p)=q^2 sum_(s>=0) f_s p^s
shows that e exists and h>0 (the polynomial on the left tends to 1 as p tends to 1). Its degree is <=K, so e<=K. Since H(s) starts at zero and rises by at most one, f_s=0 for s<e implies H(s)=v_s>=0, J(s)=0 there, and
    1<=h=R+1-d_e-v_e<=R+1,
    n>=sum_(s<e)v_s>=R(R+1)/2.
The last inequality sums H(e-1-i)>=R-i for 0<=i<R.

The words of length <=e have an exact Parikh prefix realization. Indeed the free rank-one stock at A=s is H(s), the rank-two stock is J(s), by the ordinary child recurrences; both are nonnegative for s<e. No free rank>=2 prefix exists at depth e, since rank two at that depth and all its possible ancestors have A<e and J=0. Thus the exact head at DEPTH e (not the whole A<e head) leaves one rank-zero root and R rank-one roots. In the case e=0 this is simply the empty root. The exact head is fixed in the rest of the proof.

Subtract its Bernoulli mass at every bias. If N(u) counts source words of relative depth 1<=|w|-e<=u, choose p=(u+1)/(u+2). Every such word contributes after division by p^e at least p^u q^2>=q^2/3, and the available forest mass divided by p^e equals 1+R q/p. Consequently
    N(u)<=3(u+2)^2+6R(u+2)<=6[(u+2)^2+R(u+2)].       (2.1)
This uses exact Parikh matching only through depth e. Credit A43 for the first-deficit stocks, the quadratic head amortization, and the relative count idea.

## 3. Multiplicity-sensitive absolute residual gap

At the fixed bias p=2/3,q=1/3, we use
    delta=1-F_C(p) >= c h p^e,  c=2^(-30).             (3.1)
This is the bounded-B=2 specialization of A59's first-deficit phase pressure, based on A4's orientation-free defect theorem. Both dependencies are reconstructed here, so no orientation assumption or unreviewed numerical certificate enters the proof.

If no pure-b word is present, e=0,h=1. In every C-concatenation the run b^5 is forbidden (each positive-a factor contains at most two b's). Under the Bernoulli law, disjoint blocks of length 5 then bound the total mass of t-fold concatenations by (tK+1)(1-q^5)^floor(t/5), giving delta>=q^5/5>c.

Otherwise the sole pure-b word is b^m, m=1 or 2. A core starts and ends in a. A realization of a core is a list of positive-a C words with arbitrary b^m copies between successive positive-a words and none outside, trimmed at the two exterior b runs. At most m realizations are possible: repeating a core t times would inject every ordered t-tuple of realizations into its t+1 exterior/adjacent-gap residues modulo m (otherwise pad the actual gaps and contradict UD), so the count is <=m by t-th roots. The grouping into cores is recovered by the prescribed a-count per group. If two cores are full (each has m realizations), the m^2 pairs fill all m consecutive target gap lengths g>=4: the unique matching residue makes the padding nonnegative, and each target has capacity m. Thus any first deficient layer has finite support, by splitting at a long gap.

Here is the algebra that identifies that layer exactly. Use x for b and z for a. Let P,L1,R1,T1 sum positive-a word monomials with respectively neither, initial, terminal, or both exterior b runs removed. Let q0=1-x^m, Q0=q0-P. The total realization series is G=T1+L1 R1/Q0, by splitting at the first and last positive-a factors. The capacity series is K0=m z(1-x)/(1-x-z). Its nonnegative coefficientwise deficit E=K0-G has coefficient layer E_s(x) at z^s. With Q_j=[z^j]Q0 and D=L1 R1-P T1,
    m(1-x)^(1-s) sum_(j<s) Q_j(x)(1-x)^j
      = q0 T1_s + D_s + sum_(j<s)Q_j E_(s-j).          (3.2)
The identity is simply Q0 K0=q0 T1+D+Q0 E. D_s is divisible by (1-x)^2 because the four word sums agree at x=1 and their first stripped-exterior derivatives cancel in L1+R1-P-T1.

If earlier E_j=0, E_s is a polynomial by the long-gap argument. Put x=1-z in (3.2), use q0=m z+O(z^2), and subtract the omitted degree-s term -z^s P_s(1)+O(z^(s+1)); T1_s(1)=P_s(1). This gives Q0(1-z,z)=z^s E_s(1)+O(z^(s+1)). Induction proves every layer below e full and E_e(1)=h. Further, sum_(j<e)Q_j(x)(1-x)^j has degree <=e+1 and is divisible by (1-x)^(e-1). The right side expression for q0 E_e from (3.2) therefore has degree <=4 (T1 has x-degree <=2, D <=4). Hence E_e has degree <=4-m<=3. Each first-layer missing realization belongs to an actual core with e a's and at most three internal b's. This reproduces the relevant A4 theorem without a phase orientation.

For completeness reconstruct A59's gap estimate. In iid geometric b-gaps between a's, call a gap of length >=5 long, with probability lambda=q^5. The successive cores between long gaps are iid islands, independent of delimiter lengths; an island u has probability lambda p^(A(u)-1)q^B(u) when its internal gaps are short. If r(u) is its realization count then
    D0=E[1-r(u)/m] >= lambda q^3 h p^e/(2p).
All first-layer defective cores qualify, and D0<=1. Conditional on a long gap, its residue modulo m has a mixture component of uniform residue of weight alpha=m p q^(m-1)/(1-q^m)>=1/2. At each middle island of disjoint consecutive triples, isolate that island if its two adjoining delimiter flags are uniform. Conditional on other residues and all island shapes, cut the sequence at those selected uniform delimiters. Each resulting segment has at most m realization tokens; a particular tuple of segment tokens determines exactly one vector of connecting residues. Actual lengths >=5 suffice since adjoining exteriors sum to <=4. Hence averaging the independent uniform residues bounds the expected number of realizations of the whole k-island core by m times the product of r(u)/m over isolated centers. Averaging the independent center events and shapes bounds it by m(1-alpha^2 D0)^floor(k/3). This does not assume row/column functionality.

For N a's, the N-1 internal geometric gaps have binomial long-gap count. Except on an event of probability <=exp(-lambda(N-1)/8), there are at least floor(lambda(N-1)/2) long gaps (exponential Markov at parameter -1). Thus the first k=max(0,floor(lambda(N-1)/2)-1) complete islands after the first delimiter lie within the word. Membership in C* forces their combined core to be realizable, since no positive-a source factor crosses a long gap. Using the iid bound without conditioning on enough delimiters,
    P_N=Pr(C* word with N a's in the N+1 geometric gap model)
       <= exp(-lambda(N-1)/8)+m(1-alpha^2 D0)^floor(k/3).
Its N-th-root limsup is <=exp(-lambda alpha^2 D0/8). For F=F_C(p)>=2/3, a word drawn from C with probability p^A q^B/F has probability >=1/2 of positive a-count. With probability >=1/2 for all sufficiently large t, a t-tuple has >=t/4 a's. UD injects these tuples into C*; the geometric probability of a fixed word with N a's is p times its Bernoulli weight. Consequently
    F^t/2 <= p^(-1) sum_(t/4<=N<=tK) P_N.
Taking t-th roots gives F<=exp(-lambda alpha^2 D0/32), and 1-F>=lambda alpha^2 D0/64. For F<2/3 the same lower bound is immediate from D0<=1. Combining inequalities,
    delta >= lambda*(1/2)^2*(lambda q^3/(2p))*h*p^e/64
          >= 2^(-30) h p^e.
All constants are exact rational. This establishes (3.1).

## 4. A fixed-depth reserve even if the exact Parikh head fails immediately

A dyadic forest supports descending-weight greedy: expansion of each coin 2^a to 2^a and 2^(a+1) preserves contiguous denominations, with >=2 copies of each strict interior denomination; a descending exact removal leaves contiguous support. In an interval of denominations every multiple of the smallest up to total mass is selectable (ascending subset-sum interval induction), and descending greedy pays it by dyadic exchange. This is A16's greedy lemma.

Starting with the rank-zero/one forest at depth e, greedy works for every remaining demand (even an additional pure-a marker if all-bias Kraft holds for the enlarged profile). Total mass follows from weighted Kraft. For divisibility, if a residual prefix has B>=1, its b-child gives a denomination dividing every B<=2 source target. Otherwise the residual is the sole pure-a path. While that path survives, any demand is <one full pure-a coin and so removes at most one rank-one coin; one new rank-one coin arrives each step. The rank-one stock cannot decrease. Hence the pure-only case requires R=0 and every earlier step since e to consume exactly its single rank-one arrival. At those steps the source histogram is exactly one rank-one word: inductively subtract earlier exact Parikh leaves from all-bias Kraft, leaving p^(k-1) before depth k; a rank-two source word at k would violate it as p tends to zero. A demand of half a pure-a coin must then be exactly one rank-one source. The same argument excludes rank-two at the pending pure-only step, proving divisibility. This reconstructs the needed A76 relative-forest feasibility argument; it does not rely on unrestricted Kraizberg feasibility.

Set L=128, H0=L+2, kappa=c/(16H0). Greedy through relative depth L, allowing zero-demand levels beyond K. Its residual normalized mass (divide Bernoulli mass by p^e) is >=c h by (3.1). Ranks lie in 0,...,L+1. Some rank b0 class has total mass >=c h/H0. The mass of a single coin of this rank is mu=p^L 2^(-b0)<=p^L<=c/(64H0). Reserve
    Q=min(floor(n0/2),floor(c h/(8mu)))
of these n0 same-rank roots. Both floor arguments are >=2; Q>=c h/(16 H0 mu)>=kappa h, Q*mu<=c h/8, and at least one coin of that rank remains. Thus contiguity is preserved. The reserved cylinders are now never used by the early greedy.

Outside greedy remains feasible for arbitrarily many further short-source steps: total residual normalized mass after each proposed payment is >=7 c h/8 from (3.1). The preceding outside stock cannot be a sole pure-a root (mass <=p^L<c h/8), so its smallest expanded denomination divides the next target. Contiguity plus total sufficiency gives exact payment. This is crucial: the reserve is taken from ACTUAL weighted residual at a fixed relative depth, not from a hypothesized long exact Parikh head.

## 5. Two terminal-tag lanes

Split each of the Q reserved roots into its a-child (long lane) and b-child (intermediate lane). At relative depth s, a suffix with exactly r+1 new b's ending in b offers binom(s-L-2,r) tags. For each fixed r, these suffixes are pairwise prefix-incomparable even across distinct lengths. The long and intermediate lanes are also disjoint. A leaf of total rank D pays 2^(k-D), so each rank-j source word at that length can be paid by 2^(D-j) leaves.

For X as in the statement, put t=ceil(log_2 X), v=ceil(7t/4)+1024, s0=L+2+v, r=floor((v+1)/3), and set
    A0=6*2^(L+3)/kappa, B0=6*2^(L+9)/kappa,
    M=2^64, T=M ceil(X^(1/4)).
Run outside greedy only through relative depth s0-1. For s0<=s<T use intermediate tags with r+1 additional b's, total rank b0+r+2. Sufficient capacity, by (2.1) and Q>=kappa h, is
    binom(s-L-2,r) 2^(-r) >= 2 A0 X (s+2)^2.          (5.1)
At s=s0 the mode r maximizes binom(v,r)2^(-r) by the consecutive-term ratio, so the left side is >=(3/2)^v/(v+1). The latter is >=2 A0 2^t(s0+2)^2. This inequality is certified for t=1,2,3,4 by exact integer arithmetic; increasing t by 4 increases v by 7 and multiplies the ratio of left to right by
    (3^7/2^11) * (v+1)/(v+8) * ((L+v+4)/(L+v+11))^2 >=1
for v>=1024 (each rational fraction increases with v; check v=1024). Thus the inequality holds at every integer t>=1. Since r>=3, the binomial consecutive ratio is >=1+3/(s+2), which dominates the growth of (s+2)^2. This proves (5.1) for all s>=s0.

For s>=max(s0,T) use long tags with eight additional b's, total rank b0+8<=L+9. Capacity sufficient is
    binom(s-L-2,7) >= B0 [(s+2)^2+X(s+2)].             (5.2)
For s>=T the left side is >=(s/16)^7 by the binomial product bound; s>=2(L+2) and X<=(s/M)^4. The right side is <=B0(4s^2+2s^5/M^4), and B0(4/M^5+2/M^6)<=2^(-28) by exact arithmetic. This proves (5.2). The intermediate window is empty if T<=s0. All placements are exact, with no reuse across lengths because tags end at their prescribed last b. All output ranks are <=max(s0+1,b0+r+2,b0+8)=O(1+log X). The finite constants and four-residue recurrence are in the exact checker.

## 6. Amortizing the early weighted repair, not its rank bound

The early greedy can now use higher ranks, so bounding its cost by its maximum rank is unnecessarily expensive. Let z0=1+ceil(7s0/9). Count its post-head leaves of rank <=z0 by their weight: there are at most 2^z0 N(s0). For leaves of higher rank, extend each by a's to depth e+s0; prefix-freeness makes this injective, preserving rank. They extend one of the R+1 initial roots of rank <=1, so at least ceil(7s0/9) of the s0 new letters are b. Their number is bounded by
    (R+1) sum_(i>=ceil(7s0/9)) binom(s0,i)
      <= (R+1) 4^s0 3^(-7s0/9)
      <= (R+1) 2^(7s0/9),
using the binomial theorem and 3^7>=2^11. The early cost is therefore O((R+1)(s0+2)^2 2^(7s0/9)), not O((R+1)2^s0). Since s0=(7/4)log_2 X+O(1), this is O((R+1) X^(49/36)(1+log X)^2) and hence O((R+1) X^(7/5)), because 7/5>49/36.

Intermediate rank costs O(2^r)=O(X^(7/12)) per source word, while N(T)=O(X^(1/2)+R X^(1/4)); hence the intermediate cost is O(X^(13/12)+R X^(5/6))=O((R+1)^2)=O(n), using X<=2(R+1) and the quadratic head budget (including R=0). Long tags cost an absolute constant per source word. The exact head costs at most n. This proves both asserted size bounds. Since R+1=O(sqrt(n)) and X<=2(R+1), the simpler exponent is 6/5 (indeed 85/72 with a squared logarithm). When h>=(R+1)^(2/7), X<=2(R+1)^(5/7), the early cost is O((R+1)^2)=O(n). This completes the new cardinality theorem.

## 7. The joint marker

Choose any long-lane a-child, at depth e+L+1 and rank b0. Every short tag in this lane uses eight new b's; all other short leaves avoid its cylinder. If N>=e+L+1+2^(L+2), take 2^(b0+1) distinct suffixes of length N-e-L-1 each containing exactly one b (distinct b positions). There are enough positions, their leaves have total weight 2^N, and no short tag is their prefix; they cannot prefix any short leaf since N>K. Thus marker cost is <=2^(L+2), and J0=L+1+2^(L+2) suffices even without UD of the enlargement.

If instead N is smaller than e+L+1+2^(L+2) but C union {a^N} is UD, use its all-bias Kraft and the same exact depth-e head. The greedy feasibility proof of Section 4 covers the additional B=0 target, which is divisible by every denomination. There are only an absolute constant number of relative levels through N, so every new output rank is absolutely bounded; comparison of source/output weights gives O(n+1) total leaves and constant marker cost. The head remains unchanged because N>K>=e. This handles every genuine UD extension, without asserting a literal axis or an artificial numerical extension at a short inadmissible gap.

## 8. Audit, remaining decision and evidence

A43's logarithmic exact-head theorem is a stronger LINEAR theorem on its subclass and remains valid; this proof eliminates that head hypothesis for polynomial size and logarithmic rank, and for linear size under the new sublinear-defect condition. A63's fixed-lane and effective-only rank-two Hall failures are genuine strategy obstructions, not contradictions to the present weighted repair, which allows cross-lane carries and global stock. Do not rerun their matching-only searches. The remaining small-h linear decision is to improve the early weighted repair to O(n), particularly h=o(R^(2/7)) with n=Theta(R^2); a uniform constant rank needs a stronger construction than the present logarithmic cap. Both require new structural input, not a larger finite census. No interference with existing live #4203/#5689/#5765 assignments.

Credits: A4 (orientation-free first deficit), A59 (phase pressure), A16 (dyadic greedy), A76 (relative forest), A43 (first-deficit count and two-lane amortization). New: take the reserve after a bounded actual weighted repair, use binomial tilted mode at the logarithmic cutoff and separately count expensive early leaves via the high-rank binary entropy bound. Exact proof of the complete stated partial theorem, not merely a computational test. [Exact diagnostic](../sims/deficit_reservoir_critic.py) checks constants, four-residue induction base, rank-mode and tag inequalities, and literal SP fixtures including the two A63 strategy obstructions and genuine long-tail cases. Local byte-identical check PASS (468 UD codes, 24 with R>0, 5 with late-tag targets). No end-to-end Lean claim. The scoped December 15 source/keyword search confirms Kraizberg [arXiv:2603.27656v1, §3](https://arxiv.org/html/2603.27656v1) asks the unrestricted cardinality question; no matching external polynomial-bound theorem surfaced, but this is not comprehensive novelty clearance. Independent review remains required.
