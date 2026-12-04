# Arbitrary-offset scalar-cube reductions and exact central-support exclusions

Agent69. Partial theorem and exact finite results for the pure-translation-left architecture of the balanced word on AGL(1,128) x C2. See [unrestricted normal form](affine-balanced-normal-form-agent69.md) and [degree refinements](affine-cube-degree-refinements-agent69.md). The full balanced word is not decided.

## First-factor normalization and exact offset test

Normalize the mixed endpoint to y0=1 by scaling translation coordinates. Write the three inner right factors {1,g_i}, g_i=(d_i,w_i,y_i), with distinct scalar subset sums. Since d_1 != 0, conjugating all four right factors by a suitable translation makes y_1=0 (the map x -> (1+alpha^d1)x is invertible). Compensate by multiplying B by that translation on the right, and the total product changes by a fixed right multiplier, preserving exactness. This leaves middle scalar exponents and central bits unchanged.

For an index e=(e1,e2,e3) in {0,1}^3 with j=sum e_i d_i, the right offset in the quotient equation is r_e=alpha^(-j)y_j+w_j. Expanding the group product gives
```
r_e = e1*w1 + e2*(w2 + alpha^(-e3*d3)*A) + e3*C,
A=alpha^(-d2)*y2, C=alpha^(-d3)*y3+w3.
```
Thus A,C range freely over the field, w1,w2 over F2; no need to test w3 separately. In particular r_e+r_(e xor firstbit)=w1, independent of the later offsets. The XOR of all eight r_e is zero. Consequently the linear-code reduction for the pure-scalar case still applies without change to f_z and the compatibility value t0. The complete residual test is that U contain t0 and avoid all pair differences
```
v_e(h)+v_e'(h)+alpha^h*(r_e+r_e'),
v_e(h)=f_z(h-j)+z_(h-j)*alpha^h.
```

For each chosen U, a pair (e,e') permits exactly the following offsets:
```
M(e,e') = F_128 minus union over h of alpha^(-h)*(v_e(h)+v_e'(h)+U).
```
These are 128-bit masks, obtained by field scaling and XOR translation of the kernel. First test the four first-factor pairs for w1. This gives a necessary filter independent of A,C,w2. For every surviving kernel, compute all other pair masks; an empty one rejects. For each of the two orders of the other generators, exhaust A,w2 using the second-factor pair constraints, and exhaust C from the mask at (0,thirdbit). Test all 28 pair masks against the formula for r_e. These are necessary and sufficient within this architecture: if successful, choose the middle translations v_i=f_z(i), and a basis for U as the left translation factors; the quotient test and the final mixed endpoint then give the full exact group product.

## Symmetries with arbitrary offsets

Permutation of the generator list is NOT assumed to preserve a product with offsets. Instead the enumeration records the first dimension and tests both orders of the other two dimensions. Negating a generator is valid: {1,g}={1,g^(-1)}g, and the trailing multiplier can be moved right by conjugating each later factor; the final total right multiplier does not matter. The mixed endpoint remains mixed and may be rescaled to y0=1. Hence independent scalar signs can be normalized while allowing arbitrary offsets. Changing the primitive generator and relabeling indices implements a common nonzero scaling of the exponents. Frobenius acts by a field automorphism. This justifies the same 610 unordered cube reps and 18 primitive-generator reps, with all possible first dimensions retained.

The middle central support in the field parameter alpha^i may be multiplied by a common nonzero field scalar: shift the B exponents by a fixed amount, conjugate the right factors and endpoint accordingly, and rescale the translation coordinates to restore y0=1. Complementing the support translates every window's quotient labels by the same L_h. These equivalences preserve the offset model and the function classes below.

## Exact quadratic trace-function exclusion, even with arbitrary offsets

For the trace-monomial-plus-linear family z(t)=Tr(c*t^(2^r+1)+d*t)+e, r=1,2,3, c!=0, normalization gives c=1,e=0 as before. We now test all three possible first generators and both w1 values. The differences for the four first-factor pairs must avoid U, using the same f_z as in the pure-scalar case. Since these functions have degree two, the compatibility t0 is zero (also checked exactly). The first-pair test alone excludes every case.

```
g++ -O3 -std=c++17 sims/affine-cube-quadratic-offset-agent69.cpp -o /tmp/qoff
/tmp/qoff 0 610
END tested=25297920 passed=0 zero=22302639 large=2694857 nokernel=300424
```
The count is 610*18*3*128*3*2. Zero differences or difference-set size >112 reject most cases; the remaining 300,424 have no compatible four-dimensional kernel. Thus arbitrary right offsets cannot rescue this complete quadratic trace family. Arbitrary quadratic functions with several trace-monomial terms are not covered.

## Exact sparse-support exclusions including all offsets

Use the full offset-mask test. A nonzero field support of cardinality one normalizes to {1}. Any support of cardinality two is a nonzero coset of a binary line, since its two elements differ by a nonzero vector. There is one line orbit under nonzero field scalars, and 63 nonzero cosets (besides the line containing 0). Thus 63 support representatives cover all pairs. More generally, enumerate binary subspaces by extending one vector at a time, normalize the subspace by all 127 nonzero scalar multipliers, then enumerate its distinct affine cosets and discard the zero field element. For dimension two there are 2667 subspaces and 21 scalar orbits, so every three-element set U2 minus {0} is covered by 21 reps. Dimension three has 11811 subspaces and 93 scalar orbits, covering every seven-element U3 minus {0}. All normalizations permit arbitrary right offsets by the preceding symmetries.

```
g++ -O3 -std=c++17 sims/affine-cube-offset-support-agent69.cpp -o /tmp/osup
/tmp/osup 0 610 1 1
END tested=65880 passed=5728576 zero=40214 large=462 nokernel=25204 kernels=5728576
/tmp/osup 0 610 1 2
END tested=4150440 passed=21774974 zero=3342214 large=26914 nokernel=781312 kernels=21774974
/tmp/osup 0 610 2 3
END tested=1383480 passed=14482726 zero=930909 large=83563 nokernel=369008 kernels=14482726
/tmp/osup 0 610 3 7
END tested=6126840 passed=246358 zero=4774152 large=356334 nokernel=996354 kernels=246358
```
Here passed/kernels count compatible kernels tested by the full offset solver (not successes); nokernel is the number of cases that reached kernel enumeration and had no successful offset assignment, possibly after testing one or more kernels. All four completed runs produced no WITNESS. In the first two cases this excludes every support of size 1 or 2, including complements. Constant central bits were already ruled out by the analytic degree theorem. Hence with arbitrary right offsets and pure translation left, every solution must have at least three positions of each central bit. The two higher-dimensional runs exclude the specified additive three- and seven-point supports and their complements. They do not exclude arbitrary supports of these sizes.

The replay sources reuse the existing field and impulse-response routines through a local include. No time/node cap is used in the reported completed runs. The full offset-mask solver is also a constructive algorithm for searching further supports. Independent review and external priority pending; no claim about mixed left scalar architectures or complete original resolution.

## Additional completed affine-subspace support censuses

The same exact full-offset program exhausts nonzero affine cosets of dimension two (four-point supports), dimension-four and dimension-five subspaces minus zero, and nonzero affine cosets of dimensions four and five. The orbit counts for dimensions 4 and 5 are respectively 93 and 21 by the Gaussian binomial count divided by 127 (nontrivial scalar stabilizers are impossible as the multiplicative group has prime order). Every nonzero coset is enumerated for each representative subspace.

```
/tmp/osup 0 610 2 4
END tested=42887880 passed=58132126 zero=30990010 large=2514216 nokernel=9383654 kernels=58132126
/tmp/osup 0 610 4 15
END tested=6126840 passed=248 zero=5130995 large=356699 nokernel=639146 kernels=248
/tmp/osup 0 610 5 31
END tested=1383480 passed=0 zero=1212148 large=120606 nokernel=50726 kernels=0
/tmp/osup 0 610 5 32
END tested=4150440 passed=0 zero=3639314 large=367784 nokernel=143342 kernels=0
```
The additional completed run is:

```
/tmp/osup 0 610 4 16
END tested=42887880 passed=468 zero=36104541 large=2508933 nokernel=4274406 kernels=468
```
All five runs completed without witness or cap. Thus the corresponding 4-, 15-, 16-, 31- and 32-element supports and their complements are excluded even with arbitrary offsets. These are structured support classes, not all supports of these cardinalities. In particular the 31/32 cases eliminate Boolean supports coming from dimension-five affine subspaces, but not every rank-two quadratic function plus an independent linear term.
