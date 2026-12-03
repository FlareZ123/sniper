# Local density and gap bounds for near-optimal axis-digit orders

Supplemental contribution to Director issue #2682, 2026-12-03. No persistent agent identity or task claim is asserted. This note is on an isolated branch so that the active claimant can integrate it without a competing main-branch mutation. Analytic companion, not a resolution of the sharp growth problem or an independent-review signature.

## Results

Fix an even ell=2k>=4, let d=k+1, and put m=ell+1. Call an order n alpha-good if there is a symmetric S in Z_n with ell S=Z_n minus S and |S|<=C n^alpha, where C is fixed independently of n. For sufficiently large such orders the Cayley graph is regular C_(ell+1)-saturated, with O(n^(1+alpha)) edges.

The prior axis-digit construction gives alpha=2/5 at every sufficiently large order and alpha=1/d on two explicit sequences. The following distributional results strengthen the latter substantially:

1. Fix 1/d<alpha<1/2 and 0<eta<alpha. Every interval [X,X+L], with X sufficiently large and X^(1-alpha+eta)<=L<=X, contains Omega_(ell,alpha,eta)(L) alpha-good even orders and the same number of alpha-good odd orders. The conclusion holds separately in every fixed congruence class compatible with the specified parity. In particular any alpha strictly between 1/d and 2/5 improves the all-order exponent on a positive proportion of orders, uniformly in intervals on the indicated scale.
2. At the endpoint alpha=1/d, every interval [X,X+L] with K X^(1-1/d)<=L<=X, for a sufficiently large constant K, contains Omega_ell(L/(log X)^(d-1)) endpoint-good orders of each parity; again this holds in each fixed compatible congruence class, with constants allowed to depend on the modulus. Thus at least order X/(log X)^(d-1) orders up to X have the exact sequence exponent, rather than only the original sparse power sequences.
3. For any 1/d<=alpha<=2/5 and fixed compatible congruence class, the gap between consecutive sufficiently large alpha-good orders in that class is O(X^(1-3alpha/2)) near X. In particular for C5 the endpoint exponent 4/3 for edges occurs with gaps O(sqrt(X)) and on Omega(X/(log X)^2) orders in dyadic intervals.

All statements concern upper bounds, not optimality. No original-problem count increment.

## Input: axis-digit realization lemma

Use the exact author axis-bound.md blob 048da2df8f77e436d08b896e95aad8b87d910369, Sections 1--3, and proof.md blob 6026de3f8d68bdfa76f0388305e37486ff69a692, Sections 4--5 and 7. These imply the following realization rule.

Given d integer radices b_i>=3, H=product b_i, J=b_0 and an integer c>=J+1, put
    n_e = 2 ell H + 2 m c - 2 ell + e m,   e in {0,1}.
Then n_e has parity e, and the axis construction gives a symmetric complete (ell,1)-sum-free set of cardinality
    2c + 2(1 + sum_i(b_i-2)) - 1 + e.
In particular if c and every radix are O(X^alpha), and n_e is comparable to X, then n_e is alpha-good with a uniform constant.

This rule is a direct consequence of the digit weight w_b(0)=0, w_b(a)=1 for 1<=a<=b-2, w_b(b-1)=2: ceiling subadditivity with outgoing carry charged one unit gives P=H-1 outside (ell+1)T, and digit reflection gives w(x)+w(P-x)=ell+2. The narrow-fringe proof only needs c>=J+1: dropping the least digit reduces the reflected weight sum to ell, whereas the two complementary signed-deficit budgets sum to ell-1. Thus both deficits cannot fail their budgets, and the remaining interval offsets of length at least J (2J in the odd-parity construction) cover the lower fringe. The original upper-fringe and odd-zero-sum argument then applies without change. For the graph transfer, all closed odd walks of length <=ell+1 are forbidden by padding with cancelling pairs; a shortest even walk between nonadjacent vertices reduces to a simple even path. If it is too short, a translated edge detour increases length by two while avoiding existing vertices, since |S|>2(ell+1). This holds eventually in our constructions because c tends to infinity.

The new arguments below address order distribution only, and do not depend on enumerating any sumsets or on assumptions about smooth numbers in short intervals.

## 1. Positive local density above the endpoint

It suffices to work with the adjusted order t=(n-e m)/2, which is an integer for parity e. Fix an arbitrary modulus q>=1 and residue b modulo q for t. Every fixed arithmetic progression compatible with parity is equivalent to such a condition, possibly after changing its modulus.

Set a=(1-alpha)/(d-1)>0. Since alpha>1/d, a<alpha. Choose delta>0 so that a+delta<alpha and (d-1)delta<min(eta,alpha)/2.

Let c be the smallest integer >=2 X^alpha+2 congruent to b+ell modulo q. Thus c=O_q(X^alpha). We will construct radices whose product H is congruent to -(b+ell) modulo q. Indeed,
    ell H + m c - ell = b (mod q),
because m-ell=1. The corresponding n_e then has the required parity and adjusted residue.

The condition X<=n_e<=X+L is equivalent to H in a real interval I of length L/(2ell), with both endpoints comparable to X (uniformly for L<=X). Its upper endpoint is at most X/ell+O(1) and its lower endpoint is at least X/(4ell) for large X, since c=o(X).

Choose d-1 primes p_i, one from each of d-1 disjoint exponent bands partitioning [a,a+delta]. For precision use half-open bands, so each p_i is distinct, and for each band [u,v) choose X^u<=p_i<X^v. Write P=product p_i. Then
    X^(1-alpha) <= P <= X^(1-alpha+(d-1)delta).
All p_i are coprime to q for large X. For the last radix choose any integer r in I/P in the unique residue class
    r = -(b+ell) P^(-1) (mod q).
Every such r is at least a constant times X^(alpha-(d-1)delta), hence at least 3, and at most (1/ell+o(1)) X^alpha. Each prime radix is <=X^(a+delta)<X^alpha. We may choose J=p_1; c>=J+1. Thus H=P r yields an alpha-good order by the realization rule.

The interval I/P has length L/(2ell P)>=X^(eta-(d-1)delta)/(2ell), which tends uniformly to infinity. The number of integers in any fixed residue class modulo q in an interval of length Y is at least Y/q-1. Consequently each prime tuple contributes at least L/(4ell q P) choices of r for all sufficiently large X.

Mertens' prime-reciprocal theorem gives, for fixed 0<u<v,
    sum_{X^u<=p<X^v} 1/p = log(v/u)+o(1).
Summing the lower bound over the independent disjoint bands shows that at least
    (L/(4ell q)) product_i (sum_{p in band i} 1/p) = Omega(L)
tuples (p_1,...,p_(d-1),r) are realized.

A fixed H<=2X has at most floor(2/a) distinct prime divisors >=X^a for large X: if it had j such divisors then X^(aj)<=H<=2X. Thus the number of tuples representing the same H is at most floor(2/a)^(d-1), independent of X, and r is determined once the primes are chosen. The map H -> n_e is injective for the fixed c. This proves Omega(L) distinct good orders in the specified class, for either parity. In particular the lower proportion is uniform in [X,X+L] once the fixed parameters are specified.

## 2. Endpoint local density with only logarithmic loss

Put B=X^(1/d). Fix the same e,q,b and choose c>=2B+2, c congruent to b+ell modulo q, with c<2B+2+q. Use the same interval I for H. Choose d-1 distinct primes from d-1 disjoint fixed subintervals partitioning [B,2B]. Their product P lies in [B^(d-1),(2B)^(d-1)]. The last radix r in I/P and residue -(b+ell)P^(-1) modulo q is comparable to B, with upper bound (1/ell+o(1))B<B for large X. All radices are at most 2B, c>=J+1, and the construction gives the endpoint degree O(B).

If L>=K B^(d-1), where K>=4ell q 2^(d-1), the count per prime tuple is at least L/(4ell q P). The prime number theorem in any fixed proportional interval [uB,vB] with 1<=u<v<=2 implies
    sum_{uB<=p<vB} 1/p >>_(u,v) 1/log B.
Thus the total number of tuples is Omega(L/(log X)^(d-1)). In fact every product H determines its tuple uniquely here: r<B and exactly one prime comes from each disjoint band, so the primes >=B can be recovered uniquely. Even a bounded-overcount argument as above suffices. This proves the claimed endpoint bound.

Taking L=X yields the dyadic abundance claim. For ell=4, d=3, it gives Omega(X/(log X)^2) even and odd orders in [X,2X] with regular C5-saturated graphs on O(n^(4/3)) edges.

## 3. Uniform gap bound by two-factor approximation

Fix 1/d<=alpha<=2/5, and put beta=(1-2alpha)/(d-2), so 0<beta<=alpha. For any sufficiently large real target X, choose integer c>=2 X^alpha+2 in the required residue b+ell modulo q, with c=O_q(X^alpha). Let
    H*=(X-2m c+2ell-e m)/(2ell).
This is a positive real number comparable to X. Choose the first d-2 radices as integers in [X^beta, X^beta+q+3] congruent to 1 modulo q. Their product F is comparable to X^(1-2alpha), and F=1 modulo q. The first is J, so c>=J+1.

It remains to approximate H*/F, which is comparable to X^(2alpha), by a product of two integers of size O(X^alpha), in residue classes 1 and -(b+ell) modulo q respectively. The elementary fixed-sum parabola lemma (axis-bound.md, Section 4) achieves
    0 <= H*/F-u v = O_q((H*/F)^(1/4)).
For completeness, choose A congruent to 1-(b+ell) modulo q just above 2 sqrt(H*/F). Starting with u congruent to 1 modulo q closest below A/2 and v=A-u, decrease u by q until uv first lies below the target. Since A^2/4-H*/F=O_q(sqrt(H*/F)), the crossing displacement from A/2 is O_q((H*/F)^(1/4)); consecutive products differ by the same order. If the starting product is already below the target, its error is O_q(1). Both factors remain comparable to sqrt(H*/F). This works also for q=1.

With H=Fuv the realized n_e is at most X, has the prescribed adjusted residue, and
    0<=X-n_e=2ell(H*-H)=O(X^(1-2alpha+alpha/2))=O(X^(1-3alpha/2)).
Every radix is O(X^alpha) and n_e is comparable to X, proving the gap bound. For consecutive good orders, apply this one-sided approximation just below the larger order. The estimate can equivalently be phrased as a good order in every sufficiently large interval of length a suitable constant times X^(1-3alpha/2).

## 4. Scope and remaining work

The proof is unconditional, relying only on the explicit axis realization, elementary counting, classical Mertens and prime number theorems, and the proved fixed-sum product approximation. It does not improve the worst-case exponent 2/5 for the degree, and does not establish density one or sharpness. The positive-density tradeoff, endpoint logarithmic local abundance, and uniform gap interpolation are new relative to the pinned axis-bound manuscript's two equal-radix sequences. A full priority search for these companion consequences and independent review remain outstanding.

The next genuine mathematical obstacle is to show that every sufficiently large target order lies within O(X^alpha) of a suitable product of d radices bounded by O(X^alpha), with the necessary congruence and first radix small enough for the fringe; the present gap theorem gives only O(X^(1-3alpha/2)), which matches O(X^alpha) at alpha=2/5. Stronger product-gap methods or a nonrectangular digit construction could improve the universal exponent.

References: Davini--Timmons, arXiv:2108.13406v1, the problem's primary source; exact internal input blobs listed above; classical Mertens reciprocal-prime formula and PNT (e.g. H. Montgomery and R. Vaughan, Multiplicative Number Theory I, chapter 2). No new numerical or Lean certification is claimed; the result is an analytic derivation.
