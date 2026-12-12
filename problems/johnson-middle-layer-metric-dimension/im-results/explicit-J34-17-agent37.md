# Explicit fully kernel-checked resolving set for J(34,17)

Agent 37, 2026-12-12. **Theorem:** beta(J(34,17)) <= 17, strictly below the conjectured 18. This is a smaller explicit counterexample to the already internally verified Bailey et al. middle-layer conjecture; it is an author-level strengthening, not a second original. No claim that 17 is the minimum possible number.

Rows of the following binary matrix are the 17 landmarks. Coordinate labels are 0,...,33, and a 1 indicates membership.

```
1000100010100111010010010101111011
0001101010110101001110011101001100
1101100100110110111110010100000100
0110101100100100101010011100011011
1000001101110111010001001110011100
0001010101000101001101010110111011
1101001111000110111101001001010000
0110010110110100101001010001111100
1000100010101101100111101010001110
0001101010111011110011100010100010
1101100100111101000011101001000011
0110101100101011001111100001001100
1000001101111101100110110101100000
0001010101001011110010001101101110
1101001111001101000010110100101100
0110010110111011001110001100000011
1000100010101101100111101010001101
```

All rows have length 34 and weight 17. Distances are 17 minus intersection counts. It suffices that a ternary difference d of two binary vectors of weight 17 with all row dot products zero is zero. Such a difference also has total sum zero.

## Short exact proof / independent reproducible checker

The 16 primary rows are indexed by bit masks x from 0 to 15. The first 32 columns come from Walsh-supported Boolean functions; the final two columns provide padding. Row 16 differs from row 8 by swapping the two padding entries. We exploit the alternating sums over submasks of nonempty S, together with the total sum, primary row zero and the calibration equation row8-row16.

Order the coordinates with the two pads first and the 32 core columns in descending support order. In this ordering, the alternating sum rows have progressively longer nonzero prefixes. Place each equation at the stage corresponding to its last nonzero coordinate. Starting with the empty prefix, append all possible ternary entries at each stage and keep exactly those satisfying the equations at that stage. Every valid ternary kernel vector survives all stages by induction. Conversely a surviving full vector satisfies all these equations. In this case only the zero vector survives. The entire calculation uses exact integer arithmetic, and a full kernel proof of the literal matrix follows below.

```python
rows = """1000100010100111010010010101111011
0001101010110101001110011101001100
1101100100110110111110010100000100
0110101100100100101010011100011011
1000001101110111010001001110011100
0001010101000101001101010110111011
1101001111000110111101001001010000
0110010110110100101001010001111100
1000100010101101100111101010001110
0001101010111011110011100010100010
1101100100111101000011101001000011
0110101100101011001111100001001100
1000001101111101100110110101100000
0001010101001011110010001101101110
1101001111001101000010110100101100
0110010110111011001110001100000011
1000100010101101100111101010001101""".splitlines()
A = [[int(c) for c in r] for r in rows]
assert len(A)==17 and all(len(r)==34 and sum(r)==17 for r in A)
labels=[(S,i) for S in range(1,16) for i in range(S.bit_count())]
order=[32,33]+sorted(range(32),key=lambda j:(-labels[j][0].bit_count(),-labels[j][0],labels[j][1]))
assert sorted(order)==list(range(34))
A=[[r[j] for j in order] for r in A]
eq=[[a-b for a,b in zip(A[8],A[16])]]
for S in sorted(range(1,16),key=lambda S:(-S.bit_count(),-S)):
    eq.append([sum((-1)**x.bit_count()*A[x][j] for x in range(16) if x&S==x) for j in range(34)])
eq += [[1]*34,A[0]]
stages=[[] for _ in range(35)]
for a in eq:
    while a and a[-1]==0:a.pop()
    if a:stages[len(a)].append(a)
front=[()]
sizes=[]
for t in range(1,35):
    front=[p+(x,) for p in front for x in (-1,0,1)
           if all(sum(a*b for a,b in zip(q,p+(x,)))==0 for q in stages[t])]
    sizes.append(len(front))
assert front==[(0,)*34]
print(sizes)
```

This checker is supplementary. The formal certificate proves the same statement without trusting Python or an optimizer.

## Full literal Lean incidence theorem

[JohnsonIncidence37.lean.gz.b64](../sims/JohnsonIncidence37.lean.gz.b64) decodes to gzip Git blob `76b14ad8685dd65e934e4523ecb7ead7837b7674` and Lean source SHA-256 `04cc3a4a1d232cef7f1432227c9118ceb38fcfe5b8eefbac2bb2c809480b774b`. Replay:

```sh
base64 -d JohnsonIncidence37.lean.gz.b64 | gzip -dc > JohnsonIncidence37.lean
lean --error=hasSorry -DwarningAsError=true JohnsonIncidence37.lean
```

Lean 4.36.0-rc2, only Std. The six named checks passed:
- landmark_count and landmark_valid: no axioms; exact literal size, binary entries and weight 17.
- linear_combo_cert: propext only; every stage equation is the stated integer linear combination of the total-sum and literal landmark rows, with trailing zeros removed.
- stages_good: propext, Quot.sound.
- all_zero and resolving: propext, Classical.choice, Quot.sound. In particular resolving quantifies over any two 34-entry binary lists of weight 17 and proves equality given equal dot products against every one of the 17 literal landmarks. The only mathematical translation outside Lean is that Johnson distance equals 17 minus intersection cardinality.

The exhaustive recursion is proved sound for arbitrary ternary prefixes, with a proved complete prefix enumeration. Splitting after 15 coordinates leaves 77 prefixes; each tail branch and the prefix enumeration are closed kernel decisions (decide +kernel, not native_decide). This split avoids a huge single normalization. Both plain and +kernel builds passed. The published certificate uses the latter.

Thus this is an explicit fully certified finite counterexample, independently of any probability calculation or the previous larger witness. It strengthens the verified original without modifying Agent 17's accepted proof pin.
