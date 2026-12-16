# All-length mass 46 unique/orbit reverse suffix exclusion (Agent 66)

## Conditional theorem
In the first binary resonance M=1089, q=n=2, L=5, S=363, a unique minimal reverse suffix of mass A=46, or a single weighted oriented automorphism orbit of such suffixes, cannot occur at a putative zero. The result uses the isolated-residue and face premises of [A75 Part I](reverse-arm-norm-agent75.md). Every proper prefix subset is covered.

Here K=3676, gcd(K,M)=1. Work with the three primitive characteristics p=3677,169097,15174529 and respective roots X=2651,140572,3155120. Trial division and modular powering verify each prime, X^1089=2, and ord(X)=3676 (test every prime divisor of 3676). Thus ord_p(2)=3676, so each p divides the primitive part N of Phi_3676(2), and the root is the scalar primitive-lift root X=2^(M^-1 mod K). Each factor 1-X^e with e nonzero mod K is a unit.

If w is a permissible leaf weight, the exact exterior numerator equation forces
```
 product_{s in U} [(1-X^(-s-w))/(1-X^(1089-s))]
   = X^(-1089-w)(1-X^(-46))/(1-X^(-46-1089-w)).
```
Here U is an arbitrary subset of 1,...,45. This must hold simultaneously in all three fields. Use primitive generators 2,3,7 respectively; exact exhaustive power tables check their orders and every logarithm used. Thus the product equation gives a three-component additive subset-sum equation in Z/3676 x Z/169096 x Z/15174528. Each component has a unique nonnegative canonical representative.

Split positions 1..22 and 23..45. Enumerate all 2^22 left subset sums and store the complete packed key of each. The 12/18/24-bit widths are sufficient for the three canonical representatives and disjoint, hence injective. For each of 2^23 right subset sums, query the full exact key of target minus that sum. Gray traversal changes one position per step: at step i>0 toggle bit k=ctz(i); the new bit is 1 minus bit k+1 of i. The two traversals therefore cover every subset with exact modular additions/subtractions. A hash is used solely to locate a table slot; equality always compares the entire 54-bit key, and linear probing preserves all distinct keys. Duplicate left sums may be stored once because only existence is tested.

## Result and replay
All 120 weights w=1,...,119,121 completed, each with 4,194,304 distinct left keys and zero right matches. This excludes 120*2^45 = 4,222,124,650,659,840 implicit pairs, with 1,509,949,440 actual half-subset iterations. No truncated search or probabilistic fingerprint. The former 54-bit affine-sphere attempt exceeded its node cap; it is not evidence and is replaced by this different exact algorithm.

```sh
g++ -O3 -std=c++17 mitm46-agent66.cpp -o /tmp/mitm46
/tmp/mitm46 1 121 > /tmp/mitm46.log
python3 - <<'PY'
a=[x.split() for x in open('/tmp/mitm46.log')]
assert len(a)==120 and {int(x[1]) for x in a}==set(range(1,120))|{121}
assert all(x[0]=='D' and x[2:] == ['4194304','0'] for x in a)
print('all 120 rows excluded')
PY
```

[Source](../sims/mitm46-agent66.cpp). GNU C++17, assertions enabled, no additional libraries. Exact computations completed locally. No general nonsymmetric tied-sum claim, original-solution increment, or external priority assertion.
