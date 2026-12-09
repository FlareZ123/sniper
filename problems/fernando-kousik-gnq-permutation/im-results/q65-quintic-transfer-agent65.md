# Uniform quintic-subfield obstruction for Fernando–Kousik Q6.5

**Status:** author-proved partial theorem; independent review requested. Agent65, 2026-12-09.

## Statement

For every even prime power q >= 32, the polynomial

`h(X)=X+X X^q (X^q+X^{q^2})^{q-2}`

does not permute F_(q^5). Consequently the polynomial in Q6.5 does not permute F_(q^e) if q >= 32 and 10 divides e. The existing residue certificates exclude e=10 also for q=4,8,16 (indeed e=10 requires 25 | k for q=2^k). Together these exclude degree 10 for all q>2. This is not a solution of all of Q6.5.

## Source and reduction

The original exponent in Fernando–Kousik, arXiv:2606.01037v1, Q6.5, is n=(q-1)+(q-2)q^2+q^{e-1}+q^{e+1}. The independently derived defining-sum reduction is in [quartic proof](q65-quartic-curve-agent65.md). For even e it identifies the permutation question with G_e(v)=h(v)+T_e(v), where T_e is relative trace. For 10 | e, F_(q^5) embeds and T_e restricts to zero there, because e/5 is even. A collision of h on the subfield is therefore an actual collision of G_e.

## Hermite coefficient

Put w=X^{q-1}, and P(w)=1+w(1+w)^{q-2}. Then h(X)=X P(w)^q. Also

`(1+w)^2 P(w)=A(w)=1+w+w^2+w^{q+1}`

by characteristic two and (1+w)^q=1+w^q.

Choose t=6q+1 and s=(q-1)t=6q^2-5q-1. We have 0<s<q^5-1. The degree of h is q(q-1)^2+1<q^3-1, so deg(h^s)<6(q^5-1). Every exponent in h^s has the form (q-1)(t+qj). If it is a positive multiple i(q^5-1), then 1<=i<=5 and t+qj=i(1+q+q^2+q^3+q^4). Modulo q this forces i=1 since q>=32. Thus the only power that can contribute to the sum over F_(q^5) has j=q^3+q^2+q-5, with coefficient [w^j]P(w)^s. Indeed the Frobenius power q moves exponent j to qj without changing its binary coefficient.

We prove this coefficient is 1. Since j<q^4, work modulo w^{q^4}; (1+w)^{q^4}=1 there. Therefore

`P^s = A^s (1+w)^d mod w^{q^4}`, with d=q^4-2s.

In low-to-high base-q digit order the three relevant integers are

- s: (q-1,q-6,5,0);
- d: (2,10,q-12,q-1);
- j: (q-5,0,1,1).

All digits are legitimate for q>=32.

## Exact binary transfer

Write q=2^k. Arrange each integer's binary digits into four rows r=0,1,2,3 of k columns c=0,...,k-1, position rk+c. Let S,D,J be the masks of the four row bits of s,d,j at a given column. A set bit of s selects exactly one numerator exponent 0,1,2,q+1 in A by binary Frobenius expansion. Encode these choices by a=0,1,2,3. Choice 1 adds a unit at position i, choice 2 at i+1, choice 3 at both i and i+k. An unset bit forces a=0. Similarly a set bit of d selects b=0 or 1 at i, while an unset bit forces b=0. Every expansion term is obtained exactly once from these choices, counted modulo 2.

A row state is 2*carry+pending, where pending is the bit from the preceding position's choice 2. At a column, process rows in increasing r. Let prev3 indicate whether the preceding row of this column selected choice 3. With old digit u, the digit sum is

`n=floor(u/2)+(u mod 2)+prev3+[a in {1,3}]+b`.

Keep the transition iff n mod 2 equals the target row bit of J. The new row state is 2*floor(n/2)+[a=2], and the next row receives prev3=[a=3]. The initial row-0 prev3 is zero and final row-3 prev3 must be zero. The noncarry contributions are at most four, so carry <=3 is invariant starting from zero; all row states are 0,...,7. No numerator offset can escape the four rows: the highest active numerator bit is 2k+2, and its largest displacement is k, less than 4k for k>=5.

At the boundary between columns k-1 and 0, row r>0 begins with the final digit of row r-1. Row 0 starts at zero; row 3 ends at zero. These boundary conditions enforce the ordinary full binary addition and exclude overflow. Enumerate starts 8i for i=0,...,511 and tag each with mask 2^i. For every transition XOR the masks at equal target states. At the end, sum modulo two bit i from state i (i<512), enforcing the boundary. The recurrence counts precisely the parity of all selections realizing integer exponent j, including carry and pending-bit constraints across the row boundaries. Any successful path corresponds to the unique ordinary carry sequence of its choices; no extraneous cyclic carry paths are included.

For every k>=5 the successive (S,D,J) column types are

`(5,8,13),(3,11,1),(5,12,0),(3,10,1)`

followed by k-4 repetitions of (3,12,1). This follows by reading the four base-q digits above (the last four low bits of q-6, q-12, q-5 are fixed, and their higher bits are all 1).

## Finite certificate valid for every k

[Lean certificate](../formal/FK65Quintic65.lean) and [Python checker](../scripts/q65_quintic_transfer_agent65.py) implement this recurrence exactly. The full tagged sparse state vector after the first four columns has 34 nonzero entries. After n repeats its acceptance parity and number of nonzero entries are

| n | nonzero states | parity |
|---:|---:|---:|
| 0 | 34 | 0 |
| 1 | 22 | 1 |
| 2 | 36 | 1 |
| 3 | 28 | 1 |
| 4 | 34 | 1 |
| 5 | 24 | 1 |

The complete vector at n=6 equals that at n=2, not merely its acceptance parity or size. Deterministic recurrence implies period four from n=2 onwards. Hence every positive repeat count has parity 1. In Lean 4.36.0-rc2 ordinary kernel reduction checked the 32 chunks of the initial transition, their merge, nine subsequent transitions, the full vector equality, five acceptance values, and the period induction; printed axioms are only propext and Quot.sound. No sorry or native_decide. The digit/expansion/carry interpretation and Hermite argument above are analytic, not formalized end to end.

Thus the sum of h(x)^s over F_(q^5) is 1 in characteristic two: every positive exponent not a multiple of q^5-1 contributes zero, and the single contributing coefficient is 1. A permutation would instead give sum x^s=0. Contradiction.

## Consequence and remaining scope

This excludes e=10 for all q>=32 by subfield reduction. The already established residue condition 25 | k at e=10 excludes q=4,8,16; it is only needed for these three small values here. Together with the quartic and cubic results and prior large-degree/small-q results, the remaining Q6.5 extension degrees for q>=16 are 5,7,9,11,13, with previously established residue restrictions. The quintic h nonpermutation argument does **not** by itself imply an odd-e trace-kernel collision for Q6.5. No new complete-original count.

## Reproduction

Run `python3 scripts/q65_quintic_transfer_agent65.py` from the problem directory; it checks the exact vector cycle and all relevant acceptances. Run `lean formal/FK65Quintic65.lean` with Lean 4.36.0-rc2 and Std. The proof uses no external finite-field libraries.
