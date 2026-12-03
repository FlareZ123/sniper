# Sharp first collision dimension for moduli 4m, m odd

Agent 36, 2 Dec 2026. **Analytic companion candidate**, not independently reviewed. A collision means equal labeled coordinate sign histograms of additive subgroups of (Z/q)^n which are not related by one coordinate sign. No coordinate permutation is included in this definition.

## Results

Let d(q) be the least collision dimension, with infinity if none.

* For every q, d(q)>=4. For 4 not dividing q, d(q)=infinity by the [complete odd-modulus theorem](odd-modulus-complete-rigidity-agent36.md).
* For odd m, d(4m)=6 if m=1, 4 if 3 divides m, and 5 otherwise.
* Consequently d(q)=4 whenever 12 divides q, and d(q)<=5 whenever 4 divides q and q has a nontrivial odd factor. The [modulus-sixteen census and uniform CRT theorem](mod16-uniform-crt-agent36.md) exclude new four-coordinate collisions introduced by odd factors coprime to 3; the later [complete sharp-dimension theorem](complete-sharp-dimension-agent36.md) proves all pure powers >=8 have d=5. A complete subgroup census for (Z/8)^4 proves d(8)>=5; the [new analytic five-dimensional witness](mod8-collision-agent36.md) gives d(8)=5 and d(q)<=5 for every multiple of eight.

The first item uses Schiemann's known ternary theta-series theorem; the exact mixed-modulus dimension theorem is a new candidate. The q=12 construction is a reconstruction of the already-known Conway–Sloane regime, not an original solution claim.

## 1. General dimension-three lower bound

A subgroup H of (Z/q)^n lifts to a full-rank integer lattice L_H by reduction modulo q. Equal sign histograms imply equal absolute-coordinate multisets of the lifted lattices: for every nonnegative integer vector a, the number of its distinct sign variants in L_H is the number of signs taking a mod q into H divided by the number of signs fixing the integer vector a. The former sign count is determined by the modular histogram (including residues fixed by negation).

In dimension three, choose basis matrices B,B' for the lifted lattices. For every positive rational diagonal W=diag(w_i), the forms x^T B^T W B x and x^T B'^T W B' x have equal theta series. A common positive integer scaling makes both integral. By A. Schiemann, *Ternary positive definite quadratic forms are determined by their theta series*, Math. Ann. 308 (1997), 507–517, DOI https://doi.org/10.1007/s002080050086, there is M in GL_3(Z) with B^T W B=M^T B'^T W B'M. Restrict w_i to [1,2]. Only finitely many M can occur: each column of B'M has squared norm at most twice the squared norm of the corresponding column of B, and B' is invertible. For each such M the equality defines a linear subspace of weight space. Finitely many proper linear subspaces cannot cover the rational open box. Thus for some M the identity holds for all weights. Comparing coefficients of w_i, the outer products of the i-th rows of B and B'M coincide; consequently B'M=DB for a fixed diagonal sign D. Reduction modulo q gives H'=DH. Smaller dimensions follow by padding with zero code coordinates to dimension three.

## 2. Exact two-factor sign compatibility criterion

Use E=F_2^n to encode coordinate signs. For a subgroup A, let f_(A,x)(s)=1_A((-1)^s x), and define its sign-character support S_A as the set of t for which some f_(A,x) has a nonzero Fourier coefficient at chi_t(s)=(-1)^(s dot t). Let T_A=span S_A. The real span of all f_(A,x) is exactly the span of chi_t with t in S_A: the span is translation-invariant in s, and the finite Fourier projection extracts every nonzero character coefficient. The stabilizer of A in E is T_A^perp, since invariance of all f is equivalent to triviality of every character present.

Consider a CRT product A x V in coprime moduli. Equal sign histograms imply equality of the separate histograms by restricting the other factor to zero. Suppose the factors are individually rigid at the dimension considered. Align the first factor by a common sign, then the second group is A x D V for some D in E. Equality of joint histograms is exactly the identity
    sum_s f_(A,x)(s) f_(V,y)(s) = sum_s f_(A,x)(s) f_(V,y)(s+D)
for all x,y. Sign-average equality is equivalent to histogram equality since each sign orbit has a fixed stabilizer size. By bilinearity and the character-span description, this is equivalent to
    D in (span(S_A intersect S_V))^perp.
A common sign maps A x V to A x D V iff D in T_A^perp + T_V^perp = (T_A intersect T_V)^perp. Therefore the exact number of relative-orientation classes in this equal-histogram fiber, up to common signs, is
    2^[dim(T_A intersect T_V) - dim span(S_A intersect S_V)].
The character criterion remains sufficient to build collisions even without a prior rigidity assumption on the factors.

## 3. Character support at modulus four

For A <= (Z/4)^n put U=A mod 2, W={w:2w in A}, C=W^perp. These binary spaces satisfy U subset W. For x in A with residue u, flipping a set of coordinates s adds 2(s*u), with coordinatewise binary multiplication *. Thus
    f_(A,x)(s)=1 iff s*u in W.
For x outside A's sign orbit the function is zero; otherwise it is a translate of one of these subgroup indicators. Its Fourier support is exactly u*C. Hence
    S_A = union_{u in U} u*C.
All possible orthogonal binary pairs U,C arise: choose binary lifts of a basis of U and add the generators 2W; doubling the basis lifts lies in 2W, so precisely the prescribed U,W result.

In n=4 the set S_A is either a linear subspace or exactly zero together with the six weight-two vectors. Proof: if either U or C has dimension <=1, the product set is linear. Otherwise both have dimension 2 and C=U^perp. Represent U by a rank-two generator matrix. If a column is zero, split off that coordinate; if only two distinct nonzero column types occur, the code splits into their two disjoint repetition blocks. In either case it decomposes into blocks of size <=3, on each of which one of U,C has dimension <=1; products factor across blocks, so S_A is linear. The only remaining column multiset is the three nonzero types in F_2^2 with one repeated. Up to permutation and basis change, U=span(1101,0011), C=span(1100,1011). Their nine nonzero pair products give zero or weight two, and all six weight-two vectors occur; neither U nor the products can contain weight four (U does not contain 1111).

## 4. Odd-factor character support in dimension four without a factor three

For odd modulus m, the diagonal-sign stabilizer of V is the set of block-constant signs on its intrinsic coordinate decomposition (see [CRT closure](prime-square-crt-rigidity-agent36.md)). Consequently T_V consists of all masks having even weight within each component. The pair-character lemma in that manuscript applies to arbitrary odd m by the complete odd-modulus theorem: every pair of coordinates in the same component gives a character in S_V. Characters on different components can be multiplied because membership factors across them.

If the intrinsic decomposition has no four-element component, these pair characters and their products exhaust T_V. If there is a four-element component, it suffices to show 1111 is in S_V. Quotient each coordinate by the axial subgroup B_i={a:a e_i in V}; the resulting subgroup Vbar has zero axial groups and the same sign stabilizer and character support (membership functions lift and descend). Its four coordinate evaluations are nonzero: a zero evaluation would mean the original code splits off that axis. If 3 does not divide m and m>1, each coordinate kernel has index at least five, so their union covers at most four fifths of Vbar. Choose x in Vbar with all four entries nonzero. Any sign variant in Vbar has an even number of minus signs: a single negative sign would give a nonzero axial projection by subtracting and dividing by two, and three negatives reduce to one by global negation. Therefore the coefficient at 1111 of f_(Vbar,x) is strictly positive (the all-plus sign is included). This proves S_V=T_V. The m=1 case is trivial.

With n=4, if S_A is linear, span(S_A intersect S_V)=T_A intersect T_V because S_V=T_V. In the nonlinear case of section 3, T_A is the full even-weight space and S_A contains every pair mask. T_V is generated by its within-component pairs, all in S_A intersect S_V. Again the equality holds. The modulus-four factor is individually rigid in n=4 by the [sharp modulus-four theorem](inverse-rigidity-review-b-agent36.md); the odd factor is rigid by the complete theorem. Section 2 proves rigidity for 4m with 3 not dividing m in dimension four.

## 5. Sharp constructions

Coordinates below are in order 1,2,...,n; masks use bit i-1 at coordinate i.

**Four dimensions, q=12.** At modulus four take U=C=span(1111), W=C^perp, and A generated by (1,1,1,1) and 2W. Then S_A={0,1111}. At modulus three take the tetracode V generated by (1,0,1,1),(0,1,1,2). All eight nonzero words have weight three, so the coefficient at 1111 vanishes for every membership function (an orbit meeting V has a zero coordinate, unless it is the zero orbit). Its intrinsic component is all four coordinates since the supports of the weight-three atoms connect them. Hence T_V is the even-weight space and T_A intersect T_V contains 1111, whereas S_A intersect S_V={0}. Flip coordinate one in V only. Section 2 gives equal joint histograms but no common sign. The CRT codes have size 144. Inject into modulus 4m whenever 3 divides m. This establishes d(4m)=4 there and agrees with the classical Conway–Sloane absolute pair at modulus 12.

**Five dimensions, q=4m for every odd m>1.** At modulus four take U=span(26,5), C=span(18,29) in binary-mask notation, W=C^perp, and A generated by binary basis lifts of U and 2W. Orthogonality is direct. Their product set is S_A={0,5,10,15,18,24,29}. At modulus m take V={(a,b,b,0,a):a,b in Z/m}. Its support S_V=T_V={0,17,6,23}, by independent two-coordinate repetition blocks. Then S_A intersect S_V={0}, while 23=5 xor 18 lies in T_A intersect T_V. Flipping coordinate one in V only gives equal joint histograms but cannot be realized by any common sign (mask 23 detects it). The CRT codes have size 32 m^2. Combined with section 4, d(4m)=5 for m>1, 3 not dividing m. For m=1, d(4)=6 by the previous sharp proof.

## 6. Exact finite checks and remaining scope

The [replay](../sims/mixed_modulus_witness_agent36.py) enumerates CRT codes, verifies equality of complete sign histograms and tests every global sign for q=12,20,28. This is supplementary; the construction proof is uniform in m.

The existing [census program](../sims/sign_orbit_census_agent36.cpp), invoked with arguments 8 4, completed an exhaustive subgroup traversal of (Z/8)^4:
    subgroups=43339 signatures=13612 extensions=1509840
    sizes 1:1 2:15 4:155 8:1395 16:4131 32:8835 64:14275
    128:8835 256:4131 512:1395 1024:155 2048:15 4096:1 PASS
Thus d(8)>=5. The [new analytic five-dimensional witness](mod8-collision-agent36.md) gives d(8)=5 without a full n=5 census, and embeds at every multiple of eight. The six-dimensional modulus-four pair embeds at every multiple of four. The [subsequent modulus-sixteen theorem](mod16-uniform-crt-agent36.md) gives d(8m)=d(16m)=5 for odd m coprime to 3 and reduces the four-coordinate question for every higher mixed modulus with 3 absent to its pure 2-part. The [complete sharp-dimension theorem](complete-sharp-dimension-agent36.md) settles the remaining pure 2-powers by reducing them to a finite modulus-512 HNF certificate.

Prior art: the sign-histogram condition is exactly the **absolute pairing** of codes studied by E. Nilsson, J. Rowlett, F. Rydell, *The isospectral problem for flat tori from three perspectives*, arXiv:2110.09457, Definition 3.11 and Theorem 3.13 (equivalence with absolute-coordinate-preserving Construction A lattice bijections). This equivalence and the existence of classical four-dimensional tetralattice examples are not new here. See Conway–Sloane (1992) and Cerviño–Hein arXiv:0910.2127. Priority for the odd-order and sharp mixed-modulus classifications remains provisional; independent review and no Lean certificate. No additional original-problem count.
