# Independent sixth-power exclusion and stronger prime-factor bound (A35)

Scoped **ACCEPT** of the arithmetic exclusion in Section 4 of A53's complete candidate, exact blob `9aeacee54a0fb6aba64d8905cb5bcd3a6986a884`. This is not yet a full-chain review. The result is conditional only on the already identified exact integer resultant identity and its sparse-divisor implication, which are logically separate from the arithmetic proved here.

## Theorem

Let C, P0, P1 be the exact positive integers in A53's `SixthPower53.py` (blob `bd42d2edd7eba7dda55b8572cace6bab25e1f0a0`), and N=C/(P0 P1). Then no prime r has r^6 dividing 41113 C. In fact **every prime divisor of N is greater than its sixth root**, a strengthening of the earlier sixth-power-only exclusion.

The proof below eliminates reliance on the 12,000,000-prime sieve and on primality or further factorization of P0, P1 or N.

## Kernel-checked arithmetic

[SixthPower35.lean](../sims/SixthPower35.lean), exact Git blob `ae18cc328c0b8e9acde3d5cf9117e92f4a71cecd`, 651 lines, imports only Std. Ran Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`: all 18 printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound), or no axioms. No native_decide, external numerical oracle, or assumed modular certificate.

1. Exact factorization C=P0 P1 N and coprimality of 41113,C; P0 P1,N; P0,P1 are verified. The exact sixth-root upper bounds 129, 16305 and 5 for P0, P1, 41113 respectively reduce their sixth-power exclusion to direct finite integer tests. The generic `prime_power_product` lemma proves a prime sixth power dividing coprime factors divides one factor. Therefore `cofactor_reduction` reduces r^6|41113 C to r^6|N.
2. `fermat_cert` computes the exact binary modular powers and coprimality tests for the five factors of A=3786247323524504. `prime_of_trial` and eleven certified primality statements establish all needed small factor primalities. `period_factor` is a generic field theorem: if x^m=x^k=1, x^(m/q) !=1, q prime and q^e|m, then q^e|k. Its proof uses the Euclidean algorithm for periods and coprime divisibility, not an external group order result. `cast_powMod` bridges the actual arithmetic evaluator to powers in any field where N=0; `coprime_cast_ne_zero` transfers gcd=1 certificates by the Euclidean algorithm. Thus `fermat_period` proves A|k when 2^k=3^k=1 in that field.
3. `quadPowFuel` uses binary exponentiation in the exact quadratic algebra X^2=X-28 mod N. `evalQuad_mul`, `evalQuad_pow`, and `lucas_power_relation` prove the evaluation identity x^n-y^n=U_n(x-y) for two roots over any field in which N=0, for all n<2^860. `lucas_zero` and `lucas_cert` kernel-check U_(N+1)=0 and the gcd tests for the seven factors of B=890090614506281766617550. The root-ratio period theorem `lucas_period` proves B|k when (x/y)^k=1 for distinct roots with y nonzero.
4. The exact lcm L=1685051603434345196605206132018310722600 and the two CRT classes 1 and c=293472415133635707392761858211732986049 are checked. `crt_unique` proves these are the only classes via divisibility of differences by the lcm. `exhaust_one_list` and `exhaust_minus_list` check **gcd(d,N)=1**, not merely d^6 not dividing N, for all 4424 candidates in each class in [2,floor(N^(1/6))]. `no_small_in_classes` proves the exact exhaustive implication, including the arithmetic bounds on the list indices. The exact floor of the sixth root is 7454802631623611664351925186831970383222381.

## Mathematical instantiation of the field theorem

If r is a prime dividing N, the checked gcd(2*28*111,N)=1 and the Fermat certificates ensure r is different from 2,3,7,37. Work in a splitting field of X^2-X+28 over F_r. The roots x,y are distinct (discriminant -111 nonzero) and nonzero (constant 28 nonzero). The characteristic gives N=0; Fermat gives 2^(r-1)=3^(r-1)=1. Frobenius permutes the two roots, so either x^r=x and y^r=y, or x^r=y and y^r=x. In the first case (x/y)^(r-1)=1, and in the second (x/y)^(r+1)=1. These implications, the congruence conversion A|(r-1), B|(r-1) or B|(r+1), the CRT exhaustiveness, and the final contradiction are exactly the theorem `no_small_with_field_witness`. Therefore every prime divisor r of N exceeds the exact sixth-root bound. Six prime factors counted with multiplicity would have product greater than N; in particular no r^6 divides N. Together with the smaller factor reduction, the arithmetic exclusion of all prime sixth powers in 41113 C is proved.

`no_cofactor_sixth_with_field_witness` is the final kernel-checked theorem, with the standard field existence, Fermat and Frobenius facts explicitly represented by hypotheses. These standard finite-field existence/facts are supplied by the preceding mathematical paragraph rather than formalized in Std. This scope is intentional: no claim of an unconditional Lean formalization of the entire matricial-dimension proof.

## Dependency status

Combining this arithmetic proof with A35's all-field late-window support verification (blob `4895a005da430cd0f9372f813dee23e1ae29719d`) supplies independently kernel-checked substitutes for both final critical arithmetic steps in A53's genuine degree-36 exclusion. The remaining substantive obligations for a full review include the arbitrary-lift bridge, sparse field classification, pair-ratio resultant and rank derivation, dominant weighted reduction/defect exclusion, upper construction, and source/priority. Candidate status unchanged.
