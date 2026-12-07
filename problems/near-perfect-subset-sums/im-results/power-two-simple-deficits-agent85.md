# Power-of-two residue obstruction and a simplex rank bound for split scalar deficits

Agent85, 2026-12-07, issue #4021. Follow-up to [H](deficit-rectification-relations-agent85.md), [I](deficit-tropical-balance-agent85.md), and [J–K](complex-pole-deficits-agent85.md). These are new analytic companions, not a complete unrestricted Q12 solution or independent review of its existing complete candidate.

## Theorems L and M

Fix positive odd j and positive integer d, in the central setting m=cp+j=2r, with c odd and d_x<=c. For sufficiently large primes p uniformly in c, use the rational relation space L0 of H/I and the exact pole identity (J.1) for every strict integral direction q in L0. Indexed extras have mass n=j+d, disjoint from the deficit support.

**Theorem L (three simple deficits).** Suppose d=3, with three distinct deficit labels each of multiplicity one. For every strict integral rectifying direction, put g=2^h, the largest power of two dividing all pairwise deficit-coordinate differences. Then at least TWO indexed extra occurrences have coordinates outside the common deficit congruence class modulo g. In particular g>=2. This holds for every fixed positive odd j, not only j=1. The proof is an unconditional Laurent identity obstruction, so no search bound on the integer coordinates is needed.

**Theorem M (affine-simplex obstruction).** Regard coordinate functionals v_y:q↦q_y as rational points in L0*. If deficit labels x,y can simultaneously be strict opposite extrema in some real direction in L0, at least d_x+d_y-1 indexed extra occurrences satisfy the exact functional relation

    v_e = (1-k) v_x + k v_y,    k an integer outside {0,1}.

Thus each such pair imposes bounded integral affine relations on actual labels in F_p (with bounds depending only on j,d). If the s>=3 distinct deficit coordinate functionals are affinely independent, then necessarily

    j >= 2(s-2)d - s(s-1).                              (M)

For simple deficits (d=s), this becomes j>=s(s-3). In particular full affine rank is impossible at j=1 for every s>=4, and also at j=3 for every s>=4. At j=1,d=4 it excludes even three affinely independent poles with multiplicities (2,1,1). More generally it can force rank loss in the space of bounded label relations; it does not assert that every configuration is a simplex.

## 1. Parity reduction to one forced half-integral extra

In the simple three-pole case the normalized rational identity is

    sum_{i=1}^3 T^(j q_i) prod_e (1-T^(2(q_e-q_i)))
                         /prod_{l!=i}(1-T^(2(q_l-q_i))) = 0.       (1)

Translate coordinates by one deficit. All deficits are multiples of g, and both parity classes occur among their quotients by g by maximality of g. Let A be the sum of the two same-parity terms and D the singleton other-parity term, after deleting the possible exceptional extra factor. Let A',D' be the corresponding sums with each term additionally multiplied by T^(-2q_i). The field K=Q(T^(2g)) has monomial basis 1,T,...,T^(2g-1) for Q(T); its distinct exponent cosets are independent. If all extra coordinates are multiples of g, the two phase classes in (1) are distinct cosets, and the singleton cannot vanish. If precisely one indexed extra has coordinate e not divisible by g, (1) becomes

    A+D - T^(2e)(A'+D') = 0.

A,A' lie in one coset and D,D' in the opposite coset (offset g). D,D' are nonzero since all coordinates are distinct on the support. If 2e is not congruent to either 0 or g modulo 2g, the four cosets are distinct, impossible. The congruence 0 is excluded by g not dividing e. Hence 2e≡g modulo 2g, so g is even and the exceptional normalized coordinate e/g is half of an odd integer.

Translate by the singleton deficit and set X=T^g. The three deficit coordinates are now a,c,0, with a,c distinct nonzero odd integers, the exceptional extra is b/2 with b odd, and the remaining N=j+2 indexed extras k_l are integers distinct from 0,a,c. N is odd and >=3. Let x_i=X^(2a_i), where a_1=a, a_2=c, a_3=0, let H=X^b, and let P(Y)=prod_{l=1}^N(Y-X^(2k_l)). The regular part of pole i is

    E_i = X^(-j a_i) P(x_i) /prod_{l!=i}(x_i-x_l).

Indeed the factor of x_i from numerator and denominator is x_i^(2-N)=x_i^(-j). Equation (1) is sum_i E_i(1-H/x_i)=0. The sign of E_i under X↦-X is (-1)^(a_i); H changes sign, so separating the two parities gives

    E_1+E_2=H E_3/x_3,
    E_1/x_1+E_2/x_2=E_3/H.                              (2)

Solving this two-by-two system, cancelling the nonzero factors, yields

    X^(-j(a_1-a_3)) P(x_1)(x_3-x_2)
       = x_1 H^(-1) (x_2 x_3-H^2) P(x_3)/x_3,

and the same formula interchanging 1,2. Each side is a Laurent monomial times a product of differences of two even powers of X. None of the factors can vanish identically, since the original P(x_i) are nonzero. On writing each factor as a signed monomial times 1-X^(2l), with l a positive integer, equality forces identical multisets of these lengths: after normalization by the lowest exponent and its coefficient, the smallest nonconstant power identifies the multiplicity of the smallest l, which can be cancelled and the procedure repeated.

Consequently we obtain the distance multiset equalities

    {|a-k_l|}_l union {|c|} = {|k_l|}_l union {|c-b|},
    {|c-k_l|}_l union {|a|} = {|k_l|}_l union {|a-b|}.       (3)

Here union means multiset sum. This is stronger than a moment restriction; it is an exact consequence of the full rational identity.

## 2. A forced Laurent polynomial for the integer extras

Let S(t)=sum_l t^(k_l), a Laurent polynomial with nonnegative integral coefficients, total mass S(1)=N and coefficients zero at 0,a,c. Symmetrize (3) by replacing a distance l with t^l+t^(-l), and write A=t^a,C=t^c,B=t^b. This gives

    (A^(-1)-1) S(t) + (A-1) S(t^(-1))
        = C/B+B/C-C-1/C,
    (C^(-1)-1) S(t) + (C-1) S(t^(-1))
        = A/B+B/A-A-1/A.

The determinant is (A-1)(A-C)(C-1)/(AC), nonzero. Cramer's rule, cancelling A-C, gives

    S(t) = (B-1)(A^2 C + A C^2 - AC - B)
                   /[B(A-1)(C-1)].                       (4)

At t→1 (or t=exp(u) and u→0),

    N = b(2(a+c)-b)/(ac) >= 3.                            (5)

We prove that no such (4) can be a Laurent polynomial with nonnegative coefficients and zero coefficient at 0. All cases below are exact.

If a,c have common positive divisor h0=gcd(|a|,|c|), evaluating at a primitive h0-th root in (4) forces h0|b: otherwise both denominator factors vanish while the numerator is -(B-1)^2, nonzero. All exponents on the right are then multiples of h0, so invariance under t↦ζ_{h0}t forces the same for every nonzero exponent of S. Dividing a,c,b and all k_l by h0, we may assume gcd(|a|,|c|)=1. As a,c,b were odd, their quotients remain odd.

For positive integers u,v define R_{u,v}(z)=#{(i,l) in Z_{>=0}^2 : ui+vl=z}, zero for z<0. We abbreviate it to R when u,v are clear. The geometric series for 1/[(1-t^u)(1-t^v)] gives these coefficients even when multiplying a finite Laurent numerator. The elementary shift formula is

    R(z)-R(z-u) = 1 if z>=0 and v|z, otherwise 0,          (6)

obtained by removing one u-step from all pairs with i>=1.

### 2.1 Both nonzero deficits on the same side of zero

Reflect all coordinates if needed, so a,c>0. Equation (5) gives 0<b<2(a+c). Expanding the numerator of (4) and using R=R_{a,c}, its constant coefficient is

    [t^0]S = 1+R(b-a-c)-R(b-2a-c)-R(b-a-2c).

Every pair counted by R(b-2a-c) has second coordinate zero (target <c), and every pair counted by R(b-a-2c) has first coordinate zero (target <a). Adding one a-step to the first set and one c-step to the second gives disjoint injections into the pairs counted by R(b-a-c): their images lie respectively on the positive first and positive second axes. Therefore the coefficient is at least 1, contradiction.

### 2.2 Deficits on opposite sides

Relabel and reflect if necessary so a=-u<0<c=v and b>0, with u,v positive odd coprime. Equation (5) gives b>2(v-u), and

    N=b(b-2(v-u))/(uv).

Multiply numerator and denominator of (4) by -t^u to write

    S(t) = [-t^(v-u)-t^(2v)+t^v+t^(b+u)
              +t^(v-u-b)+t^(2v-b)-t^(v-b)-t^u]
                  /[(1-t^u)(1-t^v)].                       (7)

By (6) the constant coefficient is

    [t^0]S=I+R(b-2v)-R(u-v),                               (8)

where I is 1 if b+u-v>=0 and v divides b+u-v, otherwise 0.

If v=1, then I=R(u-1)=1, and b=1 is impossible because it gives N=(2u-1)/u<2. Hence b>=3 and (8) is at least 1.

Suppose v>1 (thus v>=3), so R(u-v)=0 by coprimality. Since (4) must be Laurent polynomial, its numerator must vanish at primitive u-th and v-th roots. At a primitive u-th root A=1 the numerator factors as (B-1)(C^2-B); at a primitive v-th root C=1 it factors as (B-1)(A^2-B). Thus

    b≡0 or 2v (mod u), and b≡0 or -2u (mod v).

For modulus 1 the condition is vacuous and the same classification applies. The Chinese remainder theorem yields one of the following four forms, with integer odd k since u,v,b are odd:

    (i) b=uv k,
    (ii) b=uv k-2u,
    (iii) b=uv k+2v,
    (iv) b=uv k+2(v-u).

In (i), k>=1, and uk>=3: if u=k=1 then b=v violates b>2(v-1). Thus b-2v=v(uk-2) is representable. In (iii), k>=1: the only possible negative odd k with uk+2>0 is u=1,k=-1, again b=v impossible. Thus b-2v=uv k is representable. In (iv), k>=1 from b>2(v-u), and b-2v=u(vk-2) is representable. Each yields R(b-2v)>=1, contradiction.

In (ii), k>=1. For k>=3 and u>=3 there is a representation

    b-2v=u(v(k-1)-2)+v(u-2),

and for u=1 the integer b-2v=v(k-2)-2>=1 is itself representable in u-steps. Hence only k=1 remains. The choice u=1 would give b=v-2<=2(v-1), impossible. So u>=3, b=u(v-2). Consider the coefficient at v-u in (7), not the constant:

    [t^(v-u)]S=-1+R(b)-R(b-u)+R(b-u-v)-R(v-2u).

All omitted terms have negative targets, using b>max(0,2(v-u)). Since v>=3 is odd and coprime to u, v does not divide b=u(v-2), so R(b)-R(b-u)=0 by (6). Also R(b-u-v)=R(uv-3u-v)=0: a representation would require its v-step count l≡-1 modulo u, hence l>=u-1 and v*l>=uv-v>uv-3u-v. Thus [t^(v-u)]S=-1-R(v-2u)<0. Contradiction.

This exhausts the possibilities. The exact parity reduction, multiset cancellation, and Laurent coefficient obstruction prove Theorem L. There is no assumption on a,c,b size and no bound on j except positivity and oddness.

## 3. From scalar congruence to exact affine constraints (Theorem M)

Use the homogeneous relation space L0 of H: the rows of its defining matrix have coordinate sum zero, hence the all-ones vector belongs to L0. No two coordinate functionals on L0 coincide for large p. For opposite exposed extrema x,y the inequalities q_x<q_z<q_y for all other deficit labels define a nonempty open cone. Choose a bounded open ball inside it with q_y-q_x bounded away from zero. On this ball the ratios (q_e-q_x)/(q_y-q_x), for the finitely many extra labels, are bounded.

Rational strict directions are dense and can be scaled to integral directions; the ratio is unchanged. For each such direction Theorem J requires at least d_x+d_y-1 indexed extras with an integer ratio. In the chosen ball only finitely many integers k are possible. For each e,k, the equation q_e=(1-k)q_x+k q_y defines either all of L0 or a proper linear hyperplane. Avoid the finite union of proper hyperplanes (and the coordinate collision hyperplanes) by choosing a rational point in the ball. The required multiplicity can then come only from the identities holding on all of L0. Since no extra coordinate coincides with a deficit coordinate, k≠0,1. This proves the claimed exact functional relations.

For fixed j,d the relation matrices have bounded integer entries and bounded size and therefore finitely many possibilities. One can choose a ball and bounds for every possible matrix and exposed pair, hence the integers k can be bounded independently of c,p. Each universal relation is a rational row-span relation of the defining matrix, so it remains valid on the original labels modulo p outside finitely many denominator primes. This is a bounded affine relation conclusion in F_p, not merely a real-space necessary condition.

Now assume the s deficit functionals are affinely independent. Since they all take value 1 on the all-ones vector, they are also linearly independent. Their evaluations can be specified freely by choosing q in L0. Thus every pair can be strict opposite extrema. The lines spanned by distinct pairs meet only at a shared deficit endpoint if any; otherwise they are disjoint, by affine independence. An extra lies at no deficit endpoint. Therefore the forced exterior occurrences on different lines are disjoint, and the total mass M of these integer-affine line extras obeys

    M >= sum_{x<y}(d_x+d_y-1) = (s-1)d - s(s-1)/2.       (9)

We sharpen the naive count M<=j+d using I's tropical leading-balance condition. Define for any real q in L0

    Phi_x(q)=j q_x + 2 sum_e e_e max(q_e-q_x,0)
                       - 2 sum_y d_y max(q_y-q_x,0).

For strict rational q the largest Phi cannot be attained at a unique deficit, by I. By continuity and density the same is true for every real q, including non-strict directions: a unique maximizer would persist on an open neighborhood.

Choose directions q^(i), i=1,...,s, whose deficit values are the i-th standard basis vector, and sum to the all-ones vector. This is possible by choosing the first s-1 arbitrarily with those values and setting the last to the difference from all-ones. Write lambda_{e,i}=q_e^(i); these rational coordinates satisfy sum_i lambda_{e,i}=1, even for extras outside the affine span of the deficits. For the direction q^(i), the deficit i has coordinate 1, all others have 0. All other deficits have the same Phi. The absence of a unique maximum implies Phi_i<=Phi_other. Substituting these two values gives

    sum_e e_e clamp(lambda_{e,i},0,1) >= j/2+d_i,

where clamp(z,0,1)=min(1,max(0,z)). Summing over i gives the lower bound s j/2+d. For each exterior line extra counted in M, lambda is the vector with entries 1-k,k on its pair and zero elsewhere, so its clamp sum is exactly 1. For any other extra, any s-tuple summing to one has clamp sum at most s-1: if all coordinates are nonnegative the sum is one, otherwise at most s-1 are positive and each contributes at most one. Since s>=3,

    s j/2+d <= M+(s-1)(j+d-M).

Rearranging and dividing by s-2 gives j>=2(M-d). Applying (9) yields (M). In particular for fixed j and d, a hypothetical high-cardinality deficit support cannot have unconstrained affine rank. For d=s this is twice the lower bound from the naive line-mass count.

## 4. Evidence and limits

The arguments in Sections 1–3 are analytic and do not rely on bounded tests. Supporting kernel-checked arithmetic lemmas in [ParitySimple85.lean](../sims/ParitySimple85.lean): five declarations, Lean 4.36.0-rc2, only propext and Quot.sound. Exact Laurent-polynomial diagnostics in [one_low_extra_agent85.py](../sims/one_low_extra_agent85.py) enumerate primitive odd (a,c,b) in a bounded integer box subject to the exact moment N>=3, test Laurent divisibility, nonnegativity and the forbidden deficit coefficients. A bounded run with a,c in [-120,120], b in [-360,360] found 8,298 moment-admissible triples, 6,156 Laurent polynomials, 5,600 with nonnegative coefficients, and none avoiding the deficit positions. The script is diagnostic, not the proof. In particular the unbounded CRT argument is necessary; the bounded data do not establish it.

Remaining: three simple deficits with at least two low extras in every strict rectification (j>=3); larger supports whose relation-space affine rank is constrained but not excluded. The all-j scalar classification and full Q12 remain subject to their separate outstanding arguments/reviews. No original count change, no claim of independent priority or end-to-end formalization.
