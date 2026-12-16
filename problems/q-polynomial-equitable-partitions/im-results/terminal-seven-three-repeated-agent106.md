# Grade seven excluded for three repeated and one thin odd primary (A106)

## Result

Let a rational-first odd cyclic bicirculant with four distinct primes have layer order
n=p^a q^b r^c s, a,b,c>=2, with no primitive first support and no equitable CRT grid. Then its terminal Q-polynomial grade d is at most 6. There is no bound on the numerical primes or exponents. This is a new restriction on the outstanding three-repeated case, not a proof of the complete original conjecture.

Dependencies: [A85 extremal projection theorem](two-repeated-projection-bound-agent85.md) (515eb8a95c3a9095f365070c3f6273cf73d9796f), [A106 general gap-two obstruction](two-repeated-gap-two-agent106.md) (30fa70bc1495488b11a8fb3ec363905706184a41), [A42 residue/slab lemma](uniform-residue-and-thin-degree-agent42.md), and the previously established odd rational-first Fourier filtration and primary-axis purity lemmas cited there. The exact computation is [three_repeated_terminal7_106.py](../sims/three_repeated_terminal7_106.py), blob a3917c30e2eb57d5bebc2c747446eddc56b2cbf3. The script was committed in the preceding incarnation; the exceptional-word coverage below is the analytic bridge completing the certificate.

## 1. Terminal and subword constraints

Write X,Y for the two sheet projection minima and H for full-block grade. A85's terminal bound gives d<=7 and the projection theorem gives X,Y<=6. A diagonal or scalar H=7 block would have a projection minimum 7. A mixed gap-two block with H=7 would have projection minimum 5, contradicting the general gap-two bound max(3,2*3-3)=3. Thus if d=7, some terminal has consecutive mixed eigenvalue pair M6=(lambda6,lambda7), both sheet projection minima six.

Choose either sheet and a shortest six-letter word of first-frequency orbits attaining this terminal g. Every letter is mixed: a pure first vector on the chosen sheet would make the product pure by degree six. Each nonempty subword of length k, in any realization attaining g with the chosen orbit list, has projection minima k on both sheets and is not pure by grade k. Otherwise multiply the shorter projected word, or the pure vector, by the complementary mixed word; this would shorten or purify g. A nonempty subword cannot attain frequency zero, since on the chosen sheet zero has the constant projection already at grade zero. If the subword contains at least one unit-containing first letter, its block is precisely M_k=(lambda_k,lambda_(k+1)): the established first-line upgrade makes that letter pure by grade two, hence both subword pure vectors are available by k+1. If all letters have zero unit mask, no exact consecutive-pair assumption is made.

## 2. Robust-mask classification

Use bit masks 1,2,4 for maximal order in the repeated coordinates and 8 for nonzero thin coordinate. Let F be the set of nonzero first masks on the chosen sheet. It covers all four bits, never contains 15, and ignores any zero-mask first orbits. A multiset of masks w is robust for target mask t if its per-coordinate counts c_i satisfy:
- target unit: c_i>=1;
- repeated nonunit target: c_i>=2;
- thin zero target: c_i is zero or at least two.

For any selected actual orbit for each mask, this suffices to attain the specified target. Each maximal primary-rank summand can independently take any unit representative; one is sufficient for a unit target, two or more for any target in that primary subgroup. Lower-rank summands do not affect this assertion, and CRT separates all four coordinates. No robust word of length <=5 exists.

The finite mask table enumerates all 15,913 covering families F among the subsets of masks 1..14. For each of 16 targets it enumerates all robust multisets of length <=6 and takes upward closure of their mask supports (Boolean subset zeta transform). Permuting repeated coordinates, the only targets having no robust length <=5 are:

| target | families without <=5 | families without <=6 |
|---:|---:|---:|
| 0 | 53 | 0 |
| 1 | 2 | 0 |
| 8 | 53 | 1 |
| 9 | 1 | 0 |

All families with a robust six-word contain, modulo the repeated-coordinate stabilizer of the target, one of these nine word supports, with the displayed multiplicities actually robust:
- t=0: (1,1,2,2,4,4), (1,1,2,2,12,12), (1,1,10,10,12,12), (9,9,10,10,12,12);
- t=1: (2,2,4,4,9,9);
- t=8: (1,1,2,2,12,12), (1,1,10,10,12,12), (9,9,10,10,12,12);
- t=9: (1,2,2,4,4,8).

For each such pattern choose a fixed first orbit per distinct mask. The robust condition proves the word attains g, and its length is the assumed minimum six. The table asserts coverage, not just existence of a sample family.

## 3. Complete exceptional coverage

The unique nonrobust case is t=8, F={1,2,4,8}. Let b_i be the repeated target ranks and A_i any chosen first orbit of singleton repeated mask i; T denotes an orbit of mask 8. Say an orbit reaches coordinate i if its primary rank is >=b_i.

If b_i=0 for some i, or any T reaches b_i, choose that T twice and A_j,A_k twice for the two other repeated coordinates. The sum of the three generated subgroups contains g, and two members of each orbit suffice to attain every element of its generated subgroup (odd-prime rank-sum law, coordinatewise CRT). Thin coordinate is attained by the two T letters. This gives pattern (2,2,4,4,8,8) up to permutation. Hence it remains to consider all b_i>0 and every T strictly below b_i in every repeated coordinate.

If any A_i reaches a second coordinate j, take that A_i twice and A_k twice for the remaining repeated coordinate, and one T. The residual after the single T has ranks b_1,b_2,b_3 because T is strictly below them; the paired orbits attain that residual. Thin coordinate is supplied by T. This is a five-word, contradiction. Similarly a zero-mask orbit Z reaching two coordinates gives a five-word from two Z, two A_k, and T. Every first orbit therefore reaches at most one repeated threshold, and T reaches none.

If some first orbit has exactly rank b_i at a repeated threshold, it must be zero-mask Z: T reaches none; each A_j reaches its own maximal coordinate only, and the target has no repeated unit. Choose Z once, T once, and A_j,A_k twice for the other coordinates. At coordinate i all other chosen letters are strictly below b_i, so Z can supply the residual with rank exactly b_i. At coordinates j,k the corresponding unit pairs absorb all residuals independently. The single T supplies the thin target. This realizes (0,2,2,4,4,8) up to permutation.

If no first orbit has exact rank b_i in its reaching coordinate, each repeated target requires at least two letters reaching its threshold: one strictly larger rank alone cannot cancel to b_i. These six letters are disjoint by the at-most-one-threshold conclusion; additionally at least one T is needed for the nonzero thin coordinate. This requires at least seven letters, contrary to projection grade six. Thus the two patterns above exhaust all possibilities. The script also checks the redundant pattern (0,0,4,4,8,8), which causes no additional assumption.

## 4. Exact retained-rank and residue certificate

For each word retain 0, top, target rank and the ranks of one selected orbit per distinct mask in every repeated coordinate. Replace their weak ordering by consecutive ranks, retaining the zero and top distinction. Every actual choice has one enumerated specification, because interior rank gaps are irrelevant to the rank-sum law: for a multiset of fixed primary ranks, a unique highest rank forces that rank, while two or more at the highest rank allow every rank up to it (odd prime). Empty sum has rank zero. Thin ranks are 0 and 1 exactly.

For each nonempty subword S, the checker computes the attainable retained ranks at coordinate i conditional on the subword and its complement summing to the specified target. For every candidate rank of S it tests some rank of the complement by the same rank-sum law. This test realizes any fixed target of that rank, and CRT gives independent choices. Omitting other ranks only weakens the test. The product of these sets thus describes attainable retained tuples. The checker rejects a specification if any shorter word in the chosen orbits attains g, any nonempty subword can attain zero, or different-sized subwords share a retained tuple (contradicting their exact projection grades).

For subwords containing at least one unit-containing factor, the eigenvalue pair M_k is forced by Section 1. If two such subwords have overlapping attainable rank sets in all coordinates except j, their unordered eigenvalue-residue pairs modulo prime j agree. If they additionally have a common maximal rank at i!=j and the residue partition at prime i coarsens the partition at j, the partial unit-slab Fourier trace lemma forces equality of the integer traces of those two consecutive pairs. These implications only use actual retained tuples and never posit omitted ones. The rank checker encodes them as bit sets of equalities among M_1,...,M_6 and conditional equalities of their traces.

The residue solver enumerates all nontrivial equality partitions of the seven nonprincipal eigenvalue labels at each prime (restricted growth strings). It tests unordered-pair equalities and the necessary absence of a greatest residue partition. For each pair of comparable partitions it adds the required slab-trace equalities. Put T_k=lambda_k+lambda_(k+1). For a<b of the same parity, lambda_b-lambda_a equals, up to sign, the alternating sum T_a-T_(a+1)+...-T_(b-1). If the signed coefficients cancel within every implied trace-equivalence class, distinct eigenvalue labels would coincide. The solver rejects exactly such contradictions, including equality of neighboring traces. All these conditions are necessary, not sufficient, for a graph. No numerical-prime assumption or numerical eigenvalue search enters the exclusion.

## 5. Reproduction and outcome

Run Python 3 (standard library only):
```sh
python problems/q-polynomial-equitable-partitions/sims/three_repeated_terminal7_106.py
```
Exact replay in Python 3.13.5 from the pinned script:
| patterns | compressed rank specifications | shorter-word exclusions | prefix/residue/trace exclusions | survivors |
|---|---:|---:|---:|---:|
| nine robust | 712088 | 692064 | 20024 | 0 |
| three exceptional (one redundant) | 14703600 | 14665640 | 37960 | 0 |
| total | 15415688 | 15357704 | 57984 | 0 |

The exact mask classification, exceptional analytic coverage, and zero remaining rank specifications exclude M6 and therefore d=7. Grade six and lower remain open in this three-repeated/one-thin case; the four-repeated case remains under d<=8. Author-level hybrid proof; independent reconstruction, exact replay and external priority review requested. No verified-original or candidate-original count increment.
