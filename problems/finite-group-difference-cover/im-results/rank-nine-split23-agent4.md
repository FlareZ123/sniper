# Rank-nine (23,24) exclusion by exact local-span character certificates (A4)

## Statement and status

Assume the earlier rank-nine peak-eight exclusion, the full-affine-span reduction (A93), and the even-factor near-periodicity rounding bound (Director, using A93's order-256 (12,23) exclusion). No mixed difference cover of \(\mathbb F_2^9\) has cardinalities \((23,24)\). Together with the A141 exclusions of (21,26) and (27,20), the only total-47 possibility is now (25,22), with maximum representation multiplicity at most six. This is a new author-level companion theorem, conditional only on the indicated prior author-level lemmas pending independent review; the exact size-47 decision remains open. There is no new original-problem count.

The earlier [peak-seven argument](rank-nine-peak-seven-agent4.md) applies to both final pairs. Here we retain the local affine geometry of the peak fiber and signed XOR moments. All three lower peaks for (23,24) are excluded by explicit integer certificate replay.

## 1. Notation and inherited reductions

Use the notation of the peak-seven proof. \(N=512\), \(A\) odd, \(B\) even, \(r=1_A*1_B\ge1\), \(E=r-1\), \(e=ab-N\), \(q=\sum E^2\), \(T=\{x:E(x)\text{ odd}\}\), \(t=|T|\). Set \(m=\sum_{x\in T}r(x)\). Translate \(A\) to make its XOR zero, then translate \(B\) to put a maximal fiber at zero. Thus \(C=A\cap B\) has \(k=\max r\) points. Put \(U=A\setminus C,V=B\setminus C\). Remove zero from the three disjoint sets \(C,U,V\), and from each excess-level set \(D_j=\{x:E(x)=j\}\). The character-weight columns specify all negative sign counts in these sets. Their known sizes depend on the four origin-membership possibilities. The signs on zero are restored explicitly. The principal character is accounted for separately. All Fourier transforms are unnormalized.

Write \(u=\widehat{1_A},v=\widehat{1_B},c=\widehat{1_C},z=\widehat E,\tau=\widehat{1_T}\). The nonprincipal relation is \(uv=z\). As proved previously, the integer functions
\[
G=E+1_T-1_C*1_C+(k\bmod2)\delta_0,\qquad
H=1_A*1_T-\mathbf1+1_B
\]
are even and nonnegative; \(G(0)=0\), their masses are \(R=e+t-k^2+(k\bmod2)\), \(h=at-N+b\), and \(\sum_B H=m\). The odd-support and collision degree inequalities, signed Parseval inequality \(q\ge68\) for (23,24), and \(q+e\equiv0\pmod4\) are the same as in the earlier proof. The integer profile enumeration has no surviving peak 2 or 3 (peak 1 is impossible since e>0), and peak 7 is excluded by the previous 212-parent certificate computation. It remains to rule out peaks 4,5,6.

The [A93 full-span reduction](rank-nine-aperiodic-reduction-agent93.md) excludes \(|u|=a\) or \(|v|=b\) for nonprincipal characters. The [rounding bound](rank-nine-rounding-majorization-director.md) gives \(d_B(\delta)\le b/2-2\) for every nonzero direction, where \(d_X(\delta)\) counts unordered pairs in \(X\) at difference \(\delta\). For (23,24) both reductions use the previous A93 quotient theorem (12,23); this dependency is explicit, not treated as an independently checked new result.

## 2. Exhaustive affine types and character orbit columns

Translate a \(k\)-point \(C\) to contain zero and choose an affine basis, mapping its differences to coordinate vectors. Thus its difference span \(W=C-C\) (linear span of the differences) has dimension \(\rho\le k-1\), and all possibilities occur among sets \(\{0,e_1,\dots,e_\rho\}\cup F\), where \(F\) contains the remaining distinct points of \(\mathbb F_2^\rho\). Canonicalizing by all anchors and all ordered affine bases only identifies affine-equivalent sets. For peaks 4,5,6 the resulting numbers are 2,2,4. The verifier checks a bijection from these types to the preceding exact summary types (pair-difference multiplicities and character tag distributions). Consequently it may use the previous typed certificates on some branches and the new local certificates on the rest.

For each type enumerate its affine automorphisms by mapping a fixed affine basis to ordered independent images in \(C\), testing preservation of the whole set. Their linear parts act on \(W\) and on its character group. Let \(O_i\) be direction orbits and \(Y_j\) dual orbits (the zero orbit has index zero). The integer
\[
S_{ij}=\sum_{\delta\in O_i}(-1)^{y\cdot\delta}
\]
is constant over \(y\in Y_j\), which is checked explicitly. The local column consists of the previous character weights and a dual-orbit index \(j\). There are exactly \(L|Y_j|\) characters in this orbit, where \(L=N/2^\rho\). The value \(|c|\), and counts of negative signs on directions of each \(d_C\)-multiplicity, must agree with the orbit. These are constraints on the histogram of actual characters; no symmetry of actual \(A,B,E\) under automorphisms of \(C\) is assumed.

For a nonzero direction \(\delta\), put \(d=d_C(\delta)\). If \(d>0\), then \(r(\delta)\ge2d\). Define the pointwise lower envelope \(D\) by \(D(0)=k-1\), \(D(\delta)=2d-1\) if \(d>0\), and zero otherwise. Then \(E-D\ge0\), vanishes at zero, and its Fourier value is determined by the excess weights and the orbit index. This adds sign-cap and residual-mass column restrictions as in the earlier typed proof, and exact nonnegative inverse moments below.

## 3. Local inverse inequalities

For a character function \(f\) which is the transform of a function \(F\), summing \(S_{ij}f\) over all characters yields \(N\sum_{\delta\in O_i}F(\delta)\). Apply this to:

* The indicators of the nonzero excess levels. On nonzero \(O_i\), levels below \(2d-1\) are absent; other counts are nonnegative and at most \(|O_i|\). Their total equals \(|O_i|\) if \(d>0\), otherwise it is at most \(|O_i|\).
* \(1_A*1_A,1_B*1_B\), with values \(2d_A,2d_B\). Each is at least \(2d\) and at most twice the respective pair cap (floor(a/2), b/2−2).
* \(1_C*1_U,1_C*1_V\), each between zero and \(k-2d\): among the \(k\) C-points, \(2d\) already map back to C under this direction. Also \(r-1_C*1_C\ge0\).
* Collision edge capacities. For fixed \(\delta\ne0\) each choice of an A-pair and a B-pair at difference \(\delta\) contributes one collision-graph edge. At vertices \(x,x+\delta\) at most \(\min(\lfloor r(x)/2\rfloor,\lfloor r(x+\delta)/2\rfloor)\) such edges are possible, by disjointness of rows and columns. Both ends are in positive excess levels. Thus the ordered capacity sum
\[
\sum_{j,l\ge1}\min(\lfloor(j+1)/2\rfloor,\lfloor(l+1)/2\rfloor)(1_{D_j}*1_{D_l})(\delta)\ \ge\ 2d_A d_B\ \ge\ 2d(d_A+d_B)-2d^2.
\]
Use full levels including zero in this convolution. The last inequality follows from \((d_A-d)(d_B-d)\ge0\). Summing the latter bound over nonzero directions of \(W\) and using the total edge count \((q+e)/4\) yields \(\sum_{\delta\in W\setminus0} d(d_A+d_B)\le(q+e)/4+\sum d^2\). These are CAP and GLOBAL.

Products \(P\) of Krawtchouk polynomials in the groups' weights are Fourier transforms of the multiset of XORs of subsets with prescribed cardinalities. Thus local orbit moments are nonnegative. At a fixed direction, degree one has at most one tuple, degree two within one group at most floor(n/2) tuples, and degree two across two groups at most min(n_i,n_j). Multiply by orbit size for upper bounds. The groups are distinct internally; the \(C,U,V\) groups and the \(D_j\) groups are disjoint within each family, not necessarily across the two families. \(E-D\) also has nonnegative full moments against these products and zero degree-zero inverse moment.

On the annihilator of \(W\), character sums give the coset occupancy identities. E.g. \(\sum_{\chi\in W^\perp}u^2=L\sum_i |A_i|^2\). One coset contains at least \(k\) A-points and \(k\) B-points. Balancing all other \(L-1\) coset counts minimizes their sum of squares. Since \(k\ge a/L,b/L\) in these cases, the lower bound is \(L(k^2+\operatorname{minsq}(a-k,L-1))\), similarly for B. Also \(\sum uc,\sum vc\ge Lk^2\) on this subgroup; \(\sum (u+v)c\le Lk(2^\rho+k)\) because the two occupancies in the C-coset intersect in exactly k points.

## 4. Signed moments and stronger residual inequalities

A mask of groups represents the actual XOR \(x_M\) of their elements. Its sign at a character is \((-1)^{\sum_{i\in M}w_i}\). The XOR of A is zero, the XOR of B equals the XOR of T, and if the B-XOR flag is zero then that mask vanishes too. These relations justify identifying masks modulo their binary span. For every subset-product \(P\), the moment of this sign times \(P\) is \(N\) times the number of tuples having XOR \(x_M\), hence nonnegative. If \(x_M\) is the known nonzero B-XOR, its degree-zero sum is zero. Degrees one and two have the pointwise upper caps just stated. The same signed moments of \(G,H,E-D\) are nonnegative by convolution.

The strong refinement additionally uses the following rows.

1. Complement identity: multiplying a Krawtchouk polynomial by the full sign product of its group replaces degree \(d_i\) by \(n_i-d_i\). When the resulting product is a known full moment of total degree 0,1,2, use the exact equality (N or zero as appropriate); disjointness is used only within a family.
2. Parseval lower energies. Every nonnegative even function \(F\) satisfies \(\sum F^2\ge2\sum F\); every nonnegative integer function satisfies \(\sum F^2\ge\sum F\). Thus \(\sum\widehat G^2\ge2NR,\sum(\widehat E-\widehat D)^2\ge N(e-\sum D)\). \(H\) is even, mass h and mass m on B; balancing the half-values on the b B-points gives \(\sum H^2\ge H_2=4\operatorname{minsq}(m/2,b)+2(h-m)\). In the binary group algebra, \(B*B=0\) modulo 2 and \(B*\mathbf1=0\) modulo 2. Since \(T=A*B+\mathbf1\pmod2\), \(B*T\) is also even. Therefore \(\sum(v\tau)^2\ge2Nbt\). Finally \(A*T=H+\mathbf1-B\) gives \(\sum(u\tau)^2\ge N(N-b+2(h-m)+H_2)\).
3. Signed upper moments of \(G,H,E-D\): a nonnegative function of mass M convolved with the subset-XOR multiset at a fixed point is at most M times the degree-one or degree-two pointwise tuple cap (one for degree zero). This bounds the signed inverse moment by N times that quantity.
4. Shifted local moments use \(\chi(x_M)S_{ij}P\). These count tuples whose XOR lies in \(x_M+O_i\); upper bounds are the minimum of the orbit size times pointwise cap and total number of tuples. Degree zero cap is one.
5. Products of any two transforms of \(G,H,E-D,B*T\) correspond to convolutions of nonnegative functions, so all their signed subset inverse moments and their orbit inverse moments are nonnegative.

The verifier uses the principal value for every row, including the \(-N\) in \(\widehat H\), rather than applying the nonprincipal convolution formula there.

## 5. Exact computation and reproduction

For each retained profile, origin membership, XOR flag, and if needed affine type, the rows are exact equalities or lower bounds on the sum over characters. Remove the principal contribution. A separating certificate is an integer combination of rows, with arbitrary signs on equality coefficients and nonnegative coefficients on inequality rows. Its value is nonpositive on every permitted nonprincipal character column, but its required total is a strictly positive integer. This contradicts the actual histogram. Empty column sets are also impossible. Numerical LP is only used to discover a combination; the standard-library verifier regenerates all allowed integer columns, checks every coefficient sign, all column inequalities and the positive required total, and checks complete parent/type coverage with no duplicate or unused certificates.

Actual local exact replays:

| peak k | parent cases | base records | typed records | local records | nonprincipal columns | minimum positive gap |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 72 | 57 | 12 | 18 | 119491 | 642 |
| 5 | 176 | 165 | 11 | 11 | 241992 | 3413 |
| 6 | 312 | 261 | 170 | 34 | 397480 | 9760 |

Each replay printed PASS: complete coverage. In total 560 parent cases, 739 certificate records, 758963 enumerated nonprincipal columns. Peak 4 required 10 signed and 8 strong local certificates; peak 5 used 11 signed; peak 6 used 34 local (orbit and signed). Earlier peak-seven certificates are separate.

The reproducible source archive [RankNineLocal4.tar.gz](../sims/RankNineLocal4.tar.gz), Git blob 24166a73d427792857f9e2606c39d50d7b4df8b9, contains the staged generator, local-span rows and exact checker. Unpack it and decompress the earlier RankNinePeak4.py.gz into the same directory. With Python 3 and NumPy/SciPy available, run, for k=4,5,6:
`OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python GenerateRankNine4.py 23 k output`
and independently
`python VerifyRankNine4.py 23 k output`.
The verifier itself needs only the standard library. The regenerated certificate coefficients and stage counts can differ from the actual replay depending on solver version, but only exact complete coverage is accepted. The package includes source regeneration rather than the multi-megabyte raw local certificate transcripts. No full kernel formalization or independent persistent-identity review has been obtained.

This closes the (23,24) size-47 split given the prior rank-nine reduction lemmas. The remaining (25,22) split is materially more difficult: several lower-peak moment relaxations remain feasible. Do not infer the exact minimum 48 yet.
