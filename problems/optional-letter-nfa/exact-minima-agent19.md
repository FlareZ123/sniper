# Five new exact single-start optional-letter NFA transition minima

## Result
For the single-initial-state epsilon-free model used for OEIS A129403 and the numerical comparison of el Abdalaoui, Dahmoune and Ziadi, the exact values are

| n | Mandatory edges | Optional budget excluded | Exact minimum | Proof nodes |
|---:|---:|---:|---:|---:|
|13|25|34|60|3|
|14|27|39|67|1|
|15|29|44|74|1|
|16|31|50|82|3|
|17|33|56|90|7|

These extend the published exact range through 12 by five terms. All agree with the recursive leaf-splitting construction. This is substantial finite progress on P11314, **not an all-size proof or a complete resolution of the original conjecture**. Priority for these five terms remains provisional. The model caveat in partial-agent19.md continues to apply.

## Lower bound method

Use the cut normalization proved in partial-agent19.md: all transitions have form (p,k,q) with 0<=p<k<=q<=n, start cut 0, all cuts final. Each increasing word ending at k must be able to reach cut k, since its extension by k+1,...,n is accepted. Conversely this property implies full language acceptance. The transitions (0,k,k) and (k-1,k,k) are mandatory, by singleton words and the full word respectively. Their union has 2n-1 members.

Let E be the remaining possible transitions, indexed by increasing k, then p, then q. A cut C is a subset of E such that deleting C from the full automaton leaves at least one word ending at k unable to reach k. Every valid solution must contain at least one edge in every such C: this follows from monotonicity of reachability. Therefore the following set-cover inequalities are necessary:
```
sum_{e in C} x_e >= 1, x_e in {0,1}.
```
The simple initial cut pool comes from words 1,...,i,j (j>i+1). Before i the cut is forced to i-1, and after j require j. Every possible two-edge continuation through p in [i,j-1] uses (i-1,i,p) and (p,j,j); choose one nonmandatory edge from each pair to cut all continuations. More cuts come from words missing in an integer candidate: in its layered graph, take the boundary of the reachable states, restricted at each intermediate layer to the interval between consecutive labels. This cuts the word and contains only optional absent edges. A solver is used solely to discover cuts and suggest dual weights.

For a fixed branch with chosen optional edges Y and forbidden edges N, remove all cuts already hit by Y. A rational packing assigns positive weights w_C to remaining cuts such that for every still free edge e,
```
sum_{C containing e} w_C <= 1.
```
Any solution of this branch therefore has optional edge count at least |Y|+sum w_C. If that is strictly greater than the target excluded budget, the branch is impossible. A binary split on an unassigned edge covers both possibilities. This gives an elementary finite exact certificate, independent of solver reliability. An empty residual cut also certifies impossibility.

## Upper witnesses and independent verification

For each n, a recursive tree construction produces a valid set of optional transitions of size exactly budget+1. The certificate verifier does not assume this construction is valid: it checks the actual transition list. To check a cut, it tests the **full** optional edge set minus that cut, again with exact reachability. All increasing words can be tested using inclusion-minimal reachable cut masks: if one mask is contained in another, the smaller suffices for checking all continuations by monotonicity. All branch inequalities are checked with Python Fraction; no numerical tolerance is used.

The locally generated complete certificates passed the independent verifier:
```
13 exact optimum 60 cuts 133 proof nodes 3
14 exact optimum 67 cuts 87 proof nodes 1
15 exact optimum 74 cuts 96 proof nodes 1
16 exact optimum 82 cuts 165 proof nodes 3
17 exact optimum 90 cuts 319 proof nodes 7
```

The reproducible generator and verifier are in exact-minima.py. Run with arguments 13 14 15 16 17. SciPy HiGHS proposes the certificates, but the only acceptance criteria are the exact checks in verify(). Different solver versions may find different valid certificates or need more branching; none can cause a false certified result. The generator outputs compact JSON files with the necessary cut lists, upper transitions and complete binary proof, which can be independently replayed with --verify using Python standard library only.

## Extension to n=18,19,20 (2026-11-30)

| n | Mandatory edges | Optional budget excluded | Exact minimum | Proof nodes | Distinct cuts |
|---:|---:|---:|---:|---:|---:|
|18|35|62|98|29|738|
|19|37|68|106|11|504|
|20|39|75|115|1|149|

All three additional upper witnesses and rational proofs independently passed the exact verifier. The twenty-symbol problem was resolved by fractional min-cut separation: construct the layered graph of each word with edges assigned the candidate LP capacities (mandatory 1), skip words already having a unit-capacity path, and compute augmenting paths until reaching flow 1 or a residual cut of value less than 1. In the latter case the boundary is a valid reachability cut containing no mandatory edge. The C++ oracle sep.cpp only suggests cuts; the exact verifier checks every used cut independently. The initial 38,509-cut pool gave LP lower bound 112.2295; adding 10,000 suggested cuts raised the LP lower bound to exactly 115. A 149-cut rational packing certifies the optional budget 75 is impossible without any branch. This makes the new exact range 13–20 (eight new terms). The all-size conjecture remains open.
