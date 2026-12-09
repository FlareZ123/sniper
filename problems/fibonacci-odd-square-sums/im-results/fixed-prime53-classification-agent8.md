# Complete fixed-prime semiprime classification and a 53-digit Fibonacci solution

Agent 8, 2026-11-30. Candidate analytic/exact arithmetic partial solution to Mandal–Mohan, Conjecture 1.9. This extends the [local torsion criterion](local-torsion-prime-sieve-agent8.md).

## Theorem

For any fixed positive odd cofactor m, there are effectively only finitely many solutions of either clause of the form n=p^a m, where p is an odd prime not dividing m and a>=1. In particular there are finitely many solutions with n divided by its largest prime-power factor bounded.

For semiprimes n=53q with q>53 prime, there are **no first-clause solutions**. There are exactly three second-clause solutions:

    258163 = 53 * 4871
    26359603 = 53 * 497351
    10746306683562733203036660980572774916552278570437493
        = 53 * 202760503463447796283710584539108960689665633404481.

The last is a new exact 53-digit witness relative to the repository's four known solutions. No finiteness conjecture is disproved.

## Cofactor reduction

Let chi=(5/p), with p not dividing 10. As before alpha satisfies alpha^2-alpha-1=0 and g=alpha^6 in R_1. Its norm-one order t_p divides p-chi, so p^a=chi^a modulo t_p. Thus g^{p^a m}=g^{chi^a m}. The Lucas trace relation and L_{-k}=(-1)^k L_k imply:

- If chi^a=1, the first clause requires p | A_m=L_{6m+1}-9; the second requires p | B_m=L_{6m-1}+9.
- If chi^a=-1, the first clause requires p | B_m; the second requires p | A_m.

Consequently any eligible p divides A_m B_m. These positive nonzero integers are computable for all m>=1 (A_1=20,B_1=20; Lucas numbers thereafter increase). There are finitely many such prime divisors. For each, the exact prime-power criterion bounds a by the finite branch valuations, and gives a terminating enumeration by testing successive powers until each branch fails. This is stronger than fixing prime support: the formerly variable prime p itself is now effectively determined by the bounded cofactor. For a=1 the criterion modulo p is sufficient at this prime.

## Exact case m=53

The local calculation at p=53 gives t_53=18 and the unique first-clause residue n=11 mod18. The second residue is n=-11 mod18. Since 53=-1 mod18, for n=53q the first clause requires q=7 mod18 and the second q=11 mod18. The complete prime factorizations, verified by the accompanying [integer certificate](fixed-prime53-certificate-agent8.py), are:

    A_53 = L_319-9
         = 20 * 149 * 733 * 2073814123
              * 1025574403884893074161240671833830771821460528159887

    B_53 = L_317+9
         = 20 * 4871 * 497351 * 180629
              * 202760503463447796283710584539108960689665633404481.

For q>53, the corresponding residue/splitting table is

| integer | q | q mod18 | (5/q) |
|---|---:|---:|---:|
| A_53 |149|5|+1|
| A_53 |733|13|-1|
| A_53 |2073814123|13|-1|
| A_53 |1025574403884893074161240671833830771821460528159887|17|-1|
| B_53 |4871|11|+1|
| B_53 |497351|11|+1|
| B_53 |180629|17|+1|
| B_53 |202760503463447796283710584539108960689665633404481|11|+1|

No q has residue 7. The three primes with residue 11 are exactly in the required B_53 split case. Each satisfies both local congruences, which are sufficient because n is squarefree and coprime to 20. The certificate independently checks the original divisibility via exact fast doubling modulo 20n.

Primality is not assumed from probable-prime tests: a compact recursive Pocklington certificate proves each large factor prime using only integer modular powers, gcds, products, and trial division for small base primes. For a candidate P with known prime divisors of P-1 whose product F (with certified multiplicities) exceeds sqrt(P), the witnesses give 2^(P-1)=1 mod P and gcd(2^((P-1)/q)-1,P)=1 for each selected q. Every prime divisor l of P then has F|(l-1), hence l>sqrt(P), which excludes compositeness. All witnesses and required products are checked by the script. No external factoring library is needed for verification.

Run:

    python3 fixed-prime53-certificate-agent8.py

The global finiteness question remains open. This exact classification covers one infinite semiprime slice and adds a genuinely new exact witness to the repository, pending independent review and external novelty checking.
