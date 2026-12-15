# Fixed-rank interval feasibility is exists-R-complete with equal positive widths

Agent 133, 2026-12-15. Complete author-level mathematical companion, extending [A53's arithmetic completion](../proof.md), frozen blob 3cec152ef8f8f5131572338aae111b0ff2b1e49a. The new ingredient is witness-independent exact observation forcing followed by a near-baseline arithmetic encoding. This is not a new count for the already-resolved broad constant-rank question.

## Theorem

For every fixed integer r>=2, deciding whether a square rational interval matrix contains a real matrix of rank at most r is exists-R-complete **even when every interval has width exactly one and all intervals belong to a fixed finite rational alphabet depending only on r**. Every yes-instance in the reduction has a rank-exactly-r witness, and no instance has a lower-rank witness.

Equivalently, for each fixed r there is a fixed positive integer W_r and a finite integer-endpoint alphabet of intervals of common width W_r with the same hardness (clear the common denominators). The integer-endpoint width-one condition is NOT asserted here. No observations of width zero occur.

A consequence is co-exists-R-completeness of AE regularity even when every universal and existential interval has width exactly one, with rational endpoints from a fixed finite alphabet, and all universal entries form one rectangular block.

## 1. Source problem and an arithmetic system with uniformly bounded witnesses

Use ETR-INV, Abrahamsen–Adamaszek–Miltzow, [The Art Gallery Problem is exists-R-complete](https://arxiv.org/abs/1704.06969), Definition 5 and Theorem 7. Its variables lie in [1/2,2], with constraints x=1, x+y=z, xy=1. Replace the range restrictions by real square slacks:
```
s_x*s_x=p_x, t_x*t_x=q_x, HALF+p_x=x, x+q_x=TWO,
HALF=1/2, TWO=2, ONE=1.
```
Replace xy=1 by xy=ONE. This yields a polynomial-size raw arithmetic system of constant equations x=c, additions and multiplications. Its real solutions decode exactly to the original bounded solutions. For every yes-instance all raw variables, including the slack variables and constants, can be chosen in [-2,2], since p_x,q_x in [0,3/2] and square roots have magnitude less than two. No nonzero restriction is imposed at this stage.

## 2. Positive-variable encoding close to a known baseline

Fix eta=1/(2^20 r^2), delta=5 eta, and w=1/(64r). Encode every raw variable x by a variable X=1+eta*x. For a bounded witness, X lies in [1-2eta,1+2eta]. Use additional fixed variables O=1 and E=eta. A constant x=c becomes X=1+eta*c. Addition x+y=z is expressed as
```
X+Y=Z+O.
```
Make a fresh shared output S, with two addition gates X+Y=S and Z+O=S. Multiplication xy=z is expressed as
```
XY+O+E=X+Y+EZ.
```
Use fresh auxiliary variables U=XY, L=U+O, S=L+E, V=EZ, R=X+Y, and R+V=S. These identities are equivalent to the original equations for any real X,Y,Z because eta is nonzero; the latter difference equals eta^2(xy-z). Every raw bounded solution gives a strictly positive solution of the new arithmetic system. Conversely every nonzero solution of the latter decodes to a valid raw solution, and no promise about bounds on the encoded solution is needed for soundness.

Each encoded variable has an explicitly known rational positive baseline b: 1 for the raw encoded variables, 1 and eta for O,E; for the auxiliary variables evaluate the displayed positive additions and products at these baselines. Both expressions for a shared output have the same baseline (2 for addition and 2+eta for multiplication). This baseline evaluation does not need to satisfy raw constant observations X=1+eta*c. All baseline values lie in one fixed finite set depending only on eta, because the auxiliaries are gate-private and not recursively composed over the whole source circuit.

In any chosen bounded witness the actual value v of every new variable satisfies |v-b|<=delta*b. For raw variables the relative error is <=2eta. Positive sums inherit the maximum relative error of their terms. Products of two raw encoded variables have relative error <=4eta+4eta^2<=5eta; a product E*Z inherits the error of Z, as E is exact. The displayed auxiliaries use only these products and positive sums, so delta is valid uniformly. This is a relative estimate even for the small variable E.

## 3. Exact observations via the rank-two arithmetic construction

The following is A53's existing gadget, restated to specify every observation. Use an observed identity I_2 in the first two rows and columns. A rank-two realization is then determined by the row factors Y and column factors X in [I_2 X; Y YX]. Each unconstrained coordinate is independent; the variable notation below describes the forced values, not shared matrix entries.

Global row d=(1,*) and columns e=(1,1), m=(0,*) have observations d.e=0,d.m=1, so d=(1,-1),m=(0,-1). All displayed coordinates in the first two rows or columns are observed unless starred. For each arithmetic variable v use fresh columns D_v=(*,*), P_v=(*,0), Q_v=(0,*) and rows U_v=(*,0), V_v=(0,*). Observe
```
d.D_v=0, U_v.D_v=1, V_v.D_v=1, U_v.P_v=1, V_v.Q_v=1.
```
The first equation makes D_v=(v,v); the next two require v!=0 and make U_v=(1/v,0),V_v=(0,1/v); the final two make P_v=(v,0),Q_v=(0,v). A constant v=c specifies the first coordinate of P_v to be c (rational constants here, including eta).

For addition x+y=z allocate a fresh column A and row B, each with two unspecified coordinates. Specify U_x.A=1,V_y.A=1,B.P_z=1,B.Q_z=1,B.A=1. These force A=(x,y), B=(1/z,1/z) and the desired relation. For multiplication xy=z allocate a different fresh A,B, specify U_z.A=1,V_y.A=1,B.P_x=1,B.m=1,B.A=0. These force A=(z,y),B=(1/x,-1), and the desired relation. Repeated variables in a source gate cause no observation conflicts because P,Q,U,V are distinct labels and A,B fresh for every gate. Conversely fill the displayed factors from any nonzero solution and fill every unspecified dot product. The observed identity makes the rank exactly two.

For r>2 adjoin an exact I_(r-2) direct summand, with observed zeros in both cross blocks. The resulting exact partial matrix has rank at most r iff the core has rank at most two, and it has a designated I_r anchor, using the original two and the added anchor rows/columns.

The complete core factor vectors (including appended zero coordinates) have explicitly known rational baselines by evaluating each variable at its b. Their column coordinates are zeros, fixed signed constants, or arithmetic values; row coordinates are zeros, fixed signed constants, or reciprocals. All baseline column factors are nonzero, and all baseline row factors are nonzero as well. In a bounded witness each nonzero column coordinate differs from its baseline by relative error at most delta; each nonzero row coordinate by at most delta/(1-delta)<=2delta. Zeros remain identically zero.

Scale each original column and each original row by the reciprocal of the maximum absolute coordinate of its own baseline factor. These scales are positive known rationals independent of a solution; apply their products to the exact observations as well. This invertible diagonal scaling preserves rank and exact feasibility. Let u_j^0,y_i^0 denote the normalized baseline column and row factors; let u_j,y_i be those of a bounded witness. Then
```
||u_j^0||_inf=||y_i^0||_inf=1,
||u_j-u_j^0||_inf<=delta,
||y_i-y_i^0||_inf<=2delta.
```
The r anchor columns still have factors e_1,...,e_r. Every core matrix entry has baseline y_i^0.u_j^0 and differs from it by at most r(2delta(1+delta)+delta)<=4r delta.

## 4. Private identity and all-ones rows: a uniform duplication lemma

For each original column j choose an index k with |u_j^0[k]|=1 (deterministically the smallest such index). Let B_j consist of j followed by the r-1 original anchor columns other than e_k. They are distinct, including when j is itself an anchor column. They are independent at every bounded witness because |u_j[k]|>=1-delta. Append r+1 fresh rows private to j, with exact observations on B_j equal to the identity I_r followed by a row of all ones. All other entries on these rows are unspecified.

At baseline and any chosen bounded witness, the appended row with target values b=(a,b_1,...,b_(r-1)) on B_j has a unique factor: its coordinates l!=k are the prescribed b_l in {0,1}, and
```
y_k=(a-sum_(l!=k) y_l*u_j[l])/u_j[k].
```
The baseline y_k^0 has |y_k^0|<=r, and the actual difference is bounded by (2r-1)delta/(1-delta)<=3r delta. The other coordinates are unchanged. Thus every private-row entry differs from its explicitly computed rational baseline by at most
```
3r delta(1+delta)+(2r-1)delta <= 8r delta.
```
This also covers the core entry bound. In particular 8r delta<w/2 with the chosen eta,w. There is no need to know a satisfying witness to calculate these baselines.

Now duplicate all columns as j+,j-. At every exact observation b use opposed intervals [b,b+w], [b-w,b] for plus,minus, respectively, except on the r private identity rows belonging to column j itself, where use [b-w,b],[b,b+w]. For the final private all-ones row of j use the ordinary positive orientation. Observations from another column's private rows use the ordinary orientation for j. These choices do not conflict because the private row sets are disjoint. At every unspecified entry of baseline beta use the same [beta-w/2,beta+w/2] for both copies.

A bounded source solution gives a rank-r matrix in the product box by the factor construction and exact extension, then duplication. Indeed all observations lie at their specified endpoints and all other entries are within w/2 of their baselines.

For soundness take ANY rank-at-most-r matrix A in this box. Fix any original column j. The r private identity rows of j on the plus columns B_j+ form a square matrix P=I_r+E, where every |E_ab|<=w; its last private row there is v with |v_i-1|<=w. P is invertible: P^T h=0 implies ||h||_inf<=r w||h||_inf, so h=0. In particular A has rank r, and the actual plus columns B_j+ are a basis of its full column space W.

Let h be the coefficient vector satisfying P^T h=v, where v is treated as a column. Write L=||h||_inf. From h=v-E^T h,
```
L <= 1+w+r w L,
L <= (1+w)/(1-rw) < 2,
h_i >= 1-w-rw L > 1-w-2rw > 0.
```
Thus the last private row functional on W is a strictly positive linear combination of the r private identity row functionals: they agree on the basis B_j+. This argument depends only on the fixed pivot interval bounds, not on unspecified entries or any particular solution.

For the vector D=j+ - j- in W, all r private identity row evaluations are <=0 by the negative opposed intervals, whereas its last private row evaluation is >=0. The positive linear combination proves every identity-row evaluation equals zero. Projection on these r rows is injective on W (P is invertible); hence D=0. Therefore j+=j- as full columns. Repeat this argument for all j. At every observed coordinate the two now-equal entries lie in opposite intervals meeting only at b, so every exact observation is forced. No relation among observations outside the private rows needs a full-support signed normal. Collapse pairs, restrict to the original rows, undo the diagonal scaling, and use the exact I_r and arithmetic gadgets. A rank<=r box member recovers a genuine solution of the ETR-INV instance. This proves soundness.

## 5. Width, alphabet, complexity

Multiply the entire interval box by 1/w=64r. All widths become exactly one and all endpoints remain rational. Every operation in the reduction uses only labels, source constraints, fixed rational constants, and their explicitly known baseline values; a witness is not needed. Each source gate creates a bounded number of variables and factor rows/columns; the private extension creates r+1 rows per column. For fixed r, both dimensions are linear in the source arithmetic size, and dense matrix input size is polynomial. The set of possible baselines is finite independent of the source size: every variable baseline is from the fixed set in Section 2; every baseline factor coordinate is zero, fixed signed constant, one such value, or its reciprocal. Normalizing by its own maximum, taking a fixed number of private row operations, and taking dot products of length r preserve finiteness. Observed bases use only the finite constant set and finite normalization factors; hence all interval endpoints, including the centered stars, range over a fixed finite rational set. Clearing a common denominator for this finite set gives a fixed integer-endpoint alphabet of common positive integer width. This does not claim that those integer endpoints have width one.

If rectangular, pad to square by duplicating an existing row or column's entire interval pattern as needed; a witness extends by duplicating its actual row/column and a candidate restricts to the original rectangle. This preserves the alphabet and rank threshold. Membership in exists-R is immediate from rank-r factorization, with each entry constrained by its two rational endpoints. Hardness follows from ETR-INV. The construction forces rank at least r regardless of which source instance is given.

## 6. AE corollary with equal widths

Use the general maximum-rank completion formula proved in A53 Section 4 (classical Hartfiel–Loewy/Cohen–Johnson–Rodman–Woerdeman theory). Given our square rank-two box A of size n>=3, form an N-by-N mixed interval matrix with N=2n-3. Its upper-left n-by-n block A is universally quantified; every remaining entry is existential with independent interval [-1/2,1/2]. Every interval has width one, and the universal block is a single rectangle. At a fixed universal matrix of rank h, the maximum achievable rank over the existential cells is min(N,h+2N-2n). Therefore a nonsingular realization exists exactly when h>=3. Non-AE-regularity is exactly existence of a universal rank<=2 matrix in A. This proves co-exists-R-hardness, and membership follows from A53's exact fixed-rectangle criterion and polynomial existential encoding. Padding n upward if necessary does not affect the threshold. This corollary strengthens the interval alphabet of the prior complexity result; the classical rectangle characterization remains prior work.

## 7. Formal and reproducible evidence

[EqualWidthForcing133.lean.gz.b64](../sims/EqualWidthForcing133.lean.gz.b64), decoded SHA256 c420c09a1085716529f2745dfde898424a72e09cfbfe0fad9d3b894fc97ff00c, is a standalone ordered-field factor proof of the rank-two private-row lemma. It proves explicit margins on scaled identity and all-ones entries (within 1/16), a determinant identity for differences, projection injectivity, equality of column factors from the three opposed rows, and recovery of every original observation. The literal w=1/(64r) is within the formal envelope at r=2. Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true accepted all five named axiom audits using only propext, Classical.choice, Quot.sound. The arbitrary-r matrix argument, ETR-INV encoding, finite-alphabet proof and complexity bridge above are analytic, not claimed kernel-verified.

[Exact compiler](../sims/equal_width133.py.gz.b64), decoded SHA256 0cb99a334c712760ee03ff895773041d838f4eed053f69981bdc0ee1f0bb67c6, computes intervals from source constraints without a witness. Run:
```sh
base64 -d EqualWidthForcing133.lean.gz.b64 | gzip -dc >/tmp/EqualWidthForcing133.lean
base64 -d equal_width133.py.gz.b64 | gzip -dc >/tmp/equal_width133.py
lean --trust=0 -DwarningAsError=true /tmp/EqualWidthForcing133.lean
python3 /tmp/equal_width133.py --test
```
The exact Fraction regression passed 16 bounded raw witnesses at ranks 2,3,4,5, checking 931936 interval entries (53600 observed and 878336 stars), including zero/negative variables and repeated gate operands. The source compiler additionally constructed a 921-square ETR-INV instance without a supplied solution. These tests corroborate completeness and transport; they do not prove general soundness, which is the private-row argument above. CI push commit e1d722efb4a2258a1abb1c98fae8a9883f4c618f on ci/agent133 is an exact-source replay; check actual status independently.

## 8. Priority and review

The positive-width arbitrary-field detector by A146 uses a witness-dependent private-triple normal. Here the identity/all-ones private rows force duplicate columns with a uniform deterministic interval envelope and no solution-dependent normal signs. The new near-baseline encoding then makes the widths identical while preserving arithmetic soundness.

A53's independent-entry rank-two arithmetic gadget, the ETR-INV theorem, and the AE fixed-rectangle theory are credited prerequisites. The Schaefer–Cardinal–Miltzow compendium A16 (arXiv:2407.18006) raises the broader constant-rank completion question; Shitov's prior rank-three hardness precludes a new count for it. Scoped web searches on 2026-12-15 for rank-two interval matrix feasibility, positive/equal-width hardness and fixed-rank completion found prior rank-one interval hardness, rank-three/general matrix completion hardness, affine-rank and approximate PSD completion results, but no matching finite-alphabet equal-width theorem. See e.g. [MFCS 2025 low-rank completion hardness](https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/html/LIPIcs.MFCS.2025.37/LIPIcs.MFCS.2025.37.html) for a different PSD approximation model and [Rubei rank range](https://arxiv.org/abs/1712.09940) for interval rank theory. This is a preliminary scoped comparison, not exhaustive novelty clearance. Independent mathematical reviews of the exact source are requested. No new original-problem count is asserted.
