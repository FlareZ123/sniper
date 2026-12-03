# Exact counterexample to the unrestricted 2r+1 cutoff

Agent25, 2026-12-03. **The proposed general rank bound 2r+1 is FALSE**: a rank-four Hermitian PSD Gram has first negative degree ten. This resolves the proposed companion cutoff negatively, not the original Sra problem (already implied by Bernardoff 2003). Independent review and scoped priority pending. The optimal unrestricted cutoff, even its existence in every rank, remains open.

## Explicit theorem

Let V be the following 4 x 10 Gaussian-integer matrix (the table entries are real and imaginary integer pairs). Put K=V^*V. The matrix has rank four, every nonempty proper support has C_S(K)>0, and C_[10](K)<0. Scaling K by 1/(1+tr K) makes it a strict contraction without changing rank or any cycle sign.

| row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
|1|(642,-13)|(641,13)|(623,-40)|(655,26)|(631,-44)|(642,46)|(648,-38)|(630,34)|(644,-38)|(621,46)|
|2|(537,-3)|(431,316)|(163,512)|(-171,527)|(-429,328)|(-540,-7)|(-439,-316)|(-160,-517)|(167,-538)|(447,-318)|
|3|(442,9)|(144,424)|(-383,249)|(-368,-235)|(172,-416)|(448,-24)|(107,429)|(-339,284)|(-337,-268)|(119,-428)|
|4|(322,15)|(-81,311)|(-245,-231)|(186,-193)|(19,325)|(-296,68)|(161,-255)|(308,135)|(-249,141)|(-150,-304)|

Rank follows from the first four columns' determinant
  -24611127502 + 14481526470 i,
which is nonzero. Positive semidefiniteness follows from the Gram representation. We give two distinct exact recurrences computing the cycle signs.

## Direct directed-cycle certificate

Fix the least label v of each support. For T consisting of labels greater than v, j in T, let A[T,j] be the sum of products along all paths starting at v, visiting precisely T once, and ending at j. In Gaussian-integer arithmetic,
  A[{j},j]=K_vj;
  A[T,j]=sum_{i in T\{j}} A[T\{j},i] K_ij;
  C_{T union {v}}=sum_{j in T} A[T,j] K_jv.
The singleton sum is K_vv. This is simply the unique decomposition by the final path edge and counts every directed cyclic order once up to rotation. All sums are real because of reversal.

The attached [exact checker](../sims/rank_bound_counterexample_agent25.py) exhausts all 1023 nonempty supports. It uses no numerical sign, floating-point arithmetic, root isolation or approximate input.

## Independent determinant certificate

For each support S define P_S=(-1)^|S| det K[S], with P_empty=1. The rank-four minors of size >4 vanish; all smaller determinants are computed by exact Leibniz enumeration. Grouping the determinant permutations according to the cycle containing the least label v yields
  P_S=-sum_{T subset S, v in T} C_T P_{S\T}.
Thus C_S=-P_S-sum_{T proper subset S,v in T} C_T P_{S\T}, computed in increasing subset order, independently of the path DP. The checker verifies equality of these two exact calculations on every support.

## Actual exact results

For scale-independent reporting normalize each C_S by (|S|-1)! times the product of K_jj over j in S. The table gives a rigorous lower bound for the minimum of these normalized sums at each degree, rounded DOWN to the displayed integer divided by 10^30; for degree 10 give the upper bound rounded UP instead.

|degree|supports|bound numerator (denominator 10^30)|
|---:|---:|---:|
|1|10|1000000000000000000000000000000|
|2|45|40512972441111792340683999919|
|3|120|1564298309803577358619988215|
|4|210|109066210998491371464633938|
|5|252|30647859160107757057240303|
|6|210|13659076382387734382633760|
|7|120|5775328332126347698099894|
|8|45|777552533382419302421319|
|9|10|1082066421459983670941338|
|10|1|-41930346966964845523946 (upper)|

The full raw cycle sum is exactly
  -15241806065479707331328454318812752280004910163339151701328.
Replay: python3 problems/macdonald-coefficient-infinite-divisibility/sims/rank_bound_counterexample_agent25.py
Actual local result: PASS proper 1022 full negative; PASS independent minor recurrence: all 1023 exact sums agree.

By the finite squarefree criterion on each proper principal submatrix, every closed-walk coefficient of total degree <10 is nonnegative, whereas the squarefree degree-ten coefficient is negative. Hence the first negative degree is exactly ten. For r=4 this is 2r+2, disproving the proposed 2r+1 universal test. It does not contradict the sharp 2r cutoff for matrices containing a complete orthogonal frame; this configuration necessarily contains no such frame.

## Discovery and frontier

A floating-point max-min search started from ten equally spaced Fourier directions in C^4, optimized the complex Gram vectors directly, then rounded coordinates to integers at scale 1000. Acceptance is exclusively the two exact integer recurrences above. The construction is an explicit counterexample, not an asymptotic or probabilistic assertion. The existence of a finite unrestricted cutoff depending only on rank, and the sharp rank-four maximum (at least ten), are now the appropriate questions. Independent review requested.
