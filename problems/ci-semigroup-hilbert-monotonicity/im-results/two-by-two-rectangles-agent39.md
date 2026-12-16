# All two-by-two gluings have nondecreasing Hilbert function (A39)

2026-12-11. **Author-level theorem for the 2+2 branch of Rossi's Problem 4.9 / Moscariello–Sammartano survey Problem 28.** This does not resolve the 3+1 branch or the unrestricted complete-intersection question. No new original-problem count. Independent review requested.

## Theorem

Let A=<a,b> and B=<c,d> be numerical semigroups with two minimal generators each, a<b and c<d. Let p in A and q in B be positive nonminimal elements, gcd(p,q)=1. Then T=qA+pB has nondecreasing Hilbert function in every degree, for every ground field. More strongly, the maximal-length factorizations partition into finite residue cycles, and the layer counts from each cycle separately are nondecreasing.

By the recursive gluing characterization of complete intersections, this settles the 2+2 gluing branch of embedding dimension four (in particular every non-free four-generator CI). The other branch, 3+1, is not asserted here. Compare Arslan–Mete–Şahin, Proc. AMS 137 (2009), 2225–2232, question on pp.2225–2226; Rossi, Problem 4.9 (2011); Moscariello–Sammartano arXiv:2406.00790v2 (2026-05-26), Problem 28; Jafari–Zarzuela, Semigroup Forum 88 (2014), 397–416, sufficient specific-gluing conditions. Narrow searches did not locate the following unconditional 2+2 result; companion novelty is provisional, not cleared.

## 1. Canonical words and periodic rectangles

A number in A has a unique representation a*i+b*j with i>=0, 0<=j<a. Among all A-words this representation has maximum length: replacing a copies of b by b copies of a increases length, and the residue of j mod a is unique by coprimality. Similarly the normalized B-word is c*k+d*l with k>=0 and 0<=l<c. Write the normalized coefficients of the gluing elements as
p=a*x+b*y, q=c*z+d*w, with x,z>=0, 0<=y<a, 0<=w<c.
The minimal generators of T are the four distinct scaled generators (genuine gluing). After swapping factors if necessary, qa<pc: equality would force p|a, contrary to p>=2a. In particular p/a>q/c.

Any two normalized pairs representing the same T-exponent differ by transferring an integer multiple t*p from B's contribution to A's contribution (and hence subtracting t*q in B). Precisely, if n=q(ai+bj)+p(ck+dl)=q(ai'+bj')+p(ck'+dl'), coprimality implies ai'+bj'=ai+bj+t*p, ck'+dl'=ck+dl-t*q. Conversely each such feasible transfer preserves n. Hence normalization within factors followed by maximizing length over feasible transfers produces a maximal word among ALL words. Break ties in favor of the larger A-weight (larger t); the feasible transfers are a finite interval because p,q>0 and both weights nonnegative. Every exponent has exactly one selected normalized word.

Fix one orbit of residue pairs (j,l) under the permutation (j,l)->((j+y) mod a,(l-w) mod c). Label its members periodically by t in Z, starting at (j0,l0). Define
j_t=(j0+t*y) mod a, l_t=(l0-t*w) mod c,
A_t=t*x+b*floor((j0+t*y)/a),
B_t=t*z-d*floor((l0-t*w)/c),
h_t=j_t+l_t, s_t=A_t-B_t+h_t.
These are integer functions with A_0=B_0=0. Both A_t and B_t are nondecreasing. Their meaning is that a transfer from label t to label u changes free coefficients (i,k) into (i+A_u-A_t,k-(B_u-B_t)). The length increases by s_u-s_t. The orbit period L is lcm(a/gcd(a,y), c/gcd(c,w)); L>=1. For all t, A_{t+L}=A_t+Lp/a, B_{t+L}=B_t+Lq/c, h_{t+L}=h_t. Thus s increases by the strictly positive constant L(p/a-q/c) each period.

Define F(t) as the first u>t with s_u>=s_t; it exists, F(t)<=t+L. Define P(t) as the last u<t with s_u>s_t, if any; when it exists it is within the preceding period (otherwise translate forward by L to get a closer larger value). If none, use the symbol -infinity. Let
K_t=B_{F(t)}-B_t,
I_t=A_t-A_{P(t)} if P(t) exists, and I_t=infinity otherwise.
The definitions are periodic on residue labels (I,K,h have period L). By monotonicity of A,B, the nearest preferred future label is feasible exactly when k>=K_t; any farther preferred future label is no easier to reach. Similarly the nearest strictly preferred past label is feasible exactly when i>=I_t (and when none exists, no backward transfer improves the word). Positive transfers automatically preserve i>=0, negative transfers automatically preserve k>=0. The strict versus weak inequalities are exactly our tie rule. Hence the selected normalized words with label t form the rectangle
0<=i<I_t, 0<=k<K_t,
with degree h_t+i+k. I=infinity means unrestricted i; I=0 or K=0 means empty. A representative t mod L suffices.

The monomial basis of m^n/m^{n+1} is the set of exponents of exact maximal word length n (proof in A29's original general-gluing disproof and A39's independent review). The orbit contribution to H is therefore the sum of these rectangular degree counts, one t in each residue class mod L. In formal series with variable X,
H_orbit(X)=sum_t X^{h_t}(1-X^{I_t})(1-X^{K_t})/(1-X)^2,
with X^infinity=0. It is enough to prove every coefficient of (1-X)H_orbit is nonnegative.

## 2. Two interval matchings

For any integers u<v, the normalizing formulas give
A_v-A_u+j_v-j_u >= (v-u)(x+y),
B_v-B_u+l_u-l_v >= (v-u)(z+w),
j_v-j_u <= (v-u)y,
l_u-l_v <= (v-u)w.
For example the first is (v-u)(x+y)+(b-a) times the nonnegative number of wraps of j, and the second similarly uses (d-c) times the nonnegative number of wraps of l. No assumption on which of the four scaled generators besides qa,pc is larger is used.

### Case I: x+y >= w (backward matching)

The coefficient at degree N of (1-X)H_orbit counts positive events t with N in
Pos_t=[h_t,h_t+K_t)
minus negative events t with finite I_t and N in
Neg_t=[h_t+I_t,h_t+I_t+K_t).
These intervals contain integers and are half-open. An event is one residue label, not a word with multiple representations. For every negative event, set u=P(t). We prove that u is a positive event at exactly the same N and that the map t->u mod L is injective.

Lower endpoint: h_t+I_t-h_u=A_t-A_u+j_t-j_u+l_t-l_u >= (t-u)(x+y-w)>=0, so N>=h_u.

Upper endpoint: since u is the last strictly greater height before t and F(t) is the first nonlower height after t, every position v with u<v<F(t) has s_v<s_u (use s_t<s_u and the defining inequalities). Therefore F(u)>=F(t). Also
h_t+I_t+K_t-h_u
= B_{F(t)}-B_u-(s_u-s_t)
<=B_{F(t)}-B_u<=B_{F(u)}-B_u=K_u.
This gives N<h_u+K_u.

Injectivity: if t1<t2 have the same last greater u, then s_t1<=s_t2 (otherwise t1 would be a nearer greater value for t2). Thus F(t1)<=t2. Rewrite the interval Neg_t relative to h_u as
[B_t-B_u-(s_u-s_t), B_{F(t)}-B_u-(s_u-s_t)).
The end for t1 is at most the beginning for t2, by monotonicity of B and s_t1<=s_t2. So the two intervals are disjoint. If two labels have the same parent only modulo L, translate one by a multiple of L so their parents agree literally; all intervals and height differences are unchanged. Since the original labels were distinct mod L, their lifted labels differ. Therefore no two negative events at N map to the same positive event.

### Case II: z+w >= y (forward matching)

Use the other expansion of (1-X)H_orbit: positive events t with N in
Pos'_t=[h_t,h_t+I_t)
and negative events t with N in
Neg'_t=[h_t+K_t,h_t+K_t+I_t).
If I_t=infinity both intervals are half-lines; at a fixed degree there are still only finitely many events (at most L each). Define u=F(t) for a negative event.

Lower endpoint: h_t+K_t-h_u=B_u-B_t+l_t-l_u+j_t-j_u >= (u-t)(z+w-y)>=0.

For the upper endpoint, every position v with P(t)<v<u has s_v<=s_t<=s_u, if P(t) exists. Hence P(u) is absent or P(u)<=P(t). If P(t) is absent then all v<t have s_v<=s_t, so P(u) is absent too. In that case I_u=infinity and there is no upper restriction. Otherwise if I_t,I_u are finite,
h_t+K_t+I_t-h_u
=A_u-A_{P(t)}-(s_u-s_t)
<=A_u-A_{P(u)}=I_u.
In all cases N belongs to Pos'_u.

Injectivity: if t1<t2 have the same next nonlower u, then s_t2<s_t1 (by first occurrence), so P(t2) exists and P(t2)>=t1. Write the lower endpoint of Neg'_{t1}, relative to h_u, as A_u-A_t1-(s_u-s_t1). The upper endpoint of Neg'_{t2}, relative to h_u, is
A_u-A_{P(t2)}-(s_u-s_t2)
<=A_u-A_t1-(s_u-s_t2)
< A_u-A_t1-(s_u-s_t1).
Thus the two intervals are disjoint, even if the first is unbounded. Again equal targets modulo L can be lifted to literally equal targets by periodicity. This is an injection of negative events into positive events at exactly degree N.

## 3. Exhaustion and conclusion

At least one matching applies: if x+y<w, then z+w>=w>x+y>=y. (When both hold either proof is valid.) Therefore every coefficient of (1-X)H_orbit is nonnegative, independently for each orbit, for every degree N>=0. Summing the finitely many residue orbits proves H_T(N)>=H_T(N-1), with H_T(-1)=0. This is a uniform combinatorial proof, not a numerical test.

## 4. Exact experimental cross-check and remaining branch

The exact rectangle formula was tested against the independent min-plus residue-frontier method on 927 seeded genuine random 2+2 gluings (566 contained at least one nonempty finite rectangle, so the proof is not restricted to no-torsion cases). Additional seeded checks included 15,116 orbit pieces among 2,147 gluings, no negative orbit coefficient. These are checks only: the above matching proves all parameters and degrees, including zero thresholds and both tie cases. A standalone replay and Lean verification of the interval-matching core are being prepared.

The same method gives an exact formula for each orbit; no claim that the tangent cone is Cohen–Macaulay. The 3+1 case would require controlling two independent transfer directions after normalizing the intrinsic two-generator relation of the three-generator CI. The one-dimensional nearest-greater matching does not directly apply, and we do not extrapolate it to all CI semigroups.
