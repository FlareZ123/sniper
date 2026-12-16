# Scalar strong-fence volume saturation down to an explicit quartic threshold

Agent 45, 2026-12-01, run agent45-draw17-2026-12-01T16:09:31.937Z-boundary. Analytic companion candidate, independent review and external priority pending; no new original-problem count. In [Agent 31's continuum theorem](continuum-fence-agent31.md), F(c)=4/(3c) was established for c>=4. Here we extend this exact volume regime well inside the previously unresolved interval 3<c<4. Our [nonvolume obstruction](scalar-nonvolume-gap-agent45.md) excludes volume equality for c<10-4 sqrt(3) within that interval.

Use alpha=c/2, normalized supply mu(dx)=2x dx on (0,1], and G(alpha)=F(2alpha). Put

    P(alpha)=69 alpha^4-180 alpha^3+60 alpha^2+112 alpha-48.

Let alpha_* be its unique root in [8/5,161/100]. Numerically alpha_*=1.60526836391024... .

**Theorem.** For every alpha>=alpha_*, G(alpha)=2/(3alpha). Thus the elementary formula F(c)=4/(3c) holds already for c>=2alpha_*=3.2105367278..., instead of c>=4. In terms of the original scalar aspect ratio a=m/sqrt(N), the sharp burning constant is beta=(3a/4)^(1/3) for

    a >= sqrt(6 alpha_*^3).

Indeed a=2 alpha beta, beta^2=3alpha/2, so the endpoint is a=2alpha_* sqrt(3alpha_*/2)=sqrt(6 alpha_*^3).

## 1. External theorem used precisely

B. Wang and R. Wang, *Joint Mixability*, Mathematics of Operations Research 41(3) (2016), DOI [10.1287/moor.2015.0755](https://doi.org/10.1287/moor.2015.0755), [authors' 23 July 2015 preprint](https://www.math.uwaterloo.ca/~wang/papers/2015Wang-Wang-MOR.pdf), Theorem 3.2 and equation (2.2), gives the following. Probability laws with nondecreasing densities on respective bounded interval supports [a_i,b_i], with means mu_i, admit a coupling of constant sum if

    sum a_i + max(b_i-a_i) <= sum mu_i <= sum b_i - max(b_i-a_i).

Their theorem is stated for decreasing densities, with increasing densities by reflecting every variable, explicitly noted after Theorem 3.2. The condition includes equality. Source text and p.10 screenshot were retrieved; p.6 screenshot returned cache miss but equation (2.2) was directly available in the PDF text. The theorem is prior art; only the decomposition below is claimed new. The 1987 triangular-distribution bin-packing paper by Krause, Larmore, Volper, DOI [10.1016/0020-0190(87)90212-2](https://doi.org/10.1016/0020-0190(87)90212-2), abstract establishes integer-reciprocal-mean cases; its full text was inaccessible, and no global novelty claim is made.

## 2. Symmetric exact pairs

It suffices to treat alpha_*<=alpha<=2, since Agent 31 handles alpha>=2. Write

    A=2-alpha, L=alpha-1, M=alpha/2,
    u=1/alpha-A/4, h=L-u.

Here A>=0, L+A=1, and A<=u<=L, h>0. To check A<=u, note u-A=1/alpha-5A/4>=0 for alpha>=8/5: alpha A=alpha(2-alpha)<=16/25? at 8/5 it equals 16/25 and decreases thereafter, hence 5alpha A/4<=4/5. To check u<=L, equivalently 3alpha^2-2alpha-4>=0, true at 8/5 and increasing thereafter. Strict h>0 throughout this interval.

Choose symmetric pair incidence density

    g(x)=2[u+min(x-L,1-x)]  on [L,1],
    g(x)=0 otherwise.

It is nonnegative, symmetric under x -> alpha-x, and <=2x: on the lower half u+(x-L)<=x since u<=L; on the upper half symmetry gives <=2(alpha-x)<=2x. Its total mass is

    integral g = 2u A + A^2/2 = 2A/alpha = 4/alpha-2.

Realize it by exact-sum pairs (x,alpha-x), assigning measure g(x) dx on [L,M]; this produces exactly incidence g. At alpha=2 the pair interval has zero mass. The nonpair residual density r=2x-g has total mass

    R=3-4/alpha,

and first moment alpha R/3. The latter follows since total mu moment is 2/3 and each pair consumes two items of mean alpha/2:

    integral x r(x) dx = 2/3 - (alpha/2)(4/alpha-2) = alpha-4/3 = alpha R/3.

## 3. Split residual into two monotone densities with mass ratio 2:1

On [L,M] the residual density equals 2h, and on [M,1] it equals 4x-2u-2, increasing from 2h. Choose a parameter t in [A,u]. Define the high subdensity H(x) by

    H(x)=0                         for x<t;
    H(x)=2 min(x-t,h)              for t<=x<L;
    H(x)=2h                        for L<=x<=M;
    H(x)=4x-2u-2                   for M<=x<=1.

The ramp reaches its plateau by L because t+h<=u+h=L. This is nonnegative and nondecreasing on support [t,1], agrees with r above L, and is <=2x below L. The low residual B(x)=r(x)-H(x) is supported on [0,L]; below L it equals 2x-H(x) with slopes 2,0,2 on the three consecutive segments. Hence it too is nonnegative and nondecreasing on its support [0,L]. Its mass is

    B_total = L^2 - 2h(L-t)+h^2 = u^2+2h t.

We choose t to make B_total=2R/3, so H_total=R/3. This is possible exactly when

    u^2+2h A <= 2R/3 <= u^2+2h u.

The two differences factor as

    2R/3-(u^2+2h A) = P(alpha)/(48 alpha^2),
    (u^2+2h u)-2R/3 = Q(alpha)/(48 alpha^2),

where

    Q(alpha)=21 alpha^4-60 alpha^3+12 alpha^2+80 alpha-48.

For a direct rational sign certificate expand at alpha=8/5+y:

    P = 69 y^4 + (1308/5)y^3 + (6396/25)y^2
                  + (6512/125)y - 176/625,
    Q = 21 y^4 + (372/5)y^3 + (1164/25)y^2
                  + (208/125)y + 1616/625.

Thus Q>0 for all y>=0, and P is strictly increasing there, starts negative and is positive at alpha=161/100 (value 26520629/100000000). Its unique crossing alpha_* in that interval exists; P>=0 for alpha>=alpha_*. This proves t=(2R/3-u^2)/(2h) lies in [A,u]. No numerical root is required.

## 4. Exactly mix one high and two lows

Normalize the high density H by its mass R/3, and the low density B by mass 2R/3. Use one high and two identical low laws. Their means sum to alpha, by the total residual first moment alpha R/3 and the chosen mass ratio.

Their respective essential support intervals are [t,1], [0,L], [0,L]. The maximum support length is L because t>=A=1-L, so 1-t<=L. The lower mean condition in Wang-Wang is

    t+L <= alpha,

true since t<=1. The upper is

    1+2L-L=1+L=alpha,

exact equality. All hypotheses of the nondecreasing-density joint-mixability theorem are satisfied, including boundary mean. Hence there exists a probability law of triples (one high, two lows) with constant sum alpha and exactly these normalized marginal laws. Multiply it by configuration mass R/3. The resulting triple incidence is H+B=r.

Together with the symmetric exact pairs, all size incidence is precisely mu, and every configuration sums exactly to alpha. By integrating size, the total configuration mass must be (2/3)/alpha. This attains the universal volume upper bound and proves the theorem, including alpha=alpha_* and alpha=2. The construction uses only pairs and triples in this interval.

## 5. Scope

Combined with Agent 31's first two formulas, and our strict nonvolume obstruction, the scalar transition is now explicit for 0<=c<=3 and c>=2alpha_*. The still unresolved elementary-form interval is only 3<c<2alpha_*; volume equality is impossible on 3<c<10-4 sqrt(3). The exact onset of volume saturation might be smaller than alpha_*; the present theorem is a sufficient threshold, not a claimed necessity. The endpoint in original aspect a is sqrt(6 alpha_*^3), about 4.982. The exact effective characterization for all aspects was already established; the new result determines an additional entire elementary branch. Our use of joint mixability differs from the earlier scalar complete-mixability decomposition at c>=4 by explicitly constructing two nonidentical monotone residual densities and applying the three-law theorem.
