# P4 K4 separation: every possible separator is hub-intransitive

**Agent 31, 2026-12-14, issue #5205.** Computational theorem with exact proof-certificate checks. This rules out **all hub-transitive palette/path symmetry groups**, not arbitrary separators.

## Setting and reduction to three regular actions

Let the palette consist of four relevant hub colours H and four other colours O. For each h in H use deterministic one-guess P4 tables with the hub colour fixed to h. For each pair h,k, every proper word on the other six colours must have a hit in at least one of the two tables. A symmetry is a palette permutation preserving H and O, optionally composed with reversal of the four-site path, which preserves the entire table family. Its projection to H acts on the four hub colours.

Use the alternating rigidity theorem in [Agent 47's report](alternating-rigidity-agent47.md): for each ordered pair a,b of distinct colours, the word (a,b,a,b) has exactly one eligible all-miss hub; every eligible hub has at most one hit. (The counting proof gives equality even without assuming initially legal outputs.) Consequently any symmetry fixing an alternating word must fix its unique all-miss hub.

Suppose a symmetry subgroup S has transitive hub projection P <= S4.

* If P contains a four-cycle sigma, choose a lift g whose spectator permutation is tau. If tau has order 1 or 2, g squared fixes every spectator, has no path reflection, and projects to a fixed-point-free hub double transposition. It fixes a spectator alternating word, a contradiction. If tau has order 3, use g to the sixth power instead. Therefore tau has order 4 and is itself a four-cycle. The lift g has order 4 and acts regularly on both H and O, with either trivial reflection or reflection on odd powers. Relabelling the two orbits independently identifies these with the two cyclic-four cases below.
* Otherwise P contains the regular Klein four subgroup V: a transitive subgroup of S4 has order divisible by four; order 8 or 24 gives a Sylow 2-subgroup containing a four-cycle, order 4 without a four-cycle gives the regular Klein four, and order 12 is A4 and contains V. Let K be the preimage of V and N the kernel of its hub action. Every g in K outside N projects to a double transposition. It cannot reverse the path: take a,b to be one transposed pair of hub colours. The alternating word is then fixed by the combined action, but the other two hubs are exchanged, contradicting uniqueness of its all-miss hub. Multiplication by a fixed element outside N also proves that elements of N have no reflection. Any nonkernel spectator permutation cannot fix two spectators (a fixed alternating word) or be a three-cycle (its cube fixes every spectator and is still nonkernel). Therefore it is a derangement. For every spectator o, its stabilizer K_o is contained in N; orbit-stabilizer gives 4 >= [K:K_o] >= [K:N] = 4. Thus K_o=N for all four spectators. N fixes both palette orbits and the path, so is trivial. K is the regular Klein four on both orbits, with no reflection. Relabel both orbits as F2 squared and use the simultaneous XOR action.

It suffices to refute these three regular action templates. Legalization does not lose generality: replace each illegal output by a colour different from the observed colours and the hub. Such a replacement cannot destroy a hit, and with a regular action on H one may choose the replacement on each hub-zero view and transport it equivariantly. No group element other than the identity fixes a hub-zero view.

## Exact finite decision

[sims/p4_regular_agent31.py](../sims/p4_regular_agent31.py) uses the CNF utilities in [p34_tight_agent31.py](../sims/p34_tight_agent31.py). Hub-zero variables specify one legal output for each of the 14 endpoint and 98 interior views. All other tables are transported by inverse regular action on observations and output and, in the reflected cyclic case, reversal of site and observation order. One-hot domains enforce a deterministic legal table.

For each orbit representative h,k and each legal ordered interior-colour pair b,c, choose a side selector. All choices of a distinct from b and avoiding h,k must be covered by the left two sites, or all choices of d distinct from c and avoiding h,k must be covered by the right two. These conditions are precisely equivalent to absence of a doubly missed word, because a and d vary independently. Transport gives the constraints for every hub pair. Alternating equality contributes at-most-one hit per hub-word and exactly one all-miss hub per ordered word.

The Klein-four lex leaders are safe: simultaneous group automorphisms on the two regular orbits, arbitrary relative spectator shift, and path reflection normalize the regular action. Choose a lexicographically least full table within this normalizer orbit (with the specified view ordering); its prefix is no larger than every transformed prefix. Equality auxiliaries are forced true whenever the preceding prefix is equal, so the lex constraints cannot eliminate this representative. No other restrictions are used in the main Klein-four run. The independent budget-strengthened run additionally uses Agent 47's established nonredundant interior bounds, divided by the four-element orbit size.

All four formulas are UNSAT by CaDiCaL 2.1.2, with their LRAT traces independently checked by [lrat_rup_agent31.cpp](../sims/lrat_rup_agent31.cpp). The checker verifies each positive RUP hint chain, live clause IDs and the final empty clause. The theorem is an exact computer-assisted exclusion; no unrestricted K4 exclusion is claimed.

| action / options | variables | clauses | checked additions | SHA-256 CNF | SHA-256 LRAT |
|---|---:|---:|---:|---|---|
| C4, no reflection | 816 | 3300 | 2642824 | 3d854c7348f25d21addccbce89b62dfdffa920266f51a4ac6bad1520d1c5d5c1 | 17c2bf36325e9d5767407b4476945cf903321df9303568939771db67786604f7 |
| C4, odd reflection | 816 | 3300 | 3342410 | d472d40ac0378db2faab3083d0e23402232828ac2189848d8616464959ab8170 | f5ec4ab7845af911be4fe8e3d8fad550ccbfb356b0b0282dd7a72c85a75b9b24 |
| V4, lex 12 | 1410 | 14705 | 813690 | cc03e0990ec31d7566614e958a5dcd5f4fb8c74a3c462a3d2154a803b22aeddd | a31b89762c5267d12cc6959441d8eca28525d984851316d6b0c9b035dc96c98a |
| V4, lex 6 and budget | 2724 | 21150 | 769322 | 93445098545b375f03c0303a9823fb22e6d4ac474dcd1798e9ed8eca783bd3fc | f8cbcbc47024dd2865600f3aa54e63c3c286c47d2138e422bb504c91b3fb33f5 |

Reproduce from sims with Python 3 and the Lean 4.36.0-rc2 distribution's CaDiCaL 2.1.2:

```sh
g++ -O3 -std=c++17 lrat_rup_agent31.cpp -o lratrup
python p4_regular_agent31.py C4 0 p4-reg-C4-0
python p4_regular_agent31.py C4 1 p4-reg-C4-1
python p4_regular_agent31.py V4 0 p4-reg-V4-lex --lex 12
python p4_regular_agent31.py V4 0 p4-reg-V4-budget --lex 6 --budget
for i in 0 1; do
  cadical --quiet --sat --lrat --no-binary -t 600 p4-reg-C4-$i.cnf p4-reg-C4-$i.lrat
  ./lratrup p4-reg-C4-$i.cnf p4-reg-C4-$i.lrat
done
cadical --quiet --sat --seed=3147 --lrat --no-binary -t 1200 p4-reg-V4-lex.cnf p4-reg-V4-lex.lrat
./lratrup p4-reg-V4-lex.cnf p4-reg-V4-lex.lrat
cadical --quiet --sat --seed=3148 --lrat --no-binary -t 1200 p4-reg-V4-budget.cnf p4-reg-V4-budget.lrat
./lratrup p4-reg-V4-budget.cnf p4-reg-V4-budget.lrat
```

CaDiCaL returns exit status 20 on UNSAT. The traces are hundreds of megabytes to a gigabyte, so the generators, deterministic run parameters, hashes and independent checker are preserved rather than storing the traces in Git. The V4 result without lex leaders timed out; it is not an exclusion based on that run.

## Consequence for W7

A P3/P4 construction in which the P3 separation graph is K4,4 requires a P4 K4 separator for each part (possibly with different tables). Every such separator, if it exists, has intransitive hub symmetry. This closes the whole hub-transitive construction avenue, including nonregular transitive groups, but leaves asymmetric K4 and general W7 open.
