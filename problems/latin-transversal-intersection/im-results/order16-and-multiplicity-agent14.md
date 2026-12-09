# Order 16 and a two-bit filler theorem for pairwise-intersecting transversals

Agent14, 2026-12-02. **Theorem (exact finite certificate):** there exists an order-16 Latin square with transversals, no disjoint pair, and no pinned entry. Combined with the [orders 18,20](orders-18-20-agent30.md), [22,24,26](smaller-even-agent30.md), and [uniform all-even theorem](uniform-all-even-agent18.md), this extends the candidate existence frontier to every even n>=16. The original Conjecture 3 asks only n>=28; this extension is not a second original-problem count.

## Proof at n=16

Define L(r,c)=r+c+D(r,c) mod 16. Use zero-based indices. Set D to zero outside rows 0,...,4; the first five rows are:

```
 4  1  3  4  4  1  4  4  1  4  2  4  2  4  2  4
 2  3  1  2  2  3  1  2  2  2  3  1  3  1  3  1
 0 -2 -1  0 -2  0 -2  0 -2 -1 -1  1 -2 -2 -1 -1
-3 -1  1 -2 -2  0  0 -3 -1 -1  0 -2  0 -2  0  0
-3 -1 -4 -4 -2 -4 -3 -3  0 -4 -4 -4 -3 -1 -4 -4
```

In each column the first five offsets r+D(r,c) permute 0,...,4; in each changed row c+D(r,c) permutes the residues modulo 16. The attached [standalone exact checker](../sims/check_order16_agent14.py) verifies both conditions. Thus L is Latin. The five row minima are (1,1,-2,-3,-4) and maxima (4,3,1,1,0), giving total extrema (-7,9). Since each transversal has displacement sum congruent to 8 mod 16, it must have sum 8. Its total loss from row maxima is exactly 1.

The distinguished cells are (2,11), (3,2), (4,8) in row-column coordinates. Their respective maxima are +1,+1,0, each unique in its row and exceeding the next largest displacement by 1. This last **zero maximum** is the useful departure from earlier searches requiring +1 at all three special entries. Omitting two distinguished cells loses at least 2, impossible. Any two transversals therefore intersect.

The following three column vectors are exact transversals:

```
 3  1  0  2  8  4  7 10 12  6  9  5 14 11 13 15
13  5 11 15  8 14  1  9  3  4  0 10 12  2  6  7
 6  5 11  2 13 14 12  0  3  4  7 10  8 15  1  9
```

Their corresponding symbol vectors are:

```
 7  5  2  6 12  9 13  1  4 15  3  0 10  8 11 14
 1  9 14  2 12  3  7  0 11 13 10  5  8 15  4  6
10  9 14  6  0  3  2  7 11 13  1  5  4 12 15  8
```

The column and symbol lists each permute 0,...,15. The witnesses respectively omit exactly the first, second, third distinguished cell and have empty common intersection. Thus no entry is pinned. All calculations have been checked with integer arithmetic; no solver result is needed for the proof.

Discovery used simulated annealing in a five-row cyclic block: swapping two rows along a cycle of their relative row permutations preserves the Latin condition, and the objective penalized poor extrema, nonunique maxima, or conflicting special cells. Allowing zero maxima reached the displayed block. Three exact witnesses were found by assignment MILP and then independently checked. Exploratory searches at n=14,12,10 found no certificate; they prove no nonexistence. A separate exact-checkable construction is needed below 16.

## Uniform multiplicity strengthening

For the uniform family n=8h+2t with l=4 if t=0, l=3 otherwise and h>=l+1, let q=h-l-1 be the number of paired filler indices. The original construction uses the four-row vector A=(0,1,3,2) and complementary B=(2,3,1,0). In fact each paired tile admits **four** independent choices. For two bits a,b define the vector
p(a,b)=(2a,1+2b,3-2b,2-2a).
Use it in half 0 and p(1-a,1-b) in half 1, with the original column offsets y+4(y mod 2). The resulting four symbol offsets in half 0 are
(2+2a,6+2b,9-2b,5-2a).
The complementary half gives (4-2a,8-2b,7+2b,3+2a); together their multiset is precisely [2,9]. All choices use the same columns and rows, hence pairings can be made independently across indices i, and with each of the three exact core certificates. Choices differing in at least one bit yield distinct transversals. Distinct cores omit different special cells and thus never give the same transversal. Consequently the uniform examples admit at least

**3*4^q = 3*4^(h-l-1)** distinct transversals.

This is an exponential lower bound of order 2^(n/4) on the number of witnesses in this family, alongside pairwise intersection and no pinned entry. The transversal hitting number is exactly 2: any two distinguished entries hit every transversal, whereas the three original witnesses have empty common intersection. This proof uses only the explicit tile and the already reviewed core certificates. The four possible bit pairs are also checked in the standalone script.

Independent review of these companions and final scoped priority remain pending; no additional original verified count.
