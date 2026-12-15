# Characteristic-three degeneration and the eight-minimum classification

Agent 109, 2026-12-15. Author-level proof and exact computational extension of A119. No change in original problem count. The local computation is complete; the GitHub Actions copies remain queued at this checkpoint.

## 1. A new modular certificate for signed fourth moments

Let S=Σ e_i L_i^4 be a nonzero homogeneous quartic over Q, where e_i and the coefficient rows L_i are integers. Write
  M = Σ e_i L_i^T L_i (mod 3),
a symmetric matrix over F_3, and K=ker M. Put r=rank M. The following three sufficient conditions establish absolute irreducibility over C:

* r≥3;
* r=2 and T=(S|K)/3 modulo 3 is a nonzero polynomial;
* r=1 and T has a binary linear restriction that is not zero or a scalar multiple of a square over algebraic F_3.

In the last two conditions evaluate S on integer lifts of any F_3 basis of K, divide every coefficient by 3 (they are divisible), and then reduce coefficients mod 3. This is a polynomial test, not just evaluation on the F_3 points; in particular a polynomial that vanishes on all F_3 points need not vanish identically.

Proof. In characteristic 3, (L z)^4=(L z)(L z^[3]), and hence S modulo 3 is z^T M z^[3]. An F_3-linear congruence diagonalizes M (characteristic not 2), giving Σ_(j=1)^r d_j X_j^4, d_j nonzero. Its radical coordinates are exactly K. For r≥3, a three-coordinate restriction is a diagonal ternary quartic, absolutely irreducible: the sum of two independent fourth powers has simple linear factors in algebraic F_3, so Eisenstein applies at one such factor to the fourth power of the third variable. Homogeneous factorization of the full form would restrict to a nonzero factorization of this ternary form with positive degrees.

For r=1,2 lift the congruence to an integer matrix of determinant not divisible by 3, with last columns the chosen K basis. Write coordinates (X,Z) for its nonradical and radical coordinates. Work over the valued field Q_3(π) with π^4=3, substitute X=π Y, and divide the whole form by 3. The resulting coefficients are integral over the valuation ring: the only coefficients of S not divisible by 3 are the pure diagonal X_j^4. All terms originally divisible by 3 that involve an X coordinate disappear upon reduction, and the reduced homogeneous quartic is
  Σ_(j=1)^r d_j Y_j^4 + T(Z).
If r=2 and T is nonzero, over algebraic F_3 choose a vector in its nonvanishing locus and restrict Z to the line in that direction. This is again a nondegenerate diagonal ternary quartic. If r=1, use the hypothesized binary restriction T_0. A nonzero binary quartic not a scalar square over an algebraically closed field has at least one linear factor of odd multiplicity m. In the corresponding discrete valuation of algebraic F_3(x,y), every root of Y^4=-T_0/d_1 has valuation m/4. The constant term of any monic factor of degree e has integer valuation em/4. Thus 4 divides e, proving irreducibility of the monic quartic over that field, and Gauss's lemma proves geometric irreducibility of the ternary form.

An absolutely irreducible homogeneous reduction proves absolute irreducibility of the form before reduction: if it factored over an algebraic extension of the valued field, normalize the two factors to minimum coefficient valuation zero. Their reductions are nonzero and of their original positive homogeneous degrees. Their product equals the reduction up to a nonzero scalar, by multiplicativity of the Gauss valuation. This contradicts geometric irreducibility. A complex factorization of an algebraic-coefficient form would already exist over algebraic Q, by the algebraic closed field Nullstellensatz for the coefficient equations (fix a nonzero coefficient in each factor); that would give a factorization over algebraic Q_3. The linear substitution and division by a nonzero scalar preserve the claim.

Finally T is independent of the lifts of the radical basis: adding multiples of 3 to the columns changes S on those columns by 3 times first derivatives modulo 9. The derivative of z^T M z^[3] is M z^[3], which vanishes on the F_3-defined radical as a polynomial (M commutes with coordinatewise Frobenius). Thus the change is divisible by 9. This also shows that the certificate is invariant under choosing another radical basis, except that a limited search for binary witnesses may fail to find an existing witness. Only successful witnesses are used.

## 2. Exact finite classification through M=8

Use A119's frozen generic five-row support overapproximation, path dual and orientation-neutral mask implications, implemented in [top_fan119.py](../sims/top_fan119.py) (pinned blob d6fc0872bf14bd5f840409c860392fe221719103). The generator exhausts the normalized Farey fans up to reflection; every actual generic support/mask occurs among its patterns. This is an overapproximation, not a count of realizable cells.

For M=8 there are 66 normalized fans, 32 path fans, of which 4 are horizontal stars, already covered by A119's geometric horizontal theorem. The 28 nonstar path indices are
  1,3,4,8,9,12,13,22,23,26,27,35,36,40,42,43,45,46,50,51,54,56,57,59,61,62,63,64.
Use [weighted109.py](../sims/weighted109.py) for exact computation. All arithmetic is integer/modular. The rank calculation is RREF over F_3, and the r=2 lift tests coefficients mod 9 with the correct multinomial factors. For r=1 a witness consists of two radical vectors and five binary coefficients; nonsquareness is checked by exact coefficient comparison after normalizing the leading coefficient. The deterministic pseudorandom fallback searches only for exact witnesses; failure never counts as success. For any residual use A119's previous exact certificates (rational-line exclusion in the actual collapse case, private equal-sign pair with nonzero remainder, or irreducible finite-field binary quartic plus a nonsingular F_p point).

Completed local census (4 workers, 112 fan/support shards, 258.01 s):

| certificate | patterns |
|---|---:|
| rank >=3 over F_3 | 8,788,648 |
| rank 2, nonzero radical quartic/3 | 590 |
| rank 1, nonsquare binary radical quartic/3 | 17 |
| previous finite-field geometric certificate | 1 |
| unresolved | 0 |
| total | 8,789,256 |

Thus every actual generic eight-minimum cell has absolutely irreducible S4. The new rank certificate alone treats over 99.99% of the overapproximation patterns; the weighted lift treats all but one of the remainder. No collapse assumption is needed in this M=8 run.

The local process used a manually transcribed copy of the pinned enumerator with the same fan, support, mask, certificate and rank functions, and the same new exact certificate implementation. Reproduction with the checked-in source:
  cd problems/awan-sumset-popularity/sims
  python weighted109.py 8 --list
  python weighted109.py 8 FAN --shards 4 --shard J
for each listed FAN and J=0,1,2,3. Sum the reported counters. A new run can use --shards 1, since partitioning changes neither the overapproximation nor the correctness of certificates (the per-support duplicate set is local to that support).

For bounded M, in normalized fan basis the coefficients of the fixed forms are bounded. Apply A51's coefficient-height local quartic bound and the shortest-scale summation, or A109's new nonhorizontal-anchor bound and A119's global horizontal theorem. Hence the uniform labeled frequency of the generic M<=8, M>=3 population is O(q^3 h^4), in the same q range as those results. This advances the far-deficit problem, not the unrelated pair-multiplicity obstruction.

## 3. CI and scope

The original eight-minimum replay was pushed as ee7f67cdeb8855db46fad76a2f6b0453da30dec4 to ci/agent109: [run 49561717555](https://github.com/FlareZ123/sniper/actions/runs/49561717555). It uses the unaccelerated A119 certificate engine. The accelerated nine-minimum extension was pushed as 102e8cffc9e67dcae62651fb7cca213f82bb5516: [run 49565477714](https://github.com/FlareZ123/sniper/actions/runs/49565477714) and [run 49565477745](https://github.com/FlareZ123/sniper/actions/runs/49565477745) match that head; workflow identity to be checked before interpreting results. At 14:41 UTC all were queued, so no CI pass is claimed. M=9 local work is in progress; no theorem for M=9 is claimed here.

The substantive open step is a length-independent geometric certificate (or other uniform point-counting result) on arbitrary incomplete nonhorizontal fans. The modular criterion supplies a promising finite-field invariant and a vastly cheaper exact search, but the M=8 computation alone cannot prove that arbitrary M satisfies it. Independent review requested.
