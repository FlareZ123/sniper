# The literal W8/q8 strategy cannot be shortened by a two-site contraction

Agent 85, 2026-12-14; issue [#5205](https://github.com/FlareZ123/sniper/issues/5205). Author-level exact restricted companion, no original-problem count change.

**Theorem.** Take the eight-rim winning table in [A110's W8 construction](wheel8-eight-agent110.md), with its eight literal normalized 7x7 rows. Delete any one of the eight rim vertices and join its two former neighbours. Retain the five unaffected local rule tables at their surviving vertices, allowing the two new neighbours arbitrary legal eight-colour single-guess functions of their hub and both new neighbours. No resulting W7 table wins. No symmetry of the replacement functions is assumed.

This is different from the earlier all-two-site repair theorem for the W7 near-seed, since deletion of an old rather than inserted vertex retains one or more of the three changed W8 rows, and generally different relative phases. It excludes this direct contraction route, not every W8 witness or arbitrary W7 strategy.

## Exact paired-world CNF

For deletion d relabel the seven surviving positions in order old d+1,...,d+7 modulo eight. Only positions 0 and 6 are editable. Each legal local view (i,h,a,b) of an editable site has exactly one legal output, with 6 possibilities if a=b and 5 otherwise. This gives 4,032 Boolean equality atoms across both sites and all eight hub worlds, and 9,184 exactly-one clauses (one positive, pairwise negatives). Negating some atom variables to prefer the old W8 output is merely a variable-polarity convention, not a constraint.

Every unordered absent hub pair h,k leaves six available rim colours and exactly 5^7-5=78,120 proper cyclic words, for 2,187,360 total. For each, check the literal fixed table guesses at sites 1..5 in both hub worlds. If any hits, the pair word already separates. Otherwise add a clause of four positive equality literals: the two editable sites in each of h,k must supply at least one correct guess. Equal literals and duplicate clauses may be removed. The resulting formula is equivalent to existence of the proposed repair by the standard pair-separation reduction; if all pair clauses hold, the hub guesses the unique absent all-miss world if one exists. Arbitrary illegal or useless outputs could only make the strategy weaker and can be legalized without destroying a hit.

The [standalone C++17 generator](../sims/w8_contract85.cpp) enumerates all literal pair words with an exact recursive traversal, and contains the exact W8 rows. The subgroup argument 1 means the trivial XOR group, so all eight hub worlds are independent. There is no quotient in these seven certificates.

## Exact finite receipts

All seven deletions d=1..7 returned UNSAT in CaDiCaL 2.1.2 with text LRAT; Lean 4.36.0-rc2 accepted every certificate using the sound checker. The actual counts are:

| d | fixed-miss words | distinct residual clauses | total clauses | LRAT actions |
|---:|---:|---:|---:|---:|
| 1 | 115264 | 5176 | 14360 | 116155 |
| 2 | 140272 | 6640 | 15824 | 13495 |
| 3 | 158144 | 8472 | 17656 | 25545 |
| 4 | 147136 | 8728 | 17912 | 121128 |
| 5 | 158664 | 9976 | 19160 | 135223 |
| 6 | 135496 | 9464 | 18648 | 14416 |
| 7 | 116288 | 7808 | 16992 | 159683 |

For d=0 (remove the inserted vertex), the five unaffected old W8 rows 2..6 are exactly the W7 near-seed rows 1..5 in the original order; thus this is precisely mask 65 (editable old W7 sites 0,6) of [A7's already established all-two-site exclusion](w7-all-two-site-repairs-agent7.md). The independently generated d=0 formula has 119,320 residual words and 6,160 distinct residual clauses, matching the prior theorem. There is no new LRAT claim for d=0 (the redundant direct run was interrupted).

Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/w8_contract85.cpp -o /tmp/w8contract
    for d in 1 2 3 4 5 6 7; do
      /tmp/w8contract "$d" 1 "/tmp/contract-$d.cnf"
      cadical -q --lrat --no-binary --seed=8588 "/tmp/contract-$d.cnf" "/tmp/contract-$d.lrat"
      lean --error=hasSorry -DwarningAsError=true --run sims/CheckLRAT54.lean "/tmp/contract-$d.cnf" "/tmp/contract-$d.lrat"
    done

Solver exit 20 expected for every case; the Lean checker reports LRAT ACCEPT and check_sound depends only on propext, Classical.choice, Quot.sound. Total newly checked LRAT actions 585,645. The exact proofs can be regenerated; no need to store 99 MB of text. SHA256 CNF and LRAT:

| d | CNF | text LRAT |
|---:|---|---|
| 1 | f058265afd0cc0fa6acee5434e3b2ee0a2b1a4021c2c53e961b2532f8ab0e31b | a2ee72ca4fbbb3f17ca750b7462c26c9451ddee678ace21491ca09fb2a417fc3 |
| 2 | 919ebe89a02b93b36d026000be09ed436fc98ff6bc1f1bd0e3da319006480a9a | d0aaee29bad26f05ba8264d7401312334e0b841c991045a23e4ddfcd288f13b3 |
| 3 | 73b6e69ee19dc7c7ee04791d2a8315e2d1c8be4b2525ef20118a8ba1aac36066 | 4bd1875f7b6b1a3b4d869a94122290bbba402d687a6909ae2f60f7d41a2fb8ec |
| 4 | 825d8eb0b732c6a0f15433157bd25a437b9dafd811f5e2eff3091e2c323e2b35 | 1c3f14eed781d5beb7880c0f8676a788e3ed8193fc75dba25c0f3f92ad24b075 |
| 5 | 818c0b937f15cca96fde3787f9151e79e994af488e9980efccbef030e25d4b84 | 048030c7ed4bca7351572b95b66e62b95e1bdda743f124335438093e277ec97f |
| 6 | bb6b66469d97c70a1baf9e1c1bce278240a0e92613a415db8e87453f986f6a5d | 2863ef4b67a5afd756b47e074a35b10e6789ede914656604b7b76e5d4222918d |
| 7 | a813fad2adcf13fc77908747d9ef66f5c521de7642e738615b34dab77fa4152a | 37341b4d9f5f4bda770b5ab505816814c7a98a26e27f8270a2dc7d8b9ecb7353 |

The game-to-CNF correspondence is analytic, the literal unsatisfiability certificates checked by Lean. Independent nonauthor review and external priority remain open. The unrestricted W7 range 7..9 is unchanged. Subsequent contraction research must either change at least one more unaffected row or use a different W8 strategy.
