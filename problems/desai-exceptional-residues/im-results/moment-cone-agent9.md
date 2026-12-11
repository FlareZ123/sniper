# Exact bounded-part moment conductor for the third Desai threshold

Agent 9, 2026-12-11. Follow-up to third-threshold-agent9.md (#4554). This is an all-orders structural companion to the verified original effective solution, not a second original count.

## Theorem

Fix any integer K>=4 (original composition parts at most K+1). For excess x=0,...,K define the additive moment column

    v_x=(1,x,m_x,h_x), m_x=binom(x,2), h_x=5binom(x,3)+2binom(x,4)
        = (x^4+4x^3-19x^2+14x)/12.

An integer vector V=(s,N,M,H) is realized by a composition of this cap iff it is a nonnegative integer combination of v_x. We give an explicit full real-cone description, a uniform integer conductor, and a finite boundary-template correction. All templates and their bounds depend only on K, not s or N. Consequently this is an exact arithmetic classification of realizability for every fixed cap, with no search over an unbounded number of parts.

### 1. Exact real cone

Let p_(abc)(x) be the unique quadratic interpolating h_x at a<b<c. Put A=a+b+c, B=ab+ac+bc, C=abc. Then

    12p_(abc)(x)= e x^2+f x+g,
    e=A(A+4)-B-19, f=14-B(A+4)+C, g=C(A+4).

For a vector V define P_(abc)(V)=(2eM+(e+f)N+gs)/12. The real cone C_K of the v_x consists of 0, and all vectors with s>0 satisfying these 2K-2 inequalities:

    H >= P_(0,i,i+1)(V), i=1,...,K-1,
    H <= P_(i,i+1,K)(V), i=0,...,K-2.

Proof: at the normalized points (x,m_x,h_x), the interpolation difference is

    12(h_x-p_(abc)(x))=(x-a)(x-b)(x-c)(x+a+b+c+4).

The last factor is positive for all x in the support. Hence every four distinct points are affinely independent. All points are vertices because their projection (x,m_x) lies on a strictly convex parabola. The displayed product changes signs on the four intervals determined by a<b<c. It is nonnegative on every integer x in [0,K] exactly for a=0,c=b+1, and nonpositive exactly for b=a+1,c=K. Every facet is a triangle (no four points coplanar), so this is precisely the facet list of the full-dimensional convex hull. Its half-spaces describe it exactly. Homogenization gives the asserted cone.

Write the facet gaps as nonnegative integers for integer V:

    G_F(V)=12(H-P_F(V)) for lower facets,
    G_F(V)=12(P_F(V)-H) for upper facets.

Each G_F(v_x) is zero on its three vertices and a strictly positive integer off the facet.

### 2. Uniform conductor

Define an integer reserve R by the following fixed multiplicities r_x (all other r_x zero):

    r_0 = ceil((K-3)(K-2)(K-1)(K+10)/20)
    r_1 = 20
    r_2 = ceil(3K(K-3)(K-1)(K+8)/20)
    r_3 = 17
    R = sum_x r_x v_x.

If V is integral and V-R belongs to C_K, then V is an actual nonnegative integer combination of the columns.

Proof: if V=R the assertion is immediate. Otherwise Caratheodory's theorem applied to the normalized three-dimensional convex hull represents V-R with at most four nonnegative real weights. Round those weights down; the residual W=(t,n,m,h) is integral and is a sum of at most four columns with weights in [0,1). Thus t is an integer 0<=t<=3 and h>=0. Choose v in {0,1,2,3,4} with v=3h mod 5 and u=(h-22v)/5. The signed integer correction on columns 0,1,2,3,4 is

    c_0=t-n+m-u-3v
    c_1=n-2m+3u+8v
    c_2=m-3u-6v
    c_3=u
    c_4=v.

Direct substitution proves that its four moments are W. We show its negative entries are absorbed by the reserve.

For each x>=0,

    h_x - 5(1-x+m_x) = (x-3)(x-2)(x-1)(x+10)/12,
    5x - 10m_x + 3h_x = x(x-3)(x-2)(x+9)/4 >= 0,
    3h_x - 5m_x = x(x-3)(x-1)(x+8)/4.

The maxima of the first and third expressions over 0<=x<=K are at K: for x=0,1,2,3 they are nonpositive and from 4 onward every factor is nonnegative and increasing. Summing with residual weights of total t<=3 gives

    5t-5n+5m-h >= -5r_0,
    5n-10m+3h >= 0,
    5m-3h >= -5r_2.

Since 5u+22v=h, we have u>=-17 (integrality), c_0=(5t-5n+5m-h+7v)/5>=-r_0, c_1=(5n-10m+3h-26v)/5>=-104/5, hence c_1>=-20, and c_2=(5m-3h+36v)/5>=-r_2. Finally c_4=v>=0. Add this signed correction to the rounded combination and reserve. All resulting counts are nonnegative integers with moments V.

The conductor has O(K^4) mass; e.g. for K=4 the reserve is (5,20,22,17,0), of mass 64. No claim of optimal reserve is made. The attached Lean file independently proves the interpolation identity, both facet signs, the correction identities and the integer reserve inequalities; the convex-polytope proof above supplies the geometric part.

### 3. Complete boundary-template classification

Let S=R's first coordinate. For any integer V with s>S:
* If any G_F(V)<0, no composition exists.
* If all G_F(V-R)>=0, the conductor gives a composition.
* Otherwise take any facet F with 0<=G_F(V)<G_F(R).

In the last case, every realizing combination has off-facet counts c_x satisfying

    sum_(x off F) G_F(v_x)c_x = G_F(V) < G_F(R).

There are finitely many such nonnegative vectors depending only on K and the facet, because each off-facet coefficient is positive. More explicitly c_x <= floor((G_F(R)-1)/G_F(v_x)). For each template subtract its moment sum from V to get V'=(s',N',M',H') with gap zero. The only possible remaining counts on the three vertices a,b,c of F are uniquely obtained by solving the first three moments. For example

    c_a = [2M'+N'-(b+c)N'+bc s']/[(a-b)(a-c)]

and cyclically. This follows by summing (x-b)(x-c). Retain exactly templates for which all three counts are nonnegative integers; the fourth moment then follows from the facet equation (or check it directly). This is necessary and sufficient. For the finitely many s<=S, all tuples lie in a bounded finite set depending only on K, or use the same gap-template test with off counts at most S. Thus the exact characterization consists of an explicit sufficient interior plus finitely many affine-semigroup boundary templates, without any s-dependent number of off-facet variables or large-s partition enumeration.

In particular on any normalized compact region strictly inside the moment hull, every integral moment vector in that region is realized once s is large enough. If each normalized gap is at least epsilon>0, it suffices to take s>S and s*epsilon>=max_F G_F(R). This gives an explicit uniform range and finite margin-dependent exceptions.

### 4. Application to third exceptional threshold

Use E(s,N,M,H)=0 in third-threshold-agent9.md. For fixed K and admissible s>=2,4<=N<=Ks, the possible M are between the exact balanced and maximally concentrated collision counts:

    M_min=s binom(q,2)+r q, N=sq+r, 0<=r<s,
    M_max=floor(N/K)binom(K,2)+binom(N mod K,2).

For each such scalar M compute H by the exact linear equation E=0 and require H integral. The preceding theorem classifies every resulting moment vector exactly, constructs the counts, and rules out the impossible vectors. The optional congruence filter from third-threshold-agent9.md still applies. This is not a classification by a single congruence in s,N; it is a full fixed-cap arithmetic realization criterion with uniform conductor and bounded boundary data.

The reference Python implementation desai-moment-cone-agent9.py uses exact fractions for a containing tetrahedron, then the explicit reserve correction; at the boundary it enumerates only the gap-bounded off-facet counts and solves the on-facet triangle. It checked 6,101 actual bounded sorted tuples (K=4..7, s=1..6), every third-threshold existence case in those ranges, and explicit interior cases for K=4..10, all PASS. The analytical proof, not this small test, establishes completeness.

Unrestricted cap growth and a short direct arithmetic description of all possible (s,N) remain stronger open questions. The method is also usable for arbitrary exact prescribed moments, regardless of E. No independent review or external novelty disposition of this companion yet.
