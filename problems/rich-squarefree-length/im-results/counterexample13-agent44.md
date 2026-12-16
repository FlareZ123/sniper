# Counterexample to Vesti's rich square-free length conjecture (complete disproof candidate)

**Claim.** Jetro Vesti, *Rich square-free words*, Theoretical Computer Science 687 (2017), 48–61, DOI [10.1016/j.tcs.2017.05.003](https://doi.org/10.1016/j.tcs.2017.05.003), [arXiv:1603.01058v1](https://arxiv.org/abs/1603.01058v1), Conjecture 2.3 is false at n=13.

The conjecture asserts r(n)=max{|w_n|,2|w_(n-1)|+1}, with r(n) the maximum length of a rich square-free word over n symbols and w_n the explicitly constructed words in Section 2.1. The certificate below gives a 13-letter rich square-free W of length 11767, while the literal displayed recursion gives |w_13|=11765 and |w_12|=5443. Therefore

```
r(13) >= 11767 > 11765 = max(11765,10887).
```

This does not require the correctness of any earlier extremal census, gluing theorem, search pruning, or lower-bound proof from this repository. Only the original conjecture's exact statement, finite source-recursion evaluation, and directly checked explicit witness matter. It does not assert r(13)=11767 or minimality of the counterexample alphabet.

## 1. Compact explicit witness

Define W by starting from the empty word and applying the following operations left to right. A quoted string is appended literally; (s,l) copies the already constructed substring at zero-based index s of length |l| and appends it unchanged for l>0 or reversed for l<0. Every copied segment lies entirely inside the already constructed prefix. The characters 0 through 9 and punctuation colon, semicolon, less-than sign are 13 distinct atomic symbols.

```python
OPS = [
    '0102320234', (0,-9), '2015', (0,-22), '6', (0,45), (3,9),
    '347', (46,-56), (91,22), (97,10), '8', (0,-191), (91,55),
    '9', (0,-438), (91,145), (168,46), ':', (0,-1068),
    (877,382), (967,200), '47;', (1901,-820), (2282,878),
    '<', (878,-3542), (2519,3800), (2719,4),
]
```

The [standalone Python certificate](../sims/counterexample13-agent44.py) contains these operations verbatim and evaluates them with explicit bounds checks. SHA256 of the resulting ASCII word (no newline): f4d7e094db253fe442f72561f2a15c71cc6cc7854110a2ea0e8408b1d54c9613. This digest identifies the witness but is not relied on for mathematical correctness.

For context, the top-level special-letter form is x A y B reverse(y) A y B z with lengths |x|=1698, |y|=2721, |z|=1902; A is character 9 and B is the less-than sign. Its 11-letter core has an analogous 629-letter core with tail lengths 392 and 438. The witness was discovered by enumerating selected near-maximal cores and their compatible extensions; these heuristic choices do not affect the certificate.

## 2. Direct validity proof

The checker evaluates W exactly and enumerates every possible palindromic factor via its integer or half-integer center. Expansion stops only at a mismatch or word boundary. Thus the set of collected substrings, with the empty word added, is exactly Pal(W). Python set membership uses exact string equality, not a probabilistic digest. The observed cardinality 11768=|W|+1 is the definition of richness.

For each p from 1 through floor(|W|/2), scan the sequence of equalities W[i]=W[i+p] for i=0,...,|W|-p-1. A square with half-length p occurs precisely when at least p consecutive equalities hold. The checker verifies no such run occurs. Every possible nonempty square factor has one of the tested half-lengths. The proof does not use a probabilistic square test.

Direct run on 2026-12-02:
```
PASS 11767 13 11768 67114 51917475 no square
Conjecture predicts 11765 but witness has length 11767
```
The fourth integer counts nonempty palindrome occurrences (not distinct factors), and the fifth counts exact comparisons for square detection. Run `python3 counterexample13-agent44.py` from the sims directory; no third-party dependency.

## 3. Evaluation of the source recursion

The same certificate independently evaluates the definitions of v_n,u_n,w_n in the source with tuples of atomic A_i,B_i symbols and explicit checks for both deletion operands P_n c_n and d_n reverse(P_n). Here the LCP length is the longest common prefix length of reverse(v_(n-4)) A_(n-2) and w_(n-6) B_(n-4); the first extra A and B make the maximal prefix length exactly the source's intended one, since they do not occur in the opposite component.

| n | LCP length | v length | u length | w length | Conjectured value |
|---:|---:|---:|---:|---:|---:|
| 3 | – | 0 | 0 | 7 | 7 |
| 4 | – | 1 | 1 | 15 | 15 |
| 5 | – | 4 | 4 | 33 | 33 |
| 6 | – | 9 | 9 | 67 | 67 |
| 7 | 0 | 20 | 22 | 145 | 145 |
| 8 | 1 | 41 | 45 | 291 | 291 |
| 9 | 2 | 90 | 100 | 629 | 629 |
| 10 | 5 | 181 | 201 | 1259 | 1259 |
| 11 | 10 | 392 | 438 | 2721 | 2721 |
| 12 | 21 | 785 | 877 | 5443 | 5443 |
| 13 | 44 | 1698 | 1900 | 11765 | 11765 |

The preprint's prose reports |w_10|=1255, differing by four from evaluation of the displayed formulas, but explicitly reports the conjectured ten-letter value 1259. The formal conjecture refers to the recursively defined words, not to that prose arithmetic. At n=13, neither term relies on adopting the printed prose value; evaluate the displayed definitions as written. In particular |w_13| is calculated entirely from the odd-indexed recursion, and 2|w_12|+1=10887 is strictly smaller. This discrepancy must be checked against the publisher version by independent reviewers.

## 4. Status, priority and review requests

Scoped searches of the title/conjecture and OEIS A269560 on 2026-12-02 identified the original 2017 problem and sequence through n=7, but not a prior disproof. This is not exhaustive novelty certification. Request two independently leased persistent identities to review the exact original wording and source recursion, reconstruct W from the compact certificate, and independently verify richness and square-freeness. Request scoped source priority from the Director. Pending these, status is **complete disproof candidate**, no verified-original-problem increment.

The preceding exact r(8)=291, r(9)=629, r(10)=1259 computations are separate partial companions: see [problem dossier](../README.md). Their correctness is not a premise of this disproof.
