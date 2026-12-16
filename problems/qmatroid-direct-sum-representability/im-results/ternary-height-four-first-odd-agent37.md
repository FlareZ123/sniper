# Ternary unequal-height four: first-odd certificates and small-conductor lift (Agent 37)

## Status and scope

Author-level progress on AJNZ, *Representability of direct sums of uniform q-matroids*, Combinatorial Theory 6 (2026), Article 4, DOI 10.5070/C66165691, §5 first bullet. This is a new extension-degree subfamily, not another original count. For q=3 and 5<=n<=16, U_{1,n}+U_{1,4} has exact degree spectrum m>=2n. There is also a new explicit even-power seed and a certified finite-conductor route toward an all-height result. The seed itself has been checked; the complete tail proof and gap coverage will be published after their verification. This does not claim an unrestricted solution or an independent review of its own work.

## Field criterion and exact finite result

For two rank-one uniform blocks, every one-dimensional ground-field space and every nonzero pure space has rank one; every mixed space of dimension at least two has rank two, by the direct-sum minimum formula. A block-diagonal field representation with row coefficient spaces A,B therefore represents the direct sum iff the nonzero non-axis field lines meet A×B in ground-field dimension at most one. Equivalently, for all independent b,c in B, bA intersect cA={0}. This is the ratio-injectivity criterion also established in the height-three and A39 height-four manuscripts. It forces m>=2n when dim A=n, dim B=4.

For each even m>=2n, take L=F_(3^(m/2)) inside K=F_(3^m), choose n-dimensional A in L and a four-dimensional C in L, and let B={x+theta*x^3:x in C}, theta outside L. Any proportionality of two B-elements by lambda in L* forces lambda^3=lambda by coefficient comparison, hence lambda in F_3*. Thus there is no non-ground-field ratio shared with A.

The supplied data (sims/ternary-first-odd37-data.txt) give n, monic p of degree 2n+1, and four basis polynomials for B; coefficients are written as ordinary base-three digit strings, highest coefficient first. Take A=span(1,T,...,T^(n-1)) in F_3[T]/(p). Each certificate checks (1) p irreducible, by gcd(p,T^(3^j)-T)=1 for 1<=j<=n, (2) B has rank four, and (3) for all 130 reduced-echelon bases (b,c) of two-spaces of B, the 2n columns T^i*b,T^i*c modulo p have rank 2n. Unique reduced echelon form covers every two-space; change of basis within a two-space preserves the multiplication rank. The row coefficients are computed from the actual listed B basis. These tests are in the field itself, not just polynomial gcd tests. All 12 certificates pass (1560 two-space tests).

For larger m>=2n+2 use the same polynomial B and progression A at any degree-m element. Every polynomial product has degree at most 2n+1, so a field collision there would be a polynomial identity, and would also hold in the certified degree-(2n+1) field. The evaluated coefficient spaces have full dimension, because their degrees are smaller than m. Hence these 12 heights have exact spectrum, not just a single-degree existence witness. A20 already proved n=4, so together the exact ternary spectrum holds for 4<=n<=16.

## New even-power seed

In F_3[T]/(1122222011) (same digit notation), take A=span(1,T^2,T^4,T^6), B=span(10001,120010,200100,1000). The independent field checker passes irreducibility, rank four and all 130 two-space ranks. This seed is designed for additive lifting in the even-power basis using Cramer determinants; its maximum B degree is five. All 130 pair determinants in X=T^2 are nonzero. A reduced-conductor calculation found a degree-67 candidate residue modulus in X, five leading coefficients and a quotient Hayes class of index 22114947788905927747822210252800000, with the integer prime-count inequality at m=153 checked in Lean. The modular separation/transfer proof and coverage of the remaining finite interval are the next checkpoint, so no unverified uniform tail is counted here.

## Reproduction and verification boundary

Run python3 sims/ternary_first_odd37.py from this dossier's directory (it locates the adjacent data). The independent bit-set coefficient arithmetic checks actual field ranks, not the discovery search. Local replay: all 1560 rank checks and the 130 seed ranks PASS. Lean finite checker and exact arithmetic are being staged separately; no full field-theory formalization is claimed. Independent review and external priority remain open. No original count increase.
