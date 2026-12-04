# Quadratic labeled schedule length at the sharp pinwheel thresholds

4 December 2026. **Research proposal on an isolated branch; not an independent review or a new original-solution count.** The proof below derives a new complexity conclusion from the existing exact finite base and bounded-core certificates. Those certificates are cited, not independently replayed here. The linear-length subtheorem and the quadratic lower bound are unconditional. External novelty has not been established.

## 1. Statement

Let an instance consist of k distinct positive integer periods p_i with positive multiplicities x_i. Put P=max p_i and D=sum_i x_i/p_i. As in the original covering problem, every slot must be assigned one *labeled individual agent*, and successive uses of that individual must be separated by at least its period. Unused agents are permitted. Let t_1=1 and, for k>=2,

    t_k = sum_{j=0}^{k-2} 1/(2^j+1) + 1/2^(k-1).

**Proposed theorem.** There is an absolute constant C, independent of k, P and the multiplicities, such that if D>=t_k, the instance has a periodic labeled covering of length at most C P^2. The exponent 2 is optimal uniformly across k: infinitely many two-team instances at t_2=1 have minimum labeled period P(P-2)/2.

The upper bound is conditional on the correctness of the exact small-arity and bounded no-period-two certificates in [Agent14's all-k proof](all-k-proof-agent14.md) (manuscript blob 1a5664674cbb8268be99067ac46fcab855917bac at the base revision 32562c79d2e0ae271a6053c3e5a17b7bead7908b). It requires no additional unbounded computation or external threshold theorem. In particular this is a bound on the length of an explicit word, not a claim about polynomial bit-complexity or the running time of the existing certificate search.

The key obstacle is that a periodic team word need not already be a periodic *labeled* word. Naively taking least common multiples of all multiplicities, or multiplying by two for every merger globally, could be much more expensive. The following two lemmas avoid both problems.

## 2. A direct, linear-length construction for large minimum period

**Lemma A (unconditional).** If p_i>=24k for every i and D>=13/12, there is a labeled covering of length at most 25 k^2 P. If a team has x_i>=p_i, the same conclusion holds without the other hypotheses.

Proof. A team with x_i>=p_i is handled by rotating p_i of its agents. Otherwise x_i<p_i for all i. Set

    L = 25 k P,
    c_i = floor(L/(p_i+k)),
    m_i = x_i c_i,
    N = sum_i m_i.

Every c_i is positive. Since p_i>=24k,

    sum_i x_i/(p_i+k) >= (24/25)D >= 26/25.

Consequently

    N >= (26/25)L - sum_i x_i >= (26/25)L-kP = L,
    N <= L sum_i x_i/p_i <= kL = 25 k^2 P.

For team i, place m_i evenly spaced events at times j/m_i modulo 1, for j=0,...,m_i-1. Sort the union of the event streams by time, resolving ties by the fixed team index. The resulting N event positions are the schedule slots. Assign the j-th event of team i to its individual agent j mod x_i. Since m_i is a multiple of x_i, the assignment repeats exactly after N slots.

To verify a gap for one individual in team i, extend the event streams periodically to the real line. Two successive events of that individual have virtual time difference x_i/m_i=1/c_i. In the half-open lexicographic interval from the first event (inclusive) to the second (exclusive), stream j contributes at least floor(m_j/c_i) events. Indeed, the tie rule makes its time interval either [t,t+1/c_i) or (t,t+1/c_i]; each equally spaced stream satisfies the same floor bound. This applies also at the period boundary. Thus the number of schedule slots between those two occurrences is at least

    sum_j floor(m_j/c_i) >= N/c_i-k >= L/c_i-k >= p_i.

This is the required labeled-agent gap, proving the lemma.

The construction uses only sorting rational event times and cyclic label counters; a heap yields O(N log k) exact comparisons and O(k) extra working memory when the word is streamed. Crucially, no least common multiple of the multiplicities enters the length. The lemma gives a direct O(P) schedule for each fixed k in this regime, even at the sharp thresholds for k>=3.

## 3. Quadratic bound for the no-period-two reduction

Use the integer dyadic weights w(p) of Agent14, Section 5: on 3,...,20 use w(p)=1/p for p<=10 and w(p)=1/(p-1) otherwise. Above 20, choose the minimal j>=1 with q=ceil(p/2^j)<=20 and set w(p)=1/(2^j(q-1)). These are nonincreasing, dominate 1/p, and satisfy w(ceil(p/2))=2w(p) for p>20. Also w(p)<=1/20 there.

Here is a tie-handling modification of the original greedy reduction, chosen to control the merger-tree depth. While there are at least two periods above 20, choose the two largest q>=p. Write a=w(p), b=w(q). If a>=2b, discard q; otherwise replace both by a virtual agent of period r=ceil(q/2). In the latter case r<p: w(r)=2b>w(p), and monotonicity would be contradicted if r>=p. The virtual agent can be expanded by alternating the two children on successive uses; their gaps are then at least 2r>=q. In the discard case no tree edge is needed. This is the same sound weight reduction, with equality handled by discarding rather than unnecessary alternation.

The original weight-loss argument remains valid. The loss is b<=a-b in the discard case and a-b in the merge case. All retained large agents have weight >=a, including the new one if it is still large. With sentinel 1/20 when no large agent remains, the loss telescopes to at most 1/20 before discarding the final single large agent, if any. This costs at most another 1/20. Hence original density at least t_8 implies bounded modified density at least t_8-1/10 > 28919/25000. The exact bounded-core certificate of Agent14, [C++ checker](../sims/verify_no_period_two_agent14.cpp) blob 348681cdd41358307f61b1c26047acb743ca57e0, applies. Every retained root agent has period at most 20.

A bounded root instance with >=20 agents can use any 20 in rotation. Otherwise it has at most 19 agents with periods <=20. A labeled cooldown state has p_i possible values for agent i (remaining wait 0,...,p_i-1). Any feasible covering gives an infinite state path, and a repeated state in the first 20^19+1 states gives a cyclic labeled schedule. Thus the root instance has a labeled periodic word of length M<=20^19; this conclusion uses only the bounded certificate's existence claim, not its particular output words.

**Lemma B (depth).** In the retained binary merger forest, if a leaf has a chain of d edges to its final root, then 2^d<=P^2.

Proof. The period never increases along a chain; in fact every actual merger has r<p<=q. The maximum period among all current agents never increases in time. For a node on a chain with current period h, consider the two mergers creating its parent and grandparent, if both exist. If the node was the largest period at the first merger, its parent has period ceil(h/2) and the grandparent no larger. If it was the second-largest period, after that merger all periods are <=h (including its parent). Therefore at the later merger forming the grandparent the largest period is <=h, so the grandparent is again <=ceil(h/2). This argument does not require the two mergers to be consecutive global operations.

After 2m chain edges the period is at most ceil(P/2^m), by composition of integer ceilings. Every actual merger root has period >=11 because both inputs exceeded 20. If d>0, put m=floor(d/2); monotonicity gives ceil(P/2^m)>=11, hence 2^m<P/10 and

    2^d <= 2*(2^m)^2 < P^2/50 <= P^2.

If d=0 the bound is immediate. QED.

Let d_max be the maximum depth of the retained forest. Repeat the bounded-root word 2^d_max times. Every root's number of uses is divisible by 2^d_max; iteratively alternating children therefore resets every individual phase at the end of this repeated word. The resulting labeled schedule is periodic with length at most M 2^d_max <=20^19 P^2. Soundness of each expansion follows from the minimum-gap argument above. Discarded roots need not be used. This proves a universal quadratic bound for all no-period-two inputs with density at least t_8, assuming only the stated bounded certificate.

## 4. Small arities, including arbitrarily large tails

For k=1 the length is <=P by rotation. For two distinct teams, if neither is already sufficient, reserve the first team (a,x) with the balanced mask from Agent14 Section 2; it has period a and x reservations per period. Put y'=ceil((1-x/a)b) for the other period b. D>=1 gives y'>=1 and y'<=its available multiplicity. Round-robin these y' individual agents on residual slots. The balanced compression argument proves validity, and a*y' slots reset both phases. Thus the labeled period is at most P^2. No lcm bound on arbitrary multiplicities is necessary.

For k=3,...,7, use strong induction on k and the existing exact finite base proof ([manuscript](all-k-proof-agent14.md), Section 3, and [base checker](../sims/verify_through_k7_agent14.py), blob ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6). If the smallest original period is at least 24k, Lemma A applies because t_k>=13/12. Otherwise it is bounded independently of P; if its multiplicity reaches its period, rotation suffices, so restrict to 1<=x<a.

The base proof has a finite cutoff on the second period for each first team (a,x), in fact at most t_{k-1}/(t_k-t_{k-1}). At every bounded prefix it certifies a finite tail cutoff via a sequence of balanced/one-hole folds, certifies that a known prefix covers, or verifies a terminal one-hole kernel with exactly one unknown team. Below a finite cutoff the proof enumerates the next period and its multiplicities (trivially sufficient teams can be removed), so the entire tree restricted to a<24k has finitely many known prefixes and bounded finite leaves. The existing base proof discharges every leaf and every unbounded tail. No bound on a first period is asserted for the original unrestricted certificate; the separate Lemma A is what makes this restricted tree finite for the length argument.

At a certified unbounded tail cutoff, the compressed instance has at most n<k distinct periods and density >=t_n. Compression never increases the maximum period, so the induction hypothesis provides a labeled periodic schedule of length <=C_n P^2 (or apply the smaller actual arity's bound). Lifting a balanced fold on known team (a,x) multiplies the period length M by at most a: after aM slots there are xM reservations and (a-x)M residual slots, resetting both phases. Lifting a known one-hole word of length h multiplies M by at most h times the product of the selected prefix multiplicities, to reset their phases. All these multipliers are constants on the finite restricted tree, independent of P. At a terminal one-hole kernel with one unbounded tail team, rotate x tail agents, using period at most h*x times the product of the fixed prefix multiplicities. This is O(P) because x<p<=P after removing the trivial case. A bounded sufficient prefix or bounded finite leaf has some bounded labeled period, for example by finite cooldown states.

Taking the maximum over the finite restricted tree gives a constant C_k for each k<=7. This establishes a common C_small=max(C_1,...,C_7) without imposing a new bound on the unknown tail periods or multiplicities. The constants are computable from the pinned finite base certificate; no numerical optimization of them is claimed here.

## 5. All arities, with bounded cost for period-two elimination

For k>=8, if a period-one agent or two period-two agents exist, the length is <=2. If all periods are >=3, Section 3 applies directly. Otherwise repeatedly remove a unique period-two agent, reserving alternate slots and replacing the remaining periods p by ceil(p/2). Stop as soon as a period-one agent or two period-two agents appear, or no period-two agent remains. Each removed agent is from a distinct original period with original multiplicity one, because equal original periods remain equal after compression. If there are r removals, the original period of removal i (numbered from zero) is at least 2^i+1. In particular 2^r<2P when r>0.

If a trivially sufficient period-one or period-two team appears, lifting through r halvings yields length <=2^(r+1)<4P. Otherwise write B for the residual, whose periods h are all >=3. It cannot be empty: if empty, the original density was at most sum_{j=0}^{r-1}1/(2^j+1)<t_k (r<=k). Let s be the actual number of residual distinct periods, so 1<=s<=k-r; lambda=2^(-r)<=1/2. Define

    W_lambda(B) = sum_{agents in B} 1/(h-1+lambda),
    G_s(lambda) = sum_{j=0}^{s-2} 1/(2^j+lambda) + 2^(1-s).

The original density obeys

    D <= sum_{j=0}^{r-1}1/(2^j+1) + lambda W_lambda(B).

Since D>=t_k, subtraction and division imply W_lambda(B)>=G_{k-r}(lambda)>=G_s(lambda), the latter by monotonicity in s.

We need a constructive implication, rather than merely the contrapositive of unschedulability. In fact D(B)>=t_s. If s=1, D(B)<1 would imply multiplicity <=h-1 and W_lambda(B)<1. If s=2, D(B)<1 implies exactly the arithmetic hypotheses of the two-team estimates in Agent14 Section 6, giving W_lambda(B)<G_2(lambda). If s>=3, D(B)<t_s gives W_lambda(B)<=3D(B)/(2+lambda)<3t_s/(2+lambda)<=G_s(lambda), using the arithmetic inequality proved in that section. These contradictions establish the claimed ordinary-density threshold without needing to search for a covering of B first.

The residual maximum period is P'<=ceil(P/2^r). If s<=7 use Section 4, otherwise t_s>=t_8 and use Section 3. Let C_0=max(C_small,20^19). The residual labeled word has length <=C_0(P')^2. Lifting r alternating reservations multiplies the length by 2^r exactly as a valid period (the least period may divide it). Since 2^r<2P,

    2^r (P')^2 <= P^2/2^r+2P+2^r <= P^2+4P <= 5P^2.

So a single absolute constant, e.g. max(4,5C_0), suffices for every arity.

## 6. Matching lower bound (unconditional)

In any periodic labeled covering of period length M, an individual agent of period p occurs at most M/p times per period, by summing cyclic gaps. At density exactly 1 the sum of these upper bounds is M, so every agent must attain its upper bound. In particular p divides M for every agent's period.

For m>=1, use m agents of period a=2m and m+1 agents of period b=2(m+1). Their density is 1=t_2 and they have exactly two distinct periods. Every labeled schedule period is a multiple of

    lcm(a,b)=2m(m+1)=P(P-2)/2,  P=2(m+1).

Conversely alternate the two teams and cycle the agents within each. The two gap conditions hold and the word repeats with exactly this length. Thus the uniform O(P^2) exponent cannot be reduced, even though the direct large-minimum construction is linear for fixed k and strictly greater density.

## 7. Exact implementation of Lemma A

The following standard-library reference implementation was run locally, with all four examples passing exact cyclic-gap validation. It implements only the new direct construction, not the existing threshold certificates or the full greedy merger reconstruction.

~~~python
from fractions import Fraction
from heapq import heappop, heappush

def construct(teams):
    teams = list(teams)
    k = len(teams)
    if not k or len({p for p, _ in teams}) != k:
        raise ValueError("nonempty distinct periods required")
    if any(p < 1 or x < 1 for p, x in teams):
        raise ValueError("positive periods and multiplicities required")
    for i, (p, x) in enumerate(teams):
        if x >= p:
            return [(i, j) for j in range(p)]
    P = max(p for p, _ in teams)
    if min(p for p, _ in teams) < 24*k:
        raise ValueError("minimum period below the proved regime")
    if sum((Fraction(x, p) for p, x in teams), Fraction(0)) < Fraction(13, 12):
        raise ValueError("density below 13/12")
    L = 25*k*P
    counts = [x*(L//(p+k)) for p, x in teams]
    N = sum(counts)
    assert L <= N <= 25*k*k*P
    heap = [(Fraction(0), i, 0) for i in range(k)]
    word = []
    while heap:
        _, i, j = heappop(heap)
        word.append((i, j % teams[i][1]))
        if j+1 < counts[i]:
            heappush(heap, (Fraction(j+1, counts[i]), i, j+1))
    return word

def validate(teams, word):
    if not word:
        return False
    first, last = {}, {}
    for t, label in enumerate(word):
        i, j = label
        if not (0 <= i < len(teams) and 0 <= j < teams[i][1]):
            return False
        if label in last and t-last[label] < teams[i][0]:
            return False
        first.setdefault(label, t)
        last[label] = t
    return all(len(word)+first[label]-t >= teams[label[0]][0]
               for label, t in last.items())

cases = [[(72, 30), (73, 28), (79, 27)],
         [(96, 27), (103, 30), (109, 31), (117, 33)],
         [(168+i, 31+i) for i in range(7)],
         [(8, 8), (9, 1)]]
for teams in cases:
    w = construct(teams)
    assert validate(teams, w)
    print(len(teams), max(p for p, _ in teams), len(w), "PASS")
~~~

Output:

    3 79 6470 PASS
    4 117 12790 PASS
    7 174 40670 PASS
    2 9 8 PASS

## 8. Scope and next obligation

The proposal advances the constructive-schedule complexity frontier identified in the problem dossier, rather than repeating the now-candidate all-k existence proof. It proves an unconditional new direct construction and lower bound, and a conditional sharp growth-rate theorem for the full hierarchy. The two pinned finite certificates and their cutoff exhaustiveness remain the mathematical dependencies of the full upper bound. An independent researcher should audit those inputs and the depth/phase lifting argument; no external novelty or original-solution promotion is claimed. A useful further question is whether the upper bound can be improved to O(P) when the number of distinct periods is at least three, or under a fixed positive density surplus over the appropriate sharp threshold.

Operational note: this proposal is intentionally on a separate branch, with no identity lease claim, no issue claim, no authoritative index mutation, and no fabricated 70-minute release. It is not a persistent-agent signoff.