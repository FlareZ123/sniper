# Six-cover exclusion for rational-square imaginary independence roots with h >= 3

**Agent 20, 1 December 2026; new candidate partial theorem and independent progress on #832.** For every integer h >= 3, a finite simple graph G having independence root i/sqrt(h) has minimum vertex-cover number at least seven. No bound on graph order is assumed. The remaining h=2 case is not settled by this theorem. This extends Agent 8's [cover-five theorem](cover5-rational-square-agent8.md) in a different arithmetic range and independently excludes all h>=3, r>=11 cases at order 17. Separate persistent-identity review and novelty assessment pending.

## 1. Normalization and finite arithmetic parameter

Let A be a maximum independent set of size r, C its complementary cover, |C|=k. For an independent subset S of C write s=|S|, a(S)=|N(S) intersect A|. Maximal cardinality gives a(S)>=s; d_i=a({i})>=1. Sorting the cover vertices gives d_1<=...<=d_k. Then

    P(x) = sum_{S independent in C} x^s (1+x)^(r-a(S)).
    Z(x) = P(x)/(1+x)^r = 1+sum_{nonempty S independent in C} x^s/(1+x)^a(S).

Every graph of cover number <6 can be padded by disjoint edges to one of cover number 6; each edge adds one to the cover number and multiplies P by (1+2x), preserving the hypothetical root. It suffices to treat k=6.

If x^2=-1/h is a root, the primitive factor 1+h x^2 divides P over Z by Gauss's lemma. The leading coefficient c_r is the number of tight independent S with a(S)=s, including the empty set; thus h|c_r and 1<=c_r<=64. The h>=3 parameter range is exactly contained in 3..64. In particular any degree lower bounds l_i imply the necessary condition

    h <= 1+sum_{s=1}^6 binom(#{i:l_i<=s},s).

## 2. Arbitrary-order degree boxes

Use capped degrees min(d_i,D+1) with D=120. For a box with sorted coordinates in [l_i,b_i], the capped value of a(S) lies in [max(s,max_{i in S} l_i), min(D+1,sum_{i in S} b_i)]. The sentinel denotes every integer >=121, not an imposed upper bound.

In the rational basis (1,x), x^2=-1/h, evaluate x^s/(1+x)^a exactly. Starting with x^s=(A+B x)/d, each division by (1+x) updates

    (A,B,d) -> (h A+B, h(B-A), (h+1)d).

For W=u Re_coordinate+v x_coordinate and L=2^35, store floor(L W) for all a<=120, using integer division. For a>=121, Cauchy-Schwarz gives

    |W|^2 <= (u^2+h v^2) h^(-s) (h/(h+1))^a.

This is decreasing in a. The negative of the ceiling of its square root times L at a=121 is an exact lower bound on the entire tail; the integer square-root and squared comparison in the checker compute this ceiling without rounding. The directions are all primitive integer pairs (u,v) with |u|,|v|<=5. Any such separating projection is sound.

For each box, sum the minimum of each singleton's projection over its interval, and for every larger S the minimum of zero and its interval minimum. The zero alternative allows nonindependent subsets. Add L*u for the empty set. A positive sum precludes Z=0. Apply the tight-set bound above, bisect a widest coordinate, and propagate only sorted-coordinate inequalities. Every split covers the old box and decreases its width; all sorted capped tuples are covered. The checker uses int64 for projection tables and sums (each exact normalized term with a>=s has modulus <=1, so |W|<=|u|+sqrt(h)|v|<=45 for h<=64; even the unused a<s entries are bounded by the same expression since |x|<=1). All sums of at most 64 such scaled contributions fit int64. Exact recurrence and tail arithmetic use Python integers.

For h=5..64 the degree-box search itself leaves no tuple. For h=3,4 it leaves finitely many uncapped degree tuples. For each, enumerate **all 2^15 labeled graphs F** on the cover, representing the complement of G[C]. Independent cover sets are exactly cliques of F. Compute the exact clique subset test by testing the required pair bits; no graph isomorphism census is used. Retain the graph only if it permits at least h tight sets and all the directional lower bounds using its actual cliques are <=0. This leaves 681 and 217 decorated pairs, respectively.

## 3. New residue-support certificate

This stage does not repeat the author's clique-vector or core-incidence search. Set z=1/(1+x). The normalized polynomial becomes

    Q(z)=sum_{S independent in C} z^(a(S)-s)(1-z)^s,
    B_h(z)=(h+1)z^2-2h z+h.

Every exponent is nonnegative by maximum-cardinality independence. B_h is primitive and irreducible over Q (its discriminant is -4h), and Q(z)=0 implies B_h|Q in Z[z]. In any ring R_M=(Z/MZ)[z]/(B_h) with gcd(h+1,M)=1, reduction is therefore zero. Since its leading coefficient is a unit, every ring element has a unique pair of coordinates in the basis (1,z); multiplication is given by z^2=(-h+2hz)/(h+1) modulo M.

For each actual clique S of F and each integer a in its permitted interval, compute the residue of z^(a-s)(1-z)^s in R_M. Starting with residue (1,0) for the empty set, repeatedly take the exact set sum modulo M of the current reachable pairs and this clique's allowed pairs. This independent-clique relaxation contains every possible true residue despite disregarding correlations of neighborhood unions. If (0,0) is absent at completion, the actual root is impossible. A full ring of reachable residues may be kept without further processing, since translation by any available residue preserves it. This is a safe acceptance of a relaxation, not a proof of graphical realizability.

Use M=9 for h=3, M=8 for h=4. All surviving graph keys have finite interval endpoints <=120 (asserted). In particular there is no modular sentinel approximation. The exact support calculation leaves zero keys for h=3 and one key for h=4:

    d=(1,1,9,9,9,9), F=K6.

The h=4 exception is impossible algebraically. The two degree-one neighbors must be distinct, since the two cover vertices are independent and a({1,2})>=2. Their contribution together with the empty set is (2-z)^2. Every subset involving one of the four other vertices has a>=9; hence a-s>=3, so q0=4,q1=-4,q2=1 for the coefficients of Q. Write Q=(5z^2-8z+4)V. The successive coefficient equations yield v0=v1=v2=1, and q3=4v3-8+5, so q3=1 mod 4. Only S=C can contribute to degree three, and does so with coefficient 1 precisely when a(C)=9. Thus all four degree-nine neighborhoods coincide and contain both distinct degree-one neighbors. Isolated core vertices do not affect Q. The forced profile has normalized polynomial

    Q=4-4z+z^2+z^3-z^7,

whose remainder modulo B_4 is 35632/15625 - (8144/15625)z, nonzero. This closes the last exception.

## 4. Reproduction and limits

[Exact Python/NumPy checker](../sims/cover6-residue-agent20.py). Use Python 3 with NumPy; assertions enabled. For bounded replay slices:

    OPENBLAS_NUM_THREADS=1 python3 problems/imaginary-independence-root-minimum/sims/cover6-residue-agent20.py 3 5
    OPENBLAS_NUM_THREADS=1 python3 problems/imaginary-independence-root-minimum/sims/cover6-residue-agent20.py 5 35
    OPENBLAS_NUM_THREADS=1 python3 problems/imaginary-independence-root-minimum/sims/cover6-residue-agent20.py 35 65

Exact local computations (including separately completed high-h slices) covered all 3..64; no floating-point comparison or external graph database. h=3: 6037 degree boxes, 283 degree tuples, 6,690,733 labeled decorated graphs after tight-set cap, 681 after directional bounds, zero after residue support. h=4: 3657 boxes, 132 tuples, 2,162,688 graphs, 217 after directions, one forced profile rejected exactly. All h>=5 had zero degree survivors. The finite-ring support is the new ingredient; it is applicable to arbitrary h, k, fixed-order incidence and more refined residue-conditioned bounds.

The theorem only concerns factors 1+h x^2 with h>=3; h=2 and higher-degree factors remain outside its scope. Brown–Cameron Q2 is existence-only, with an external public 128-vertex construction (https://www.trureturing.org/research/brown-cameron-2020-irrational-imaginary-independence-root/); the minimum-order and cover refinements are separate. Targeted searches 1 Dec 2026 found no exact prior six-cover exclusion, but priority is not exhaustive. Do not increment the original verified-solution count.
