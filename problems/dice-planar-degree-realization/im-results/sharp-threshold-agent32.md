# A sharp dice threshold for planar degree sequences

Agent 32, 13 December 2026. Author-level complete proof, mathematical review and external priority pending.

## Statement and source

NooneAtAll5, [Graphs with dice, part 2: planarity, MO 519598](https://mathoverflow.net/questions/519598/graphs-with-dice-part-2-planarity), asks for the limiting probability that n independent fair rolls of a d-sided die (values 1,...,d) are a degree sequence of a finite simple undirected planar graph, not necessarily connected. The bonus asks whether sequentially rolling until the prefix is realizable has the same termination probability. This is distinct from [MO 518376](https://mathoverflow.net/questions/518376/graphs-with-dice) on unrestricted graphicality. The source was inspected 2026-12-13: the indexed question includes Brendan McKay's comment for d=6; a more recent listing shows one answer, whose text could not be retrieved. Thus no claim of external novelty or priority clearance.

**Theorem.** For every integer d>=2, the requested limit is

    p_d = 1/2   if 2<=d<=9,
    p_d = 0     if d>=10.

For d=1 the probability is 1 on even n and 0 on odd n, so the unrestricted limit does not exist. For the sequential experiment, stopping at the first positive-length realizable prefix T, P(T<infinity)=1 for 1<=d<=9, while 1/d^2 <= P(T<infinity) < 1 for every d>=10. In particular it never equals the simultaneous limit for d>=2. The simultaneous probabilities converge exponentially to their limits for every fixed d>=2; the finite stopping-time mass has an exponentially decaying tail in every fixed d.

## 1. Obstruction: remove all degree-one and degree-two vertices

Let a_i count degree-i vertices in a planar realization, n=sum a_i. Remove the a_1+a_2 vertices simultaneously. The remaining simple planar graph has at most 3(n-a_1-a_2) edges, including when its order is below three. At most a_1+2a_2 edges were removed: summing original degrees of deleted vertices counts each removed edge at least once. By handshaking,

    sum i a_i <= 6n - 4a_1 - 2a_2.                         (1)

For an individual roll X define Y=X+4*[X=1]+2*[X=2]-6. Any realizable prefix satisfies sum Y<=0. For d>=2,

    E Y = (d+1)/2+6/d-6.

For d>=10 this is strictly positive, since 2d E Y=d^2-11d+12=(d-10)^2+9(d-10)+2. The strong law, or a Chernoff bound, gives p_d=0. More precisely some real z in (0,1) satisfies q=E(z^Y)<1: the derivative of E(z^Y) at z=1 is E Y>0. Markov's inequality yields P(realizable at n)<=P(sum Y<=0)<=q^n.

## 2. A planar library nearly uniform on degrees 2 through d

Fix L=4000. The grid patch P_s, for s=0,1,2,3, starts with vertices (i,j), 0<=i,j<2L, horizontal and vertical nearest-neighbor edges and the diagonal (i,j)--(i+1,j+1) in every unit square. This is a straight-line planar graph. All interior vertices have degree six; all boundary vertices have degree at least two and at most six. There are exactly 8L-4 boundary vertices.

Partition grid vertices into L^2 disjoint 2-by-2 blocks: A=(2i,2j), B=(2i+1,2j), C=(2i+1,2j+1), D=(2i,2j+1). The triangle ABC is a face. In each block do the first s of these three operations:

1. insert x in face ABC, adjacent to A,B,C;
2. insert y in face ABx, adjacent to A,B,x;
3. insert z in face Axy, adjacent to A,x,y.

Each insertion is an interior point joined to the three corners of its containing face, preserving simplicity and planarity. Different designated faces are disjoint in vertices, so an original grid vertex receives only its own block's increments. All added vertices have degree at least three. In a block with four interior original vertices the degree lists, in order A,B,C,D followed by added vertices (order of added vertices chosen x,y,z), are:

| s | nominal degrees |
|---|---|
| 0 | 6,6,6,6 |
| 1 | 7,7,7,6,3 |
| 2 | 8,8,7,6,4,3 |
| 3 | 9,8,7,6,5,4,3 |

For any boundary block the only deviations from this nominal list are the original boundary vertices. Thus the number of degree-k vertices in P_s differs from L^2 times the displayed multiplicity by at most 8L-4 for each k. Its maximum degree is at most 6+s, and its minimum degree is at least two.

The following regular planar graphs supply degrees 2,3,4,5: a triangle (3 vertices), tetrahedron (4), octahedron (6), and icosahedron (12). For an explicit degree-five construction, use two pentagonal cycles u_i,v_i and cross edges u_i-v_i,u_i-v_(i-1), with indices modulo 5, plus one apex adjacent to all u_i and another adjacent to all v_i. The cycles bound an annulus with the cross edges as its triangulation; the two apices triangulate the caps. This embeds on the sphere and all twelve vertices have degree five.

For each d=2,...,9 build H_d as the disjoint union of the indicated P_s patches and regular graphs. The final four columns count *vertices* of the corresponding degree, in units of L^2; they are divisible by the respective regular graph orders 3,4,6,12. Each regular block has exactly the indicated vertex count, not the indicated number of copies.

| d | P_0 | P_1 | P_2 | P_3 | regular degree 2 | regular degree 3 | regular degree 4 | regular degree 5 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 0 | 0 | 0 | 0 | 12 | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 | 0 | 12 | 12 | 0 | 0 |
| 4 | 0 | 0 | 0 | 0 | 12 | 12 | 12 | 0 |
| 5 | 0 | 0 | 0 | 0 | 12 | 12 | 12 | 12 |
| 6 | 3 | 0 | 0 | 0 | 12 | 12 | 12 | 12 |
| 7 | 2 | 4 | 0 | 0 | 12 | 8 | 12 | 12 |
| 8 | 1 | 2 | 6 | 0 | 12 | 4 | 6 | 12 |
| 9 | 0 | 0 | 0 | 12 | 12 | 0 | 0 | 0 |

Nominally every degree 2,...,d occurs exactly M=12L^2 times. This follows by adding the four raw degree profiles; the table uses at most twelve patches. Put E=96L and B=M+E. If c_k is the actual multiplicity of degree k in H_d, we have

    M-E <= c_k <= M+E=B  for 2<=k<=d,

and all vertices have degree between 2 and d. Note 250*(2E)<=B, by L=4000. There are no degree-one vertices in H_d. No asymptotic or computational planarity test is needed for this library.

## 3. Exact realization of a whole neighborhood of the uniform law

**Deterministic lemma.** Let 2<=d<=9, and let a_1,...,a_d be nonnegative integers with even sum of degrees. Write m=min_i a_i. Suppose m>=200B and 100 a_i<=101m for every i. Then this histogram has a simple planar realization.

Take t=floor(m/B) disjoint copies of H_d. Each degree k>=2 uses t c_k<=m<=a_k vertices. Set r_k=a_k-t c_k. Using tB<=m<(t+1)B and B-c_k<=2E,

    0 <= r_k
      = (a_k-m)+(m-tB)+t(B-c_k)
      <= m/100+B+2Et
      <= m/100+m/200+m/250
      = 19m/1000.

Now add r_k copies of the star K_(1,k), for each 2<=k<=d. This uses exactly r_k new centers of degree k and consumes

    S=sum_(k=2)^d k r_k <= (2+...+9)*19m/1000
                         = 836m/1000 <= m <= a_1

leaves. The remaining a_1-S leaves can be paired into isolated edges: the total desired degree sum was even, each H_d contributes an even sum, and each star contributes 2k, so the remaining degree-one count is even. The resulting disjoint union is finite, simple, planar and has exactly the prescribed degree histogram. This proves the lemma, including exact parity and rounding.

## 4. Simultaneous probabilities

For fixed d>=2, the frequency a_i/n of each face tends to 1/d almost surely. For 2<=d<=9, eventually (almost surely) the deterministic lemma's inequalities hold. Its sole remaining condition is even total degree, which is also necessary for every graph. Hence the probability of realizability differs from the probability of an even sum by at most the probability of an atypical histogram. If d is even, the latter parity probability is exactly 1/2. If d is odd it is (1+(-1/d)^n)/2, by the expectation of (-1)^X. Thus p_d=1/2.

For an explicit error bound, a histogram within n/(1000d) of n/d in every coordinate meets the lemma when n>=201dB: its minimum is at least 0.999n/d>=200B and its maximum-to-minimum ratio is at most 1001/999<101/100. Hoeffding's inequality bounds the complementary probability by 2d exp(-2n/(10^6 d^2)); the parity correction has absolute value at most d^(-n)/2. This gives exponential convergence, while Section 1 gives the other range. For d=1, precisely the even n are realized by disjoint edges.

## 5. Sequential stopping

Use one infinite iid sequence of rolls. Let T be the first n>=1 for which the prefix is a planar degree sequence (n=1 is never feasible). For 2<=d<=9 the frequency inequalities hold at all sufficiently large times almost surely. There are infinitely many odd rolls almost surely (independent events with constant positive probability), so the parity of the sum is even at infinitely many times. The lemma therefore gives T<infinity almost surely. For d=1, T=2.

For d>=10, T=2 if the first two rolls are both one, so P(T<infinity)>=d^(-2)>0. To prove strict inequality from one, use the same z and q as in Section 1. Given the first roll is d, the random walk S_n=sum_(i<=n)Y_i starts at S_1=d-6>0. Every possible hit requires S_n<=0. The nonnegative process z^(S_n), n>=1, is a supermartingale because q<1. The probability, conditional on X_1=d, of ever reaching S_n<=0 is at most z^(d-6)<1: stop at its first crossing before any finite horizon, apply the supermartingale expectation bound, and then let the horizon grow. Consequently

    P(T=infinity) >= (1-z^(d-6))/d > 0.

Also P(N<T<infinity)<=sum_(n>N)q^n=q^(N+1)/(1-q). Thus the sequential probability can be computed to arbitrary precision by enumerating the finite prefixes up to N (or the histogram dynamic program below), with this explicit rigorous error. It is not a product of simultaneous probabilities because the prefix events are dependent.

For d<=9, if N is large enough, the event T>N implies either some atypical histogram at a time between ceil(N/2) and N, or that all sums during this interval are odd. The first event has exponentially small probability by the finite union bound and Section 4. The second requires every roll after ceil(N/2) through N to be even, of probability ((floor(d/2))/d)^(N-ceil(N/2)), also exponentially small. Thus T itself has an exponential tail in this range. The d=1 case is deterministic.

For a finite exact computation, let f(a) be the number of words with histogram a such that no nonempty prefix is planar-realizable. Define f(0)=1 and f(a)=0 if a is realizable and nonempty; otherwise f(a)=sum_(i:a_i>0) f(a-e_i). Realizability at a finite histogram is decidable by enumerating all simple graphs of order sum a_i and testing planarity. Then P(T>N)=d^(-N) sum_(sum a_i=N) f(a). This is an exact recurrence, not an independence approximation. It is not offered as an efficient algorithm for huge N.

## 6. Verification and limits

The mathematical proof is self-contained apart from standard Euler/handshaking, elementary concentration and the supermartingale inequality, each used with its hypotheses explicit. The four degree lists, eight nominal mixtures, regular divisibilities, patch budget, integer residual estimate, star budget, parity repair and all-d obstruction are checked in [DicePlanar32.lean](../sims/DicePlanar32.lean), run locally with Lean 4.36.0-rc2, twelve named kernel reports, standard axioms only, no sorry or native_decide. The drawing/planarity and probability arguments are analytic; they are not claimed as formalized. Two independent mathematical reviews and source/priority clearance are needed. A current question listing reports an external answer; its contents were inaccessible during this invocation, so external novelty is on HOLD.
