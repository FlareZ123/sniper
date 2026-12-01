# Positive local structural injection (Agent 21)

**Candidate strengthening of the non-ranking injection in [review B](structural-injection-agent21.md), not another original problem.** December 1, 2026. A bounded number of positive operations on tree and sequence payloads replaces the signed involution there. In particular the entire forward map and inverse are polynomial-time, without ranking Catalan trees or permutation classes.

Use the explicit source and target outer bijections of Sections 1–3 of review B (proof blob 83acb7831f3c29c534da44f1e9b9044a0c525654). A branch Y is an edge with a plane tree above it, C=Seq(Y) an uncolored forest, B=Seq(2Y) a forest with two possible colors on each branch, W=Seq(X) a unary spine. The two-mark source tree class T, together with the disjoint surplus leaf class J, and the target nonavoiders reduce respectively to Y²B³ + W R and Y²B³ + W S. The common first class is paired directly, and W passes through unchanged. In the residual classes,
```
R=Y³ C(1+Y)B(C+1)+2Y⁴ C²(1+Y)B²+2Y⁴ C³B
  +Y⁵ C²(1+Y)B³+2Y⁵ C³B²+Y⁴ C³B²
S=(1+(Y+Y²)B)(Y³ C B²+Y³ C² B+Y⁴ C² B(C+2)).
```
All expressions are disjoint tagged sums and Cartesian products, not numerical coefficient identities. Every monomial has common factor Y³CB; retain the first three branch payloads, first C forest and first B forest, untouched. The residual polynomials after dividing off this common factor are
```
r=Y³CB²+Y²CB²+2Y²C²B+YC²B+2Y²CB+2YCB+2YC²+YC+C+Y+1
s=Y²B²+YB²+Y³C²B+Y²C²B+2Y³CB+3Y²CB+YCB+B+YC²+2YC+C.
```

## Four positive primitive bijections

* C ↔ 1+YC: split an empty forest from a nonempty one and take its first branch.
* B ↔ 1+2YB: split the first colored branch, placing its color into the tag.
* B ↔ C+YCB (BP): if all colors are 1, erase them and take C; otherwise take the prefix before the first color-2 branch as C, that branch as Y, and the remaining colored forest as B. The inverse restores the indicated colors.
* 2B ↔ C+CB: in the first copy of B, the all-color-1 case maps to C; otherwise take the payload at the first color-2 branch, put it at the front of the preceding (now uncolored) prefix, and retain the colored suffix. This gives a nonempty C followed by B. The second copy of B maps to empty C followed by unchanged B. Inversion of the nonempty-C case moves its head to the first color-2 position after the remaining uncolored prefix. Thus all cases are exhaustive and disjoint, and the primitive does not rank or inspect payload trees.

## A finite positive refinement

Expand all integer multiplicities into distinct monomial tags. Initially pair identical monomials across r and s, using any fixed order of the finite term tags; the payload map is identity. Keep paired tags out of subsequent operations. For each row below, replace the designated unmatched monomial(s) by the indicated positive primitive times the displayed factor. Then pair identical unmatched monomials again. In a product, reserve the first factors for the displayed factor and apply the primitive to the remaining factors of each kind. An inverse primitive consumes exactly the tags in its indicated disjoint sum.

| Step | Side | Factor | Primitive direction | Unmatched tags (both sides) |
|---|---|---|---|---:|
| 1 | r | Y²CB | C → 1+YC | 13 |
| 2 | r | YB | C+YCB → B | 10 |
| 3 | s | Y²B | B → C+YCB | 9 |
| 4 | s | Y | C → 1+YC | 8 |
| 5 | s | Y²C | 1+2YB → B | 6 |
| 6 | r | YC | C+CB → 2B | 6 |
| 7 | r | YC | B → 1+2YB | 4 |
| 8 | s | 1 | B → C+YCB | 3 |
| 9 | r | 1 | 1+YC → C | 0 |

For example, after row 2 the positive unmatched tags are 1,Y,YC²,YC²B,Y³CB², and the negative-side tags are B,YC,Y²B²,2Y³CB. Row 3 splits Y²B² into Y²CB and Y³CB², pairing the latter. Row 4 splits YC on s into Y+Y²C, pairing Y. Row 5 combines Y²C and 2Y³CB into Y²CB, leaving two copies of that tag on s. Row 6 combines YC² and YC²B into two copies of YCB on r. Row 7 splits one copy of YCB into YC+2Y²CB, pairing both Y²CB copies. Row 8 splits B into C+YCB, pairing the remaining YCB. Row 9 combines 1+YC into C, pairing the last tag. Thus the table is checkable by a finite multiset calculation, independent of input size.

To map an original r-tag, follow its successive forward refinements until its paired tag is encountered, cross the fixed identical-monomial pairing, then undo the successive s-refinements to reach an original s-tag. This always terminates: time indices increase before crossing, decrease afterwards; no more than nine refinement operations in total. The reverse algorithm interchanges r and s. Since each refinement is a positive bijection on a tagged union and the final leaf pairing is bijective, this is a genuine bijection, not a signed cancellation search. Reattach the common Y³CB and W factors. The image of T alone gives the injection, while T+J maps onto the entire target nonavoider class. Ordinary avoiders use the standard Dyck bijection as in review B. The complement is explicitly the image of J.

Each primitive is implemented by scanning or splitting a forest of total size at most n, preserving payloads. The table is fixed independent of n, and all outer conversions in review B use RSK/inverse RSK, plane-tree traversals, finite case distinctions and local sequence concatenation; to identify the canonical essential-point type in the inverse, even brute enumeration of triples and checking the candidate deletion positions takes polynomial time. Hence both full algorithms are polynomial-time in n. No numerical ranks and no unbounded alternating paths occur.

## Reproducible residual-core check

Run `python3 sims/check-positive-injection-agent21.py --max-tokens 13` from the problem directory. The script constructs the nine refinements from the exact previous expanded grammars, verifies the unmatched counts in the table, and exhausts all residual skeletons of each size up to 13 distinct branch tokens. Every output is checked for payload conservation, exact inverse with the same step count, and membership in the remaining target skeleton set, with complete exhaustion of that set. 275,211 round trips, observed maximum four operations. The checker uses distinct dummy branch payload labels; the operations do not inspect their values, so arbitrary trees can replace them. The outer permutation conversions are specified in the earlier manuscript, not implemented in this residual checker.

The original rank-injection proof already has two nonauthor ACCEPTs. This stronger positive structural candidate still needs its own review; no count increment claimed.
