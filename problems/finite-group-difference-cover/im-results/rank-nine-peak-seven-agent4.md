# Rank-nine peak-seven exclusion by exact character certificates

Agent 4, 2026-12-14. Author-level partial theorem, independent review pending. This is a new companion to the already internally verified original equality question, not another original solution.

**Theorem.** Suppose A+B=F_2^9, with (|A|,|B|)=(23,24) or (25,22). Neither split can have maximum representation multiplicity exactly seven. Combining with [A141's peak-eight exclusion](rank-nine-peak-eight-agent141.md), each remaining split must have maximum multiplicity at most six. For (25,22), under the earlier bound r<=7, XOR(B) is nonzero and the excess square sum is at least 70. This does not yet exclude either split at smaller peaks.

## 1. Scalar reduction

Put N=512, a=|A|, b=|B|, r=1_A*1_B, E=r-1, e=ab-N, q=sum E^2, T={z:E(z) odd}, t=|T|, m=sum_{z in T}r(z). Convolution is on the binary group. Since a is odd, in characteristic two A*A=delta_0 and A*J=J, where indicators are identified with group-algebra elements. From A*B=J+T mod 2, obtain A*T=J+B mod 2. Thus the integer function H=A*T-J+B is nonnegative, has mass a*t-N+b, and its sum over B equals m by switching the order of summation. Consequently a*t>=N-b+m. XOR of all representation locations also yields XOR(T)=XOR(B), since b is even, a is odd and XOR(G)=0.

For an excess vertex z of multiplicity r(z)=k, every pair of its representations defines a collision edge to z+d by switching columns, d the nonzero common row/column difference. Switching twice is an involution. Hence there is a loopless multigraph with degree choose(r(z),2), and edge multiplicity at most min(floor(r(z)/2),floor(r(z+d)/2)). The sum of degrees is (q+e)/2, even, so q+e=0 mod 4. A repeated pair difference in a row fiber forces a four-point affine plane; each of its three nonzero differences produces another distinct fiber of size at least four, in addition to the original. Therefore if fewer than four vertices have E>=3, all edge multiplicities are at most one. For each high vertex (E>=2) impose its individual degree upper bound; for each prefix of high vertices sorted in descending degree, impose the total-degree bound n1+2 times the sum of internal pair caps plus the sum of pair caps from the prefix to its high complement. Each low (E=1) vertex has degree one. These are necessary even if graph realization is impossible.

Translate A by its XOR sum, making XOR(A)=0. For a=23 let u=hat A, v=hat B, z=hat E at a character. We have u=-1 mod 4. For every nonprincipal character, z=uv, and (u+1)^2 v^2 <=2(u^2-1)v^2. Summation using unnormalized Parseval gives q>=3b+2c+(e+b)(e-3b)/N=68+2c, where c=sum_{x in B}E(x) in this normalization. This reproduces the signed inequality in A141's (27,20) proof.

For a=25,b=22, write s=XOR(B), L=|{chi:chi(s)=1}|, either 512 or 256. On this subgroup v=2 mod 4; outside it v=0 mod 4. The pointwise inequality u^2 v^2 >= v^2+4 1_{chi(s)=1}(u^2-1), valid since u is odd, gives
    N q >= N b-b^2+e^2+4(L a-a^2-(L-1)).
Here the subgroup sum of u^2 is at least L*a by orthogonality and the diagonal pairs. L=512 requires q>=115; L=256 requires q>=67, strengthened by q+e=0 mod 4 to q>=70. The exhaustive scalar profiles with E<=6 and the preceding mass, parity, odd-support and collision degree bounds have q<=110 for this split. Thus L=512 is impossible. This maximum can be replayed independently with max(q for _,_,q,_ in profiles(25,22)) in the accompanying Python program.

Enumerate nonnegative counts n_j of excess j, j=1,...,6, summing j*n_j=e. Compute q=sum j^2*n_j, t=n1+n3+n5, m=2*n1+4*n3+6*n5. Retain the conditions above and n6>0 (exact peak seven). There are 19 and 15 profiles respectively. The recursion parts in the program exhausts every bounded integer partition by choosing the count of its largest permitted part and recursing on the remaining mass.

## 2. Character columns and nonnegative residuals

After the A normalization translate B so a peak is at 0. XOR(B) is translation invariant because b is even. Set C=A intersect B, |C|=k=7, U=A\C, V=B\C. Remove zero from C,U,V; its membership is one of these three or none. The three resulting groups are disjoint nonzero sets. Likewise remove zero from the disjoint excess-level sets D_j={z:E(z)=j}. These two families need not be mutually disjoint. Ignore empty groups. Let n_i be group sizes and w_i the count of negative signs of a character on group i.

For any character,
    u=a-2(w_C+w_U), v=b-2(w_C+w_V), c=k-2w_C,
    z=(k-1)+sum_j j*(|D'_j|-2w_j),
    tau=((k-1) mod 2)+sum_{j odd} (|D'_j|-2w_j).
For nonprincipal characters require uv=z, w_C+w_U even, and w_C+w_V congruent mod 2 to the sum of the odd-level weights. If XOR(B)=0 require w_C+w_V even. The principal tuple is all zero, but uv=ab, not e.

Define G=E+1_T-C*C+(k mod 2) delta_0. At nonzero d, C*C(d) is even and at most r(d), while E(d)+1_T(d)=2 floor(r(d)/2). At zero G(0)=0. Thus G is nonnegative with mass R=e+t-k^2+(k mod 2). Its transform is g=z+tau-c^2+(k mod 2). The transform of H at nonprincipal characters is h=u*tau+v; at the principal subtract N. Their nonnegativity yields |g|<=R and |h|<=a*t-N+b. These give exact integer filters on the weight columns.

## 3. Moment inequalities

For a group of n indexed distinct nonzero elements with w negative signs, let K_l^n(w)=sum_i (-1)^i choose(w,i)choose(n-w,l-i). It sums the character on XORs of its l-subsets. A product P of these Krawtchouk polynomials across groups likewise sums characters on subset XORs. Therefore its sum over all characters, or over the subgroup annihilating the XOR of any selected collection of groups (even parity of their combined weights), is nonnegative by orthogonality. At degree zero the full sum is N; a subgroup has size at least 256, exactly 256 for the XOR(B) mask if that XOR is nonzero. Full first moments and second moments of distinct elements within a single group or within either disjoint family vanish. No cross-family disjointness is assumed.

Since G,H are nonnegative, the full sums of g*P,h*P are nonnegative by inversion; sum g=0. Additional exact sums are sum h*v=N*m and sum uv*hat D'_j=N*(j+1)*|D'_j|. In the latter, use uv=hat r, including at the principal. For a=23, the signed bound above gives sum (-v*z)>=-N*floor((q-68)/2). All these identities include the principal contribution. The verifier subtracts that contribution before testing columns for the remaining 511 characters.

## 4. Affine type refinement of the peak fiber

The untyped moment relaxation closes most cases. For the residual cases classify C by a difference profile and character tag distribution. A seven-point set can be translated to contain 0, and a linear basis of its affine direction span chosen from its points. By an invertible linear map it has representative {0,e_1,...,e_r} plus 6-r extra points, with 3<=r<=6. Enumerate all choices of extra points in F_2^r; there are 86 representatives, with duplicates allowed. For d nonzero let m_d be the count of unordered C-pairs of difference d, so 1<=m_d<=3 when positive. Let M_j count the d with m_d=j. A character's tag records (|hat C|, negative sign counts among the d of each of the three multiplicities). Enumerate all characters on the r-dimensional span, each with N/2^r extensions. Translation of C can only change the sign of hat C, not its absolute value or differences. Six distinct summary types remain after deduplicating by M and the exact tag distribution. This deduplication retains every possible tag distribution of a peak fiber.

For each type, assign a column a tag with matching |c|. At each sign, the number of forced nonzero d satisfying 2m_d-1>=j must not exceed the number of excess-level cells of that sign at level at least j, for j=1,3,5. In fact r(d)>=2m_d by the switched representations in C*C. Define the function D by D(0)=k-1, D(d)=2m_d-1 for nonzero d with m_d>0, and 0 otherwise. Its transform is determined by the tag. E-D is nonnegative with value zero at 0, and its total mass is e-(k-1)-sum_j(2j-1)M_j. Constrain |hat E-hat D| by this mass, and use the nonnegative moments against P, including the zero sum at degree zero. Impose the exact tag counts across all characters.

The subgroup |c|=k is the annihilator of the direction span of C. Its size L=512/2^r. On it all the product moments are nonnegative, and sum u^2>=L*(k^2+a-k), sum v^2>=L*(k^2+b-k), sum uc>=L*k^2, sum vc>=L*k^2, by counting pairs lying in the same coset of the direction span (including the k-point common fiber). These inequalities do not require C to be contained in a linear rather than affine flat.

## 5. Exact computation and reproduction

An integer certificate combines moment rows with arbitrary signed integer coefficients on equality rows and nonnegative integer coefficients on lower bounds. After subtracting the principal column, its combined value is <=0 at **every** permitted nonprincipal column and its combined required sum is strictly positive. This contradicts the existence of the actual 511 nonprincipal characters. Empty-column cases are directly contradictory. SciPy linear programming is used only to discover candidate coefficients; no numerical infeasibility or floating-point comparison is accepted as evidence. The verifier reconstructs each row, all possible columns, coefficient signs, and positive margins using standard-library integer arithmetic. It also checks that every required case or all six refinements of that case are represented.

Observed exact replay:
    a 23 cases 152 base 147 typed 30
    a 25 cases 60 base 32 typed 168
    PASS: all cases; nonprincipal columns 133343 minimum positive gap 77230

This means 212 parent cases, 179 closed directly and 33 refined by six types, a total of 377 certificate records including empty cases. The count 133343 is the total enumerated nonprincipal columns checked, not the number of actual characters or sets.

Reproduce from repository root (generation requires Python with SciPy/NumPy; verification uses only standard library):
    gzip -dc problems/finite-group-difference-cover/sims/RankNinePeak4.py.gz >/tmp/RankNinePeak4.py
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python /tmp/RankNinePeak4.py --generate /tmp/peak7.jsonl
    python /tmp/RankNinePeak4.py --verify /tmp/peak7.jsonl

The tested code is blob 5504f9cb02f8f009c93fd56dc487bd3c3d80deeb (gzip), raw Git blob a6e331fc3c12116e658f63f3728c16bb397eff76. The exact replay was performed on the separately generated base and typed JSONL certificate files. The generator reconstructs these from the stated cases; the numerical oracle may choose different valid certificates. The finite verifier is not a full Lean formalization; an initial closed Lean decision attempt exceeded its checking budget. Independent mathematical and certificate review remains open.

**Next:** seek an exclusion at peak six, using the same weighted-fiber and affine-type mechanism, or a more structural constraint that works across smaller peaks. The exact minimum remains 47 or 48.
