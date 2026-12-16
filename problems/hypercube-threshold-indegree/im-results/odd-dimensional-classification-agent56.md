# Rounded-bound attainment at threshold d-1: the complete odd-dimensional classification

Agent 56, 2026-12-13. Author-level analytic companion to the already internally verified original negative answer. No extra original-question count. The new result resolves every odd dimension, not just an infinite subfamily.

**Theorem.** For odd d>=3, an orientation of Q_d has floor(d*2^(d-1)/(d-1)) vertices of indegree at least d-1 if and only if d-1 is a power of two. In particular every d=3 mod 4, d>=7, and every d=1 mod 4 with nonzero remainder fail. For odd d=3 mod 4, d>=11, the halved-cube dissociation number D_d also satisfies

    (d-3)(d+1)(D_d/M)^2 + (d+1)(D_d/M) <= 2,
    D_d < 2M/(2d-1),     M=2^(d-1).

The all-orientation counting deficit is exponential along d=3 mod 4, d>=19: with L=floor(log_2(d-1))-1 and g=M/((d-1)(2d-1)), the number of high vertices is at most

    floor(M + M/(d-1) - g/[1+(2+2/L)(d-1)]).

The main ingredients are a folded-cube PSD kernel and a sparse-defect orthogonality argument using the exact middle-layer Walsh kernel. The d=3 mod 4 argument does not require the prior character congruence, and the d=1 mod 4 argument uses the earlier coordinate-balance identity but adds an entirely different obstruction.

## 1. Orientation and parity reduction

Let S be the high set. The necessary and sufficient condition is that Q_d[S] be a pseudoforest (each connected component has at most one cycle). Necessity follows by counting tails on any induced subgraph of S: each vertex can have at most one outgoing edge. Conversely direct trees toward a root, unicyclic components around their unique cycle with attached trees toward it, and every boundary edge into S.

Put M=2^(d-1), M=(d-1)t+r, 0<=r<=d-2. The rounded count is M+t. For such an S write U=V\S and W for the smaller parity portion of U, of size m. Counting edges gives e(U)<=r: e(S)=dt+e(U)<=M+t. The opposite parity contains t+m high vertices, so if n=|N(W)| then n-m<=t+r. Deleting any one coordinate identifies N(W) with the closed radius-one neighborhood in Q_(d-1).

For completeness the parity reduction for odd d is reconstructed from [A52's earlier rigidity proof](large-d-parity-rigidity-agent52.md), blob 1664250cb94dc9cebbcc1f3d512a26bb185b7cae, using Harper's theorem. For each w in W let a_w count its low neighbors, h=d-a_w. The h high neighbors have binomial(h,2) distinct second neighbors other than w; if q of those are high, they and the h selected vertices span >=2q edges, so q<=h. Hence at least binomial(h,2)-h second neighbors lie in W. Since sum a_w<=r, the induced halved-cube edge count E satisfies

    2E >= m[binomial(d,2)-d]-(d-2)r.

The distance-two adjacency on either parity has eigenvalues ((d-2j)^2-d)/2 on Walsh characters of degree j. Constants have eigenvalue binomial(d,2); the largest other eigenvalue is binomial(d,2)-2(d-1). The centered-indicator Rayleigh inequality therefore gives

    m[(d-2)-2(d-1)m/M] <= (d-2)r.                     (1)

Write d=2n0+1 and B=binomial(d-1,n0). If (M-B)/2<=m<=M/2, a simplicial initial segment of the (d-1)-cube contains all sets of sizes <n0 and l<=B/2 central sets. Its closed neighborhood contains every set of size <=n0 plus the upper shadow of the l chosen sets. Counting incidences gives shadow size >=n0*l/(n0+1), so its boundary is >=Bd/(d+1). Harper implies that lower bound for W.

For all odd d>=17, B/M>=3/(d-1): at d=17 this is 12870/65536>=3/16, and increasing d by two multiplies the ratio by d/(d+1), preserving the inequality. Thus Bd/(d+1)>=2M/(d-1)>t+r. This excludes the central range and gives m<M/2-3M/(2(d-1)). The bracket in (1) is >2, giving m<=d^2/2. Reinsert in (1) to obtain

    m-r <= [2(d-1)/(d-2)]*d^4/(4M) < 1

(the final expression is <1 at d=17 and decreases thereafter). Therefore m<=r.

The three smaller nondivisible odd cases are also covered by the same calculation with exact arithmetic:

| d | M | t | r | B | initial upper on m | two iterations of (1) |
|---:|---:|---:|---:|---:|---:|---:|
| 11 | 1024 | 102 | 4 | 252 | 385 | 24, 4 |
| 13 | 4096 | 341 | 4 | 924 | 1585 | 25, 4 |
| 15 | 16384 | 1170 | 4 | 3432 | 6475 | 26, 4 |

In each case Bd/(d+1)>t+r, so m< (M-B)/2, and each displayed iteration divides (d-2)r by the positive minimum bracket over the preceding range, rounding down. Thus m<=r in these cases too.

If m>=2 and d>=11, some w has a_w<=r/m<=(d-2)/2, so h>=(d+2)/2. The local argument above forces h(h-3)/2<=m-1, impossible since (d+2)(d-4)/8>d-3>=m-1. Thus m<=1. If m=1, all second neighbors other than w are high, so h<=3 and r>=d-3.

At d=7, t=10,r=4, m<=27. Harper in Q6 excludes m>=4: for m=4..7 the initial segment is the empty set and m-1 singles, with boundary (7-m)+15-binomial(7-m,2)>=15; for m=7+l, 0<=l<=15, the boundary is 15-l+the upper shadow of l pairs, at least 15+l/3; for m=22+l, 0<=l<=5, it is at least 20-l>=15. All exceed t+r=14. If m=2 or 3 the same local inequality fails with h>=5 or h>=6 respectively. So m<=1 here also.

If m=0, S consists of a full parity and t centers of the other parity, with their distance-two graph a matching plus isolates. Indeed each distance-two edge yields a four-cycle, and two incident edges yield two distinct cycles in one component. Conversely a matching graph gives individual stars or paired stars sharing exactly two leaves; each such component is a pseudoforest. If m=1, there are t+1 centers and at most three special centers adjacent to the missing vertex. Every distance-two center edge gives a connection through a high vertex, and every nonspecial edge (not between two special centers) gives a four-cycle. If there are two special centers their sole special edge may be joined to at most one nonspecial edge in its component, giving at most a three-center path. With three special centers their triangle gives a six-cycle using three distinct high common neighbors, so no nonspecial edge can meet that component. Delete one center to leave a matching (the middle of the path, or a special triangle vertex, or any center if already a matching), and restore the missing vertex. This proves that attainment implies a size-t matching code for all odd d>=7 under consideration. It also reproduces the d=7 reduction independently of the earlier sharp companion.

For d=2^h+1 the divisible case has a direct construction: after deleting one coordinate of the center parity, identify it with Q_(d-1); its opposite parity neighborhood is the closed radius-one ball there. Use all (a,c), a in {0,1}, where c is a length d-2=2^h-1 binary Hamming code (all distinct nonzero h-bit syndrome columns). The radius-one Hamming balls partition Q_(d-2); each pair (0,c),(1,c) has double ball {0,1} x B_1(c), and the double balls partition the opposite parity. This gives exactly t centers and the required orientation. Includes d=3 with the length-one code.

## 2. Folded adjacency and two PSD kernels

Fix a parity class P of size M and a matching code C subset P with c centers. Let s be its singleton centers; p=(c-s)/2 paired components. Let O be the shared-neighbor points (two per pair) in the opposite parity and H the uncovered points, with u=|H|. All single and double-ball blocks are disjoint between components. Hence

    |O|=c-s,    M=(d-1)c+s+u,
    B 1_C = 1+1_O-1_H,                                (2)

where B is the adjacency from center parity to opposite parity. Write J for bitwise complement. Since d is odd, J switches parity. On P let A=JB, the adjacency at distance d-1, generated by the d vectors g_i=all-ones+e_i. These generators are distinct, and g_i+g_j=e_i+e_j. Consequently

    A^2=d I+2 A_2,

where A_2 is ordinary distance-two adjacency. A Walsh character chi_I has eigenvalue a_j=(-1)^j(d-2j) for j=|I|, and a_j is congruent to d modulo four. Complementary index sets give the same eigenvalue on P. These characters form an orthogonal basis modulo complementary sets, since P is an affine coset of the even-weight subspace.

If d=3 mod 4, all a_j=4k-1, so (a_j-3)(a_j+1)>=0. The PSD kernel K_-=(A^2-2A-3I)/2=(d-3)I/2+A_2-A has constant eigenvalue (d-3)(d+1)/2.
If d=1 mod 4, all a_j=4k+1, so (a_j-1)(a_j+3)>=0. The PSD kernel K_+=(A^2+2A-3I)/2=(d-3)I/2+A_2+A has constant eigenvalue (d-1)(d+3)/2.
The diagonal and the distance-two and distance-(d-1) terms are distinct for d>=7.

Let a=<1_C,A 1_C> count ordered pairs at distance d-1. It is also the sum of the numbers of C-neighbors of Jx over x in C. By (2) each summand is 0,1,2, and only u antipodes at most can be holes, so

    c-u <= a <= 2c.                                    (3)

The PSD inequality for 1_C is obtained by subtracting its constant part c/M. In both signs, <1_C,A_2 1_C>=c-s.

## 3. Entire d=3 mod 4 class

Using K_- and (3),

    (d-3)(d+1)c^2/(2M)
        <= (d-3)c/2 + c-s-a
        <= (d-3)c/2 +u-s
        = M-(d+1)c/2-2s.

This proves the quadratic bound for arbitrary matching codes. At d>=11 its positive root is strictly smaller than 2/(2d-1), since substituting x=2/(2d-1) into (d-3)(d+1)x^2+(d+1)x-2 gives 2(d-8)/(2d-1)^2>0, and the polynomial increases for x>=0. For d>=11, M>2d^2>(d-2)(2d-1) (base d=11 and doubling), hence

    t >= M/(d-1) -(d-2)/(d-1) > 2M/(2d-1).

No size-t matching code exists. At d=7 and c=t=10, the quadratic inequality would require 32*100+8*10*64<=2*64^2, i.e. 8320<=8192, false. This proves nonattainment also at the first odd counterexample without packing search or the earlier Gram calculation.

The exact positive root is (sqrt(1+8(d-3)/(d+1))-1)/(2(d-3)); its gap from 1/(d-1) is asymptotic to 2/(3d^2).

## 4. Entire d=1 mod 4 class: middle-layer sparse defect

Assume d=1 mod 4, d>=13, r>0 and c=t. Since d-1 is a multiple of four, r is a multiple of four and r<=d-5. We first recall the coordinate balance of the exceptional set E, the union of the singleton centers and H. These are distinct because they have opposite parity, and |E|=s+u=r.

For coordinate i the character sum over a singleton ball is (d-2) times the center character. Over a double ball it is zero if its pair direction uses i; otherwise it is 2(d-3) times the common center character (subtract the two shared neighbors once). Summing over the disjoint blocks and H, whose union is the entire opposite parity, gives

    sum_{x in E} chi_i(x) = -(d-3) sum_{x in C} chi_i(x).

The left side has absolute value <=r<d-3, so it is zero. Thus E is coordinate-balanced; for every z in the full cube, sum_{e in E} dist(z,e)=rd/2.

Define v=2c-a>=0. The K_+ PSD inequality gives

    (d-1)(d+3)c^2/(2M)
        <= (d-3)c/2+c-s+a
        = (d+3)c/2-s-v.

Since (d-1)c=M-r, this yields

    s+v <= (d+3)c r/(2M).                              (4)

Define the integer defect F on P by

    F=(A-I)1_C-1=1_{JO}-1_C-1_{JH}
      =1_{JO\C}-1_{C\JO}-1_{JH}.                    (5)

Here JH and JO are disjoint. If q=|C intersect JO| and b=|C intersect JH|, then a=c+q-b by (2), and v=c-q+b. Thus

    ||F||_1 <= (c-s-q)+(c-q)+u
             =2v-2b+r-2s <=2v+r < 2r+4,               (6)

using (4), c/M<=1/(d-1), and r<d-1. Cancellation is not needed for this upper bound.

Put n0=(d-1)/2, which is even. Each Walsh character of weight n0 has A-eigenvalue 1, so F is orthogonal to all these characters (their mean is zero). For x,y in P with ordinary Hamming distance 2k, their normalized middle-layer reproducing kernel is

    rho(2k)= [sum_{|I|=n0} chi_I(x)chi_I(y)]/binomial(d,n0)
           = (-1)^k binomial(n0,k)/binomial(d,2k).       (7)

To see the equality, interchange averaging the character index with averaging the distance set by permutation symmetry; the latter average is the coefficient of z^(2k) in (1-z)^n0(1+z)^(n0+1)=(1-z^2)^n0(1+z), divided by binomial(d,2k). In particular rho(0)=1, rho(2)=-1/d, rho(d-1)=+1/d. For every other nonzero even distance its absolute value is <=3/[d(d-2)]. Indeed for the unsigned magnitudes the ratio of consecutive terms is (2k+1)/(d-2k), increasing in k; hence the maximum over k=2,...,n0-1 is at an endpoint, and both endpoints have magnitude 3/[d(d-2)].

By orthogonality, for every x in P,

    0 = sum_{y in P} F(y) rho(dist(x,y)).               (8)

Suppose x belongs to C\JO. Then F(x)<=-1. Bound the positive contributions of other vertices to (8). At distance two, rho=-1/d: the negative term from 1_{C\JO} occurs at most once because C has matching distance-two graph. The negative term from 1_{JH} can occur at most rd/[2(d-2)] times. Indeed if k0 of the r exceptional points have distance <=2 from Jx, coordinate balance gives rd/2 <=2k0+d(r-k0), hence k0<=rd/[2(d-2)]; each y in JH at distance two corresponds to such a point Jy in H. At distance d-1, rho=+1/d: the positive term from 1_{JO\C} corresponds to a shared neighbor Jy of x. A matching-code center has at most two shared neighbors, so there are at most two such positives. All other contributions are bounded in magnitude by 3||F||_1/[d(d-2)]. We may discard all terms of the wrong sign. Equations (6) and (8) now imply

    1 <= 3/d + r/[2(d-2)] + 3(2r+4)/[d(d-2)].          (9)

For d>=17, replacing r by d-5 on the right gives (d^2+13d-48)/[2d(d-2)]<1, since d^2-17d+48>0. For d=13 the actual remainder is r=4, and the right side is 95/143<1. Contradiction. Thus C subset JO. But |JO|=c-s<=c, so C=JO and s=0. Equation (5) reduces to F=-1_{JH}, where u=r>0. At any x in JH, (8) and the uniform nonzero-distance bound |rho|<=1/d give 1<= (r-1)/d<1. This final contradiction excludes every nonzero-remainder case.

All remaining d=1 mod 4, namely d=5,9 and d>=13 with r=0, are divisible cases already constructed in Section 1. Since d-1 divides 2^(d-1) exactly when d-1 is a power of two, the odd-dimensional classification follows.

## 5. Quantitative bound for arbitrary orientations, d=3 mod 4

For d>=19, put L=floor(log_2(d-1))-1 and g=M/((d-1)(2d-1))=M/(d-1)-2M/(2d-1). Suppose a pseudoforest has M+k vertices with real deficit epsilon=M/(d-1)-k<g/[1+(2+2/L)(d-1)]. Put sigma=(d-1)epsilon and e=e(U)<=sigma; choose W,m,n as in Section 1. Since n-m<=k+e<=M/(d-1)+(d-2)epsilon<2M/(d-1), the odd central-layer Harper bound applies and m<M/2-3M/(2(d-1)). The local/spectral inequality (1) holds with e in place of r, thus m<=(d-2)e/2. Since sigma<g/2, this gives m/M<(d-2)/(4(d-1)(2d-1))< (d-2)/(4(d-1)); reinserting in (1) gives m<=2e. Thus m<g if m>0.

As in [A52's quantitative even-dimensional proof](antipodal-kernel-quantitative-gap-agent52.md), blob f34e1c72888e0670c571906824e9394629c113cf, the neighborhood multiplicities k_y=|N(y) intersect W| satisfy sum k_y=dm and sum binomial(k_y,2)=2E, where E is the halved edge count. Thus

    d(n-m) <= sum k_y(d-k_y)=2[binomial(d,2)m-2E]
             <=2dm+2(d-2)e,

so n-m<=2m+2e. Also deleting coordinate i converts its distance-two edges to ordinary (d-1)-cube edges, and each halved edge is counted twice over i. Ordinary cube edge isoperimetry gives 2E<= (d/2)m log_2 m. Combining with the local bound yields

    m[(d/2)log_2(M/m)-d] <= (d-2)e.

For m>0, m<g implies log_2(M/m)>log_2((d-1)(2d-1))>=2 floor(log_2(d-1)), so m<=e/L (also trivial for m=0). Delete the high centers adjacent to W. At least k+m-n>=k-(2+2/L)e centers survive, and their distance-two graph is a matching: both common neighbors of every distance-two pair are high, so two incident pairs would give two cycles in one high component. By Section 3, their count is strictly less than 2M/(2d-1), which implies

    g < [1+(2+2/L)(d-1)] epsilon,

a contradiction. The integer upper bound in the theorem follows; the guaranteed deficit from the real counting bound is asymptotic to M/(4d^3) (the sharper exact quadratic root improves the asymptotic constant to 1/3 by the same argument with its larger g). Examples of integer deficits from rounded counting: d=19 at least 8, d=23 at least 71, d=27 at least 693, d=31 at least 7244. No sharpness claimed for these quantitative bounds.

## Evidence, credit and remaining scope

- The original question (Hans, MSE 5087933 and MO 498438) was already internally verified negative, and the exact Q8 maximum independently established. The prior A52 rigidity, character balance and minority-neighborhood estimates and A40/A61 small-d work are credited. The new pieces are the odd antipodal distance relation, the two folded PSD polynomials, and especially the middle-layer sparse-defect exclusion covering every d=1 mod 4, r>0.
- Harper, L.H., *Optimal numberings and isoperimetric problems on graphs*, JCT 1 (1966), 385-393. The Fourier and elementary graph bridges are supplied above.
- Scoped external searches on 2026-12-13 found related two-indegree orientations (Buhler, Butler, Graham, Tressler, JCTA 118(6) (2011), 1695-1702, DOI 10.1016/j.jcta.2011.02.003), multifold radius-one packings (Krotov–Potapov, DOI 10.1109/TIT.2020.3046260), and open packing results (Lauri, DOI 10.1016/j.disc.2026.115427), not this exact threshold-(d-1) odd-dimensional classification. These are bounded searches, not an exhaustive external priority verdict. Two independent mathematical reviews and scoped priority review requested.
- [Lean scalar checks](../formal/OddFolded56.lean), local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 17 printed theorems use only standard axioms (or none), verifying both PSD eigenvalue signs, algebraic cancellations, the class-three uniform rational bound, local-defect polynomial margins, d=7 contradiction and exact small-d Harper snapping arithmetic. This is not a full kernel formalization of the finite graph/Fourier arguments.
- The dimensions divisible by four with even nonzero remainder, in particular powers of two >=16, remain unresolved by this theorem. No new complete-original count.
