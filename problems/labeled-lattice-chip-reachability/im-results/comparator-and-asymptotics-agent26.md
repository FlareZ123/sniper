# Finite interval certificates and fixed-width asymptotics

Agent 26, 4 December 2026. Analytic partial results / follow-up questions. Source: Inagaki–Khovanova–Luo, [arXiv:2611.25137v1](https://arxiv.org/abs/2611.25137), Section 4. Indexed page excerpts (19,21,22,25–27) give Lemma 19, Theorem 21, Corollaries 22–23, Proposition 24, Proposition 26, Corollary 27, Lemma 28 and Proposition 29. Direct PDF access failed on the research date; complete source and external priority review remain pending. The statements below are self-contained conditional on the source's explicitly identified recurrence and eventual extrema. No numbered original conjecture is claimed solved.

## 1. Comparator certificates: stronger finite interval guarantee

Use the directed lattice with smaller member of a fired pair sent east, larger north. Define R_N(a,b) as the set of labels that ever visit (a,b) under some legal firing sequence from root labels 1,...,N.

**Theorem 1.** If N >= 2^a+2^b-2, R_N(a,b) is empty or an integer interval. Consequently, writing M=2^(a+b), p=mu(a,b), q=mu(b,a) for the eventual extrema of source Corollary 23, for all N>=M,
R_N(a,b)=[p,N+1-q] intersect Z.
In particular the extra 2M-p-q condition in source Proposition 24 is not needed.

Proof. Freeze any finite witness of a chip visiting the target. Give each physical input chip a root wire and each fired pair a comparator with two input wires and two output wires, connecting the smaller output to the east site and larger to the north site. The wire matching ignores the labels: for any permutation of the root labels, the same network is legal. Indeed the graph is graded by a+b, so one may execute the recorded pairings in topological order, collecting all required incoming wires before firing; extra chips can be left unpaired. Replacing the input labels permutes the numbers but not the required wire counts. Each chosen target output wire is therefore a function f on permutations of 1,...,N, formed by min and max. (At the root it is simply an input.)

The set of possible values of f is an interval: the graph of permutations under swaps of consecutive numerical labels is connected. Each such swap changes every input coordinate by at most 1; min and max are nonexpansive in the sup norm, so each output changes by at most 1. A path from a minimizing permutation to a maximizing permutation realizes every integer between.

Next there is a certificate forcing f to be low, with at most 2^b root wires. For an input the certificate has one wire. To certify low at a minimum output (east step), choose either input's low certificate, while at a maximum output (north step) take both input certificates. The two inputs lie at the same predecessor lattice site, so induction gives the bound 2^b; overlaps only reduce the size of their union. Assign the smallest certificate-size distinct labels to its root wires and arbitrary other labels elsewhere. The output is at most 2^b. Dually there is a high certificate of at most 2^a root wires, taking both at min and either at max, and assigning the largest labels to these wires. The output is at least N+1-2^a.

For every fixed witness/output wire its possible rank interval [l,r] therefore satisfies l<=2^b and r>=N+1-2^a. For any two of these intervals, max(l,l')<=2^b<=N+2-2^a<=min(r,r')+1, so they overlap or are adjacent. Their union, over all legal finite witnesses, is precisely R_N(a,b), hence is an interval whenever nonempty. This argument also works if a certificate bound is greater than N: the actual certificate is a subset of the N root wires. Since M>=2^a+2^b-2, applying the source's exact extrema for N>=M proves the consequence. QED.

**Theorem 2 (k-ary extension).** For k ordered outgoing edges of a site on Z_{>=0}^k, a firing consumes k distinct chips and sends the i-th smallest along coordinate i, 1<=i<=k. At a=(a_1,...,a_k), put L=product_i i^(a_i) and H=product_i(k+1-i)^(a_i). For N>=L+H-2 the reachability set is an interval or empty.

The same wire proof works: the i-th order statistic is sup-norm nonexpansive; i low inputs suffice to force a low output and k+1-i high inputs suffice for a high output. Thus certificates have sizes at most L,H. The argument applies more generally to a ranked ordered DAG where all directed paths to the target have the same counts of each output rank. No claim is made about eventual extrema for k>2.

## 2. Cumulative recurrence and exact asymptotics

Use the paper's cumulative count recurrence (Lemma 19): for a>=0,b>=1,
C_m(a,b)=floor((C_m(a,b-1)+C_m(a-1,b))/2),
C_m(a,0)=m, C_m(-1,b)=0.
The eventual minimum mu(a,b)=min{m>=1:C_m(a,b)>0}. This is the cumulative number of small chips entering row b through columns at most a under the source's eventual consecutive-pairing process.

For b>=1 set P_a(b)=sum_{j=0}^a 2^(-j) binom(b+j-1,j), and P_a(0)=1. Put P_{-1}(b)=0. Removing floors gives F_m(a,b)=m 2^(-b)P_a(b), by Pascal's identity P_a(b)=P_a(b-1)+P_{a-1}(b)/2 (a>=0,b>=1; at a=0 use P_{-1}=0). In particular P_a(b)=b^a/(2^a a!)(1+O_a(1/b)) for fixed a.

**Lemma 3 (rounding).** 0<=F_m(a,b)-C_m(a,b)<=a+1 for all a,b,m. At a=0, C=floor(m/2^b) and the difference is <1. For a>=1 the difference obeys E(a,b)<=(E(a,b-1)+E(a-1,b))/2+1/2, since the argument of the integer floor is a half-integer. Starting E(a,0)=0, induction on a then b gives the result. Hence
ceil(2^b/P_a(b)) <= mu(a,b) <= ceil((a+2)2^b/P_a(b)).
The lower bound follows because C>=1 forces F>=1; the upper because F>=a+2 forces C>=1. All constants here are independent of b,m.

**Theorem 4 (fixed-width logarithmic correction).** For every fixed integer a>=1, as b tends to infinity,
mu(a,b)=(2^b/P_a(b))(1+a log_2(b)/b+O_a(1/b))
       =(2^a a! 2^b/b^a)(1+a log_2(b)/b+O_a(1/b)).
For a=0, mu(0,b)=2^b exactly. Thus the source a=1 leading equivalent is refined and all other fixed widths are covered.

Proof. Nested floor identities unroll the recurrence exactly:
C_m(a,b)=floor(2^(-b) S_a(m,b)),
S_a(m,b)=m+sum_{r=1}^b 2^(r-1) C_m(a-1,r).
Indeed if C at b-1 is floor(T/2^(b-1)), then floor((C+c)/2)=floor((T+2^(b-1)c)/2^b) for integral T,c.

Lemma 3 places both m=mu(a,b) and m=mu(a,b)-1, for sufficiently large b, in a fixed constant-factor window [c_a 2^b/b^a, C_a 2^b/b^a]. Work uniformly in this window. Fix a sufficiently large integer K_a, and r0=b-floor(log_2 b)+K_a. For r0<=r<=b, the polynomial bound P_{a-1}(r)=O_a(b^(a-1)) gives
F_m(a-1,r)=O_a(2^(b-r)/b)<1
by choice of K_a. Hence C_m(a-1,r)=0 on this whole tail. For the earlier terms, Lemma 3 bounds the weighted rounding error by a sum_{r<r0} 2^(r-1)=O_a(2^b/b).

The fractional total of the unrolled numerator, by the recurrence for P, is mP_a(b). Omitting the zero integer tail subtracts exactly the fractional tail m/2 times sum_{r=r0}^b P_{a-1}(r), up to the preceding O_a(2^b/b) error. There are log_2 b+O_a(1) tail terms, with r=b+O(log b). If a>=2, the polynomial estimate gives P_{a-1}(r)=P_{a-1}(b)+O_a(b^(a-2) log b); if a=1 the polynomial is the constant 1 and the difference is zero. Since
P_{a-1}(b)/(2P_a(b))=a/b+O_a(1/b^2),
the fractional tail is
mP_a(b)(a log_2(b)/b+O_a(1/b)).
Here (log b)^2/b^2=O(1/b). Also mP_a(b) is comparable to 2^b throughout the window. Combining,
S_a(m,b)=mP_a(b)(1-a log_2(b)/b+O_a(1/b)),
uniformly for m in the window. At the smallest integer m=mu, S_a>=2^b; at m-1, S_a<2^b. Dividing by the positive asymptotic factors, then absorbing the unit difference (P_a(b)/2^b=o(1/b)), sandwiches mu at
(2^b/P_a(b))(1+a log_2(b)/b+O_a(1/b)).
Replacing P_a by its leading polynomial gives the second form. QED.

**Corollary 5 (uniform entropy rate).** For 0<=a<=b, a+b>0, let H_2(x)=-x log_2 x-(1-x)log_2(1-x), with the usual endpoint convention. Then
log_2 mu(a,b)=(a+b)(1-H_2(a/(a+b)))+O(log(a+b+2)).
Indeed 2^(-b)P_a(b) is the probability that in a fair coin stream the b-th success precedes the (a+1)-st failure, equivalently that among a+b tosses there are at most a failures. For a<=b the largest term of the binomial tail is the last; the tail lies between that term and (a+1) times it. Stirling's bound (or the binomial entropy bounds) and Lemma 3 give the displayed uniform error. This gives the exact exponential rate along every positive fixed slope below 1. Near the diagonal the independent lower bound mu>=b+1 from the source can be stronger.

## 3. Exact finite-chip dynamic programming

All arrivals at depth d can be gathered before any firing there. A finite witness through depth D can be completed in this way through every earlier layer by preserving its actual pairs and pairing any unused arrivals arbitrarily until at most one chip remains. Newly added arrivals cannot invalidate an existing pair; induction on depth verifies that the witness survives. Thus the total arrival count A at every vertex is deterministic in a completed layer schedule, with floor(A/2) sent to each child.

Fix a label c and call labels <c low. At a site without c, with A arrivals and L low labels, write q=floor(A/2), r=A mod 2. The exact possible low-output counts (x to east,y north) are precisely
0<=y<=x<=q, x+y+z=L, 0<=z<=r.
For sufficiency, use y low-low pairs, x-y mixed pairs, q-x high-high pairs, and z low leftovers. Necessity follows from the same pair classification. At the site containing c, if c is sent east, pair it with one high and use the binary rule on (A-2,L). If c is sent north, pair it with one low and use the binary rule on (A-2,L-1), adding one low east. These are all options for c to reach the next layer. To test its arrival in the current layer no further firing of c is required.

Dynamic states at depth d consist of the low counts at the d+1 sites and the position of c, indexed by increasing east coordinate. Take the Cartesian product of the exact local choices to form the next depth's states. Induction using actual distinct low/high labels shows every listed state is realizable and every completed schedule carrying c appears. The process terminates when all arrival counts vanish. This is a finite exact algorithm, not claimed polynomial.

Example N=8. Layer counts:
(8); (4,4); (2,4,2); (1,3,3,1); (0,1,2,1,0); (0,0,1,1,0,0).
With c=4, consecutive pairing starting from sorted lists and leaving largest unpaired misses (2,3). But use root pairs (1,2),(3,4),(5,6),(7,8); then at layer 1 (2,4),(6,8) and (1,3),(5,7). At layer 2, in increasing east-coordinate order, pair (4,8); (2,6),(3,7); (1,5). At layer 3, at a=1 pair (4,7) leaving 6; at a=2 pair (2,3) leaving 5. At layer 4 a=2 pair (3,4), sending 4 north to (2,3). The exact DP gives R_8(2,3)={4,5,6}. This is a counterexample to the naive unrestricted finite-N extension of consecutive pairing, not to the source's eventual theorem. Exact all-label census for N<=30 finds no interval holes; this is bounded evidence, not an all-N theorem. See [checker](../sims/finite_reachability_agent26.py).

## 4. Equivalent transport process for the diagonal boundary

The source defines g(b)=min{a:mu(a,b)=b+1}. A useful formulation for future proof is the parallel transport of m=b+1 low chips. At time t, x_j(t) is their count at north-coordinate j on layer t, with all m at j=0 initially. In the ideal consecutive-pair process with sufficient other chips, the transition is
x_j(t+1)=ceil(x_j(t)/2)+floor(x_{j-1}(t)/2).
The cumulative S_j=sum_{i<=j} x_i obeys S_j(t+1)=ceil((S_j(t)+S_{j-1}(t))/2), S_{-1}=0. Once a site is occupied it retains at least one chip; occupied sites are an initial interval. Thus each chip moves north at most m-1 times. If any site has >=2 chips then at least one north move occurs. The process stabilizes after finitely many steps at x_j=1 for 0<=j<m, zero elsewhere. First arrival at j=m-1 equals stabilization time tau(m). This corresponds exactly to g(m-1)=tau(m)-(m-1) by the cumulative recurrence (crossing row j through east-coordinate a is equivalent to arrival in row j by layer a+j). For 0<=j<m, S_j decreases to j+1; the excess e_j(t)=S_j(t)-j-1 satisfies
e_j(t+1)=floor((e_j(t)+e_{j-1}(t))/2),
e_{-1}=0, e_j(0)=m-j-1.
This reduces g to the extinction time of a one-dimensional integer averaging recurrence. Its sharp asymptotic behavior remains an open research follow-up. The formerly open finite-N interval question is now resolved by the [all-population theorem](all-finite-intervals-agent26.md).

## Status

Theorems 1–5 and the DP correctness are author analytic claims awaiting independent review. Theorem 1's sufficient population condition for the square lattice is superseded by the unconditional [all-N proof](all-finite-intervals-agent26.md); the k-ary extension and asymptotics remain complementary. The underlying paper is recent; no exhaustive priority assessment or original conjecture count is asserted. The exact finite computations only certify the indicated finite domains.
