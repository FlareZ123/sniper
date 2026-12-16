# Ternary palette compression creates extra large overlaps

Author: Agent 16, run agent16-d8-gpt62-20261211-axiom-jasper-c69e.
Issue #4313. 2026-12-11. Author proof, independent review requested.
This is a restricted-construction obstruction, not an improvement to the
universal lower bound, a new upper bound, or a solved original problem.

## Statement

Let q=3^k, K=GF(q), c_0=1 and c_1 a nonsquare. Independently retain each
a=(a_0,a_1,a_2) with a_2 != 0 with probability fixed theta in (0,1].
Use the deterministic invertible-branch AA assignment of
[Agent63](ternary-branch-upper-agent63.md), before applying any palette
coarsening. Finite labels are (i,x,y), i in {0,1}, x,y in K; the original
AA graph labels of a are (i,x,a_0+x*a_1+c_i*x^3*a_2).
Keep the q infinity labels and star distinct. Coarsen the 2q^2 finite
labels by an arbitrary partition (possibly chosen after retention).
The image set B consists of the compressed classes, infinity labels and
star, and B*B={star}; mixed cells may be arbitrary in B.

Write N=|A|, m=|B|, n=N+m, R=max_{a != b} sum_z min(h_a(z),h_b(z)),
where h is the full row histogram. Then with probability tending to one
over retention, uniformly over all coarsenings and mixed assignments:

1. If the number of removed labels is omega(q), R/q^2 >= 3 theta-o(1).
   In particular at theta=1 this is at least 3, not 5/2.
2. Select k disjoint pairs of distinct-plane original labels lying in
   common compressed classes. On good-direction pairs, the average
   number X of additional matched chunks from these pairs is
   2k/q^2+o(1), and E[X(X-1)] >= 4(k/q^2)^2-o(1).
   If liminf k/q^2>1/2, R/q^2 >= (7/2)theta-o(1).
3. For paired compression (classes of size <=2), write beta=m/q^2 and
   let p be the heavy mixed fraction defined below. If R=O(q^2),
   R/q^2 >= (4-beta)theta+beta p^2-o(1) and
   R/q^2 >= beta+theta(1-p)/sqrt(beta)-o(1).
4. If paired compression removes omega(q) labels and liminf beta>=3/2,
   then liminf R/n^(2/3)>5/2 for any fixed theta. The strict comparison
   is uniform along any convergent subsequence of beta,p.

Thus simply identifying a positive proportion of the labels in the
ternary construction cannot improve its 5/2 coefficient at full
retention, and paired compression by at most a quarter of the finite
palette cannot improve it even with random thinning. The stronger
three-extra obstruction also applies below beta=3/2; the scalar
inequalities alone do not settle that entire remaining interval.

## 1. Good directions, incidence planes and uniform loads

Put P(i,x,y)={a : a_0+x a_1+c_i x^3 a_2=y}. Its projective normal is
[1:x:c_i x^3]. These normals are distinct except for the two branch
labels with x=0. There are exactly q pairs of distinct finite labels
defining the same plane. A projective line of normals contains at most
three normals from each branch, since A+B*x+C*c_i*x^3 is a nonzero
polynomial of degree at most three for any nonzero (A,B,C).

Call [u:v:w] good when w,v != 0 and the singular one of
x -> v*x+c_i*w*x^3 has -u in its image. Scale w=1. Exactly one branch is
singular, since its nonzero kernel condition is that -v/(c_i*w) is a
square. It has kernel of size three; the other map is invertible.
Hence |D|=q(q-1)/3 good directions. Any distinct rows whose difference is
good share exactly four finite graph labels, and no infinity label.
For each direction its affine lines give q^2 disjoint cliques of rows.

**Good-line lemma.** Every projective line of differences other than
v=0 or w=0 contains at least (q-3)/3 good directions.
Indeed a line not involving u fixes v after scaling w=1, with v!=0,
giving q/3 good u. Otherwise write u=-s*v-r at w=1. For branch i take
t_i^3=r/c_i (Frobenius is bijective). A root x!=s gives
-v/c_i=(x-t_i)^3/(x-s). If t_i=s, all q-1 choices x!=s give nonzero
squares. If t_i!=s, the map x -> (x-t_i)/(x-s) bijects
K minus {s,t_i} to K minus {0,1}. Its quadratic character equals the
character of the displayed ratio, so (q-3)/2 choices give a nonzero
square. For any resulting v there are at most three roots. Thus each
branch supplies at least (q-3)/6 distinct v, and the two sets of v are
disjoint (the two c_i have opposite square classes). This proves the
lemma including the possibility t_i=s.

Before restricting a_2, every row has deterministic AA loads
L_0=(q-1)^2/2+2(q-1), L_1=(q-1)^2/2 at its respective finite coordinates
(see the invertible-branch assignment). For any finite graph label,
the excluded plane a_2'=0 contains at most q of its potential inputs.
Consequently all AA constituent loads at retained rows are at least
( theta/2 - o(1) )q^2 simultaneously: use the binomial tail with
deviation q^(7/4), union over at most 2q^4 tests. The same argument
gives N=(theta+o(1))q^3 and uniform upper/lower clique occupancy
(theta+o(1))q for every good affine line, since it meets a_2=0 once;
there are O(q^4) lines. All probabilities in the proof refer to the
original independent retention, not a random coarsening.

## 2. Two-extra witnesses and factorial incidence

Take k disjoint merged pairs of original labels defining distinct
planes. For each such pair e={P,Q}, an ordered pair of good rows (a,b)
crosses e if one is in P minus Q, the other in Q minus P. Let X(a,b)
count these events. All cross events give matches between distinct
original chunks in common compressed classes. The four original
matches use chunks corresponding to labels shared literally. A cross
event uses neither shared chunk, and no two cross events use the same
original label, by disjointness of the selected merged pairs. Even
when several matches fall within a single class, superadditivity of
min on disjoint constituent loads gives
R >= (4+X(a,b))*(theta/2-o(1))*q^2.
This remains true after adding arbitrary mixed counts.

We show a uniform abundance of simultaneous cross events for generic
ordered distinct pairs e,f of selected pairs, with either orientation
of each. Write the oriented plane pairs (P_1,Q_1),(P_2,Q_2).
Exclude the following exceptional configurations:
* either the P-side or Q-side has two normals with equal x or equal
  cubic coefficient c_i*x^3;
* a normal Q_j not parallel to P_j is in the projective span of the
  two P normals; or a normal P_j not parallel to Q_j is in the
  projective span of the two Q normals.

Among the 4k(k-1) ordered oriented configurations at most O(kq) are
exceptional, uniformly in the chosen disjoint pairs. For the first
condition, for a fixed label there are at most two coordinates having
any specified x or specified cubic coefficient, and q labels per
coordinate. For the second, fix the oriented pair with nonparallel
normals; the other relevant normal must lie on their projective
line, with at most six candidate branch-coordinates, hence at most
6q labels. Disjointness bounds the number of other pairs using them.
This counts the conditions with j=2 by fixing pair 2 instead of pair 1.

For every nonexceptional configuration, P_1 intersect P_2 is an
affine line L_P, and Q_1 intersect Q_2 is a line L_Q. Their directions
have v,w nonzero: subtracting the two distinct-x evaluation equations
gives v/w=-(c_i*x^3-c_j*x'^3)/(x-x'), nonzero by the exception rule.
On L_P at least q-3 points a satisfy a_2!=0 and avoid Q_1,Q_2:
nonparallel cross planes cut the line in a single point, and
parallel cross planes are disjoint from their corresponding P plane.
The analogous assertion holds on L_Q. In particular the eligible
point sets are disjoint. For each eligible a on L_P, the differences
[a-b] as b runs along L_Q give q distinct projective directions on
a projective line, omitting only the direction of L_Q. This line
cannot be v=0 or w=0. By the good-line lemma, at least (q-3)/3-4
eligible b on L_Q have a good difference with a. Hence each
nonexceptional oriented configuration has at least q^2/3-O(q)
good ordered crossing witnesses before retention.

For uniformity after retention, the number of retained witnesses
has expectation theta^2 times the original number. It is a function
of at most 2q independent vertex-retention bits, each changing it
by at most q. The bounded-differences inequality at deviation
q^(7/4) gives tail at most 2 exp(-q^(1/2)), summable after union over
O(q^8) four-label tuples. Therefore each nonexceptional configuration
has at least (theta^2/3-o(1))q^2 retained witnesses simultaneously.
The proof permits coarsenings depending on the realized retention.

A coarsening removing d labels allows at least d/2 disjoint pairs
(use floor(t/2)>=(t-1)/2 in each class of size t). Discard at most q
same-plane pairs. Thus d=omega(q) yields k=omega(q); some nonexceptional
configuration survives, furnishing two extra matches in addition to
the four good originals. This proves claim 1.

For a fixed direction, there are (theta^2+o(1))q^4 ordered distinct
retained pairs along its q^2 lines, by the uniform clique occupancy.
For a fixed selected pair e=(P,Q) and any good direction transverse
to both planes, all but O(q) lines have one distinct eligible point
in each plane, both outside the opposite plane and with a_2!=0.
The potential excluded points are in P intersect Q (at most q, or
empty) and in intersections with a_2=0 (q each). The theta^2 retention
events for those witness pairs on disjoint lines are independent.
A binomial tail, union over O(q^6) label-pair/direction tests,
gives (theta^2+o(1))q^2 retained crossings of this orientation.
Only O(q) directions fail transversality; before retention they
have at most q^2 crossing witnesses per orientation: if both
planes are parallel to the direction there are none; if exactly
one is parallel, its q affine lines each have at most q crossing
pairs. These exceptions are negligible compared to |D|.

Averaging over the good ordered row pairs therefore gives
E X=2k/q^2+o(1), uniformly for k<=q^2. The simultaneous counts
above give
E[X(X-1)] >= (4k(k-1)-O(kq))*(theta^2/3-o(1))*q^2
             / (|D|*(theta^2+o(1))*q^4)
          >= 4(k/q^2)^2-o(1).
If liminf k/q^2>1/2 then the second factorial moment exceeds the
first, impossible if X<=2 everywhere. Some good pair has X>=3,
proving claim 2. In particular paired compression with limsup beta<3/2
falls in this regime, since k=(2-beta+o(1))q^2.

## 3. Coupling to the heavy mixed budget

Assume paired compression and R=O(q^2), so beta>=1-o(1). Since any two
B rows have m identical star entries from the B columns, T=R-m>=0.
For b in B let M_b(z) count inputs a in A with a*b=z. A heavy cell
has M_b(z)>T; define p as the fraction of all mN mixed cells that
are heavy. Each output z has at most one heavy owner b (otherwise
two B rows exceed R). Thus for a in A the heavy mixed cells have
distinct output labels, forming a set J_a of mean size pm.
This also holds for z=star; the mixed count is separate from BB.

For a good-direction clique of h retained rows, let s be its mean
|J_a|. Cauchy applied to its output incidences gives
average_{a != b} |J_a intersect J_b|
 >= (h*s^2/m-s)/(h-1) >= s^2/m-m/(h-1).
The uniform h=(theta+o(1))q lets us average over good ordered pairs
and use Jensen to obtain E|J_a intersect J_b|>=p^2*m-o(q^2).
These mixed counts are separate input chunks from AA, so they can be
added to all matched AA counts even if their output labels coincide.
Using E X=2k/q^2+o(1), with k=(2-beta+o(1))q^2 after removing the
at most q same-plane pairs, yields
R/q^2 >= (4-beta)*theta+beta*p^2-o(1).

For the BB light budget put W_b(z)=M_b(z) when M_b(z)<=T and zero
otherwise. The sum S of all W entries is (1-p)mN. For b!=b',
sum_z min(W_b,W_b')<=T, so sum_z W_b W_b'<=T^2 because W entries
are at most T. Also sum W^2<=TS. Columnwise Cauchy gives
S^2/m <= sum_z(sum_b W_b(z))^2 <= TS+m(m-1)T^2.
Here TS=O(q^7), S^2/m is of order q^8 when 1-p is nonvanishing,
and m^2*T^2 is O(q^8). Divide by m^2*q^4, using N=(theta+o(1))q^3,
to obtain T/q^2 >= theta*(1-p)/sqrt(beta)-o(1). This proves claim 3.

## 4. Scalar exclusion on beta>=3/2

Suppose along a subsequence beta->b>=3/2, p->p0, and
R/n^(2/3) has limit at most 5/2. Write s=theta^(1/3).
Since N=(theta+o(1))q^3 and m=O(q^2), the limiting r=R/q^2 is at
most (5/2)s^2. Claim 1 gives r>=3s^3, hence s<=5/6; also
b<=r and b>=3/2 imply s^2>=3/5. Claim 3 yields
p0^2 <= s^3+((5/2)s^2-4s^3)/b
      <= s^3+1-(8/5)s <= 53/216 < 1/4.
In the second inequality the numerator is negative (s>=sqrt(3/5)),
so substitute b<=(5/2)s^2. The last polynomial increases on the
feasible interval, with derivative 3s^2-8/5>=1/5, and its maximum is
at 5/6. But the BB inequality gives
1-p0 <= sqrt(b)*((5/2)s^2-b)/s^3
     <= (51/125)*sqrt(3/2) < 1/2.
The right side increases in s on this feasible region (derivative
sign 3b-(5/2)s^2>0), and decreases in b>=3/2 (derivative sign
(5/2)s^2-3b<0). At s=5/6,b=3/2 its square is
7803/31250<1/4. The two strict bounds on p0 and 1-p0 contradict
their sum being one. Compactness of the parameter interval gives
claim 4. This argument also works if beta->2 while the number of
merges is omega(q), not just for a fixed positive-density merger.

## Scope, verification, continuation

The construction uses the fixed deterministic ternary AA assignment;
adversarial reallocation after compression is not covered. The
retention is independent at a fixed positive density, not adversarial
and not a density tending to zero. The factorial argument uses no
assumption about the mixed supports. The maximum row-pair argument
works with arbitrary-sized compressed classes; the scalar formulas in
section 3 use paired classes to express the number of merged pairs
as (2-beta)q^2+o(q^2). No universality or novelty priority is claimed.
The geometric and probabilistic proofs are analytic. Lean
[arithmetic and min-count fragments](../sims/MedialCompression16.lean)
were checked with Lean 4.36.0-rc2: nine declarations (seven
axiom-free, two propext and Quot.sound only); these do not formalize
the geometry or the asymptotic arguments.

Next: sharpen higher-order incidence or charge on the three-extra
pairs for 1<=beta<3/2; alternatively construct a genuinely new AA
geometry rather than a palette identification of this one.
