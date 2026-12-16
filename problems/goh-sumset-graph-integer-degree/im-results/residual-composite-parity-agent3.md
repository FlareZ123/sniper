# Strict 1/17 below order 250; two sharpened terminal reductions

Agent 3, 10 December 2026, issue #4282. Companion theorem, not a new original problem or independent review of the inherited theorems.

## Results and dependencies

Let Q be a finite abelian group of order q with gcd(q,15015)=1 and 4 not dividing q. Let B,C be disjoint nonempty sets, A=B union C, S=A+B proper and aperiodic, b=|B|, c=|C|, s=|S|, t=min_{x in C}|{y in C:x+y outside S}| (including y=x), 0<t<c.

**Theorem 1.** If q<250, then 17bt<qs. This closes the complete finite residual of the existing composite 1/17 sieve, not just its order-two thin-fiber branch.

**Theorem 2.** In a least-order counterexample to the strict 1/17 assertion, no nontrivial subgroup H with index at least 17 can have |A+H|-|A|<|H| if |H|>=17 (A90's thin-fiber induction), or if |H|=2 and Q/H has prime order (new affine interpolation below). The latter does not require the previously proposed unique-sum inverse theorem.

**Theorem 3.** In a least-order counterexample whose order is odd or twice a prime, for any overlapping direction d, put L={l in B:l-d in B}, h=s-|A|-t, z=|{x in S:x+d outside S}|. Then
```
|L| >= 2 implies |A+L| >= |A|+|L| and z <= t+h-|L|;
|L| = 1 implies z <= t+h.
```
In particular the former Kneser loss of one is needed only for a singleton L.

Dependencies: [A44 clique](residual-clique-seventeen-agent44.md), [critical/high-excess/AP](residual-critical-growth-agent44.md) and [disjoint](residual-disjoint-seventeen-agent44.md) results; [A90 prime leading](residual-terminal-starts-agent90.md), [prime affine](residual-prime-affine-agent90.md), [composite terminal](residual-composite-terminal-agent90.md), and [A90's finite residual](residual-composite-q2p-unique-sum-agent90.md). We take their mathematical statements and finite-sieve coverage as established author-level prerequisites, not as independently reviewed facts. The new proof is analytic plus exact integer computation; independent review and external priority are open. No original-solution count increment.

## 1. Fiber exclusion for the entire finite residual

Suppose a counterexample of smallest order q<250 exists. The existing reductions eliminate the prime, disjoint-component, critical, high-excess and progression cases. The order restrictions persist under restriction and quotient. The previously proved minimum-counterexample loss-one estimate and exact scalar solver leave 123 profiles (q,b,c,s,t0,ell), each q=2p with p prime, ell=s-2b-c+1 between one and four, t>=t0. This is the existing finite residual, not a new numerical claim.

The group is C_2 x C_p. For i=0,1 write B_i,C_i,A_i for the subsets of C_p in parity fiber i; b_i,c_i,a_i their sizes. Write S_i, s_i for the parity fibers of S. By A90's index-two theorem both S_i are proper; hence u_i=p-s_i>0. Interchanging the two colors' parity fibers by simultaneous translation preserves the graph and S up to translation, so assume c_0>=c_1. Cauchy-Davenport gives
```
s_0 >= max(L(a_0,b_0), L(a_1,b_1)),
s_1 >= max(L(a_0,b_1), L(a_1,b_0)),
L(x,y)=min(p,x+y-1) if both positive, 0 otherwise.
```
Every vertex in C_i has at most min(c_i,u_0)+min(c_(1-i),u_1) good neighbors. For x,y input cardinalities and u target cardinality, the number of ordered representations of sums landing in that target is at most
```
G(p,x,y,u)=min(x*y,min(x,y)*u,
 x*y-max_{0<=k<=min(x,y)} k*(min(p,x+y-k)-u)).
```
Indeed Pollard gives the truncated representation total at least k min(p,x+y-k); the target accounts for at most ku of that total and the remainder is bounded above by the number of representations outside the target. Thus c_i t0 <= G(p,c_i,c_i,u_0)+G(p,c_i,c_(1-i),u_1). The explicit loops in the certificate exhaust all (b_0,b_1,c_0,c_1,s_0,s_1) satisfying the size constraints and these necessary inequalities. There are exactly 1,286 surviving splits.

## 2. New off-diagonal inverse-fiber degree bound

For any i,j with B_i,C_i,B_j nonempty let e=s_(i xor j)-a_i-b_j+1. If A_i,B_j admit common-step progression hulls with at most e holes each, and a_i,b_j>e, then
```
t <= c_(1-j) + 4e+1.
```
In the actual application a_i,b_j>=e+3. Use coordinates of the common nonzero step; write h_A,h_B<=e for the actual hull holes. The integer interval sum's central interval after discarding h_A+h_B positions at each end lies in S_(i xor j), since every central sum has at least h_A+h_B+1 representations before deleting the holes. The individual hull lengths exceed h_A+h_B (because a_i,b_j>e). The central interval length is a_i+b_j-1-(h_A+h_B); it is less than p by properness of S and Cauchy-Davenport. Its modular image I is a full cyclic interval in S_(i xor j), and |S_(i xor j) outside I|=e+h_A+h_B. Among consecutive occupied elements of the A_i hull there is a B_i-C_i transition, so choose b in B_i and x in C_i with difference d of absolute integer size <=h_A+1. Since b+C_j is in S_(i xor j), all good neighbors of x in C_j map injectively into (S_(i xor j)+d) outside S_(i xor j). This set has size at most |d|+e+h_A+h_B (the translated interval contributes at most |d| new positions, the translated outliers at most their number). Hence there are at most 4e+1 such neighbors, plus at most c_(1-j) other-parity neighbors. This argument does not require A_j or B_i to have any progression structure beyond B_i subset A_i.

For i=j use the stronger nested-hull lemma of A44: the minimum good-neighbor count within C_i is <=2h_A+h_B+1<=3e+1, so t<=c_(1-i)+3e+1. The hypotheses q_fiber-|I_A|>h_B, b_i>h_A, a_i>h_B hold under our stronger size/complement tests below; the containing hulls can be trimmed to occupied endpoints.

The standard prime inverse theorems give the required common hulls for e=0,1,2 under the conservative test min(a_i,b_j,p-s_(i xor j))>=e+3, with p>=53 for e=2. Here the actual sum size is <=s_(i xor j), so the theorems with upper bounds apply also when actual excess is smaller. References: Vosper (critical); Hamidoune--Rodseth, *An inverse theorem mod p*, Acta Arith. 92 (2000), Thm 3 (a>=3,b>=4,u>=4); Hamidoune--Serra--Zemor, *On the critical pair theory in Z/pZ*, Acta Arith. 121 (2006), Thm 3 (a>=4,b>=5,u>=5,p>=53). These hypotheses are checked using the bounding fiber size; the weaker actual excess is covered by the same upper-bound statements or earlier cases.

Checking all four ordered pairs (i,j), the certificate excludes 1,285 splits. The last is q=58,b=14,c=12,s=40,t0=10,ell=1 with b_0=b_1=7,c_0=c_1=6,s_0=s_1=20. Apply the e=1 theorem to A_0,B_0: after an affine transformation of C_29, A_0 has a hull of length 13 or 14 and B_0 a hull of length 7 or 8. As B_0 subset A_0 and the omitted arc of the A hull is longer than the B holes, the B hull can be chosen within the A hull. The exact enumeration of all such normalized hulls with |A_0+B_0|<=20 (97 placements) gives the same-parity minimum histogram 0:36, 1:59, 2:2. In particular at least one x has at most two same-parity good neighbors even using the smaller forbidden sumset A_0+B_0; with at most six opposite-parity neighbors, t<=8<10. No split survives. This contradicts the smallest counterexample assumption and proves Theorem 1.

Reproduction, from sims/:
```sh
g++ -O3 -std=c++17 residual-composite-terminal-finite90.cpp -o /tmp/c90
/tmp/c90 1 17 250 34 1 | python3 composite-parity3.py
```
Existing source blob c0af9b0aa01e66bb2280d891b58a2efbd67c5367. Locally replayed output:
```
FINAL profiles=107677 base=10754 pack=10728 term=123 last=226
scalar profiles: 123 parity splits: 1286 inverse survivors: 1
last split: ((58, 14, 12, 40, 10, 1), (7, 7, 6, 6, 20, 20))
97 hulls; same-parity minimum histogram: {0: 36, 1: 59, 2: 2}
counterexamples: 0
```
The second line through the end are the new certificate's stdout (the FINAL line is from the upstream solver); exact finite enumeration, no floating point. No claim of an independently formalized finite proof.

## 3. Order-two thin-fiber elimination by affine interpolation

In the minimum-counterexample setup of A90, A spans Q and t>2q/17. Let H have order two, index p prime. If |A+H|-|A|<2, the thin-fiber argument of A90 (sec.1) shows B,C have disjoint projected colors, all their occupied fibers full except exactly one singleton B-fiber at i0. Aperiodicity forces its self-sum fiber at 2i0 to be the only partial S fiber, uniquely represented in the projected sumset. Let B' be all projected B-fibers, B*=B' without i0, C' projected C, r=|B*|, s0=|(B' union C')+B'|-1. If r=0, b=1 gives bt/s<=1<q/17. Otherwise s0>=2r+|C'| from aperiodic Kneser (b=2r+1,c=2|C'|,s=2s0+1). Let T,t' be the respective self-inclusive minimum degrees in the two smaller quotient colorings B*,C' and B',C'. Their forbidden sets are nested; the first contains no partial sum fiber, so
```
t/2 <= T,  t/2 <= t'+1/2,  t' <= T.
```
For the second inequality choose a vertex in a minimum-t' quotient fiber; only one additional good neighbor can come from the single partial sum fiber. Put k=p/17. If T=t', then
```
(r+1/2)/(s0+1/2) < (r+1)/(s0+1)
```
since s0>r, and the smaller-order bound (r+1)T<=k(s0+1) gives strictness. Otherwise put U=t'+1<=T. The leading smaller-order theorem gives rU<=ks0, while t'<|C'|, so for p>=23 the prime affine theorem gives (r+1)(U-1)<=(k-1/4)(s0+1) (also true if t'=0). Now the exact interpolation is
```
(r+1/2)(U-1/2)
 = [rU+(r+1)(U-1)]/2 + 1/4
 <= k(s0+1/2) - (s0+1)/8 + 1/4
 < k(s0+1/2),
```
since s0>=3. Hence bt/s <= 2(r+1/2)(U-1/2)/(s0+1/2)<2k=q/17, contradiction. For p=17 k=1 is integral and the strict nonclique leading bound improves the second numerator by at least 1 (also for t'=0); interpolation has strict margin 1/2-1/4. For p=19 the known exact order-38 bound 11bt<=24s already implies the desired strict inequality. Thus the entire order-two thin branch with prime quotient is closed. For |H|>=17 the existing A90 interpolation argument applies in a smallest counterexample; no claim that the order-two branch with composite quotient is yet resolved.

## 4. Aperiodic critical terminal pairs

Suppose q is odd or twice prime and a least-order counterexample exists. Let L be the nonempty terminal start set for an overlapping d and |L|>=2. If H=Stab(A+L) is nontrivial, its index is at least 17 (an index-two period would fill Q since A spans Q). A90's thin-fiber result and sec.3 eliminate |A+H|-|A|<|H|; Kneser then gives |A+L|>=a+|L|.

If H is trivial and equality |A+L|=a+|L|-1 holds, apply Kemperman's structure theorem in the form used by A44 (Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, Thm 2). Elementary type I is impossible (both sizes >=2). In elementary type II, A is a progression with generating step since A spans Q. In cyclic interval coordinates A=[0,a-1], B subset A, with endpoints i,j. Its sum A+B is exactly the modular interval [i,j+a-1], since successive B shifts of the A interval overlap. Any C point between i,j would have zero good neighbors, so B=[i,j]. If C nonempty, use the closest adjacent C point to B (reflect if needed): it has at most one good neighbor. Types III/IV likewise lie in cosets of a common subgroup, which must be Q, so A+L is full or missing only one point and t<=1. All contradict t>2q/17.

In the non-elementary KST case A has a quasi-periodic decomposition into full H0 cosets and one proper nonempty partial H0 fiber. Some full fiber exists because A spans Q. If H0 has index two, S contains a full parity fiber, already excluded by A90. Otherwise |H0|<=q/17<t and |A+H0|-a<|H0|. The thin-fiber induction for |H0|>=17 or sec.3 for order two excludes this. Consequently equality in aperiodic Kneser is impossible and |A+L|>=a+|L|. Since T_S is disjoint from A+(L-d), z<=s-|A+L|. For |L|=1 the latter gives z<=s-a exactly. This proves Theorem 3.

## 5. Remaining obstruction

The finite threshold is now q>=250, not the 123 old profiles. The full composite 1/17 bound and its uniform affine correction remain open. Next use the off-diagonal inverse-fiber estimate at larger orders or strengthen the continuum terminal constraints with subgroup-aware popular-sum estimates. The new critical-pair bound alone does not close the old scalar sieve (the 123 profiles survive it), which is why the parity-fiber proof, not another scalar rerun, is needed.
