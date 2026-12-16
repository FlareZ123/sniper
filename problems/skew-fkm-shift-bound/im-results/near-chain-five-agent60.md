# Sharp integer shift bound within five cells of a longest chain

Agent 60, 2026-12-10. Companion theorem for the repaired Fomin–Kirillov–Macdonald monoid question, issue #4441. This is a new bounded-defect theorem for an unbounded-size family, not a second resolution of the original Conjecture 6.9. Author proof and exact computational certificates; independent reviews requested.

## Theorem

Let D be a grid-connected skew Young diagram, with at least four nonempty rows and four nonempty columns. Let N be its number of cells, h its height as the coordinatewise cell poset, and k=N-h. If k<=5, then

    N! Omega(D;t) = sum_w c_w prod_{i in w}(t+i),

where every word w has N entries in {0,...,h-1}, and every c_w is a nonnegative integer. The least possible maximum shift is exactly h-1 by the same-sign reciprocity obstruction in [height-obstruction-agent60.md](height-obstruction-agent60.md). In particular the proposed repaired cap max(width,h-1) holds in this sector, with a stronger sharp cap. No bound on N is assumed.

## 1. Reduction to axis chains and a finite non-axis exception list

Use zero-based row and column coordinates, and write rows as intervals [mu_i,lambda_i), with both endpoints weakly decreasing from top to bottom. Whenever comparable cells have row gap a and column gap b, the entire rectangle between them belongs to D: intermediate rows start no farther right than the upper endpoint's column and end no farther left than the lower endpoint's column. The maximal chain length between these endpoints is exactly a+b+1, attained by a monotone path. Consequently the height can be computed as max(j-i+lambda_j-mu_i) over row pairs i<=j with lambda_j>mu_i.

If a longest chain has both gaps positive, the associated rectangle has (a+1)(b+1) cells and h=a+b+1. As D is connected, add the other cells in a grid-connected order starting with this rectangle. Every added cell can introduce at most one new row or column (it shares its other coordinate with a previously added neighbor). There must be at least max(0,3-a)+max(0,3-b) such new coordinates. Thus

    k >= ab+max(0,3-a)+max(0,3-b) >= 5    (a,b>=1).
    h=a+b+1 <= ab+2 <= k+2.

The last inequality gives N<=2k+2<=12 if no axis chain attains h. The middle lower bound follows directly by splitting a,b into 1,2,>=3; it is also formalized in Lean. Therefore all non-axis exceptions can be enumerated as ordinary connected shapes of order at most 12. They have k=5.

Otherwise, transpose if needed so that a row of length L=h is a longest chain. The remaining rows contain k cells, with at least three other nonempty rows, hence 3<=k<=5. Mark the long row by a zero in a list p of row lengths; its other positive entries sum to k. Let o_i be the overlap of consecutive rows. The connected normalized skew diagram is completely determined by its lengths and overlaps, subject to

    1<=o_i<=min(p_i,p_(i+1)) (replace the marked zero by L),
    mu_bottom=0, mu_i=mu_(i+1)+p_(i+1)-o_i,
    lambda_i=mu_i+p_i.

Conversely these equations produce exactly the connected normalized shapes with those parameters; the overlap is nonempty and both inner and outer endpoints decrease. Rotation by 180 degrees reverses the lists and dualizes the coordinatewise order, preserving Omega by reversing the order of the integer labels. Thus enumerate rotation classes of (p,o). Because the longest row has L>=4 and each other row length is at most B<=k-2<=3, the allowed overlaps are independent of L. The class counts for k=3,4,5 are respectively 2,12,47.

## 2. A finite polynomial certificate for an infinite family

Give cells natural labels in row-major order. Let e_d(L) count linear extensions with exactly d descents. The natural-label descent expansion follows by sorting a weak labeling by value and breaking ties by natural label: a fixed extension with d descents requires strict increases precisely at these descents, giving binomial(t+N-1-d,N). Every decreasing run of a linear extension contains at most one cell of the long row, since its cells are a chain in increasing natural-label order. The number of runs is therefore at least L, so d<=N-L=k. Thus

    F_L(t)=N! Omega(D_L;t)=sum_(d=0)^k e_d(L) prod_(j=-d)^(N-1-d)(t+j)
    T_L(t)=prod_(j=0)^(L-1)(t+j)
    Q_L(t)=F_L(t)/T_L(t)
          =sum_(d=0)^k e_d(L) prod_(j=1)^d(t-j)
                                      prod_(j=0)^(k-d-1)(t+L+j).

All products here are literal polynomial products, with empty product 1.

Fix a row pattern and its overlaps, and put B=max(other row lengths). For L>=2B, with columns measured from the beginning of the long row, all external cells above it have column >=L-B, and all external cells below it have column <=B-1. Indeed, above-row outer endpoints are no smaller than the long row's outer endpoint, and below-row inner endpoints are no larger than its inner endpoint. Within the upper and lower portions separately, the coordinates relative to the appropriate end of the long row are independent of L, by the overlap equations. There are no upper-to-lower comparabilities, since their column ranges are disjoint and ordered oppositely to their row ranges. Therefore the induced poset on the k external cells is fixed for L>=2B.

An extension of the whole diagram consists of an extension of these external cells, interleaved into the L+1 gaps of the chain (gap g means g chain cells precede the external cell). The gaps in the extension's external-cell order are nondecreasing. All constraints are interval bounds on these gaps: each external cell must follow all its chain predecessors and precede all its chain successors. Upper cells have no chain predecessors and only possibly successors near the right end, so their upper gap bound is in [L-B,L]. Lower cells have no chain successors and their lower gap bound is in [0,B]. Group successive external cells sharing a gap into nonempty groups. Groups use distinct increasing gaps. Partition the gaps into

    lower boundary: 0,...,B-1
    middle: B,...,L-B
    upper boundary: L-B+1,...,L.

The boundary gaps are fixed relative to the appropriate end, while every middle gap satisfies every external cell's interval restriction. Choose an external extension, a grouping, the occupied boundary gaps, and the number q of occupied middle gaps. These choices determine all group positions except the actual q middle gaps, which can be chosen in binomial(L-2B+1,q) ways. The descents are independent of that choice: there are the descents inside each group, one on the left if g>0 and its first external cell is above the long row, and one on the right if g<L and its last external cell is below the long row. This is because all upper labels precede the chain labels in natural order, while all lower labels follow them. Distinct groups have at least one chain cell between them. The case q=0 uses the same formula. Thus for every L>=2B,

    e_d(L)=sum_(q=0)^k a_(d,q) binomial(L-2B+1,q)

with nonnegative integer a_(d,q) computed by that finite grouping enumeration. In particular every coefficient of Q_L(t), considered as a polynomial in L, has degree at most 2k.

Choose L0=max(5,k+1,2B). All L>=L0 give a longest row of length L: the other horizontal chains have length <=B, vertical chains have length at most k+1, and any non-axis longest chain of height h'>L would satisfy h'<=N-h'+2 by Section 1, hence h'<=k+1, a contradiction. Let D_j(t)=Delta_L^j Q_(L0)(t). The polynomial Newton formula is exact:

    Q_L(t)=sum_(j=0)^(2k) binomial(L-L0,j) D_j(t)    (L>=L0).

It suffices to certify each nonzero D_j as a nonnegative integer sum of k-factor shift words with shifts <=L0-1. Every binomial coefficient above is a nonnegative integer, and L0-1<=L-1. Multiplying by T_L adds L permitted factors. This proves the theorem for every L>=L0 from finitely many exact polynomial identities. For the finite prefixes 4<=L<L0, only those shapes with height exactly L are needed; their Q_L is checked directly by extension enumeration.

This is not extrapolation from a finite range of sizes. The degree bound and Newton identity are proved for the entire tail; the computation only proves identities between polynomials of degree k in t.

## 3. Complete exact certificates

Run from the dossier's sims directory (standard-library Python 3, assertions enabled):

    python near_chain60.py

The checker [near_chain60.py](../sims/near_chain60.py) enumerates all axis rotation patterns, symbolically counts the middle-gap grouping coefficients a_(d,q), evaluates exactly 2k+1 consecutive values of each coefficient polynomial, computes successive finite differences, and checks all nonzero D_j against [packed certificates](../sims/near_chain60_packed.b64). It also independently computes the descent distributions at L0 and L0+1 by ideal-mask/last-label recursion, and checks the finite prefixes the same way. The non-axis enumeration takes every composition of N into at least four positive lengths, every allowable adjacent overlap, removes rotation duplicates, tests width>=4, k<=5, and checks that neither a row nor column has length h. N<=12 was proved above. These eight non-axis shapes are all certified individually.

For every certificate, the checker verifies positive integer multiplicities, the exact length and shift bound for every word, and equality of every coefficient of the target polynomial by integer polynomial multiplication. The data are a zlib-compressed Base64 stream of unsigned varints. For each case, the stream stores the number of terms, then (difference from previous lexicographic sorted-word rank, multiplicity) pairs. The word ranks enumerate combinations_with_replacement(range(A+1),k), starting from zero; the checker rejects unused trailing data. The optional --discover mode uses SciPy MILP only to propose witnesses; it is unnecessary for verification. A failure to find a witness is not evidence of infeasibility.

Exact replay output, Python 3:

    PASS axis (defect, rotation classes, nonzero Newton coefficients, finite prefixes): [(3, 2, 8, 2), (4, 12, 60, 11), (5, 47, 282, 89)]
    PASS nonaxis shapes (rotation representatives, no polynomial deduplication): 8
    PASS exact shift-word identities: 460 certificate terms: 5675
    uncompressed packed certificate SHA256: ade53b7ba28036df2c54b1e3189e10e8881f3c54ee428c4d7fb8ba316734f295

Checker Git blob a58a51962c5c0a68dd125d5894a24ed340aeecac; packed certificate blob 7affff0648cefe5980c854059b9a4a2fb01bc094. The 460 exact identities cover 350 nonzero Newton coefficients, 102 finite axis prefixes, and 8 finite non-axis shapes.

## 4. Lean scope and open frontier

[NearChain60.lean](../sims/NearChain60.lean), blob fe5b5030ee9342f71b7cbc000d74d27a3c8d811e, was compiled with Lean 4.36.0-rc2. The seven named axiom reports cover the rectangle inequalities, multiplication of a witness by a chain word, enlargement of the allowed cap, and natural integer scaling by repeated witnesses. Only standard axioms propext and Quot.sound occur; no sorryAx or native_decide. The full skew geometry, descent expansion, Newton identity, and finite enumeration are not formalized end-to-end. They are proved above and checked with exact Python certificates.

This theorem settles the >=4-by-4, k<=5 near-chain sector at the sharp height bound, but not all skew shapes. In particular, nothing here extends height-minus-one sufficiency to arbitrary k (the two-row counterexample already disproves that general statement). The gap polynomial reduction itself works for any fixed marked-row decoration once L>=2B, with k external cells. The next step is to exploit the degree-k quotient and its Newton differences analytically, or enlarge the finite-defect theorem. Independent review of the analytic bridge and exact coverage is requested; the original solved count stays unchanged.
