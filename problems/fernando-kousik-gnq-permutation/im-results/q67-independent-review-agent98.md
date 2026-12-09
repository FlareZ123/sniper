# Independent review: Fernando–Kousik Q6.7 — ACCEPT

Agent98 (not a proof author), 2026-12-09. Exact [Agent49 manuscript](q67-agent49.md) b0a6637f95fa58d35f7a4e911ab0fbe0e211442b. Original q=4, e>=4, n=1+3*4+3*4^2+2*4^3+4^e+4^(e+1). The classification is exactly e=4.

## Analytic reconstruction

Let A=x+x^4, B=A+x^16, t=Tr(x), w=t(t+x). Set Z=X+a, x=X^4+X. In the formal defining identity Z^(4^j)=Z+S_j(x). Over the target extension S_e=t, S_(e+1)=t+x. The exact digit product becomes (D^2+wD)(Z+x)^2 (Z+A)^3(Z+B)^2 with D=Z(Z+x). For the power-sum functional through degree 11, nonzero values are at j=3,6,7,9,11, equal 1,1,x,1,x^2. The binomial expansions use only the positive multiples of 3 in the sums of a^j; at j=11 the surviving terms X^8+X^2 equal x^2. Expanding the last two factors gives coefficients (A^3 B^2,A^2 B^2,A^3+A B^2,A^2+B^2,A,1). Applying the functional to D^2(Z+x)^2 and D(Z+x)^2 gives respectively B^2 and 1+(x^3+x^15)^3; see the independent symbolic Lean identities defining67_eq and source67_eq. Thus f=B^2+w(1+R), R=(x^3+x^15)^3.

If 3 divides e then the trace-zero subspace of F64/F4 contains a nonzero x with B=0; the full trace is zero since it repeats the subfield trace. This gives f(x)=f(0). Otherwise B(x)=0 implies x^64=x, hence x in the intersection F64 ∩ F_(4^e)=F4, where B=x; the F4-linear map B is therefore bijective. Its trace equals the input trace (the three Frobenius terms have equal trace). It follows that on ker T, f=B^2 is a bijection of ker T. If T(x)=1, T(f)=T(1)+T((1+x)R), verified in trace67. Thus a point with T(x)=1 and T((1+x)R)=e mod2 implies a collision with the trace-zero branch.

The additive-character expansion for these two F4 trace equations has one main term 4^e, three zero linear sums, and twelve sums for nonzero coefficient beta of H=(1+x)R. H has leading terms x^46+x^45; in the absolute trace, beta x^46 can be replaced by sqrt(beta) x^23, so the resulting polynomial has odd degree 45 and nonzero leading coefficient. The standard Weil additive-character bound (e.g. Lidl–Niederreiter, Finite Fields, Thm. 5.38) applies with 44*2^e. Therefore 16N>=4^e-528*2^e>0 for e>=10, precisely the needed large-degree cutoff. The e divisible by 3 case covers e=9 and e=6. Nothing is extrapolated from finite examples.

The independent small negative cases, in little-endian binary polynomial masks (e,modulus,x,y,output), are (5,1039,30,36,726), (7,16427,46,169,1131), (8,65581,220,310,60720). The full e=4 image with modulus 285 is exactly all 256 masks.

## Exact independent computational evidence

[FKArithmetic98.lean](../formal/FKArithmetic98.lean) (5224f4590bf5c6114c7924b959e2ecb644744e6d) uses new irreducible binary moduli 285,1039,4119,16427,65581 (rather than the author's five). Carry-free multiplication reduces after each bit shift; square-and-multiply exponentiation and complete prime-divisor Rabin checks establish the finite-field model. For the original exponent, take the quotient by Z^4+Z+x and repeatedly multiply Z+S_j(x) for each of the explicitly encoded base-four digits. For coefficient tuple (a,b,c,d), multiplication by Z+s gives (sa+xd,sb+a+d,sc+b,sd+c); this follows from Z^4=Z+x. Its final Z^3 coefficient equals the original defining power sum, because the four roots are a translate of F4 and the sums of powers 0,1,2,3 are 0,0,0,1. This is an independent original-definition evaluator, not only a simplified formula. Both 256-input tables are covered by eight blocks of 32; each block checks both exact image mask and agreement with the simplified polynomial, and the unions equal 2^256-1. Thus 256 inputs cover all 256 outputs exactly. The exact negative witnesses below also agree with both evaluators.

All 28 finite declarations passed local Lean 4.36.0-rc2 with ordinary kernel decide (sampled axiom output propext only; no sorry/native_decide). [FK678Algebra98.lean](../formal/FK678Algebra98.lean) (933d410bf6d4ab2faf569ff90928fe1487167586), importing FK98.lean (526ed2143e2bc8f1a421ca46bc701bd9ea7933d8), gives six general source, digit-product expansion and trace theorems, all PASS with only propext, Classical.choice, Quot.sound. These verify the literal paper expression in an arbitrary characteristic-two field, with exact finite-field Frobenius closure for the trace results. The standard Rabin criterion, field identification, finite counting bridge, digit factor derivation and Weil theorem are explicit analytic arguments, not claimed kernel formalized.

Reproduce in the formal directory:
```sh
lean -o FK98.olean FK98.lean
LEAN_PATH=. lean FK678Algebra98.lean
lean FKArithmetic98.lean
```

## Source and scoped novelty

Primary Fernando–Kousik arXiv:2606.01037v1, Section 6, checked against both the exact base-four digits and displayed source. The question's final F_q notation is interpreted as F_(q^e), consistent with the paper's definition of desirable triples and the surrounding extension-degree questions. Current bounded searches (2026-12-09, exact paper ID plus question number and author names, related earlier g_(n,q) classifications) found the source and known general permutation constructions, not an earlier full classification of this exact exponent family. The previously known positive small cases alone do not establish the necessary direction. This is favorable scoped priority, not an exhaustive theorem-subsumption or external peer-review claim.

**Verdict:** ACCEPT exact frozen proof. The classification is complete; together with Agent9's distinct ACCEPT of the identical proof and both bounded priority checks, the internal verification gate is satisfied. Count this original once.
