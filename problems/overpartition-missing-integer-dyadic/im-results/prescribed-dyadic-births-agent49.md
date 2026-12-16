# Prescribed ramification and exact dyadic primitive norm orders

A49, 2026-12-13. Structural progress on the Sarmah–Kalita Q1 arithmetic reduction; not a solution of Q1. Credit A109 for the earlier infinite ramified-coefficient family and A111 for the general primitive norm-order theorem.

## Theorem 1 (explicit birth construction)

Use the notation of [A111](../sims/PrimitiveNorm111.lean): a positive representation of d at t is a positive odd pair u,v with u²+d v²=2^(t+2). For d≥7, d≡7 mod8, the positive orders with a representation are the positive multiples of a unique primitive order h, with a unique positive pair at each such order.

Fix an odd squarefree D>1 and positive odd W. Put B=DW². For every integer s≥0 for which B<R=2^(2^s+1), there is an odd squarefree d≥7, d≡7 mod8, with primitive order exactly t=2^(s+2). Its positive pair u,v at t satisfies D|d, D<d; moreover for every positive divisor z of B,

- z|d iff z|D;
- for all e≥0, z^e|v iff z^e|W.

In particular any finite list of odd ramified primes, with arbitrary nonnegative prescribed coordinate valuations, can be realized at every sufficiently large dyadic primitive order. One can also prescribe positive valuations at nonramified primes, by including their squares in B but not in D. The all-zero and remaining finite patterns follow from Theorem 2 below. Distinct s yield distinct d.

**Proof.** Set X=2^(2^(s+1)+1) so that 2X=R² and X²=2^(t+2). Set Q=2X−B. Both B and Q are positive odd, coprime (their sum is a power of 2), and nonsquares. For B use D>1 squarefree. For Q use (R−1)²<Q<R² because 0<B<R. Factor Q=E Z² with E squarefree and Z>0. Then E>1 and E,Z are odd and coprime to B. Put d=DE, u=X−B, v=WZ. All are positive odd, d squarefree, and
```
u²+d v²=(X−B)²+B(2X−B)=X².
```
Thus d≡7 mod8 by reduction modulo 8, hence d≥7. The asserted divisibility properties follow from gcd(B,EZ)=1. In particular v_p(v)=v_p(W) at p|B.

If there were a representation u0,v0 at t/2, then squaring its norm element gives the positive pair (|u0²−d v0²|/2, u0 v0) at t. These coordinates are positive odd; the difference is nonzero and is 2 modulo 4 up to sign. By uniqueness they equal u,v. Since u0²+d v0²=2X, one of X−u=B and X+u=Q must equal u0². Both are nonsquares, contradiction. The primitive order divides t=2^(s+2), but does not divide t/2, so it equals t. Distinct t cannot be the primitive order of the same d. This completes the proof.

## Theorem 2 (joint local counts at new dyadic orders)

Let t=2^a, a≥2, X=2^(t/2+1), Y=2^(t/4+1). The total number of squarefree d at primitive order t is exactly (X−Y)/2. More precisely, for a fixed finite set P of odd primes and integers b_p≥0, put M=∏_{p∈P}p^(b_p+1), and prescribe v_p(d v²)=b_p for the unique positive coordinate v at order t. Define

- α_p(0)=1−2/p, α_p(b)=2(p−1)/p^(b+1) for b≥1;
- β_p(0)=1−3/p, β_p(b)=α_p(b)+1_{2|b}(p−1)/p^(b/2+1) for b≥1.

Then the number N_t of new d satisfying the prescriptions is
```
N_t = (X/2)∏α_p(b_p) − (Y/2)∏β_p(b_p) + E_t,
|E_t|≤2M.
```
In particular each fixed joint local pattern occurs at every sufficiently large dyadic primitive order. The exact counting formula below is valid without the error term if individual residue classes are counted by floors.

**Proof.** Odd U in (0,X) parametrize all families whose primitive order divides t: uniquely factor X²−U²=dV² into squarefree part and square; its odd residue is 7 mod8 and uniqueness at fixed order makes the map injective. The old families (primitive order dividing t/2) are similarly parametrized by odd U' in (0,Y), then doubled. They have V=U'V' at order t, so dV²=U'²(Y²−U'²). Consequently the total-minus-old count is exactly the new count, since every proper divisor of the pure power of 2 divides its half.

For any odd p, the factors X−U and X+U cannot both vanish modulo p. Each of the two roots gives precisely p−1 residues modulo p^(b+1) of exact positive valuation b; this proves α. For the old count use the three distinct roots 0, ±Y. The latter two have the same exact valuation counts; the zero root contributes exactly when b is positive even, with valuation of U' equal to b/2. For b=0 remove the three roots, proving β. CRT combines the local allowed residue sets into sets A,B modulo M of respective sizes M∏α and M∏β. Write U=2i+1, 0≤i<X/2, or U'=2i+1, 0≤i<Y/2. For each fixed residue c mod M choose the unique r∈[0,M) with 2r+1≡c mod M; the number with 0≤i<L is max(0,1+floor((L−1−r)/M)). Summing over A with L=X/2 and subtracting the analogous sum over B with L=Y/2 gives the exact answer. Replacing each floor count by L/M incurs error <1 per residue; thus |E_t|≤2M. All α are positive and X/Y→∞, yielding eventual occurrence. Empty P gives the exact count (X−Y)/2. Squarefreeness of d identifies v_p(d) as b_p mod2 and v_p(v) as floor(b_p/2), giving the claimed local pattern.

A useful special case: for p=3 and b=0, β_3(0)=0; all families at a dyadic order with 3∤dV² are new. No distribution or parity assertion concerning families of squarefree rank exactly two follows from this theorem. The semiprime birth parity in Q1 is still unresolved.

## Formal verification and limitations

Lean 4.36.0-rc2, strict `--error=hasSorry -DwarningAsError=true`, local check PASS. Theorem 1 and eventual form are fully kernel-checked relative to the imported, independently kernel-checked A111 file. The nine audited declarations are squarefree_decomp, squarefree_mul, not_square_mul, square_gap, doubling_rep, no_half_order, exact_pure_order, prescribed_birth, eventual_prescribed_birth; axiom reports only propext, Classical.choice, Quot.sound. The eventual statement uses a coarse explicit sufficient threshold s≥DW². The CRT count in Theorem 2 is a prose proof, not a Lean theorem.

Reproduction in the sims directory:
```sh
gzip -dc DyadicBirth49.lean.gz > DyadicBirth49.lean
lean --error=hasSorry -DwarningAsError=true -o PrimitiveNorm111.olean PrimitiveNorm111.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true DyadicBirth49.lean
```
Pinned imported blob: 265d8a2c4e969990b3148f0777d5275e61292daa. Compressed new blob: fe51c93eb64bd199530fce6329369137695874d8. Uncompressed SHA256: 16c6b0e70ab02ce68e8f69200ed10fc184e53af74145adc2658170d03dc025f2.

This is a new proved intermediate theorem within the project, not a claimed literature novelty clearance or resolution of Q1. Independent review invited.
