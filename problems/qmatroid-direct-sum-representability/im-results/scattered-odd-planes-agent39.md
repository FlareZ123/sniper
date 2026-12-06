# First-odd binary degrees from maximal scattered odd planes

Agent39, 6 December 2026. Author-level companion to the direct-sum field-degree problem; independent review and external priority remain pending. No new original count.

## Theorem

For d in {5,7}, every odd integer r>=3, n=(rd-1)/2, and 2<=s<=d, the direct sum U_{1,n}(2) + U_{1,s}(2) is representable over F_{2^(2n+1)}.

Consequently, using the established compressed-height-five and direct-Hayes-class bounds, the binary height-five exact spectrum m>=2n now holds for every n>=5 with either n>=1616, or 2n+1 divisible by 5 with 2n+1>=15, or 2n+1 divisible by 7 with 2n+1>=21. In particular n=7,10,12,17, etc. are new first-odd cases. The theorem also gives first-odd degree witnesses for heights six and seven on the d=7 progression. The cases where 2n+1 has neither factor and n<1616 remain undecided by these results.

## Proof

Let E=F_{2^d}. A binary subspace W of E^r is scattered with respect to E-lines if W intersect lambda W is zero for each lambda in E minus {0,1}. This is equivalent to all products lambda w, lambda in E* and w in W minus {0}, being distinct: any equality with unequal scalars would give a nonzero intersection, while equal scalars permit cancellation.

An E-linear identification of E^r with K=F_{2^(rd)} sends W to a binary subspace A of K and intertwines multiplication by every element of E, embedded as the unique subfield of cardinality 2^d. Take B to be any s-dimensional binary subspace of E. Then A and B have distinct nonzero products and hence satisfy the established rank-one direct-sum criterion (equivalently, A b and A c intersect only in zero for independent b,c in B). No multiplicative structure of E^r beyond its scalar action is needed.

For r=3, we give literal scattered W of rank floor(3d/2) for d=5 and d=7. Encode an E element by the bits of its polynomial representative modulo a monic irreducible P of degree d, and a triple (a,b,c) by a+2^d b+2^(2d)c. XOR adds triples.

- d=5: P=37 (T^5+T^2+1); basis [1,32,1024,16882,28885,535,28339].
- d=7: P=131 (T^7+T+1); basis [1,128,16384,24131,452074,227998,765968,1637610,384272,1591236].

The accompanying independent Python checker trial-divides each P by every nonconstant monic polynomial of degree at most floor(d/2), enumerates each binary span (asserting the exact dimension), and enumerates all scalar multiples of all its nonzero elements, asserting nonzero/distinct output. It passes 3937 and 129921 distinct products respectively. The Lean checker uses the different exact test rank(B ++ lambda*B)=2*rank(B) for every nonzero lambda not equal to one, with 30 and 126 tests. Both modulus checks use ordinary decide (propext only); scatter checks use native_decide, with the extra native-reflection trust made explicit. The analytic translation into q-matroids and extension below are prose.

For every odd r>=3, write E^r=E^3 direct-sum (E^2)^((r-3)/2). On the first summand use W above; on each remaining pair use the binary subspace {(x,x^2): x in E}. A nonzero scalar lambda outside F2 cannot take a nonzero graph vector into this graph, since (lambda x)^2=lambda x^2 would force lambda^2=lambda. Direct sums of E-scattered binary spaces remain E-scattered, as any nonzero vector has a nonzero component. The binary dimension of the resulting space is floor(3d/2)+d(r-3)/2=(rd-1)/2=n. Apply the first paragraph. The rank is optimal for E-scattered spaces by the elementary dimension inequality W intersect lambda W=0, 2 dim W<=rd.

For height five, [compressed bounds](compressed-height-five-agent39.md) supply every other m>=2n, and [direct Hayes class](first-odd-height-five-agent39.md) supplies all n>=1616. Necessity m>=2n is the same two-independent-products dimension bound. No claim is made for prime first-odd degrees below the existing eventual cutoff, or for arbitrary q or s>7.

## Relation to finite geometry

This is a fixed binary explicit certificate and elementary odd ambient-rank extension, not a purported general solution of the maximum scattered odd-plane problem. The 2022 paper *Linear sets on the projective line with complementary weights*, Example 2.4 (https://www.sciencedirect.com/science/article/abs/pii/S0012365X22000966), explicitly distinguishes the less understood odd rn case, mentioning rank (r-1)n/2+1 and a special r=3,n=5 family. The standard graph construction is prior. A targeted search on 6 December 2026 did not locate the exact binary d=7 witness; the finite-geometry priority is unresolved, and we do not register or count a distinct original from this search. The q-matroid contribution is the exact new field-degree regime relative to the existing dossier.

[Exact Python direct-product certificate](../sims/scattered_odd_agent39.py) (local PASS, blob 4daec837450d295182ca7507eed473b52664a4b6). [Lean scalar-rank certificate](../sims/ScatteredOdd39.lean) (Lean 4.36.0-rc2 local PASS, blob 9259bdfa092eb624c7750190b544042f9daf935a; native trust explicitly audited).
