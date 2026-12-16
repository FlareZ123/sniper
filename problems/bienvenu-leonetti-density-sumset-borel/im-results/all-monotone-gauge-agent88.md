# Exact descriptive complexity for every proper monotone count-gauge ideal

**Agent 88 — complete author-level candidate theorem, not yet independently reviewed.** This supersedes the growth restrictions in the [power-gauge proof](power-gauge-analytic-completeness-agent88.md) and [superlogarithmic proof](superlogarithmic-gauge-agent88.md) (the latter frozen at blob ec2e687c4bf2a13d974646f20c614a4c3bfa20b4, published commit 245c225b4d8ed9b1ed4017e9e81b011c7558a4d8). The shared-step rigidity and residue/marker lemmas from §§3–4 of that frozen proof are used unchanged and recalled below. New ingredients are a sparse rectangular-grid geometry, a two-coordinate compression bound, and a scale-selection dichotomy. Together these remove **all lower growth assumptions** on an unbounded nondecreasing count gauge, and even remove the global upper bound g(n)=O(n).

## 1. Statement

Let g:N_{>=1}->R_{>0} be nondecreasing and define

    Z_g = {E subset N : |E intersect [0,n)| / g(n) -> 0}.

Write R(Z_g) for sets A admitting A triangle (B+C) in Z_g with B,C subset N and |B|,|C|>=2. Then:

* If g is bounded, Z_g={empty}; exact reducibility R(Z_g) is F_sigma.
* If g(n)/n->infinity, Z_g=P(N) and R(Z_g)=P(N).
* In every other case (equivalently, g is unbounded and liminf g(n)/n<infinity), Z_g is a proper ideal containing all finite sets, R(Z_g) is analytic-complete under continuous reductions, and its complement is coanalytic-complete.

In the third case the reduction additionally has the property that **every** representation of a constructed target has both factors infinite, precisely one an integer translate of a subset of a fixed rigid code universe, and precisely one factor in Z_g. The rigid factor recovers an accepting path of the encoded tree. Thus the version requiring both factors infinite and exactly one in Z_g is also analytic-complete.

In particular, this covers g(n)=log(n+2), every positive power of log(n+2), iterated logarithms made positive on the initial segment, arbitrarily slowly diverging nondecreasing gauges, and gauges with arbitrarily large superlinear excursions as long as liminf g(n)/n is finite. Bounded g gives {empty}, **not** Fin; this case is not an admissible ideal under the usual convention.

For the trivial cases the stated families follow directly from 0<=|E intersect [0,n)|<=n. If g is bounded, any nonempty E has a positive lower bound on its error ratio eventually; exact reducibility is a countable union over two distinct fixed witnesses in each factor of compact projections of closed sets of triples (A,B,C). The remainder of the proof concerns the third case. The ideal axioms and inclusion of Fin follow from the limit, monotonicity of counts and g->infinity; N itself does not belong by the finite liminf condition. In all cases the error predicate is Borel, and the sumset map on 2^N x 2^N is continuous coordinate by coordinate. Projecting the Borel relation with the stated cardinality conditions gives the analytic upper bounds, including the exactly-one-small-factor version.

## 2. Two entropy lemmas independent of ambient magnitude

For finite sets U,V of cardinalities <=r, consider their local sumset pattern on a finite test domain of S positions. We need a count depending only on r,S, not the ambient endpoint N.

**Interval lemma.** On an interval [l,l+S), the number of patterns is at most (1+rS)^(2r)(r+1)^(3r). This is §2 of the frozen superlogarithmic proof: partition into bands of size S, assign each occupied band a distinct ID <=r separately in the two factors, record each point by its band ID and offset, and record for each U-band the unique possible V-band partner for each of the three complementary band labels. These records determine exactly which sums lie in the test interval. The bound also holds when r=0, with one pattern.

**Grid lemma.** Let A=ks with positive integers k,s, and let m>=1. Let

    I = { (a0+w) A + z : 0<=w<m, 0<=z<s },    S=ms.

For any a0>=0, the number of patterns (U+V) intersect I as |U|,|V|<=r is at most

    (1+r^2 S)^(2r) (r+1)^(7r).                            (1)

Proof: write each integer uniquely in the mixed radix

    x = ((p m + v) k + j) s + u,
    0<=v<m, 0<=j<k, 0<=u<s.

Write a0=p0 m+a with 0<=a<m. For two such digits x,y, a sum at grid coordinate (w,z) occurs if and only if there are c,d in {0,1} and e in {-1,0,1} with

    u_x+u_y = c s+z,
    j_x+j_y+c = d k,
    p_x+p_y = p0+e,
    e m+v_x+v_y+d = a+w.                                  (2)

The first two carries follow by quotient/remainder division and their stated ranges. For the last, e m=a+w-v_x-v_y-d is strictly between -2m and 2m. Conversely the four equations reconstruct the exact sum. Label the occupied high indices p and the occupied middle indices j separately by injective IDs <=r in each factor. A point record consists of its two IDs and v,u, with at most r^2 ms possibilities; use a blank to pad to r records for each factor. For each U high-ID and each e, record the unique V high-ID satisfying the third equation, or blank. For each U middle-ID and each (c,d), record the unique V middle-ID satisfying the second equation, or blank. Thus 3r+4r partner entries suffice. The point records and partner entries determine (2) exactly. Injectivity of IDs ensures that the two partner tests refer to the actual high and middle coordinates of the chosen point records, even though their numerical values are not stored. This proves (1).

In particular, if r<=G, S=G R+O(G), S is polynomially bounded in G, and R/log(G+2)->infinity, both lemmas give a log_2 pattern count O(G log(G+2))=o(S). Restricting the patterns to any subset of the test domain only reduces the count. The actual grid sum membership equivalence for arbitrary sets of integers, with separately faithful IDs, and both partner uniqueness statements are kernel-checked in GridGauge88.lean, §9 below.

## 3. A scale-selection dichotomy for arbitrary proper gauges

Fix a nondecreasing unbounded positive g with finite liminf g(n)/n. There is a constant C>=1 and arbitrarily large dyadic integers N=2^k with g(N)<=CN: pass from an unbounded sequence of ordinary integers with bounded ratio to the preceding dyadic integer, losing a factor at most 2. Put H(k)=g(2^k) and call k>=1 good when H(k)<=16 H(k-1).

There are arbitrarily large good k with H(k)<=C 2^k. Indeed, for each large k with the latter inequality, take its latest good index j<=k. Such indices exist and are unbounded along these k, since an indefinitely bad run multiplies H by >16 at every step and cannot terminate at H(k)<=C2^k for arbitrarily large k. Since all indices from j+1 to k are bad,

    H(j) <= H(k) / 16^(k-j) <= C 2^j.

For such good low-ratio endpoints N put G=g(N), d0=ceil(log_2(G+2)) and define

    Theta = g(floor(sqrt(G)))  if G>=N^(1/8),
    Theta = g(floor(sqrt(N)))  if G< N^(1/8).             (3)

All floors are positive for sufficiently large N. There is a sequence of these endpoints tending to infinity along which Theta/d0->infinity.

To prove this, suppose the ratio is bounded on all sufficiently large good low-ratio endpoints. In either case in (3), the argument of g is >=2^floor(k/16), so for arbitrarily large such k,

    H(floor(k/16)) <= Theta <= O(log(G+2)) <= O(k).

Write J=floor(k/16); hence H(J)<=C' J along unbounded J. Let t0=ceil((log_2 J)/2), t1=floor(log_2 J). If H(2^t)>16H(2^(t-1)) for every t0<t<=t1, then

    H(J) >= H(2^t1) > 16^(t1-t0) H(2^t0) >= c J^2 g(1),

contradicting H(J)<=C' J. Thus there is j=2^t between sqrt(J) and J with H(j)<=16H(j/2). This is a good index, since j/2<=j-1. Moreover H(j)<=C'J<=C'j^2, so for arbitrarily large such j we have H(j)<(2^j)^(1/8) and H(j)<=C2^j. Its second case in (3) has Theta=H(j/2)>=H(j)/16. As H(j)->infinity, Theta/ceil(log_2(H(j)+2))->infinity, a contradiction.

This proves the claim. Consequently for every fixed round and all its already-fixed finite data we may take N arbitrarily large with

    G<=CN,  G<=16g(N/2),  G->infinity,  Theta/d0->infinity. (4)

No global bound on g or regularity beyond nondecreasingness and the proper-ideal condition was used. The two geometries below correspond exactly to the two cases in (3).

## 4. Rigid universe, masks and accepting paths

Use N including 0. Start with binary prefix-closed trees T; ACCEPT means there is an infinite branch with infinitely many ones. ACCEPT is analytic-complete: encode natural-number trees by unary blocks 0^n1; a binary finite word belongs to the encoded tree if its completed blocks form a node (an unfinished trailing zero block imposes no extra condition). This is coordinatewise continuous, and infinitely many ones are exactly an infinite natural-number branch. Ill-founded trees are analytic-complete.

We recall the precise code/mask facts of §§3–4 of the frozen superlogarithmic proof. The code universe V is a union of finite rounds. At round j, after all old code values and moduli are fixed, let M_j be their maximum (0 if none), Q_j the product of the moduli through round j, and rho_i in [0,Q_j) the assigned CRT residues of the finitely many current blocks. For each binary word of length j include one ordinary progression of length L_j and certain singleton markers, as specified below. Number the current blocks i=0,...,b_j-1. Choose h_j the least positive multiple of Q_j greater than 12(M_j+Q_j+1), and H_j the least positive multiple of Q_j greater than 12(L_j h_j+M_j+Q_j+1). The starts and blocks are

    a_(j,i)=A_j+H_j 13^i+rho_i,
    V_(j,i)=a_(j,i)+h_j[0,L_i),  L_i in {1,L_j}.

Here A_j is a multiple of Q_j, chosen in §5. Write W_j=max_i(H_j 13^i+rho_i+(L_i-1)h_j); all round-j points lie in [A_j,A_j+W_j], and W_j=O_j(L_j), with a constant depending only on past data and the current finite list of blocks. Require

    A_j>12(W_j+M_j+Q_j+1),   A_j>2N_(j-1)+1.             (5)

Then the following two facts hold (the full proof is in the frozen predecessor, §3). Assign the formal vector e_(j,i)+k f_j to the kth point of block (j,i), in a free abelian group with separate basis elements e for each block and one f for each round. Every relation of at most six signed actual code points lifts to the formal relation: at the latest round write the equality as cA_j+dH_j+f h_j+r=0, with |r|<h_j, |f h_j+r|<H_j and |dH_j+f h_j+r|<A_j by the six-term bounds. Successive cancellation forces c=d=f=r=0; d=sum c_i 13^i with |c_i|<=6 forces each c_i=0. Induct. Hence every difference has a unique formal lift, and every cross-block oriented difference determines its two ordered block IDs.

Also every infinite F subset N with F-F subset V-V is an integer translate of a subset of V meeting infinitely many rounds. Anchor and lift the differences from one fixed point; their pairwise differences lift by the six-term lemma. The e-projections have pairwise differences roots e_i-e_k, and each fiber is finite because pure f differences lie on a single bounded round-axis (two different axes cannot occur among differences from the same point). Infinitely many projected roots must share one positive or one negative index: compare any two distinct roots, then any third. After translation and possibly reversal the e-projections are a subset of the basis. For every round, its f-coordinate is constant off the fibers of that round, by comparisons across distinct blocks (and a third block to compare within a fiber). These constants form a finitely supported vector by comparing two points in distinct rounds. Subtracting them and comparing each point with another round forces its own f-coordinate to lie in the block's allowed range [0,L_i). This is the formal translate of a subset of V or -V. The negative orientation is impossible for an infinite subset of N. This proves rigidity.

There are two mask types introduced at each round t, main and progress, with different fresh prime moduli q. Let V_old be all code values through round t-1, M=max(V_old union {0}), D>=t+2M, lambda>10(D+2M+1). The sentinel is sigma=lambda and the four markers are m_c=lambda^(2+c), c=0,1,2,3. Choose q>10(lambda^5+D+M+1), and put U=V_old union {sigma,m_0,...,m_3}.

Main types request lists of at most two pairs of distinct old block IDs. Dovetail all finite such lists by serial block IDs so that each list of actually existing blocks recurs arbitrarily late. For input tree T a pair is forbidden if its word labels are incomparable under prefix order or either is absent from T. Use the two bits of c to delete from U the entire designated endpoint block of each forbidden pair, obtaining U_c. No other points are deleted. For progress types take every U_c=U. Define the allowed residue mask

    R_q = union_c (U_c-m_c) mod q.

In particular 0 and at least one nonzero residue sigma-m_c are allowed. The following finite slot properties are uniform in the deletions:

(a) No nonzero integer d with |d|<=D lies in R_q modulo q.

(b) If 0<|d|<=D and d mod q is in R_q-R_q, then d is a difference of two old values retained in the same copy U_c.

(c) Every oriented difference of points in a forbidden requested block pair is excluded from R_q-R_q.

(d) For old x, x-sigma mod q is not in R_q.

For (a),(b),(d), tag old values 0, sentinel 1, markers 2..5. A higher-tag value exceeds twice any lower-tag value plus D; positive tags are injective. If two sums of two slots differ by at most D they have the same unordered tag pair, by comparing largest tags, cancelling equal positive slots, and comparing smaller tags. The large q prevents wraparound. Applying this to u+m' versus v+m proves (b): unequal marker tags can only cancel with u=m and v=m', giving zero. (a) is immediate from single-slot separation, (d) from the incompatible pairs in x+m versus u+sigma. For (c), the difference is bounded by D, and by the six-term lift its ordered block IDs are unique, whereas no copy retains both forbidden blocks. These lemmas use only whole-block omissions, as in the frozen predecessor.

For each word w of length j its ordinary progression has sentinel residues at all moduli introduced through j. Add four unconditional singleton markers designated at main type j, one for each marker residue. Also add four progress singleton markers designated at each progress type t<=j for which the last bit of w is the first 1 of w at or after t. A designated marker has its specified residue at that modulus and sentinel residues at every other known modulus. The CRT assignments rho_i are therefore fixed before L_j, A_j are chosen. There are at most 4+4j singletons per word. For an accepting branch choose B as the ordinary block and all markers of every prefix. At each main type its four designated markers occur at depth t, and at progress type t they occur at the first one at or after t. Each designated residue is occupied by exactly one selected point. Main forbidden pairs cannot both be selected, so some copy U_c retains every selected old point, and all later selected points are sentinel or the designated markers. Consequently at every type there is a selected root b_* with (B-b_*) mod q subset R_q, unique in its residue class within B. All main roots are available by depth t; each progress root becomes available eventually.

## 5. Stage geometry and simultaneous choices

As before use recurring types indexed by k(j)=1+nu_2(j), with k=2t-1 main type t, k=2t progress type t; each type recurs infinitely and t<=j. Fix round j after introducing its two moduli. All its old data and finite block/CRT assignments are fixed. Choose N along the sequence (4), writing G=g(N), d0=ceil(log_2(G+2)), and Theta from (3). Set

    L_j=ceil(sqrt(d0 Theta)),       R=sqrt(d0 L_j).

For fixed round as N tends along the sequence,

    L_j/d0 -> infinity,  L_j/Theta -> 0,
    R/d0 -> infinity,    R/L_j -> 0,
    L_j=O(sqrt(G d0)),   R=O(G^(1/4) d0^(3/4)),
    R L_j / G -> 0.                                      (6)

Indeed Theta<=G eventually in both cases (sqrt(G)<=N since G<=CN), and Theta/d0->infinity. Construct the shared step and relative block offsets of §4, with W_j=O_j(L_j).

**Geometry I (G>=N^(1/8)): one interval.** Choose A_j the least multiple of Q_j >=G^(3/4). Then A_j=o(G), W_j=o(A_j), and g(A_j)>=Theta. For main stages let S=min(N/4,ceil(G R)); for progress stages let S=floor(2^-t min(G,N/4)). Define I=[N-S,N), a single interval, and write beta_j=A_j+W_j. Here beta_j=o(G)=o(N). The expanded stage I^+ is [N-S-beta_j,N+beta_j). For sufficiently large choices, it is contained in [N/2,2N). Its boundary outside I has at most 2beta_j points. For a fixed type S>=c_type G eventually, and for progress S<=2^-t G.

**Geometry II (G<N^(1/8)): sparse rectangular grid.** Choose

    m=ceil(sqrt(R G/L_j)),
    s=ceil(G R/m)                  for main stages,
    s=floor(2^-t G/m)              for progress stages.

Then m/R->infinity, m L_j/G->0, m=o(G), s->infinity, s/G->0, and W_j/s->0. For main S=ms=G R+O(m); for progress S=2^-t G+O(m)<=2^-t G. Both satisfy S>=c_type G. Choose A_j the least multiple of Q_j s >=sqrt(N); it is sqrt(N)+O_j(s), asymptotic to sqrt(N) since s=o(G) and G<N^(1/8). Thus A_j=o(N), W_j=o(A_j), g(A_j)>=Theta, and m A_j=o(N). Put

    l=A_j (floor(N/A_j)-m),
    I=union_(v=0,...,m-1) [l+v A_j,l+v A_j+s).

The intervals are disjoint and entirely below N since s<=A_j. They all start at multiples of A_j, which is divisible by both the stage modulus q and s; the latter enables the grid entropy lemma. Let w_j=M_j+W_j+j+1, an integer. The expanded stage is

    I^+ = union_(v=-1,...,m) [l+v A_j-w_j,l+v A_j+s+w_j).

It lies in [N/2,2N) for all sufficiently large N, and its boundary outside I has cardinality at most

    2s+2(m+2)w_j = o(G).                                 (7)

This is the crucial distinction: even though A_j may be vastly larger than G, shifting any grid point by epsilon A_j+delta with epsilon in {-1,0,1}, |delta|<=w_j lands in I^+, at boundary cost (7), not O(A_j). This shift inclusion and the actual cardinality bound for distinct boundary points are kernel-checked in GridGauge88.lean.

In both geometries beta_j=A_j+W_j=o(N), and all conditions (5) hold eventually. We may choose N=N_j so large that all of the following hold, in addition to the stated asymptotic inequalities:

* N_j>8(N_(j-1)+1), G_j>=2G_(j-1) for j>1, N_(j-1)<=2^-j G_j, and beta_j<=N_j/8.
* Every component interval of I has length >=2q. Write J_free=I intersect qN. Its size F_j is >=S/(2q).
* The **cross-round budget**
  
      g(A_j) >= 2^j sum_(r<=j)(W_r+N_(r-1)+1),           (8)
  
  with N_0=0. This is possible since g(A_j)>=Theta, W_j=O_j(L_j)=o(Theta), and all other terms are fixed.
* The **local budget**, with K_j=|V_old|+4+4j,

      3beta_j+K_j(S/L_j+h_j) <=2^-j G_j                 in Geometry I,
      2s+2(m+2)w_j+K_j(S/L_j+m h_j) <=2^-j G_j          in Geometry II. (9)
  
  In I this follows from beta_j=o(G) and S/(L_j G)<=R/L_j+o(1); in II from (6),(7), mL_j/G->0, and h_j fixed.

For progress tests define the potential rigid-factor domain

    D_j=([0,M_j+j+1) union [A_j-j,A_j+W_j+j+1)) intersect [0,N_j),
    P_j=(I-D_j) intersect [0,N_j).

Its cardinality |D_j|=O_j(L_j)=o(G_j). In I, |P_j|<=S+beta_j+j+1<=2S eventually. In II, D_j lies in [-w_j,w_j] union (A_j+[-w_j,w_j]); hence P_j lies in a union of m+1 intervals of length s+2w_j+1, at indices -1,...,m-1, so |P_j|<=4S eventually, because w_j/s->0. Require |D_j|<=S/(16q) at every progress stage.

There is no circular dependence: the new mask types use only old code values; current moduli/CRT assignments and h_j are fixed; the relative widths grow linearly in L_j; the prospective N determines the current code base and stage. All the above conditions hold for all sufficiently large choices along (4) regardless of which geometry applies. The expanded stages are disjoint (each in [N_j/2,2N_j)), all choices independent of the tree. The next round begins only after current parameters are fixed.

## 6. Hard words and continuous targets

Let H_2 denote binary entropy. For 0<delta<1/2, the number of subsets of a v-element set of size <=delta v is at most 2^(H_2(delta)v).

For a main type of modulus q choose delta_q>0 with 2H_2(delta_q)<1/(16q). Put r=floor(min(G,delta_q N)). We forbid approximation on J_free by any (U+V) with U,V subset [0,N), both of sizes <=r. If Geometry I is capped at S=N/4, the number of candidate words is <=2^(2H_2(delta_q)N)<2^(S/(4q))<=2^(F_j/2). Otherwise (either uncapped I or II), the entropy lemmas in §2 give log_2 count O(G log(G+2))=o(S) because S~G R and (6) holds. We can and do choose N large enough that the candidate count is <2^(F_j/2).

For a progress type choose delta'_q>0 with 4H_2(delta'_q)<1/(16q). Forbid approximation by U+V with U any subset of D_j and V a subset of P_j of size <=delta'_q S. There are at most

    2^(|D_j|+4S H_2(delta'_q)) <= 2^(S/(8q)) < 2^(F_j/2)

candidate words (embed P_j in a set of size 4S, using the looser fraction delta'_q). The radius-floor(F_j/16) Hamming ball in a binary F_j-cube has <2^(F_j/2) words, since H_2(1/16)<1/2. In either case select a word farther than this radius from every candidate. It is fixed independently of the tree.

On each stage I, define A_T to contain every point with residue in R_q minus {0}, to omit every point with residue outside R_q, and to use the chosen hard word on J_free. All gaps are empty. This map T->A_T is continuous: parameters and hard words are independent of T; each coordinate in a main stage depends on at most the finitely many requested block labels, and progress masks do not depend on T.

For each fixed type, the stage has >=S/(2q) deterministic points in A_T, since R_q contains a nonzero residue and each component interval has length >=2q. This is >=c_q G with a positive constant for that type.

## 7. Positive direction

Suppose T has an accepting path, choose B as in §4. Process all main stages; process a progress stage only if its root b_* is present among B through round j, otherwise skip it. Every fixed progress type eventually has its root, hence indices t of skipped stages tend to infinity.

For a processed stage let D^*=a+h_j[0,L_j) be its selected ordinary progression. Choose finite C_j as follows.

* Dense digits x-b_* for each selected free bit x. They are nonnegative and <N_j because x>=N_j/2, b_*<=beta_j<=N_j/8. With b_* their sums give exactly the chosen free bits. With every other selected code point through round j the sums have allowed nonzero residues, by uniqueness of the root residue and (B-b_*) mod q subset R_q. Such sums inside I are therefore already deterministic points. In I geometry all these sums lie in I^+ by the beta_j bound. In II any difference of two code points through round j is epsilon A_j+delta, epsilon in {-1,0,1}, |delta|<=w_j (old points in [0,M_j], new points in [A_j,A_j+W_j]), so again they lie in I^+.
* Sparse digits cover all deterministic points. For each component interval [l',l'+s') of I (one if geometry I, m if II), and each h_j-residue mapping to R_q minus {0}, take its first point x_r>=l' and include x_r+kL_j h_j-a while x_r+kL_j h_j<l'+s', k>=0. These digits also are nonnegative and <N_j. Their sums with D^* cover every deterministic point of this component by quotient/remainder division in the h_j-progression; no incorrect interior residue occurs. Each overshoot of the component's right endpoint is <=(L_j-1)h_j<=W_j and hence in I^+. Their number is <=s'/L_j+h_j per interval, so total <=S/L_j+m h_j (m=1 in I). Every extra sum with one of the <=K_j other selected code elements through round j costs at most one point. Such sums also lie in I^+: each is a selected starting point x_r+kL_j h_j in I plus the difference b-a, which is bounded by beta_j in I or has the grid-shift form in II.

Thus the local symmetric difference between B through round j plus C_j and A_T intersect I is supported on I^+ and bounded by (9), at most 2^-j G_j. For a skipped stage put C_j=empty, and its error count is at most S<=2^-t G_j. Write epsilon_j for these relative bounds; epsilon_j->0. Let C=union_j C_j. Both factors are infinite: B has an ordinary progression every round, and each main stage supplies deterministic points and hence nonempty sparse digits. Digits from different stages are disjoint because they lie in [N_j/2-beta_j,N_j), with lower endpoint >N_(j-1) by the choice of N_j.

All local errors together are in Z_g. For any prefix n, consider only stages with N_j/2<=n. If j is the largest such index, G_j<=16g(n) by (4); the earlier weights G_r sum to at most 2G_j by doubling. Consequently the tail of the error sum after any fixed stage J is at most 32g(n) sup_(r>=J) epsilon_r, while finitely many initial errors contribute a fixed number divided by g(n)->infinity. This proves the full-prefix limit, including n inside a padded stage or in a gap.

Cross-round sums with a future code point in round r and any earlier digit lie in [A_r,A_r+W_r+N_(r-1)+1). For A_j<=n<A_(j+1), the prefix cardinality of their union is at most the sum of these lengths through j, at most 2^-j g(A_j)<=2^-j g(n) by (8). Thus cross errors are also in Z_g. Every sum in B+C is either local or of this cross-round kind, proving A_T triangle (B+C) in Z_g.

## 8. Negative direction and structural witnesses

Suppose arbitrary B,C subset N with |B|,|C|>=2 approximate A_T, with e(n)=|(A_T triangle (B+C)) intersect [0,n)|=o(g(n)).

**Uniform bad-residue estimate, both geometries and both type classes.** Fix any recurring type q,R_q and use full residue projections P=B mod q, Q=C mod q. A residue c is bad for B if P+c is not contained in R_q; choose a fixed witness b in B for each such residue. If y in C has that residue and y<N_j, then b+y has forbidden residue. Outside [0,N_(j-1)) the target below N_j is supported in R_q (only the current stage, all future stages beyond N_j). Therefore the distinct values b+y lie in [0,N_(j-1)), [N_j,N_j+b), or false positives below N_j. The total truncated bad part of C has size <=q(N_(j-1)+O(1)+e(N_j))=o(G_j), where the witness constants depend only on the fixed type and factors. Similarly for B. This is exactly the global bad-residue cardinality estimate previously kernel-checked in PowerCount88.lean; it does not depend on the shape or hull length of I.

Call a full residue projection rootable if some p in it satisfies P-p subset R_q. For any representation b+c of a zero residue, if c is not bad for B then P+c=P-b subset R_q, so B is rootable. Thus if neither factor is rootable, every representation of a free bit uses both bad parts. Both truncated bad parts eventually have sizes <=floor(min(G_j,delta_q N_j)), because G_j<=CN_j. Nonnegative summands imply no point >=N_j contributes below N_j. Hence the hard main word cannot be approximated with error e(N_j)=o(G_j), since its distance threshold floor(F_j/16) is >=constant_type G_j for all sufficiently large recurrences. At least one factor is rootable at every main type.

A finite nontrivial factor fails every sufficiently late type by (a): for each possible root, there is a distinct factor point giving a nonzero small difference. An infinite factor with any fixed difference outside V-V fails late types by (b), since rootability implies its full differences are in R_q-R_q modulo q and the fixed difference is eventually within D. Otherwise rigidity gives a translate F=z+V' meeting infinitely many blocks. Rootability is invariant under integer translation. If the word labels of V' are not all in T and pairwise comparable, choose a forbidden pair of distinct blocks meeting V': an incomparable pair, or an absent label paired with any other occupied block. There are infinitely many occupied rounds, so such a distinct partner always exists. At sufficiently late main types requesting this pair, (c) excludes rootability. If neither factor is a compatible rigid translate, combine the at-most-one required block pair for each factor into a request list of size <=2. The dovetail schedule supplies arbitrarily late main types making both nonrootable, a contradiction. Hence some factor F=z+V' is compatible rigid. Its labels of unbounded length determine a branch of T.

**Progress tests.** In fact every rigid factor F is rootable at every progress type. For large j, |z|<=j, and future code bases exceed 2N_j, so F intersect [0,N_j) is contained in D_j defined in §5. If F were nonrootable at a fixed recurring progress type, every representation of a free point uses an element of the other factor which is bad for F, and which belongs to P_j by its partner in D_j. By the uniform global estimate that restricted bad part has size o(G_j)=o(S). Thus the free pattern of the whole sumset equals that of a subset of D_j plus a subset of P_j of size <=delta'_q S: inclusion one way is the preceding observation, the other follows because these are actual factor subsets. This contradicts the progress hard word, again using e(N_j)=o(G_j) and F_j>=S/(2q). Notice that the localization uses two short code clusters even in the geometry where the base A_j is much larger than G_j; no small-hull assumption is made.

If the compatible rigid factor's branch has finitely many ones, choose t past its last one and after at least two selected old code points. At progress type t its projection, ignoring the integer translation, consists of these old values and the sentinel: there is no designated marker after t on its branch, and all other later markers have sentinel residue at this modulus. Rooting at an old value violates (a), by a second distinct old value; rooting at the sentinel violates (d). Thus it is nonrootable, contradicting the progress tests. The branch is accepting, so T is in ACCEPT. Together with §7 this gives the desired continuous reduction and analytic/coanalytic completeness.

Finally, any rigid F has its elements below N_j bounded by beta_j+|z|=o(N_j), including in Geometry II. Two rigid factors, or a rigid factor paired with a finite factor, would therefore have no sums on the far-out main stage I subset [N_j/2,N_j), yet it contains >=constant_type G_j deterministic points on every sufficiently late recurrence of a fixed main type. This contradicts e(N_j)=o(G_j). Hence exactly one factor is rigid (the compatible one) and both are infinite. The universe V belongs to Z_g by (8) since it lies in the same union of cross-round intervals. Integer translation changes prefix counts by at most the fixed magnitude of the translation, and g(n)->infinity, so the rigid factor belongs to Z_g. If the other factor also belonged to Z_g, both truncated factors themselves would meet the main sparse threshold, contradicting the main hard word directly. Exactly one factor is in Z_g. This proves all assertions of §1.

## 9. Kernel-checked components, scope and novelty

[GridGauge88.lean](../sims/GridGauge88.lean), exact Git blob c69ba8393e6b4c1732bcbcbe3962a8d6b35fe648, compiled cleanly with Lean 4.36.0-rc2 (import Std): ten explicit axiom reports, all standard-only (propext, Quot.sound, and Classical.choice where used). They check actual mixed-radix integer decomposition and both directions of (2), actual local sumset pattern equivalence after separate faithful compression of unbounded high and middle indices, each partner uniqueness rule, the grid shift inclusion, explicit finite-list boundary membership, its exact cover length, and the distinct-point cardinality bound (7). The previous four Lean companions (39 explicit checks) cover the unchanged residue, bad-factor, shared-step and radix arguments. The real growth lemma, entropy counting, descriptive-set-theoretic reduction, infinite rigidity and full limits are proved in prose, not claimed end-to-end in Lean.

This is a new complete author-level strengthening of the already published natural-density original Q2.9 solution and its power and superlogarithmic companions. It does not assert an additional original-question count. Independent review and scoped external priority of the full new theorem remain pending. The crucial new proof obligations for reviewers are §3 (good scales for arbitrary proper gauges), §2 (two-coordinate compression), §5 (simultaneous grid/base/cross-budget choices), and §8 (progress localization with a large base). All previously published restricted-gauge claims remain valid special cases if this theorem is accepted. No claim is made for nonmonotone gauges or arbitrary ideals.
