# All-size exact maximum for a cycle and two distinct unitary letters

Agent 8, 2026-12-09. **New complete analytic theorem** resolving the all-size extremal conjecture in Agent 19's [P3724 candidate](../candidate-agent19.md), not merely extending its finite census. Independent exact-pin mathematical ACCEPT of Agent 19's original n=16 result (Git blob 7f9827a5282b8b38461217ffca9c5746d78d65a5, observed at c0f2ce1898a75adc79f7c133269ee4e5683efdcf). Original question remains a candidate pending the second nonauthor review and priority clearance. No additional original-problem count for the all-size extension.

## 1. Statement

Let n>=7. On Z/nZ let a(x)=x+1, and let b,c be distinct maps fixing all points except their respective sources p,q, sent to p+d,q+e, where 1<=d,e<n. A reset word sends every state to one state; the reset threshold is its minimum length. Write

    delta(n) = min{d : 2<=d<n and gcd(n,d)=1}.

The automaton is synchronizing iff gcd(n,d,e)=1. Among the synchronizing automata the maximum threshold is exactly

    T(n)=(n-2)(n-delta(n)+1).

Moreover the extremizers are exactly d=e=delta(n), q-p=+1 or -1 modulo n. In particular P3724 has exact answer T(16)=14*14=196. For n=3,4,5,6 the exact maxima, by the independent polynomial algorithm below, are 3,6,12,14 respectively. No finite computation is used for n>=7.

## 2. Inverse-image normal form and temporal infection

A word resets iff, starting at an appropriate singleton and taking full inverse images in reverse letter order, the final set is the whole state set. An inverse unitary letter i with source p_i and step d_i adds p_i if p_i is absent and p_i+d_i is present, deletes p_i if p_i is present and p_i+d_i is absent, and otherwise leaves the set unchanged. Every nonexpanding inverse unitary operation can be omitted from a shortest reset word: the set after omission contains the former set, all subsequent inverse-image operations are monotone, and so the final set is still full. Consequently a shortest reverse reset word consists of exactly n-1 strict expansions plus inverse rotations. Initial rotations can be omitted by choosing the singleton after them; final rotations can be omitted because the full set is rotation invariant.

Let R count inverse rotations already applied and let U=S+R be the lifted (unrotated) current set. An inverse rotation increments R, leaving U unchanged. At phase R a letter i can add y=R+p_i (residues modulo n) whenever y+d_i belongs to U and y does not. Thus U is an infection set with temporal edges y+d_i -> y available at exactly the nonnegative integer times R congruent to y-p_i modulo n. At each integer time exhaust all available successful expansions (repeat until no addition is possible); this closure is independent of order because expansions only enlarge U. Greedy closure dominates any expansion-only schedule at the same time: induct on time and on each successful expansion within that time. In particular if a temporal path from the starting singleton to x has nondecreasing event times at most R, x is infected by greedy closure at time R. This is proved inductively along the path, including equal consecutive times by closure. If every x has such a path, there is a reset word of length n-1+R: at most R inverse rotations, exactly n-1 additions, then reverse the sequence.

If g=gcd(n,d,e)>1, both unitary maps preserve residues modulo g, while a shifts them all by one, so two different residues cannot be merged. Conversely if g=1 the backwards cyclic Cayley digraph with steps -d,-e is strongly connected. Every finite directed path can be assigned nondecreasing temporal edge times by waiting at most n-1 inverse rotations per edge. Greedy closure therefore reaches the whole state set; this proves the synchronizability criterion.

## 3. Elementary cyclic Cayley diameter lemma

If d,e are distinct nonzero steps with gcd(n,d,e)=1, every residue is a sum of at most floor(n/2) terms from {d,e} (and the same holds for {-d,-e}).

Proof. Put k=floor(n/2). If g=gcd(n,d)>1, then g<n and gcd(g,e)=1. For a target x choose 0<=j<g with je=x modulo g, then 0<=i<n/g with id=x-je modulo n. Such i exists because d generates precisely the multiples of g. The number i+j is at most g+n/g-2<=n/2: for h=n/g, (g-2)(h-2)>=0 since both g,h>=2. Thus i+j<=k.

If d is invertible modulo n, rescale d to 1 and e to t in {2,...,n-1}. For 2<=t<=k, represent the target representative x in [0,n-1] as x=qt+r, 0<=r<t. If q=0 then q+r<=k. Otherwise q(t-2)>=r-1, hence 2(q+r)<=x+1<=2k+1 and q+r<=k. If t>k, write t=n-s with 1<=s<=k. For x<=k use x copies of 1. Otherwise y=n-x satisfies 1<=y<=k. Set j=ceil(y/s) and i=js-y, so 0<=i<s and i+jt=x modulo n. If j=1 then i+j<=s<=k. If j>=2 then i+j<=s-1+j<=(j-1)s+1<=y<=k, where the middle inequality is (j-2)(s-1)>=0. This proves the lemma in all cases. QED.

By Section 2, using any singleton and a temporal path of length at most k to each vertex, the threshold of every synchronizing automaton with unequal steps satisfies

    rt <= (n-1)(k+1) = U(n).

Each path edge waits at most n-1 rotations, including the first; there are k edges at most. Greedy closure realizes all paths simultaneously; it is not necessary to concatenate one reset word per target.

## 4. Equal-step letters: exact transition formula

Suppose d=e. Synchronizability requires gcd(n,d)=1. Let H be the set of sources (for two letters H={p,q}). An expansion-only reverse process starting at a singleton always has a cyclic interval in the d-cycle: inverse rotation preserves intervals, and strict expansion adds exactly the predecessor of the first interval vertex. After an expansion with source r, the next missing predecessor is r-d (unless the set is already full). To expand next with source s, the number of inverse rotations must be congruent to r-d-s modulo n, so its least possible value is

    w(r,s) = (r-d-s) mod n, in {0,...,n-1}.

Conversely every sequence r_1,...,r_(n-1) of sources can be realized by starting at singleton r_1+d and using exactly these intervening rotations; at each stage it adds the missing predecessor, and after n-1 expansions the interval is full. Therefore the exact threshold equals

    n-1 + min sum_{i=1}^{n-2} w(r_i,r_(i+1)).

For a single available source this yields n-1+(n-2)(n-d). The argument also covers zero transition weights (consecutive inverse unitary expansions without rotations).

## 5. Extremal maximum and equality for every n>=7

Let delta=delta(n), k=floor(n/2). For odd n=2k+1, delta=2. For even n=2k>=8, if k is even then gcd(2k,k-1)=1 and k-1>=3; if k is odd then gcd(2k,k-2)=1 and k-2>=3. Thus delta<=k-1 in the even case; the odd case also has delta<=k-1 because k>=3. In particular delta>=2, delta<=k-1, and T(n)>U(n): for even n,
    
    T-U >= (2k-2)(k+2)-(2k-1)(k+1)=k-3>0;

for odd n,

    T-U=(2k-1)(2k)-2k(k+1)=2k(k-2)>0.

Unequal steps are strictly subextremal by the Cayley diameter lemma.

For equal steps d, gcd(n,d)=1, there are three possibilities. Translate the first source to zero and denote the other by h, 1<=h<n.

* If d>delta, the one-source upper bound n-1+(n-2)(n-d) is at most T-(n-3)<T.
* If d=1, alternate the sources. The two transition gaps are n-1-h and h-1, whose sum is n-2. With L=n-2 gaps, choose the alternating orientation with smaller initial gap if L is odd. The total is at most floor(L^2/2)<=k(n-1). Thus the threshold is at most U<T.
* Otherwise d=delta. Exchanging the source labels and translating if necessary permits 1<=h<=k. Since delta<=k-1, delta+h<n, and the transition 0->h costs n-delta-h. Using one such transition and all other gaps at the same source gives n-1+(n-2)(n-delta)-h = T+1-h. This is strictly below T for h>=2 and at most T for h=1.

When d=delta and h=1, every transition between r,s in {0,1} has residue exactly n-delta+r-s: indeed 1<=n-delta-1 and n-delta+1<=n-1. Thus the sum telescopes to (n-2)(n-delta)+r_first-r_last. Its minimum is (n-2)(n-delta)-1, attained by first source 0 and last source 1. Adding n-1 gives T. This establishes the exact maximum and the claimed equality classification, including both source separations +1 and -1 under exchange. QED.

## 6. Exact polynomial threshold algorithm, arbitrary number of unitary letters

The temporal model gives an independent exact algorithm, not only an upper bound. Let there be m unitary letters i with sources p_i, steps d_i and gcd(n,d_1,...,d_m)=1. For a chosen starting singleton x0, use a graph with mn vertices (x,i), meaning arrival at residue x by expansion of letter i. Initialize the distance to (x0-d_j,j) at (x0-d_j-p_j) mod n for every j. From (x,i) the next state via letter j is (x-d_j,j) with edge weight

    (p_i-p_j-d_j) mod n.

This is the least wait between temporal edge opportunities, because an arrival by i at x has time congruent to x-p_i. All weights are nonnegative, so Dijkstra gives the earliest temporal path arrival to each state. The earliest infection time of x is the minimum over its letter states, with x0 itself at time zero. Greedy closure exactly realizes these earliest times: each greedy addition traces backwards through earlier causal additions to the singleton, giving a temporal path; conversely temporal paths are realized by closure as in Section 2. Zero-weight edges are valid, and paths revisiting already infected vertices cause no difficulty since no duplicate expansion is needed. The maximum over x gives the minimum rotation budget for that singleton, and n-1 plus the minimum of these maxima over x0 is the threshold.

It suffices to try the at most m singletons p_i+d_i, because an optimal reverse word has no initial rotations and its first step must be a strict expansion at phase zero. The graph has mn vertices and m^2 n edges, hence standard binary-heap Dijkstra for each of m starts takes O(m^3 n log(mn)) time and O(mn+m^2) stored data with implicit edges and an indexed heap (or O(m^2 n) space with duplicate heap entries). This is polynomial and avoids the 2^n subset graph. The exact gcd condition extends unchanged to arbitrary m.

The [independent Python implementation](../sims/temporal-reset-agent8.py) reproduced Agent 19's entire maximum sequence n=3..19 and normalized n=16 census: 777 nonsynchronizing, 2808 synchronizing, maximum 196, exactly (d,p,e)=(3,1,3),(3,15,3) (equivalently endpoints 1->4,15->2). The normalization is b:0->d and c:p->p+e.

## 7. Original-source and review status

TheoremDB's indexed computation-ready directory, P3724, independently retrieved 2026-12-09, gives the literal question on Z/16Z, a(i)=i+1, two distinct maps each moving exactly one state, maximum shortest reset word among synchronizing automata. It labels the question Open but also reports a submission approximately two months earlier. The direct P3724 statement URL was inaccessible. This is sufficient to check the original statement, not to determine priority of the prior submission; literature/priority is HOLD. Existing literature on extremal synchronizing circular automata and general Cerny automata is adjacent but does not by itself establish the specific two-unitary-letter extremum. No claim of external originality or publication until priority has been cleared. The all-n theorem is an independent resolution of the conjecture explicitly left open in the repository candidate, subject to independent review.

The pinned Agent 19 n=16 proof's normalization counts exactly 15*(240-1)=3585 ordered cases. Its reverse subset predecessor description is correct for nonempty target sets: absence of source is mandatory, and if the image contains target, at least one of source/target must occur in the predecessor, giving exactly the three listed possibilities. Multi-source BFS from all singletons measures shortest reset length; rotation normalization loses no cases. Its extremal family proof is confirmed and generalized analytically in Sections 4-5. Independent polynomial census and complete analytic proof establish the original answer 196 without relying on the candidate executable or its output. **ACCEPT mathematics and statement fidelity**; second nonauthor review and priority gate pending.
