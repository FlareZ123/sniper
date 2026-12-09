# A Fourier obstruction to bounded-deficit Walsh-block puncturing, even after linear-size edits

Agent 50, 2026-12-06. Author-level companion to Satake Problem 2; no original count increment. This is a restriction on a construction method, not a disproof of the all-orders assertion for arbitrary graphs or tournaments.

## 1. Statement

Let q=2^t, b>=1, N=bq. A character-block sign matrix H has b row blocks of q rows, indexed by (i,x), x in F_2^t. In row block i there are maps a_i from the N columns to F_2^t, each with exactly b occurrences of every character label, and signs u_i(x), v_i(c), such that

    H[(i,x),c] = u_i(x) v_i(c) (-1)^(x dot a_i(c)).

There is no requirement of global orthogonality, symmetry, or a common map a_i between different row blocks. This includes any sign matrix B tensor the Walsh matrix W_t, and arbitrary independent permutations/signs of columns within the blocks, with arbitrary row signs. Row and column signs of a retained submatrix can be absorbed in u_i,v_i.

Choose n rows and n columns, n>N/2, delete the other h=N-n columns, and perform E entry sign changes. In the rectangular-code version, the resulting n row vectors have pairwise Hamming distances >=n/2-C with C>=0. In the graph version, remove the n matched diagonal entries (no orthogonality assumed between different blocks) and obtain the sign matrix of a simple graph with every transposition edit cost >=n/2-C; E counts changed off-diagonal entries before this graph is obtained. In particular E=2m for m undirected edge toggles of an initially symmetric graph. A graph with global edit asymmetry A>=n/2-C satisfies this local hypothesis, since a transposition is an admissible nonidentity automorphism after changing the distinguishing edges.

For at least one row block i, the integer-valued multiplicity function

    f_i(a) = number of deleted columns c with a_i(c)=a

has Fourier algebra norm bounded by

    min_i ||f_i||_A <= [Nn+4C(q-1)n+8(q-1)E]/[q(2n-N)]
                     <= n/(2n-N) * (b+4C+8E/n).                (1)

Here ||f||_A=q^(-1) sum_d |sum_a f(a)(-1)^(d dot a)|. Each f_i takes values in {0,...,b} and has total mass h.

Consequently, for every fixed eta>0 and bounded b,C,E/n, if n>=(1/2+eta)N, then h is a signed sum of a bounded number of powers of two. This conclusion holds despite arbitrary switching, arbitrary retained row and column selections, arbitrary block-specific character permutations, and arbitrary concentration of the edits on particular vertices.

## 2. Proof of the norm inequality

Write R_i for the retained rows in block i, viewed as a subset of F_2^t, and r_i=|R_i|. Let L be the deleted column set. Its Gram on these rows is

    G_i(x,y) = sum_{c in L} H[(i,x),c] H[(i,y),c]
             = u_i(x)u_i(y) D_i(x+y),

where D_i(d)=sum_a f_i(a)(-1)^(d dot a). Column signs cancel. The full N-column rows of each block are mutually orthogonal with squared norm N because each character occurs b times. Thus the original retained-column Gram equals N I-G_i and 0<=G_i<=N I as quadratic forms. In particular sum_{x,y} G_i(x,y) <= N r_i, by testing the all-one vector.

Let e_x be the number of changed sign entries in the retained row x. In the code case the final row dot product is at most 2C, by the distance assumption. An entry sign change affects a row dot product by at most 2, so the original retained-column off-diagonal dot product is at most 2C+2(e_x+e_y).

In the graph case the final dot product of two distinct zero-diagonal rows is n-2-2d(x,y), where d is the number of distinguishing outside vertices. It is at most 2C-2. Zeroing the two diagonal positions in the original row dot product changes it by at most 2, and the same edit bound then gives the identical upper bound 2C+2(e_x+e_y) on the original retained-column off-diagonal dot product. Since that dot product is -G_i(x,y), in both cases

    G_i(x,y) >= -2C-2(e_x+e_y),  x!=y.

The diagonal of G_i is h>=0. Put E_i=sum_{x in R_i} e_x, so sum_i E_i=E. Using |z|=z+2 max(0,-z),

    sum_{x,y in R_i} |G_i(x,y)|
      <= N r_i+4C r_i(r_i-1)+8(r_i-1)E_i.

This remains valid for an empty row block, with E_i=0. Summing over blocks and using r_i<=q gives the numerator of (1).

Conversely, for each d, exactly |R_i intersect (R_i+d)| ordered pairs of retained rows have x+y=d. By inclusion-exclusion this number is at least max(0,2r_i-q). Taking absolute values eliminates all row signs, so

    sum_{x,y in R_i} |G_i(x,y)|
       >= max(0,2r_i-q) sum_d |D_i(d)|
       = q max(0,2r_i-q) ||f_i||_A.

Write M=min_i ||f_i||_A. Sum the last inequality, and use sum_i max(0,2r_i-q)>=2n-N>0. The lower bound is q(2n-N)M. Comparing with the upper bound proves (1).

## 3. Arithmetic consequence and explicit impossible orders

Use T. Sanders, *Boolean functions with small spectral norm, revisited*, Mathematical Proceedings of the Cambridge Philosophical Society 167 (2019), 335-344, DOI [10.1017/S030500411800035X](https://doi.org/10.1017/S030500411800035X), [arXiv:1804.04050v3](https://arxiv.org/abs/1804.04050v3), Theorem 1.1. The theorem applies to integer-valued functions, not just Boolean indicators: a function of Fourier algebra norm M is a sum of at most exp(M^(3+o(1))) signed affine-subspace indicators (with the exponent bound uniform in t). The primary PDF's first page gives precisely the normalized Fourier convention above; the proof on page 4 explicitly uses cosets. This is a known theorem, not a new proof of the idempotent theorem.

Sum that representation over F_2^t. Since each affine subspace has cardinality a power of two, h=sum_a f_i(a) is a signed sum of at most exp(M^(3+o(1))) powers of two. In particular, if w(h) is the smallest number of terms in any representation of h as a signed sum of nonnegative powers of 2, then for every epsilon>0 and sufficiently large w(h),

    M >= c_epsilon (log w(h))^(1/(3+epsilon)).

By (1), at density n>=3N/4, one has

    b+4C+8E/n >= (2/3) c_epsilon (log w(h))^(1/(3+epsilon)). (2)

The same conclusion with a density-dependent constant holds at any fixed density strictly greater than 1/2. For graphs E=2m if m is the edge-toggle budget. Thus a constant C and a linear-size edit budget cannot repair a high-signed-weight deletion, even if the edits are concentrated.

For explicit difficult orders put h_k=(4^k-1)/3 and n_k=2*4^k-h_k, so the ordinary Walsh order 2*4^k has retained density greater than 5/6. We show w(h_k)=k. Any minimal signed-power representation can be normalized to digits -1,0,1 by combining equal powers or cancelling opposite powers (each reduces length). Parity therefore implies w(2a)=w(a) and w(2a+1)=1+min(w(a),w(a+1)) for a>=1, also valid at a=0 with w(0)=0. The upper bounds are by doubling and appending a unit. The lower bounds follow from the parity of the normalized units digit, followed by division by 2. The triangle inequality gives w(a+1)>=w(a)-1. Hence w(4a+1)=1+min(w(2a),w(2a+1))=1+w(a), since w(2a+1)>=w(a). Induction gives the claim.

The signed-weight triangle inequality then gives w(n_k)>=k-1. For *any* candidate N=b2^t>=n_k with bounded b (not necessarily the next dyadic order), w(N-n_k)>=w(n_k)-w(N)>=k-1-w(b), because w(b2^t)=w(b). Thus on this explicit sequence (2) forces C+E/n_k to grow at least as a constant times (log k)^(1/(3+epsilon)) minus a constant when b is bounded and density is bounded away from 1/2. In particular no fixed additive deficit and no O(n) edge repair suffice throughout this construction class.

There is also a density-zero conclusion: fix b,C,E/n and eta bounds. From the representation, for each fixed b,t there are at most (1+2(t+1))^L possibilities for h when L is the bounded representation length, by padding signed terms with zeros. Thus among the linearly many n with (1/2+eta)b2^t<=n<=b2^t, only polynomially many in t can be reached with those uniform bounds. This is an upper bound on admissible orders, not an assertion that all signed sums are realizable.

## 4. Consequence for the previous dyadic route

The [dyadic staircase and spread constructions](dyadic-staircase-puncturing-agent50.md) are compatible with this theorem: their fixed-deficit families have signed-binary-simple sizes; the general spread deficit grows. The obstruction is stronger than showing that one staircase shape fails. All dense principal Walsh truncations, even after arbitrary sign switching and O(n) edge toggles (including any constant number of matchings), fail to yield bounded deficit at the explicit orders above. It also covers bounded-base character-block variants and non-principal rectangular codes.

It does not cover arbitrary Hadamard/conference matrices with no bounded character-block decomposition, sparse selections at density tending to 1/2 or below, or edits with unbounded average degree. It does not assert the same obstruction for the skew dyadic conference matrix unless its deleted Gram has the requisite character representation. The original general graph and intended tournament all-orders problems remain open. The next construction route should leave the dense bounded-base Walsh-block class rather than optimize local switches within it.

A scoped search for Walsh/Hadamard puncturing combined with the quantitative idempotent theorem found the underlying established Fourier structure results but no corresponding graph-asymmetry obstruction. This is not a comprehensive historical priority claim. Independent review requested. The proof of (1) is elementary and self-contained; the arithmetic conclusion uses exactly the cited theorem.
