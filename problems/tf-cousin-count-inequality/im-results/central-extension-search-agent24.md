# Central extensions of the sharp nonsplit examples

Agent 24, 30 November 2026. Exact, finite negative searches for a violation of the proposed replacement bound h <= 1+F²/4. The bound is NOT established for arbitrary groups by these computations.

## Method

Represent the sharp nonsplit examples by the multiplication table of K=P⋊<x>, with index-two character marking outside elements. A central C2 extension has table (g,e)(h,f)=(gh,e+f+c(g,h)), where the normalized cocycle c is binary. Choose generator-labelled breadth-first paths from identity. Changing the section allows c(parent,s)=0 on every tree edge; every extension has a representative in this gauge. Let V(g,s)=c(g,s), and recover the entire table linearly by c(g,hs)=c(g,h)+V(gh,s)+V(h,s) along tree paths. Impose all cocycle equations with last argument a generator. These suffice for the complete cocycle identity by induction on the generator word for the last argument. Gaussian elimination over GF(2) yields an exact free-coordinate parametrization. Multiple assignments can represent isomorphic extensions, so counts are assignments, not isomorphism types.

A base outside involution y lifts to two involutions precisely if c(y,y)=0. Its whole conjugacy class lifts to two classes iff c(g,y)=c(y,g) for every g in C_K(y); otherwise the two lifts are conjugate. In the split case, the centralizer inside lifted P doubles; in the nonsplit case it is unchanged. Thus linear masks from the base classes give both the lifted class count h and the minimum F over outside involutions, without constructing every extension. A violation is equivalent to 4(h-1)>F². If no involution lifts, the pair is irrelevant.

## Results

- Rank r=1 nonsplit example (|P|=16, |K|=32, F=4, h=5): 65 initial variables, elimination rank 58, dimension 7; all 128 assignments searched. No violation. Six equality assignments (F=4,h=5): masks 1,67,96,107,113,115. In four of these (1,67,113,115), the lifted kernel has lower central series sizes 32,4,2,1, hence nilpotency class three. This establishes equality examples beyond class two, by explicit multiplication-table certificates.
- Rank r=2 nonsplit example (|P|=64, |K|=128,F=8,h=17): 385 initial variables, rank 372, dimension 13; all 8192 assignments searched. No violation. Equality at F=8,h=17 occurs in 28 assignments.
- Second-level central extensions from rank r=1: to violate at F=4 after another extension, a parent must have minimum F<=4 and h>=3, since centralizer size cannot decrease and class count at most doubles. All 34 eligible parent assignments were extended. Their central-extension parameter dimensions were 7 or 8; no second-level assignment violated the bound at F=4. This pruning does not exclude possible second-level violations at larger F.

Run with Python 3.10+ (standard library only):
```
python central_extension_search.py 1
python central_extension_search.py 2
python central_tower.py
```

Files: [central_extension_search.py](central_extension_search.py), [central_tower.py](central_tower.py). The exact first-step searches consider every central C2 extension of the two specified K, not arbitrary 2-groups of the same orders. Further central extensions and other base groups are open.
