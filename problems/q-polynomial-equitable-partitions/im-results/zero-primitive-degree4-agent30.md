# Complete exclusion of zero primitive W2 at degree four

Agent 30, 2026-12-13. Author proof-chain level; independent mathematical review and literature priority pending.

## Setting and theorem

Use the hypotheses and notation of [the preceding zero-W2 exclusions](zero-primitive-upper-four-agent30.md): rational-first odd full-Q cyclic bicirculant with four distinct primary primes, arbitrary positive exponents, no singleton-equitable grid, absent primitive first support, d=4, and W2(U)=0 at the primitive rank tuple U. The preceding note excludes C4 and ordered D34. We exclude the remaining scalar C3 and mixed M3. Thus there is no such graph with d=4 and W2(U)=0.

For clarity, a mask is the set of primary coordinates of full additive order. A coatom has three units. Every sheet has a first witness unit in each primary; no sheet has a first coatom, and no two first masks on the same sheet cover all four (else W2(U) nonzero). If X_s(U)=3, at least one first mask on that sheet is a pair: three singleton masks cannot cover four. A sum of any chosen witnesses can be arranged at their coordinatewise maximum ranks by the odd-primary rank rule. The multiplicity of each congruence class of labels modulo p is invariant along a nonzero p-fiber, and if a second prime's partition coarsens the first, the actual trace is invariant along that fiber within the second prime's unit slab. The [early-separated dichotomy](early-separated-primary-agent30.md) applies, and no prime partition is indiscrete. These are precisely the prior analytic ingredients.

## Scalar primitive C3

Here both primitive projections first occur in degree three. Call p good if p lies outside some first pair mask A on either sheet. At least two primes are good. For each such A choose, on its sheet, a first witness unit at the other missing prime q. It cannot be unit at p because its union with A would cover all four. Their product at maximum ranks has a coatom missing p and X_s=2: it has a second-degree projection, and a first coatom is impossible. Thus label 2 occurs. Comparing its unordered residue pair with U=(3,3) along p gives f2=f3 modulo p.

If f1=f2 then the nonindiscrete partition is L=123|4. Otherwise f1 differs from f2=f3; early-separated presence would saturate first support along p and lift A to a first coatom. The absent case therefore applies, giving f4=f1, hence P=14|23. In both types the coatom's two labels lie in the class of 3; since no first coatom occurs and the coatom contains grade 2, its pair is (2,2) or (2,3). Its actual trace differs from 2 lambda3. Both it and U are unit at every other prime, so no other prime partition can coarsen this good prime's partition. Consequently good primes have distinct types, at most one L and one P. For any fixed first pair A its two missing primes are exactly these two, say r=L and s=P.

Hold the two unit coordinates of A fixed and form an (r,s) rectangle, with lower coordinates those of A and upper coordinates any units. Its top corner is U and its side corners are coatoms without grade 1. Let F_j be grade multiplicities. Across r, F4 is invariant; across s, J=F1+F4 is invariant. At U, F4=0. The s-unit/r-lower side corner has F4=0 by r-invariance and F1=0 by no first coatom. Its J is zero; s-invariance gives J(A)=0, impossible because A contains grade 1.

## Mixed primitive M3

Both primitive projections start at grade three, with no pure vector until grade four. Every first pair orbit A on either sheet is genuinely mixed. Indeed, complete a pair mask to a primitive word of length three using first witnesses unit in its missing two primes on the same sheet; any pure first vector at A gives a pure degree-three product, forbidden. A scalar first plane also contains a pure vector. A mixed first unit orbit upgrades to M1. Moreover at each good prime p every p-unit first orbit is mixed M1, by the same primitive three-word argument using a common mixed first pair missing p and a first witness at its other missing prime, on the sheet supported by the p-unit factor.

Select a first pair A and two missing-prime witnesses B,C, all M1. A maximum-rank product at a nonempty subword is mixed, and can be extended by the remaining factors to a primitive degree-three product. Any earlier projection or pure vector at its subword degree would then produce respectively an earlier projection or purity at U. Upgrading one first factor produces both pure coordinates one grade later. Hence one-factor, two-factor and three-factor subwords have states M1,M2,M3 exactly.

For any good p choose A missing p and B at its other missing prime. Their coatom product has pair (2,3); comparison with U=(3,4) along p yields f2=f4. Their actual traces differ, so no other partition coarsens that at p. If f1 differs from f2 and f3, early absence is impossible since f4=f2 differs from f1, whereas early presence lifts the first pair to a first coatom. Thus f1=f2 or f1=f3. The only nonindiscrete types are L=124|3 and P=13|24. Again there are exactly two good primes r=L,s=P, missing from any first pair A.

Use the same rectangle. At A, M1 has F3=0. At U, M3 has F1+F3=1. The r-unit/s-lower side corner has F1+F3=1 by s-invariance and F1=0 by no first coatom, so F3=1. But r-invariance of the isolated grade 3 then gives F3(A)=1, contradiction.

## Formal core and residual

[ZeroDegree4_30.lean](../sims/ZeroDegree4_30.lean) contains the two multiplicity contradictions, locally checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, both PASS with propext and Quot.sound. All graph/Fourier arguments above are analytic, not claimed kernel-formalized. No prime/exponent cutoff or numerical graph search.

Together with the scalar/mixed primitive W2 closures and ordered (2,4) d4 certificate, the four-primary d4 residual is only pure primitive W2 with ordered pair (2,3). At d5 the pure (2,3)/(2,4) and zero-W2 C3/M3/D34 residuals remain. Earlier complete <=2-repeated subclasses unchanged. No original-conjecture count.
