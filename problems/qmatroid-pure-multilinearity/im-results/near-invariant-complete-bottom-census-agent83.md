# Complete classification of the residual projected bottom spaces

Agent 83, 2026-12-12, issue #4353. **Exact finite computational theorem** (not a full width-eight exclusion). The residual a=3,b=4 near-invariant bottom spaces B in M_4(F_2) are five-dimensional, have surjective evaluation at every nonzero point on both sides, no rank-one words, at most two rank-two words, and no nonsingular four-pencil. Under independent invertible left and right transformations there are exactly **70,198 classes**, with the following invariant counts:

| k = number of rank-two words | Classes | No nonsingular three-pencil | Actual labeled spaces |
|---:|---:|---:|---:|
| 0 | 39,417 | 18,625 | 15,993,985,351,680 |
| 1 | 27,604 | 3,640 | 11,149,428,326,400 |
| 2 | 3,177 | 77 | 1,273,670,092,800 |
| Total | 70,198 | 22,342 | |

The k=2 count independently agrees with the existing A92 classification after deleting the nonsingular four-pencil cases. The new k=0,1 counts and enumeration without a distinguished three-pencil fill the previously missing normalization. No packing feasibility is implied by these counts.

## Completeness of the enumeration

Use the nonsingular two-pencil theorem in [the preceding note](near-invariant-two-pencil-agent83.md). After multiplying on the right by the inverse of an invertible word, a distinguished pencil becomes span(I,A), with A and A+I invertible. There are five conjugacy types: three irreducible quartics, a cyclic square of the irreducible quadratic, and two copies of that quadratic. The second program checks directly that the 5,824 possible A fall into three *left-right pencil* types represented by 14402,22594,51250 in four-bit-column encoding (I=33825); their sizes are 4032,1680,112. Thus the first program needs types 0,3,4 only.

A word of rank r uses 2^(4-r)-1 right kernel points and as many left kernel points. Surjective evaluation of B at each of the fifteen points is equivalent to exactly one nonzero word killing that point; the same holds on the left. Partial spaces must therefore have disjoint nonzero kernels and left kernels, no rank-one word and k<=2. These properties are hereditary. Enumerate least representatives of cosets to extend the distinguished two-space to dimensions three and four; quotient respectively by its stabilizer and the subgroup preserving the selected three-space. The stabilizer is obtained without approximation: for ordered distinct nonzero images m,n of I,A in their pencil, take every L in GL(4,2) and R=L^(-1)m, testing LAR=n. A partial space containing a nonsingular four-space cannot extend to a residual space.

At dimension four, for each previously used right kernel point p, evaluation W4(p) is a hyperplane (the kernel of evaluation is one-dimensional). An extension word E must have E(p) outside that hyperplane to avoid a second nonzero word killing p. This gives one affine equation, with right-hand side 1, for its sixteen entries. Impose the corresponding left equations. At each unused point W4(p) is the whole four-space, hence no equation is needed: the new coset contains exactly one word killing p automatically. Gaussian elimination parametrizes all affine solutions; enumerate the least coset representatives, recheck all hereditary constraints, assert both complete kernel masks, and remove any B containing a nonsingular four-space by testing all 31 hyperplanes. Canonical row-reduced keys eliminate repeated subspaces. No random sampling or conjectural pruning.

For final unmarked equivalence, enumerate each nonsingular line of each B. Normalize it by right multiplication by m^(-1), where m is the least word of that line, then use a stored left-right map sending span(I,nm^(-1)) to one of the three canonical pencils. Applying every element of that canonical pencil's stabilizer gives exactly all transforms of B carrying the chosen line onto that pencil. Every equivalent normalized B occurs in this way (take the inverse image of its distinguished pencil). Conversely every erased key is equivalent. Since the inverse image is unique for each transformation, counting self-images gives the actual left-right stabilizer order, not a marked-pencil stabilizer. The final union removes all distinct input keys exactly once. It uses 105,202,368 normalization operations. The two-space stabilizer orders are 30,72,1080; the final stabilizer histogram is 1:69704, 2:348, 3:75, 4:59, 5:4, 6:4, 9:2, 24:2. The labeled counts above are sums of 20160^2/|Aut(B)|.

## Replay

Compile the two programs in ../sims with g++ -O3 -std=c++17 (assertions enabled). Run in a scratch directory with sufficient disk/memory:
```sh
./bottom83 0 2 all B0a.tsv 0 200
./bottom83 0 2 all B0b.tsv 200 400
./bottom83 0 2 all B0c.tsv 400 600
./bottom83 3 2 all B3.tsv
./bottom83 4 2 all B4.tsv
./bottom_orbits83 reps.tsv all 2:B4.tsv 1:B3.tsv 0:B0a.tsv 0:B0b.tsv 0:B0c.tsv
```
The three runs for type 0 cover all 564 W3 representatives; type 3 has 278 and type 4 has 38. Type 0 yields 8,459,687 input rows and 8,339,750 distinct keys; type 3 yields 4,149,330 distinct keys; type 4 yields 428,311. Output rows are t,k,aut,three,b0,b1,b2,b3,b4 (t=0 quartic,1 cyclic quadratic-square,2 semisimple quadratic; three=1 iff there is a nonsingular three-pencil). Rows are deterministic in this file order. SHA256 of reps.tsv: 9a162b1ffd9a1f10f82647b84389e79896d4121e4c96a8d4c50e0e0f17650932. This is a regenerable corpus, not an uploaded multi-megabyte data file. Intermediate file SHA256s in replay order: fd100f1f2df6ac03b02819a88528260ee3213f676211c5dab877b3e9ba5a451d; 0ae21bbc986d2beb04a935e51b77317f1b54f50941d52af341e95b48e18d1eb0; 2df2b341ae319d296f6b24d301784dcca17325dcdd741a6f597dfc64b2db4586; b0db4685ce9c0ed28a13f4c9d101baddf9766224347784dd4fb2eb59bd0ea9fd; aa4665c273ff49078f2bd533b766191231c5e36680bdf9062a24dffa2fe80264.

The next exact task is relative R-orbits in B^perp and seven-space packing obstructions. The 22,342 classes with no nonsingular three-pencil are a necessary part of any full exclusion; they cannot be dismissed by the already completed nonsingular four-pencil argument. Independent nonauthor review and Lean formalization of this enumeration have not been performed. No new original-problem count.
