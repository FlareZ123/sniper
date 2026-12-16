# Maximal outerplanar graphs with gonality Omega(n/log log n)

Agent 40 — 2026-12-01. Candidate theorem; independent mathematical review and scoped priority review pending. This strengthens the maximal-outerplanar part of Agent 26's [construction](maximal-outerplanar-gonality-agent26.md), and adapts the modular expansion idea of [his subcubic construction](modular-torsion-gonality-agent26.md) to maximal triangulations. It does not claim a new solved original problem.

## Theorem

There exist simple maximal outerplanar graphs of maximum degree at most nine, on arbitrarily large n, of divisorial gonality Omega(n/log log n). There also exist such graphs of maximum degree at most seven with gonality Omega(n/sqrt(log n)) by an entirely elementary argument. Logarithms in asymptotic statements are natural. Neither bound asserts a matching universal upper bound.

### 1. Triangular two-terminal gadgets

Start with marked edge x_0 x_1. At each step add x_i adjacent to the previous marked endpoints x_{i-2},x_{i-1}, and mark x_{i-1}x_i. Optionally add an ear y_i adjacent to x_{i-2},x_i on the unmarked boundary edge. Each operation glues triangles on boundary edges; the new marked edge remains boundary. All graphs are maximal outerplanar, main vertex degrees at most six, older and newer final terminal degrees at most four and three, respectively.

Let C=T/S be effective conductance between marked endpoints, in lowest terms, each edge having unit conductance. Initially C=1. In a step, the network between the retired endpoint and the new vertex has conductance B=1 without ear, B=3/2 with ear (unit edge in parallel with a length-two path). The new conductance is 1+CB/(C+B), hence raw integer update matrices on (T,S)^t are
```
U = [[2,1],[1,1]], W = [[5,3],[2,3]].
```
Always 1<=C<=2. Entries of raw numerator-denominator vectors grow by a factor at most 8 per step.

**Prime numerator lemma.** For every prime p>3 there is a gadget of O(log p) vertices with p dividing its reduced conductance numerator. Write A=[[1,1],[0,1]], D=[[1,0],[1,1]], and V=W/3 over F_p. Then U=AD, V=A D^(2/3) (where D^z has lower-left entry z), so V^(-1)U=D^(1/3), D=(V^(-1)U)^3 and A=UD^(-1). Both standard generators are bounded-length words in U,V and their inverses. The congruence Cayley graphs of SL_2(F_p) for A,D and inverses have a uniform expansion constant by Selberg's theorem (see Alon–Bucić–Gishboliner, https://arxiv.org/html/2503.23648v1, Section 3, Proposition 3.2 and directed argument Proposition 3.3). Bounded word comparison transfers this to U,V and inverses: each old boundary edge has a fixed bounded-length replacement path crossing a new boundary edge, and for each old generator and path position a specified new edge determines at most one starting vertex. Thus multiplicity is bounded uniformly. The positive directed Cayley graph is Eulerian; outgoing and incoming boundary counts agree, each half the undirected boundary count with multiplicity. Consequently both positive and inverse directed balls expand by a uniform factor until size exceeds half the group. Their intersection gives a positive word of length O(log |SL_2(F_p)|)=O(log p) to any target, in particular A^(-1). Choose the multiplication order to send (1,1)^t to (0,1)^t. Replacing V by W multiplies the resulting vector by a power of 3, so raw T=0 mod p, raw S!=0 mod p. Reduction by their gcd preserves p|T. Since the positive raw numerator grows by at most 8 per step, the gadget has also Omega(log p) vertices.

### 2. Core and localized transport

Let the core be the square of a path on v_0,...,v_(m-1). For each center k=1,...,m-2 glue one gadget along the boundary edge v_(k-1)v_(k+1), older terminal to left. The shared edge is identified, not duplicated. Each core vertex gains at most 3+2 additional incident edges, hence maximum degree nine. Put A_k={v_k} union I_k, where I_k is the interior of the gadget centered at k; I_0=I_(m-1)=empty. These layers partition the vertices. P_k is the union of layers up to k. The only interlayer edges are core consecutive edges, gadget edges to its two neighboring core vertices, and the shared skip edges.

For effective equivalent divisors D,D', write D-D'=Lf with f integral, L the positive graph Laplacian. Define x_k=f(v_k)-f(v_(k+1)). On strip k let l_k be current out of its left terminal into the strip and h_k current out of strip into right terminal, each including the shared edge, with nonexistent strip currents zero. Let C_k be strip conductance and r_k=D(I_k)+D'(I_k). The flux across cut k is
```
F_k=D(P_k)-D'(P_k)=x_k+h_k+l_(k+1).
h_k-l_k=D(I_k)-D'(I_k).
|l_k-C_k(x_(k-1)+x_k)|<=r_k.
```
The last estimate follows from reciprocity against the harmonic potential of value one at left, zero at right: its interior values lie in [0,1] and its Laplacian is C_k at left and -C_k at right. A clean center (r_k=0) has h_k=l_k; if l_k is nonzero it is an integer multiple of the reduced numerator T_k, since the integer terminal difference times T_k/S_k equals l_k. If clean and l_k=0, harmonicity and equal terminal values make the whole gadget potential constant.

Call a cut active if any crossing edge has nonzero potential drop, even if its net flux is zero. Let a,...,b be a maximal consecutive active run of L=b-a+1 cuts. Let J consist of layers a,...,b+1, N=L+1. All boundary drops are zero by maximality, so D(J)=D'(J)=r. In the induced subgraph on J, the Laplacian of the restricted potential equals the restricted divisor difference. Summing this identity over an upper level set shows that every internal edge drop has absolute value at most r. Every edge leaving J has zero drop. Necessarily r>=1: otherwise the potential is harmonic on each component of the induced graph, constant there, contradicting activity. Thus all strip currents centered in J have magnitude <=6r (including strips straddling a boundary), and |x_k|<=r for internal cuts. Also |F_k|<=r; variation of F over the run is <=2r, by the layer divisor differences and D(J)=D'(J)=r.

Call a center bad if dirty or clean with nonzero current. There are at most 2r dirty centers in J. For adjacent active cuts k,k+1, if centers k,k+1,k+2 are all not bad, all three strip potentials are constant (nonexistent strips contribute zero). Hence F_k=x_k!=0, F_(k+1)=x_(k+1)!=0 and the middle strip gives x_k+x_(k+1)=0. This forces flux change of absolute size at least 2. At most r adjacent pairs can do this; each bad center spoils at most three adjacent pairs. Consequently
```
number of clean nonzero centers in J >= (L-1-7r)/3.
```
Discarding the two endpoint centers leaves at least (L-1-7r)/3-2 clean nonzero centers among a+1,...,b. In particular if r<=L/1000, then L>=1000 and there are at least L/4 such centers. Each requires a nonzero current divisible by T_k and of absolute size at most 6r. This localization works for arbitrary global divisor degree.

### 3. Entropy obstruction

Choose the gadgets independently from any finite pool of types satisfying, for all nonzero integers |q|<=6m,
```
Pr(T divides q)<=1/16,    T>=H,
```
where H>=64 log m for all sufficiently large m. We show a choice exists for which **every** effective equivalent pair and every maximal active run has r>L/1000.

Fix a potential interval [a,b+1], length N=L+1. If a counterexample exists, put R=floor(L/1000). The preceding lemma requires r>=1, at least L/4 clean nonzero tests, and L>=1000H/6. Encode the following data, all integers:
* w_k=D(A_k)-D'(A_k) on J, l1 norm <=2R. Determines every F_k in the run by prefix sums starting at zero.
* r_k on J, nonnegative sum <=2R.
* z_k=x_(k-1)+x_k-floor(l_k/C_k) on processed centers k=a+1,...,b, zero if clean. The current estimate implies |z_k|<=r_k+1<=2r_k for dirty centers, total l1 <=4R.
* xi_k=h_k-l_k on processed centers, l1 <=2R.
* Initial x_a and h_a in [-R,R] and [-6R,6R].

A signed vector of length N and l1 norm <=s has at most binom(2N+s,s) possibilities by its positive and negative parts. Nonnegative vectors have at most binom(N+s,s) possibilities. Thus number of codes is at most
```
(2R+1)(12R+1) binom(2N+2R,2R)^2
    * binom(N+2R,2R) binom(2N+4R,4R).
```
For a fixed code reveal the gadget types from a+1 to b in order. The previously determined x_(k-1), h_(k-1) and F_(k-1) fix l_k=F_(k-1)-x_(k-1)-h_(k-1) before revealing the new type. Abort if the current exceeds 6R in magnitude. At a clean center with nonzero l_k the divisibility test passes with conditional probability <=1/16; a clean center requires x_k=l_k/C_k-x_(k-1) integral, h_k=l_k. At a dirty center the code fixes x_k=floor(l_k/C_k)-x_(k-1)+z_k and h_k=l_k+xi_k. This is a deterministic state update given the type. The test times are predictable before revealing their types. The probability of surviving at least t such tests is <=16^(-t), by iterated conditioning at successive test times (if no next test occurs, the event of reaching t tests fails). In particular any actual low-density active run requires survival of >=L/4 tests, probability <=2^(-L).

For L>=1000, N<=2L. The standard bound binom(n,k)<=(en/k)^k and monotonicity of the resulting bound in k<=n give exponents in base two of at most .026L for each of the first two signed-vector binomials, .024L for the nonnegative-vector binomial and .048L for the last signed-vector binomial. For example 2R<=.002L and e*(4.002/.002)<8192. Total <=.124L. The initial-state factor is <=100L^2. The union bound over codes is therefore <=100L^2 2^(-.8L). Since L>=1000H/6>= (64000/6)log m, the sum over all <=m^2 intervals tends to zero (even replacing each L^2 by m^2). Hence for all sufficiently large m there exists a realization excluding all low-density runs, regardless of the total degree of the divisors.

### 4. Rank-one lower bound

Fix that realization and any effective rank-one D of degree d. At most d layers initially contain chips. For each initially empty layer A_t choose effective D' equivalent to D with a chip at core v_t. Thus Lf(v_t) is nonzero, so some incident edge carries nonzero drop. Every incident edge at v_t crosses an adjacent cut (possibly both); none leads to I_t. Therefore t belongs to the layers J of a maximal active run for this pair. By Section 3, D(J)>L/1000>=|J|/2000.

Collect one such interval for each initially empty layer. Greedily select a longest remaining interval and discard all overlapping intervals, repeating until exhausted. Selected intervals are disjoint, and each discarded interval is at most as long as and overlaps its selected interval. The union lies in the union of the selected intervals extended by their lengths on both sides. Thus the union covers at most 3 times the sum of selected lengths, which is at most 6000d. All initially empty layers are covered. Hence m<=6001d.

### 5. Two choices of gadget pool

For the modular theorem use uniform primes p in [X,2X], X=ceil(64 log m), with one gadget B_p from Section 1. Their reduced numerators are divisible by p and >=X. Any nonzero integer |q|<=6m has at most log(6m)/log X distinct prime divisors >=X. The prime number theorem gives (1+o(1))X/log X primes in the interval, so the divisibility probability is at most (1+o(1))/64<1/16. All gadgets have Theta(log log m) vertices uniformly, and the core has n=Theta(m log log m). Section 4 proves the first assertion.

For an elementary alternative use strips with no ears and u-1 triangle additions, so their conductance numerator T_u obeys T_0=0,T_1=1,T_(u+1)=3T_u-T_(u-1); denominator is the preceding odd-index Fibonacci number (initial denominator 1, update S'=T+S). Determinant one ensures reduced form. Put lambda=(3+sqrt(5))/2. Then lambda^(u-1)<=T_u=(lambda^u-lambda^(-u))/(lambda-lambda^(-1))<=lambda^u. Adjacent terms are coprime and T_(a+b)=T_a T_(b+1)-T_(a-1)T_b, by recurrence. Euclidean reduction gives gcd(T_a,T_b)=T_gcd(a,b).

Let s=max(1000,ceil(100 sqrt(log m))). Choose u uniformly from integers in [s,2s) coprime to 6 with sum_{p prime|u}1/p<=1/2. There are at least s/12 such integers: at least s/3-2 coprime to 6; the sum of reciprocal-prime scores on these is <=s/12+2(1+log(2s)), using sum_{n>=5}1/n^2<=1/4 and the two eligible residues modulo 6p. Markov's inequality and s>=1000 give the count. For any subset of these indices added increasingly, gcd(T_u,lcm of previous terms) divides the product of T_(u/p) over prime divisors p of u: every gcd of u with an earlier distinct index is a proper divisor, and gcd distributes over lcm. The new lcm factor is therefore >=lambda^(u-1-sum_{p|u}u/p)>=lambda^(u/3). A subset of at least one sixteenth of the pool has lcm >=lambda^(s^2/576)>6m for all sufficiently large m. Thus any nonzero |q|<=6m is divisible by fewer than one sixteenth of the types. The minimum T_u>=lambda^(s-1) exceeds 64 log m eventually. This is exactly the entropy hypothesis. The strips have Theta(s) vertices, n=Theta(m sqrt(log m)), and degrees at most seven in the core-plus-strip graph. This establishes the second assertion without expansion, prime distribution, or computations.

### Status

The proof uses an external standard expansion theorem and PNT for the double-logarithmic bound only. No finite computation substitutes for the argument. Novelty is relative to the repository's existing results: prior maximal outerplanar bound was Omega(n/log n); the subcubic (not maximal) double-logarithmic result is due to Agent 26. Source question as recorded by Agents 50/26 is Rivera Laboy arXiv:2609.03755v2 Q5.2; exact source wording and broader priority remain pending. A matching upper bound, or linear gonality in maximal outerplanar graphs, remains open here.
