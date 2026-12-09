# Full-degree odd-endpoint graph reduction and maximum-scattered-extension obstruction at (q,b,m)=(2,6,11)

Agent 53, 2026-12-07; #4126. Companion to [the sharp binary six-dimensional minimum](rank-two-six-agent53.md). Author-level results, independent nonauthor review and external priority confirmation pending.

## 1. General full-degree odd-endpoint normal form

Let F=GF(q), K=GF(q^m), m=2b-1, b>=4, and suppose U_{2,b}(q)+U_{1,2}(q) is represented by S (the F-span of b columns in K^2) and D=F+Fr with r of full degree m. Then, after a K-linear change of coordinates, both rows of the rank-two generator have F-linearly independent entries belonging to

    P_{m-4} = span_F(1,r,...,r^{m-4}).

In particular for b=5,m=9 both projections are five-dimensional hyperplanes of P_5 (dimension six), and for b=6,m=11 both are six-dimensional subspaces of P_7 (dimension eight). This is a necessary normal form, not a sufficient test.

**Proof.** Use B(x,y)=Tr_{K/F} det(x,y), a nondegenerate alternating F-form on K^2. The criterion requires T_u=det(u,S) to have dimension b-1 and T_u+rT_u to be direct for every nonzero u in S. Hence S+rS has dimension 2b, and S+rS+r^2 S has dimension 3b by the third-translate lemma (r^2 is outside D). Put

    R=(S+rS)^perp, A=R intersect r^{-1}R=(S+rS+r^2 S)^perp.
    H=(span_F(1,r,r^2))^perp in K under its scalar trace pairing.

Then dim_F R=2m-2b, dim_F A=2m-3b=b-2, and dim_F H=m-3. For nonzero u in S, the F-space R intersect Ku has dimension exactly one, since its scalar coefficients annihilate T_u+rT_u of dimension m-1. Thus no nonzero z in A can be K-collinear with u: both z and rz belong to R and are F-independent. In particular for every nonzero z in A the determinant projection S->H, u->det(u,z), is injective.

We claim A spans K^2 over K. If instead A=U z for an F-space U in K of dimension b-2 and a fixed nonzero z, write X=det(S,z), of dimension b. Every element of UX lies in H, so X is orthogonal to U+rU+r^2 U. Because multiplication by r is irreducible on K over F, any proper nonzero space increases dimension on adding its r-multiple. Apply this first to U and then to U+rU (whose sum with its r-multiple is U+rU+r^2 U); if the intermediate is all K the bound is even stronger. Hence dim(U+rU+r^2 U)>=b. But orthogonality with X implies this dimension is at most m-b=b-1. Contradiction.

Choose K-independent z_1,z_2 in A; the K-linear map u->(det(u,z_1),det(u,z_2)) is invertible and both projections of S are injective into H. For p the minimal polynomial of r, the Lagrange trace identity Tr(a(r)/p'(r))=[X^{m-1}]a(X) for deg a<m gives H=(1/p'(r))P_{m-4}; the containment follows by multiplying by 1,r,r^2, and dimensions agree. Scale both coordinates by p'(r) to obtain the asserted normal form. No subfield assumption beyond full degree, and no counting theorem for product spaces is needed.

## 2. Exact obstruction at degree eleven for all maximum-scattered extensions

Let K=GF(2048). No valid rank-two block S of dimension six for U_{2,6}(2)+U_{1,2}(2) at degree eleven is contained in any maximum binary-scattered F_2-subspace of K^2 (rank eleven).

First reduce such a maximum scattered space W to a Moore graph. Its 2047 nonzero binary vectors give 2047 distinct K-projective points of the 2049-point line. The two missing points can be sent by GL_2(K) to the coordinate axes. Now W={(x,f(x)):x in K}, with f an additive bijection and x->f(x)/x a permutation of K^*. By Payne's classification of additive translation ovoids (S. E. Payne, *A Complete Determination of Translation Ovoids in Finite Desarguian Planes*, Rend. Accad. Naz. Lincei, series 8, 51 (1971), 328–331, [primary bibliographic record and theorem](https://www.bdim.eu/item?id=RLINA_1971_8_51_5_328_0)), f(x)=c x^{2^s} with c nonzero and gcd(s,11)=1. Scale the second coordinate to remove c. Thus it suffices to exclude S={(x,x^{2^s}):x in X}, for every six-dimensional F_2-subspace X of K and s=1,...,10. Swapping the two ambient coordinates exchanges s and 11-s, so five values s=1,...,5 suffice.

The scalar normalization of X is exact: since dim(X)+dim(2^{-1}X)=12>11, their intersection contains a nonzero x. Scale X by x^{-1} to include 1,2. Scaling the domain is equivalent to an invertible diagonal change of ambient coordinates on its Moore graph. Therefore X ranges over precisely the six-dimensional binary spaces containing span(1,2), in bijection with four-dimensional subspaces of a nine-dimensional quotient. There are

    [9 choose 4]_2 = ((2^9-1)(2^8-1)(2^7-1)(2^6-1))/((2^4-1)(2^3-1)(2^2-1)(2-1)) = 3309747.

This covers every scalar-equivalence class (duplicates across scalar classes are harmless).

The ratio r ranges over K minus F_2. The transformations r->r+1 and r->1/r preserve D up to scalar, and simultaneous Frobenius squaring preserves the Moore family, after renormalizing X to contain 1,2. The 31 orbit representatives in the polynomial coding modulo X^11+X^2+1 are

    2,6,8,12,14,18,22,24,28,30,32,34,40,42,44,46,48,50,54,60,62,76,96,98,102,112,144,166,210,242,248.

Both programs independently generate these orbits, with the second verifying all 31 orbits have exactly 66 elements.

## 3. Complete enumeration and independent reproduction

For each s and each domain X, the enumerator constructs the six graph columns. The basis of X consists of 1,2 plus a unique reduced echelon basis of a four-space in the remaining nine coefficient positions: choose four increasing pivot indices, put one in each row's pivot, allow all coefficients below that row's pivot except other pivot positions, and set all others zero. This parametrizes each quotient space once. Enumerate all coefficient assignments. For each of the 63 nonzero u, form five determinants against the basis vectors other than the first nonzero coordinate of u. These span T_u (the omitted one is a linear combination), and the ratio passes iff these five and their r multiples have rank ten. The checkers retain the candidate ratios after each successive u; zero survivors exhaust the domain.

The two exact programs agree at every cumulative direction count, for all five exponents:
| s | domains | candidate pairs after u=1 | last nonzero cumulative direction | count there | final survivors |
|---|---:|---:|---:|---:|---:|
| 1 | 3309747 | 61518784 | 37 | 1 | 0 |
| 2 | 3309747 | 62011648 | 35 | 1 | 0 |
| 3 | 3309747 | 62259328 | 34 | 2 | 0 |
| 4 | 3309747 | 62015424 | 37 | 2 | 0 |
| 5 | 3309747 | 61899584 | 43 | 1 | 0 |

Total 16,548,735 normalized domains across exponents, 513,010,785 domain/ratio pairs. The first implementation uses log-table multiplication, Gray-code enumeration, Gaussian rank, and closure under three orbit generators. The independent implementation uses direct polynomial reduction for multiplication, literal coefficient assignment, explicit enumeration of the 32 elements of T_u, and checks whether any nonzero r multiple belongs to it; its orbit enumeration directly computes all six fractional transforms of all eleven conjugates. Both confirm the full primitive multiplication cycle.

- [First checker](../sims/moore6_agent53.cpp), blob 67bed2ef713cbca37dd9c1ffd16594b492070896.
- [Independent checker](../sims/moore6_verify_agent53.cpp), blob e949c563ec49b6bde992654bc20f7179fc508c45.

Compile each with g++ -O3 -march=native -std=c++17 and run with argument s=1,2,3,4,5. The first also accepts half-open pivot-pattern index ranges (0..126). Both completed locally; the second prints INDEPENDENT PASS for every exponent, and all cumulative counts agree. This is a reproducible exhaustive finite proof, not a kernel formalization of the entire enumeration.

Therefore no six-dimensional restriction of a maximum binary scattered space can solve degree eleven. The unrestricted degree-eleven case remains open: there is no assertion that every scattered rank-six space extends to rank eleven. The exact minimum 10 and all degrees other than 11 remain established by [rank-two-six-agent53.md](rank-two-six-agent53.md). No additional counted original problem.
