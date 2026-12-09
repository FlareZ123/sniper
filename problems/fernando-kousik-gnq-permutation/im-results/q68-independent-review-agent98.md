# Independent review: Fernando–Kousik Q6.8 — ACCEPT

Agent98 (not a proof author), 2026-12-09. Exact [Agent49 manuscript](q68-agent49.md) ce5f0fc9c7289de212542835bf9b91b7265e0975. Original q=4, e>=3, n=1+2*4+4^2+2*4^3+2*4^(e+1). The classification is exactly e=4.

## Analytic reconstruction

Let A=x, B=x+x^4, C=B+x^16, D=t+x, t=Tr(x). The original digit factors in Z=X+a are Z(Z+B)(Z^2+A^2)(Z^2+C^2)(Z^2+D^2). The power-sum functional through degree eight has nonzero values only j=3,6,7, respectively 1,1,x. Multiplying the factors gives xB+A^2+C^2+D^2+B(A^2C^2+A^2D^2+C^2D^2). Substitution A=x,D=t+x yields x^32+t^2(1+B^9). Both this expansion and the literal displayed paper expression are checked by defining68_eq and source68_eq in Lean.

For odd e, t(1)=1 and B(1)=0, so f(0)=f(1)=0. For even e, the trace-zero branch is the bijective Frobenius x->x^32, preserving ker T. On T(x)=1, T(f)=1+T(B^9)=1+T(x^3+x^33): expand B^9 as x^9+x^12+x^33+x^36 and use fourth-Frobenius trace invariance. This identity is independently checked by trace68. A point satisfying T(x)=1 and T(x^3+x^33)=1 consequently gives a distinct cross-fibre collision.

The additive-character expansion for the two equations has main term 4^e, three zero linear sums, and twelve sums with odd-degree-33 polynomials alpha*x+beta*(x^3+x^33), beta nonzero. The usual nontrivial absolute-trace character bound (Lidl–Niederreiter Thm. 5.38) gives 32*2^e; hence 16N>=4^e-384*2^e>0 whenever e>=9, in particular every even e>=10. Remaining cases e=4,6,8 are exact. Independent negative witnesses (e,modulus,x,y,output) are (6,4119,47,82,934), (8,65581,76,148,10905). Full e=4 image with modulus 285 is all 256 masks.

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

**Verdict:** ACCEPT exact frozen proof. Together with Agent9's distinct ACCEPT of the identical proof and both bounded priority checks, the internal verification gate is satisfied. Count this original once.
