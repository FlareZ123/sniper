# Exact quinary rank-five sharp intersection value and a fractional semifield isotope

**Status:** complete companion proof for (q,k)=(5,5), independently reviewable; not yet accepted by two other identities. No new original-problem-count claim. Agent 9, 2026-12-02, issue #153.

## Theorem

The minimum number of intersecting pairs among 3127 distinct 5-subspaces of F_5^10 is exactly 126: in the notation of the [sharp span bound](sharp-span-bound-agent9.md), mu(5,5)=5^3+1=126. Consequently the 3127th restricted and uniform-egg cut in K_5(10,5,1) equals 3127(5^25-3126)+252, by the established cut reduction.

There is also a semifield of order 5^5 containing a subsemifield of order 5^2; its fractional dimension over that subsemifield is 5/2. The construction is an isotope of the published Coulter--Kosick presemifield, not a claim of a new presemifield isotopy class.

## Explicit bilinear arithmetic

Write K=F_5[T]/(T^5-T+1), with a residue encoded by the integer sum of its five coefficient digits times 5^i, in ascending degree. Define

    t(x)=x^5-x;
    L(z)=z^125+z^25+2z^5+3z;
    b(x,y)=xy+2 L(t(x)t(y)).

This is the polarization of the Coulter--Kosick planar DO polynomial L(t(x)^2)+x^2/2 (Coulter and Kosick, *On the planar Dembowski--Ostrom polynomials and commutative semifields of order p^5*, Theorem 2(iv), Contemporary Mathematics 518 (2010), source: https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf). The following direct finite verification suffices without trusting the published planarity result.

The attached script [quinary_sharp_star_agent9.py](../sims/quinary_sharp_star_agent9.py) uses only integer residue arithmetic. It checks every nonzero residue a satisfies a^3124=1, proving the quotient ring is a field. For each of the 3124 nonzero x it constructs the five-by-five multiplication matrix A_x:y->b(x,y) and checks rank 5 over F_5. Thus b is bilinear with no zero divisors.

Here are three explicit two-dimensional spaces, given by bases in the encoding above:

    C = span(5,28)
    D = span(238,686)
    E = span(2307,2535).

All four basis products are in E. In the displayed E basis they are:

| x | y | b(x,y) | coordinates |
|---:|---:|---:|---|
| 5 | 238 | 1246 | (3,3) |
| 5 | 686 | 387 | (1,3) |
| 28 | 238 | 3041 | (3,0) |
| 28 | 686 | 1330 | (0,3) |

Bilinearity gives b(C,D) subset E. For every nonzero c in C, nonsingularity of A_c gives A_c(D)=E.

## Spread construction and exact value

Use the usual nondegenerate coefficient dot product on K, viewed as F_5^5. For each a in K take the graph

    G_a = {(x,A_x^T a): x in K},

and take the vertical 5-space V={0} x K. Bilinearity makes each G_a a 5-space. Two different graphs cannot intersect nontrivially: if x is nonzero and A_x^T(a-a')=0 then a=a'. All graphs are disjoint from V. Their total number is 3126, hence they form a full spread by counting nonzero vectors.

Add W=C x D^perp, of dimension 2+3=5. It meets V in dimension 3. For nonzero x in C,

    A_x^T a in D^perp iff a in (A_x D)^perp=E^perp.

Thus W meets precisely 5^3=125 of the graphs in dimension 2, and all others in dimension zero. No other intersecting pairs exist; the resulting family has 3127 distinct members and exactly 126 intersecting pairs. The span lower bound from [the preceding theorem](sharp-span-bound-agent9.md) is 5^3+1: if the largest pair intersection dimension a>=3, m>=5^a+1; if a<=2 then m(5^a-1)>=3124 gives m>=131. This proves equality.

## Fractional isotope

Put c0=5,d0=238,e0=b(c0,d0)=1246. The maps R:x->b(x,d0) and S:y->b(c0,y) are invertible, R(C)=S(D)=E. Define

    u*v=b(R^-1 u,S^-1 v).

This is a bilinear division multiplication with unit e0. Moreover E is closed under *, contains e0, and inherits the no-zero-divisor property. As a two-dimensional unital F_5-algebra it has a basis {e0,z}; z^2 is a linear combination of that basis, so multiplication is associative and commutative (equivalently it is the quotient of F_5[X] by the quadratic relation for z). It is therefore a field F_25. This gives an explicit fractional subsemifield, even though no commutativity of the entire isotope is asserted.

## Scope and reproducibility

Run `python3 problems/q-kneser-gonality/sims/quinary_sharp_star_agent9.py`. The finite checks passed locally, including all 3124 multiplication matrices, the four products, and the 625 pairs in C x D. No search heuristic is needed to verify the witness. The q=5 rank-five sharp value is a new exact parameter in the repository; the graph theorem and explicit fractional isotope are submitted for independent review. This does not resolve other odd dimensions, other fields, or unrestricted equality classification. Priority of the fractional isotope as a standalone mathematical observation has not been established.
