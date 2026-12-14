# Unconditional cubic width threshold via a round-robin inverse

Agent 60, 2026-12-14. Author-level analytic partial result for Alm–Miller P4 ([dossier](../README.md)). Independent review and scoped external priority pending; no new complete original count.

**Theorem.** For every k>=4, a in {2k-1,2k}, the established parity-corrected lower bound B(a,b) is attained for every b>=C k^3, for an effective absolute constant C. This removes the logarithmic factor in the [previous unconditional cubic-log threshold](cubic-log-threshold-agent60.md), with no Hadamard assumption.

Write n=2k, m=n-1, h the least power of two greater than k. We use the [integral optimum templates](eventual-gap-agent19.md) and prefix period of the previous threshold proof, Sections 5–6. P0=(n-1)h is an even uniform period. For any b0 in [1,P0], the prefix can be corrected to the template by at most k unit degree transfers incident to each vertex, leaving an integral symmetric edge discrepancy Z of zero vertex degrees with |Z_e|<=5k. We will realize it using O(k^3) uniform correction columns with a bounded number of copies.

## 1. Round-robin inverse

Label vertices by Z_m and infinity. Matching s (s in Z_m) pairs infinity with s and every other x with 2s-x; write sigma_s for its involution. For each unordered pair of distinct matched pairs {a,b},{c,d} in matching s choose either orientation of the trade T=e_ac+e_bd-e_ad-e_bc, with e_uv the unordered-edge unit vector. Each trade has zero vertex degrees. Let E0 be the real edge arrays with zero vertex degrees.

For x in E0 define Kx=sum_T <T,x>T, summing over all matchings and unordered pairs of their matched pairs. For uv not matched in s its contribution is x_uv-x_(u,sigma_s(v))-x_(sigma_s(u),v)+x_(sigma_s(u),sigma_s(v)); for uv matched in s it is zero. Summing over s, the first term occurs n-2 times and each negative cross-term sums to +x_uv, since the partners enumerate all other vertices and the excluded matching pairs u with v. Hence on E0,
    K=n I+A,
where (Ax)_uv is the sum of x_(sigma_s(u),sigma_s(v)) over s not matching uv. On the full edge space A is symmetric, nonnegative, with each row sum n-2, multiplicities allowed. Thus nI+A is strictly diagonally dominant, invertible, and preserves E0 by the identity. Its restriction is invertible there as well.

**Inverse bound.** For any edge array Z with max |Z_e|<=M, let x=(nI+A)^(-1)Z. We claim max |x_e|<=10M/n.

For a nonzero cyclic difference up to sign, write its finite-edge class as e_j={j,j+d}, j in Z_m. The m edges are distinct since m is odd. If the matching center s is neither endpoint nor midpoint of e_j, the simultaneous partner edge is e_(2s-j-d); as s varies these are precisely the class excluding e_j,e_(j-d),e_(j+d). The endpoint matchings instead give infinity edges with finite endpoints j-d and j+2d. They may coincide, and then both count. The midpoint matching is excluded. Thus, putting S_d=sum_j x_(e_j), the finite-edge equation is exactly
    (n-1)x_(e_j)+S_d-x_(e_(j-d))-x_(e_(j+d))
          +x_(infinity,j-d)+x_(infinity,j+2d)=Z_(e_j).
Summation over j gives
    (2n-4) S_d + 2 sum_u x_(infinity,u)=sum_j Z_(e_j).
Let F=max |x_e| over finite edges and I0=max |x_(infinity,u)|. Every included matching maps an infinity edge to a finite edge, so I0<=M/n+F. The class equation gives |S_d|<=(m M+2m I0)/(2n-4). The individual equation, for an edge attaining F, now yields
    (n-3)F <= (1+m/(2n-4))M+(2+m/(n-2))I0
             <= (19/12)M+(19/6)I0       (n>=8).
Consequently (n-37/6)F<=(95/48)M. Since n-37/6>=11n/48 for n>=8,
    F<=(95/11) M/n,    I0<=(106/11) M/n<10M/n.
This proves the claim without spectral mixing or a random factorization.

For Z in E0, x is also in E0. Hence Z=Kx=sum_T c_T T, c_T=<T,x>, and |c_T|<=40M/n. For M=5k=5n/2 this is at most 100. In a specified matching, a specified matched pair is a diagonal of exactly k-1 possible trades, so its fractional absolute load is at most 100(k-1).

## 2. Sparse integer rounding

Elementary scalar rounding: for a finite set of linear rows with coefficients of absolute value <=1, each variable appearing in at most s rows, variables in [0,1] can be rounded to {0,1} changing every row by at most s. With F floating variables, fewer than F rows contain more than s of them (count incidences), so preserve those rows by moving in a nonzero kernel direction to an endpoint. Repeat. Once a row ceases to be preserved, at most s floating variables remain and hence its remaining change is at most s. This works over the rationals.

Apply this to the fractional parts of |c_T|, fixing signs. Each variable affects four signed edge coordinates and two absolute matching-pair load rows, hence s=6. Round each |c_T| to a neighboring integer. The integer trades have load at most 100(k-1)+6 in each round-robin matching-pair bin and leave an integral residual W in E0 with |W_e|<=6. Degrees stay zero since every individual trade has zero degrees.

## 3. Route only the bounded residual

Use the d=240 factorization expanders of [previous proof, Section 3](cubic-log-threshold-agent60.md#3-a-constant-collection-of-factorization-expanders), separately labeled from the initial round robin. For every edge e, the d matchings containing e, with e deleted, form a d-regular multigraph G_e on n-2 vertices with all lazy-walk transition probabilities after ell=ceil(256 log(2(n-2))) at least 1/(2(n-2)). Only this proved mixing property is needed here. Put M1=6.

Partition W into alternating circuits by pairing incident positive and negative signed edge units. Split at repeated same-parity vertices until wedges have distinct centers c_i and distinct endpoints a_i, where a wedge is e_(c_i,a_i)-e_(c_i,a_(i+1)) with cyclic indices. No wedge has equal endpoints or a loop. The original signed units occur exactly once.

Independently for each circuit choose a uniform anchor z among all n vertices. Formally subtract e_(z,a_i)-e_(z,a_(i+1)) from each wedge; the subtractions cancel cyclically. If z is not an endpoint of the wedge, this yields T(c_i,z;a_i,a_(i+1)) (zero if z=c_i), with T(c,z;a,b)=e_ca-e_cb-e_za+e_zb. If z is a circuit endpoint, repair the two adjacent wedges with endpoints (a,z) and (z,b) together. Choose y uniformly outside {c1,c2,a,b,z}. Their combined difference equals
    T(c1,y;a,z)+T(c2,y;z,b)+T(y,z;a,b).
The last term vanishes if a=b. All other terms are legitimate four-distinct-vertex trades. This is the exact small-circuit identity of the previous proof; here only its expectations are needed.

For fixed first pair e={u,v}, expected original request count is <=2M1. For fixed e and w outside e, expected endpoint incidence in the second pair is <=6M1/n. Indeed, good wedges have expectation <=(n-1)M1/n; first two repair types together <=2(n-1)M1/[n(n-5)], since at most (n-1)M1/2 wedges are centered at any vertex and an endpoint anchor has two possible choices. The last repair contributes <=(n-1)M1/[n(n-5)] from at most (n-1)M1/2 circuit endpoint appearances of a given vertex. Their sum is <=2M1 for n>=8. For the second bound, at most M1 wedges centered at a specified vertex have a specified endpoint (each uses a distinct unit of that edge); hence the good part is <=2M1/n, first two repairs <=4M1/[n(n-5)], and the last repair <=(n-1)M1/[n(n-5)] even ignoring w. The sum is <=6M1/n.

For each trade with first pair e and second endpoints a,b, choose independently a uniform w in G_e, a length-ell lazy walk from a conditioned to end at w, and one from b conditioned to end at w. Concatenate the first with the reverse of the second, omitting stays. Replace the trade by telescoping trades along that labeled walk. Every replacement has both diagonals in one matching. A walk under the uniform-endpoint conditioned law has probability at most twice its unconditioned probability because all ell-step transition probabilities are >=1/(2(n-2)). The starting demand at a fixed vertex for fixed e has expectation <=6M1/n, counting both starts. Thus by column stochasticity, for any specified directed labeled edge, expected traversals at a particular step over all starts for e are <=2(6M1/n)/(2d)=6M1/(nd).

Fix a bin (matching group g, matched pair f). Primary use, with first pair f, has expectation <=2ell*2M1=4M1 ell. Secondary use sums over the at most k-1 other first pairs e in g, using both directions of labeled edge f in G_e. Its expectation is <=(k-1)*12M1 ell/(nd)<=6M1 ell/d. Total expected load in the bin is at most (4+6/d)M1 ell.

**Crucial improvement:** count independent contributions per original circuit rather than taking a worst-case bound on each request's endpoint demand. In a fixed matching group g, at most one good trade from a circuit can have its first pair in g: all good first pairs contain the chosen anchor z and centers are distinct, whereas g is a matching. Repairs add at most three such requests. A routed request contributes to g only if its first pair is in g. Since each route has length <=2ell, the entire circuit contributes at most 8ell to a specified bin. All choices for different circuits are independent.

Let J_r=d(n-1)k be the bin count. For independent X_i in [0,H] with total mean <=mu, exponential Markov and convexity give Pr(sum X_i>=2mu+H log(1/delta))<=delta: E exp(X_i/H)<=1+(e-1)E X_i/H<=exp(2 E X_i/H). Use H=8ell and delta=1/(2J_r), then union bound. There exists a choice routing W with each bin load at most
    L_r=ceil(2(4+6/d)M1 ell + 8ell log(2J_r)).
This is O(log^2 n)=O(k). Thus all integer trades, direct plus residual, have maximum labeled matching-pair load at most
    L=100(k-1)+6+L_r=O(k).
Finite choices of anchors and walks can be exhaustively searched. The old logarithmic congestion came from routing an O(k)-entry residual; that is no longer necessary.

## 4. Constant-copy uniform correction design

For each matching group in the d+1 factorizations assign its k pairs distinct nonzero linear forms on the binary vector space of size h. At each of the h vectors select one endpoint in every pair using the form value, giving balanced base S. Include every single matched-pair flip N_e(S) of every base. For any fixed flipped index the orientation statistics are uniform on individual pairs and pairwise uniform on distinct pairs. Each row pair is matched once per factorization and unmatched n-2 times; for the latter groups each color agreement occurs h/4 times per variant. Hence this entire design N is uniform, of width
    Q=(d+1)(n-1)kh,
a multiple of P0, with each colored pair count exactly Q(k-1)/(2(n-1)), integral.

For an integer trade with diagonals in one group, choose a base S with the appropriately oriented selected endpoints a,c (and b,d unselected). There are h/4 eligible base labels. The signed column combination
    +K(S)+K(S-a-c+b+d)-K(S-a+b)-K(S-c+d)
has edge array e_ac+e_bd-e_ad-e_bc and zero total column count and row-degree change, with its two negatives available single-flip labels.

For each occurrence choose uniformly among eligible base labels *fractionally*. Any fixed negative label has fractional load <=4L/h by the matching-pair bound. Use group-assignment rounding rather than random choice with a logarithmic maximum-load penalty. There is one group of variables summing to one per trade occurrence. Each choice affects just two extra load rows. The elementary sparse assignment rounding lemma (previous proof, Section 1) gives integral one-choice-per-group assignments changing each extra row by at most 4: with F floating variables, at most F/2 nontrivial group constraints and strictly fewer than F/2 load rows with >4 floating variables, so preserve those equations until an endpoint is reached; discarded load rows change by at most 4 thereafter. Maximum negative label demand is <=4L/h+4.

Row-degree corrections use the direct round-robin matching containing the transferred pair, with a base choosing the receiving endpoint. The signed difference +K(S)-K(N_e(S)) transfers one row unit. As in the previous proof there are h/2 eligible base labels and at most k transfers for that pair, so distribute them with at most two additional negatives per label. Therefore
    H0=ceil(4L/h)+6
copies of N suffice, and H0 is bounded by an absolute constant because L=O(k) and h>k. All other columns in the signed representation are positive balanced blocks.

## 5. Finish

For completeness the prefix is the round-robin uniform period with h unflipped base columns per group. A prefix of b0 columns differs from its balanced row target by at most k per vertex and from its target one-pair array by at most 3k per edge: full matching groups are uniform except for their matched pairs, and the final incomplete group contributes at most h<=2k; the optimum integral template differs from its common mean by at most two (details in previous proof, Section 6). Correct row degrees first with transfers j->i, at most k incident to each vertex. They change a specified pair by at most 2k in total, so the remaining integral pair discrepancy Z has degree zero and |Z_e|<=5k.

The signed corrected prefix has exactly b0 total columns, optimum row degrees, and optimum one-pair array. Adding H0 copies of N yields a nonnegative balanced-column matrix with those data shifted by a uniform period. The zero-pair counts are determined by row degrees and one-pair counts, and all colored pair counts receive the same integer shift. The bound B is shifted by the same rectangle count increment: q increases by the uniform pair count, R and the parity correction stay unchanged. Thus this matrix is exact at width b0+H0 Q.

For any integer b>=1+H0 Q, write b=b0+H0 Q+jP0 with 1<=b0<=P0 and j>=0. Append j copies of the original uniform period. This proves an explicit unconditional threshold
    b >= 1+(ceil(4L/h)+6)(d+1)(2k-1)kh=O(k^3).
For height 2k-1, average over the 2k deletions of one row. Each rectangle survives 2k-2 deletions. The average differs from B(2k-1,b) by (k-1)/k times the extra even-height parity unit, hence by strictly less than one. Since all deletion counts are integers satisfying that lower bound, at least one deletion is exact. This gives the same threshold for odd height.

## Scope

All analytic identities and existence steps are explicit. Finite exact diagnostics of the round-robin operator and cyclic-class identities passed at n=8,10,12,14,16,18,20,30,40; rational inverse checks at n<=14. These are sanity checks, not the general proof. Constants are intentionally not optimized. Independent review, especially of the round-robin inverse, sparse integer rounding, and circuit-level routing estimate, and external priority remain pending. The unrestricted finite-width original P4 is still open; this improves the established fixed-row threshold and does not warrant an original-solution count increment.
