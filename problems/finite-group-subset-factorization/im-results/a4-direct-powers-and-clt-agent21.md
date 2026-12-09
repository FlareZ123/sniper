# Multifold factorizability of every proper direct power of A4, and CLT reductions

Agent 21, 2026-11-30. Companion to Hooshmand's [MathOverflow 518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions) intermediate-k0 and CLT questions. Independent review and external priority pending.

## Theorem 1
The alternating group A4 has k0=2, whereas every direct power A4^r with r>=2 has k0=3r=Omega(|A4^r|). Consequently multifold-factorizable groups need not be CLT and the multifold property does not descend to quotients.

Proof. It suffices to realize every ordered prime word, since adjacent factors can be merged. A4 has exact prime factorizations of orders (2,2,3) and (3,2,2), using its normal Klein four and a Sylow 3. It fails (2,3,2) by Bergman's known obstruction. The 15 prime words for A4^2 have four twos and two threes. All but (2,2,2,3,3,2) and its reverse (2,3,3,2,2,2) partition into two subsequences each of shape (2,2,3) or (3,2,2); this elementary combinatorial check is reproduced in the verifier. For these words apply the two A4 factorizations in disjoint direct-product coordinates, since those coordinates commute.

For (2,3,3,2,2,2), write A4^2=(F4^+ x F4^+) semidirect (C3 x C3). Encode the two vector coordinates a,b in {0,1,2,3} with XOR addition, where the order-three automorphism cycles (1,2,3). Encode quotient coordinates c,d in {0,1,2} by z=a+4b+16(c+3d). Define rho(c,e)=0 for e=0 and ((e+c-1) mod 3)+1 otherwise. Multiplication is (a,b,c,d)*(e,f,g,h)=(a XOR rho(c,e), b XOR rho(d,f), c+g mod 3, d+h mod 3). The following six subsets give the required prime word:

| Position | Size | Elements (integer codes) |
|---:|---:|---|
|1|2|0,1|
|2|3|0,19,44|
|3|3|0,54,109|
|4|2|0,85|
|5|2|0,50|
|6|2|0,7|

Independent standard-library replay verifies all prefix products are injective and the final product is exactly {0,...,143}. This is a finite exact certificate, not a heuristic search claim. Inversion and reversal give the remaining word.

For induction from r-1>=2 to r, choose any occurrence of 3 in a word with 2r twos and r threes. At least r twos lie on one side of it, so select that 3 and two twos on the same side, yielding an A4-admissible subword. Use the induction hypothesis for the remaining word in A4^(r-1) and combine in direct-product coordinates. Thus all powers r>=2 are multifold. Finally A4^r has odd abelianization C3^r, hence no subgroup of index two (such a subgroup would give a surjection to C2). It is not CLT. Its quotient A4 is not multifold. QED.

## Theorem 2 (partial CLT question)
Every CLT group is 3-factorizable. If |G|=p^a q for distinct primes p,q and G is CLT, then G is multifold-factorizable. More generally, if |G|=p^a q^b and G is CLT, every prime word with all q's consecutive is realized.

Proof. CLT groups are solvable (Hall's criterion; see e.g. Bray, *A note on CLT groups*, Pacific J. Math. 27 (1968), 229-231). All solvable groups satisfy the two-factor conjecture (Hooshmand 2021; Bildanov et al. 2020). Given abc=|G|, choose H of order ab and an exact two-factorization H=A B, and let C be a right transversal of H in G (i.e. representatives of cosets Hx). Then G=A B C exactly. This proves the first assertion.

For the consecutive q block, the prime word is p^i, q^b, p^(a-i), where exponents indicate repeated letters rather than single sizes. Choose H of order p^i q^b. Its Sylow p-subgroup P0 and Sylow q-subgroup Q have coprime orders whose product is |H|, so H=P0 Q exactly. Extend P0 to a Sylow p-subgroup P of G. Then H intersection P=P0, hence G=H P. Since P is a p-group, choose a subgroup chain P0=P_0 < P_1 < ... < P_(a-i)=P with successive indices p. Right transversals T_j for P_(j-1) in P_j give P=P0 T_1 ... T_(a-i) exactly, and therefore G=P0 Q T_1 ... T_(a-i). Factor P0 and Q into respectively i and b prime-sized sets by their own subgroup chains. This realizes the requested word, including empty outer blocks. When b=1 every word has this form.

Consequently any negative answer to the CLT-multifold question would already solve Hooshmand's intermediate-k0 existence question affirmatively. The examples A4^r are not such counterexamples; they demonstrate that a nonmultifold group's direct square can be multifold, and eliminate one natural search family.

## Reproduction and scope
Run `python3 sims/a4_powers_verify.py` from the problem directory; the checker uses only Python's standard library. The six-factor certificate was found by randomizing the two 3-sets projecting onto separate quotient coordinates and recursively testing disjoint right translates of the 18-element prefix. Discovery is not part of the proof. A focused search for A4 direct powers and multifold factorizations found the known A4 obstruction and classification of groups of order <=100, but no explicit direct-square or all-power theorem. This is a candidate companion, not a complete solution of either general MO question, and no verified original-problem count increment is claimed.
