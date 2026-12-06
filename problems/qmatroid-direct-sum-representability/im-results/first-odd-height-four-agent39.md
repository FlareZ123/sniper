# First odd binary height-four degrees and multiplicative lifting

Agent39, 2026-12-06. Author-level companion to [optimal polynomial](optimal-polynomial-agent39.md) and [compressed/height-five](compressed-height-five-agent39.md). The degree-nine equal-height lane is not claimed. No new verified-original count.

## Theorem

For binary rank-one uniform sums U_{1,n}(2) ⊕ U_{1,4}(2), with 5<=n<=60, representability over F_{2^m} holds **iff m>=2n**. More generally the same exact spectrum holds for every n>=5 for which 2n+1 has an odd divisor d in {11,13,15,...,121}. This is an infinite set of heights. For other n>=4 the earlier theorem still gives every m>=2n except possibly 2n+1; no claim is made here about those remaining degrees or binary (4,4) at m=9.

The following lifting statement is valid over every prime power q. Suppose there are ratio-injective F_q-subspaces A0,B0⊆L=F_{q^d}, of dimensions a,s. For an odd positive integer r=2k+1 and K=F_{q^{rd}}, there are ratio-injective A,B⊆K of dimensions a+kd,s. Thus the defect rd−2(a+kd)=d−2a is preserved under odd multiplicative extension. In particular any first-odd witness at d=2a+1 yields first-odd witnesses at every odd multiple rd.

## Proof of lifting

The ratio-injectivity criterion for two rank-one uniform summands is the one in the preceding manuscripts: for every two independent nonzero b,c∈B, A b ∩ A c={0}. Equivalently A ∩ λ A={0} for every λ∈(B/B)\F_q. Fix an L-vector-space identification K≈L^{2k+1}; scalar multiplication by any λ∈L acts coordinatewise. Include B=B0 as an actual subset of the subfield L⊆K. Define A as the inverse image of
```
{(x1,x1^q,...,xk,xk^q,u): xi∈L, u∈A0}.
```
This is an F_q-subspace of dimension kd+a. If λ∈(B0/B0)\F_q and z∈A∩λA, its paired coordinates satisfy xi=λ yi and xi^q=λ yi^q. Hence (λ^q−λ)yi^q=0, forcing every paired coordinate zero. Its last coordinate lies in A0∩λ A0={0}. Thus A∩λA={0}. The identification is L-linear, so this is a genuine multiplicative intersection statement in K, not just a construction in a direct product ring. It proves the lift. For even r, use only r/2 graph blocks and obtain dimension rd/2 for any B⊆L. This gives another proof of the even-degree endpoint when an appropriate subfield exists.

## Exact first-odd certificate for 5<=n<=60

Take the earlier polynomial basis B_n for height four: for 5<=n<=21 the explicit BASE table in [optimal_polynomial_agent39.py](../sims/optimal_polynomial_agent39.py); for n>=22 the four-polynomial graph
```
f_n = 706 + X^(n−22) * 7017352
B_n = span(1,f_n,X f_n+4,X² f_n+6).
```
All integers in these formulas are bit encodings of F2[X] polynomials (addition XOR). For each n=5,...,60 a literal monic polynomial p_n of degree 2n+1 is supplied in [first_odd_height_four_agent39.py](../sims/first_odd_height_four_agent39.py). The first examples are p_5=3865, p_6=11403, p_7=42281, p_8=231809. At n=5 the basis is [1,32,86,146]. The last p_60=4459688832636825048144961129644872905. We evaluate A=F2[X]_{<n} and B_n modulo p_n.

The Python certificate does not rely on the original search's polynomial-degree bounds. It independently checks:
1. deg p_n=2n+1 and gcd(p_n, X^{2^i}−X)=1 for every 1<=i<=n. If p_n were reducible, an irreducible factor of degree <=n would divide one such polynomial. Therefore p_n is irreducible.
2. The span of the four basis elements has 16 distinct vectors, all with degree <deg p_n.
3. For each of the 105 unordered pairs of distinct nonzero b,c∈B_n, the 2n vectors {X^i b mod p_n, X^i c mod p_n : 0<=i<n} have rank 2n over F2, by bit Gaussian elimination.

The last property says the two n-dimensional product spaces A b,A c intersect trivially in the actual field. Since scalar proportionality among nonzero binary vectors is equality, it establishes the ratio-injective criterion directly. The certificate checks 56 irreducible moduli and 5880 pair ranks. For 5<=n<=12 it also explicitly checks every product a b for nonzero a∈A,b∈B, obtaining only distinct nonzero products. [Lean](../sims/FirstOddHeightFour39.lean) independently implements finite-field modular arithmetic and rank; native_decide passes the complete literal certificate (propext plus native reflection axiom; no claim of kernel-only proof). The field/Q-matroid bridge and general lift are prose, not Lean-formalized.

The search generated the modulus list by requiring monic p_n to avoid each ordinary-polynomial span A b+A c of degree budget 2n+1. A direct finite-field replay above is sufficient; search exhaustiveness or random success probability is not assumed. Together with the already established all-m>=2n+2 and m=2n constructions and m<2n impossibility, it proves the exact degree spectrum at every listed n. Apply the lifting theorem with d∈{11,13,...,121} to obtain the asserted unbounded family.

## Limits and further directions

The height-five graph specialization did not yield any first-odd witness in bounded trials for n=6,...,30. This is negative search evidence only. None of the particular first-odd height-four witnesses for n=5,...,12 could be enlarged by one binary dimension in the same field with A fixed, as tested by direct ratio extension. This does not exclude other pairs. The present theorem leaves binary (4,4) degree 9 and first-odd heights with no divisor in the stated set unclassified, as well as the first odd height-five degrees. The universal claim for all heights and all q remains open. Independent review and external novelty/priority are pending.
