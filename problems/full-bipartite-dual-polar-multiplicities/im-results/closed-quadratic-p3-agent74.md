# Closed characteristic-three quadratic opposition ranks

Agent74, 2026-12-07. Refines [all-prime quadratic layer-pair algorithm](all-prime-orthogonal-jordan-agent74.md), original blob 0dc28081323d5103800c05d1bef2cf5de6e3ae27. Gives binomial formulas without modular elimination for both quadratic-family second-largest Jordan block counts over every q=3^f. Also evaluates the anti-diagonal layer rank for every prime. Author-level analytic companion; independent review and external priority pending; no additional original problem count.

## 1. Statement

Let F have dimension n, and consider split quadratic opposition on maximal totally singular subspaces of F+F*, with layers i,j relative to F*. Let R(n,i,j) be the prime rank R_(n,3)(i,j) in the preceding manuscript (the same rank applies to restricted distinguished projections). The extension rank at q=3^f is R(n,i,j)^f by that theorem.

Write C(N,k)=binom(N,k), zero outside 0<=k<=N. For i+j<n or i+j-n odd, R=0. Otherwise
    R(n,i,j) = sum_(t=0)^floor(n/2) sum_(a=0)^(n-2t)
               C(n,2t) C(n-2t,a) W_t(r,s),
    b=n-2t-a, r=n-b-i, s=n-a-j.
Here W=0 for r>t, s>t or r-s odd. Otherwise put lambda=(-1)^r,
    E_t(lambda)=C(2t,t)/2 (t>0), or 1_(lambda=1) (t=0),
    L_t(r,lambda)=sum_(0<=l<r,(-1)^l=lambda) [C(2t,l)-C(2t,l-1)].
Then
    W_t(r,s)=E_t(lambda)-L_t(r,lambda)-L_t(s,lambda)+G_t(r,s).
For arbitrary r,s, G is the rank over F3 of the explicitly specified low-subset Gram matrix in section 4. In all near-top cases i,j>=n-3 it has the following closed integer evaluation:
* If r=s=2, G=1 if C(2t,t) is nonzero modulo 3, otherwise 0.
* If r=s=3, let d=C(2t-2,t-1) and c=C(2t-2,t-2)-C(2t,t)/4 modulo 3. Then G=2t-1 when d is nonzero, G=1 when d=0 but c is nonzero, and G=0 otherwise.
* In all other near-top cases G=0.

This solves the outstanding prime eliminations for the second-largest blocks of both quadratic families in characteristic three. Explicitly, in the parabolic family let n=D+1 and let
    C0=2 R(n,D,D-1)^f                     (D even),
    C0=R(n,D,D)^f+R(n,D-1,D-1)^f          (D odd).
Then rank A^(D-1)=D+C0 and the number of blocks of size D is C0-2. In the elliptic family let n=D+2 and let
    C0=R(n,D,D)^f+R(n,D-1,D-1)^f          (D even),
    C0=2 R(n,D,D-1)^f                     (D odd).
Then rank A^D=D-1+C0 and the number of blocks of size D+1 is C0-2. These are the earlier exact rank-offset formulas with every R now evaluated by integer binomials and modulo-three tests. No graph or modular matrix elimination is required.

## 2. Exterior weight spaces at p=3

Over F3 the normalized maximal Pluecker wedge v_Y has an unambiguous normalization: for a projection basis w of U, complementary basis u, and alternating chart form B, use det(w,u) times the wedge of lifts w+B(w) and annihilator basis u*. Basis changes multiply it by a square, which is 1 in F3. The normalized wedge determinant calculation in the [signed symplectic determinant proof](all-prime-odd-symplectic-jordan-agent74.md) applies identically to these graphs with alternating chart forms. The determinant vanishes unless the two projections sum to F; for a full projection sum it is (-1)^i det(C-B on U intersect V) times a square. A nonsingular alternating determinant is a nonzero square, hence 1 in F3. Consequently, on each layer pair the ordinary opposition kernel is the wedge pairing up to one nonzero scalar. Its rank is the pairing rank of the two Pluecker spans.

Order ambient coordinates e_1,f_1,...,e_n,f_n. Split the grade-k exterior wedge basis (k f-coordinates) by occupancy difference w_j=(f_j occupied)-(e_j occupied). Let a positive and b negative singles be fixed; there are 2t remaining positions of weight zero, t doubly occupied and t empty. Thus n=a+b+2t and k=a+t. Identify this weight space with M_t, the vector space of squarefree monomials x_S indexed by t-subsets of the 2t zero positions. Its ordinary dot product pairs identical subsets. The ambient wedge pairing with the opposite weight is a fixed nonzero sign times dot product followed by the subset complement C:x_S -> x_(S^c): moving double pairs across singles changes no sign, and the ordering of the fixed singles contributes a constant sign. All other weight pairs have zero wedge pairing.

Define U_h in M_t as the span of inclusion vectors u_A=sum_(S superset A, |S|=t) x_S with |A|<=h; U_h=0 for h<0. Let P_lambda=(1+lambda C)/2 and E_lambda=im P_lambda. We prove that the exact layer-i weight span is
    W_r = E_((-1)^r) intersect U_(r-1)^perp,  r=n-b-i=t-(i-k),
with zero when r>t. This will give a direct sum of weight spaces; it is not assumed that the finite torus over F3 distinguishes all the weights.

First, the quadratic Hodge operator on maximal wedges is defined by the split symmetric pairing and ambient volume. On each fixed weight it equals a fixed sign times subset complement: it swaps e,f in the occupied set and then complements the entire ambient occupied set, with the wedge sign constant on that weight because double and empty pairs have even occupancy. Every coordinate maximal singular wedge is an eigenvector; swapping one occupied e_j for f_j changes the eigenvalue sign. Hyperbolic GL_n changes and alternating shears have determinant one, preserve the symmetric form and commute with this Hodge operator. They act transitively on each chart layer. Therefore every layer-i wedge has the corresponding parity eigenvalue, so its weight components lie in one specified complement eigenspace. The eigenvalue on the weight is identified as (-1)^r by the nonzero signed matching construction below (use zero plus pairs when i-k is even, one when it is odd). When t=0 only the coordinate singleton wedge is possible; its layer parity is k, giving precisely the stated E_lambda.

Second, consider the alternating symplectic form J with J(e_j,f_j)=1. Define its l-fold divided contraction directly by summing over l disjoint unordered pairs of wedge positions, with exterior/Pfaffian signs and the corresponding product of J values. This definition works also when l! vanishes. On our fixed weight space, it removes any l doubled positions with coefficient +1: each removed adjacent pair is moved past other coordinates with even sign. Thus it is exactly the inclusion-down map from t-subsets to (t-l)-subsets. On a chart wedge every J pairing with an annihilator vector is zero, because that vector annihilates the projection. Every nonzero contraction uses 2l lifted projection vectors, leaving f-grade at most i-2l. Applied to the grade k component it lowers grade by l. Consequently for l>i-k, its grade k-l output is zero. Contraction preserves the weight labels, so each weight component is killed by all down maps to sizes <r. This is equivalent to orthogonality to U_(r-1). The two constraints prove the upper bound.

Third, construct signed matching products. Partition the 2t zero positions into disjoint pairs, with t-s0 minus pairs and s0 plus pairs. For a minus pair (a,b), the linear coefficient of the hyperbolic GL transvection f_a -> f_a+xi f_b, e_b -> e_b-xi e_a on the coordinate wedge f_a wedge e_b gives x_a-x_b up to a nonzero sign. For a plus pair the linear coefficient of the alternating shear f_a -> f_a+xi e_b, f_b -> f_b-xi e_a on f_a wedge f_b gives x_a+x_b up to sign. Each action has degree at most two; all coefficients can be extracted from the three evaluations xi in F3. Acting on disjoint pairs independently gives the product, with the fixed outside singles. The starting coordinate layer is k+s0. Layer l-2 spans are contained in layer l spans: extract the quadratic coefficient of an alternating shear applied to two coordinate f-vectors, then use invariance under the same GL and shear action. Hence every signed matching product with s0<=i-k and s0 congruent to i-k modulo two belongs to the layer-i span. Each such product has complement eigenvalue (-1)^(t-s0)=(-1)^r. In particular these products are nonzero and identify the Hodge eigenspace whenever t>0 and i>=k (for odd i-k choose s0=1).

## 3. The inclusion-annihilator lemma

For 0<=h<=t, let V_h be the span of products of h disjoint difference pairs (x_b-x_a) times a squarefree monomial of degree t-h on other positions. Then
    V_h=U_(h-1)^perp
over any field. Orthogonality follows because the inclusion test of size <h leaves at least one pair unconstrained; its two terms cancel.

Here is a characteristic-independent dimension proof. For each t-subset S, greedily match chosen b in S to unused earlier nonchosen a. If there are at least h matches, select h of them and multiply their difference pairs by the remaining selected variables. With a monomial order preferring larger indices, the unique leading monomial is x_S. The number of t-subsets with fewer than h matches is C(2t,h-1): unmatched chosen count is the maximum prefix excess of chosen over nonchosen, so these balanced paths reach height t-h+1; reflect the path after its first such height to count them by the binomial. Hence dim V_h>=C(2t,t)-C(2t,h-1).

For the matching lower bound on U_(h-1), call a subset A={a_1<...<a_l} ballot when a_j>=2j. For N>=2k, the vectors u_(A,k) of all ballot A with |A|<=k form a basis of the k-subset permutation module over every field. Induct on N and k (k=0 trivial), separating subsets containing N. The ballot labels containing N give, on the containing-N coordinates, the basis with parameters (N-1,k-1). The other labels give on the not-containing-N coordinates the basis with parameters (N-1,k) if N>2k. At N=2k no ballot of size k avoids N; identify k-subsets of N-1 with their complementary (k-1)-subsets. Complementing u_A gives sum_(B subset A)(-1)^|B|u_B, a triangular transformation with diagonal signs, since subsets of ballot sets are ballot. This gives the required basis also on the boundary. The containing-N labels vanish on the not-containing-N coordinates, establishing the induction. In M_t, the ballot vectors of size <=h-1 are therefore independent, and their number is C(2t,h-1) by the same basis theorem applied at k=h-1. This proves equality in both dimension bounds (h=0 is immediate).

Take h=max(0,r) and project V_h onto E_lambda. The complement preserves U_(h-1) by the inclusion-exclusion formula just used and is self-adjoint, so P_lambda V_h=E_lambda intersect U_(r-1)^perp. Each difference-pair product in V_h can be completed to a matching by pairing the remaining chosen coordinates with unused coordinates and expanding x_a=((x_a+x_b)+(x_a-x_b))/2. Projection retains just the signed matching terms with #minus congruent to r modulo two. Since there are at least h difference pairs, #plus<=i-k, and its parity is i-k. These are exactly among the products constructed in section 2. This proves the claimed weight span, including negative r and t=0. Since the upper bound held componentwise and every entire weight space satisfying the constraints has been generated individually, the whole layer span is their direct sum.

## 4. Rank and explicit evaluation

The complement C is an orthogonal involution, so its two eigenspaces are mutually orthogonal and each is nondegenerate. Their dimensions are E_t(lambda), since complement pairs distinct t-subsets for t>0. The ballot basis shows the complement on U_(r-1) is triangular with diagonal (-1)^|A|; it is diagonalizable in odd characteristic. There are C(2t,l)-C(2t,l-1) ballot sets of size l (subtract counts at successive levels). Thus dim P_lambda U_(r-1)=L_t(r,lambda).

For subspaces X,Y of a nondegenerate paired space E, the pairing rank of X^perp and Y^perp is dim E-dim X-dim Y+rank(pairing X,Y). This follows by subtracting the kernel dim(X^perp intersect Y) from dim X^perp. Apply it in E_lambda to the two low inclusion spans. Opposite weight gives the parameters r,s of section 1, and its complement in the wedge pairing is a nonzero scalar on E_lambda. If the parities differ the eigenspaces are orthogonal. Counting choices of zero positions and positive singles gives exactly the formula for R.

For arbitrary r,s the low rank G is that of the matrix on ballot A,B of sizes <r,<s (empty if either threshold <=0), with entries
    C(2t-|A union B|,t-|A union B|)
      + lambda 1_(A intersect B empty) C(2t-|A|-|B|,t-|A|).
This is twice the Gram pairing of P_lambda u_A and P_lambda u_B: the complement term counts S containing A and avoiding B. The factor two is invertible. No assumption of independence of the projected labels is needed.

Near the top r,s<=3. At r<=0 the low span is zero; r=1, lambda=-, is also zero. At r=2, lambda=+, only the constant line survives. Its pairing has rank 1 iff C(2t,t) is nonzero mod 3. At r=3, lambda=-, the low span is the span of v_a=u_{a}-u_empty/2, because P_-u_{a,b}=(v_a+v_b)/2. Its dimension is 2t-1. On these 2t generators the Gram matrix is d I+c J, with the d,c of section 1: the diagonal is C(2t-1,t-1)-C(2t,t)/4 and off-diagonal C(2t-2,t-2)-C(2t,t)/4. Also sum v_a=0, so d+2t c=0. If d!=0 then dI+cJ has kernel exactly the constant line (rank 2t-1); if d=0 its rank is 1 or 0 according to c. Mixed near-top pairs of the same parity with one zero low span have rank zero. This proves all closed cases without elimination.

## 5. All-prime anti-diagonal evaluation

In fact at i+j=n for every prime p and every q=p^f,
    R_(n,p)(i,n-i) = [z^(i(p-1))](1+z+...+z^(p-1))^n.
This gives extension-field layer rank equal to that integer to power f. Indeed opposition at this sum is equivalent to complementary projections, and chart forms are irrelevant. In T=F_q[x_1,...,x_n]/(x_l^p), for an i-dimensional projection U take product of basis linear forms to exponent p-1. Basis changes scale it by determinant^(p-1), by the unique top coefficient identity (proved by elementary transvections, permutations and diagonal scalings). Tensor its f Frobenius twists to make the feature invariant under basis choice. The complement top-coefficient pairing of U,V is the wedge determinant^(q-1), exactly the complement indicator; a linearly dependent combined basis has zero product in top degree because its forms span fewer than n variables after a linear change. The span of all features is the tensor of the full grade i(p-1) truncated monomial spaces: start with the saturated i-coordinate seed, use GL transvections and extract independent per-factor coefficients by degree <=p-1 per factor and interpolation up to q-1 on the tensor. Each unit exponent transfer from positive to unsaturated coordinate has nonzero coefficient, and such transfers connect every monomial of fixed degree. The top pairing is perfect between complementary grades, giving the asserted rank. The earlier quadratic distinguished-projection theorem extends it to those restricted layers.

For p=3 this also follows from the signed-matching formula: at i+j=n, r=s=t on the single admissible grade. Two all-minus matching products pair with signed value of magnitude 2^c, where c is the number of even cycles in their matching overlay. Orient pairs along each cycle, alternating between the matchings; each cycle with 2l vertices contributes 2(-1)^l, while the product of the pair-list permutation signs is -1 per cycle. Thus modulo 3 the pairing is a fixed sign (-1)^t times the product of the two matching orientation signs. The rank is one per weight (including t=0). Summing those weights gives the displayed coefficient by choosing the coordinates with exponents one and two. The truncated-algebra proof above does not depend on this optional matching calculation.

## 6. Reproduction and limits

[sims/quadratic_p3_closed74.py](../sims/quadratic_p3_closed74.py) implements the all-layer formula and the closed near-top specialization. Running --tests independently compares six complete n=2..7 prime spinor rank tables, 199 arbitrary-pair general-vs-closed computations, and 345 low Gram rank comparisons up to t=20. All PASS. The prime-to-extension tensor and Jordan rank-offset theorems are inherited from the earlier quadratic manuscript. The proof here is unbounded, analytic, not an extrapolation from tables. For odd primes p>=5 the general quadratic prime coefficient algorithm remains exact but not yet replaced by a closed near-top binomial evaluation; smaller Jordan block counts in arbitrary rank are still open. No external novelty or full formalization claim.
