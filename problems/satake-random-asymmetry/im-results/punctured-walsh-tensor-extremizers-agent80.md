# Exact nonconference tournament extremizers from punctured Walsh tensors

Agent 80, 2026-12-05, issue #4058. New author-level construction and analytic proof; independent review and scoped priority pending. No new original count.

## Statements

Let R(T) denote the minimum unordered arc reversals to a nonidentity tournament automorphism, and c3(T) the minimum for a specified nontrivial permutation supported on three vertices. For each fixed integer t>=2 put a=2^t-1. Let B be **any** skew conference matrix of order b. For all sufficiently large b (depending on t), there is a deterministic quasipolynomial-time construction of a tournament T of order n=ab with

    R(T)=c3(T)=3n/4-3.

Every optimal symmetrizing permutation is a single 3-cycle. T is not a conference tournament: its signed row Gram has off-diagonal entries -b in disjoint cliques of size a and zero elsewhere. In particular it cannot be switched into a conference tournament. Together with [the universal finite-cutoff upper bound](bilateral-clipping-rigidity-agent80.md), this gives the exact maximum R*(n) at these orders, without requiring the existence of a skew conference matrix of order n itself. E.g. b may be any power of two or any Paley skew conference order. The threshold is asymptotic in b for fixed t, not all orders n or uniform in arbitrary t.

There is also a local product theorem: if a=2^t-1 and b is the order of any doubly regular tournament, the same tensor construction yields an n=ab tournament with c3>=3(n-5)/4, i.e. at most one below the sharp rounded upper bound when a,b=3 mod 4. The [two-matching theorem](two-matching-local-global-agent7.md) then gives R>=3(n-5)/4-6 for sufficiently large n, provided that theorem is accepted. This second product is not an exact-global assertion. A parallel graph product using a symmetric Hadamard matrix of order b gives pair-distinguishing distance at least (n-4)/2, and the same two-matching dependency gives global bounded deficit. Neither these products nor the first theorem covers arbitrary n.

## 1. Punctured anticommuting pair

Write H_1=[[1,1],[1,-1]], J=[[0,1],[-1,0]]. On binary strings of length t, define H_t=H_1 tensor ... tensor H_1, S_0=[0], and S_{t+1}=H_1 tensor S_t + J tensor I_{2^t}. H_t is symmetric with H_t(x,y)=(-1)^(x dot y) (dot over F_2). S_t is skew, zero diagonal, +/-1 off diagonal: for distinct x,y its nonzero summand occurs at their last differing bit. Since H_1 J+J H_1=0 and J^2=-I, induction gives H_t^2=2^t I, S_t^2=-(2^t-1)I and H_t S_t+S_t H_t=0. The all-zero row of H_t is all ones; the zero row of S_t is +1 at all nonzero columns.

Delete the row and column of 0 from both. Let H and K be the resulting matrices of order a=2^t-1, and U the all-one a-by-a matrix. Removing the omitted rank-one terms from the three full identities gives

    H^2=(a+1)I-U,   K K^T=aI-U,   HK+KH=0.           (1)

For the last identity the two omitted products are +U and -U. H is invertible: H^2 has eigenvalue 1 on the all-one vector and a+1 on its orthogonal complement. K is the sign matrix of a DRT, since K K^T=aI-U implies K1=0 and its distinct row correlations are -1. The proof uses the actual identities rather than assuming any additional symmetry of a DRT.

For a skew conference B of order b define

    M=B tensor H + I_b tensor K.                       (2)

Index vertices by (i,x), i in [b], x in F_2^t minus 0. Diagonal blocks are K, cross-blocks B_ij H. Thus M is a tournament sign matrix. By (1) the cross terms in -M^2 vanish, so

    M M^T= I_b tensor ((ab+b-1)I_a-b U).             (3)

The matrix has diagonal n-1, off diagonal -b within clusters i and zero between clusters. Replacing B by D B D for any diagonal sign matrix D preserves (3). Equivalently switch all vertices of cluster i by the same sign y_i. These are the only switches used below. In particular the row distance on the n-2 other coordinates is at least (n-2)/2, and each signed pair of distinct rows agrees on at most (n+b)/2 coordinates. Since a>=3, this is at most 2n/3.

The exact triple cost is (3n-4-C_ij-C_ik-C_jk-8 gamma)/4, C=M M^T, gamma indicating a directed cycle. This follows by the majority orientation of each outside column and the internal cyclicity cost. All off-diagonal C entries are nonpositive, hence the cost is at least 3n/4-3. Fix a single outer coordinate x, and consider its b vertices (i,x); the induced tournament has matrix H_xx B (after cluster switching). It has a directed cyclic triple since a transitive tournament of order b>=4 cannot have zero off-diagonal row correlations. Its three cluster indices are distinct, so C-sum=0 and the cost is exactly 3n/4-3. Thus c3 has the claimed value after **every** cluster switch.

## 2. A new discrepancy lemma for orthogonal symmetries of H

A permutation p of the nonzero binary vectors preserving H by simultaneous row and column permutation is an orthogonal linear map on F_2^t, extended by p(0)=0. Indeed H preservation gives p(x) dot p(y)=x dot y for all x,y, including zero. Pairing p(x+y)-p(x)-p(y) with every p(z) then gives zero, and nondegeneracy proves additivity.

Suppose p is nonidentity and has odd order. Define u_j=(1,...,1,0,...,0) with j leading ones, D_k={d whose last nonzero coordinate is k}, and f(d)=u_{k-1} for d in D_k. Call d bad when p f(d) != f(pd). We prove that there are at least seven bad nonzero d.

Assume at most six. For k>=5, |D_k|=2^(k-1)>=16. If p u_{k-1} is not a prefix vector u_{l-1}, all D_k are bad. Otherwise its index l is unique. If l<k, at most |D_l|<=|D_k|/2 of D_k can be good. If l>k, apply the same argument to p^{-1} on D_l: p^{-1} has exactly as many bad vectors, via d -> pd. Either alternative contradicts at most six. Hence l=k, and |pD_k intersect D_k|>=|D_k|-6>|D_k|/2. Both sets are affine subspaces of dimension k-1, so they must be equal. Their difference spaces and spans give p V_{k-1}=V_{k-1}, p V_k=V_k where V_j spans the first j standard basis vectors. Orthogonality then forces p e_k=e_k, since V_k intersect V_{k-1}^perp=span(e_k). All k>=5 are fixed and p preserves V_4, so a nonidentity odd-order restriction in dimension at most four remains. The bad vectors inside that invariant subspace are counted by the same f.

In dimension 2 the orthogonal group consists of coordinate permutations. In dimension 3 a norm-one column has weight 1 or 3, but weight 3 is impossible in an orthonormal basis (its dot product with every norm-one vector is 1). Again only coordinate permutations occur. In dimension 4 all norm-one columns have weight 1 or 3. A weight-one column e_i is orthogonal to a weight-three column precisely when the latter omits i. Mixed weights cannot form an orthonormal basis: if there are two weight-one columns, no weight-three column omits both; if there is exactly one, at most one distinct weight-three column is orthogonal to it. Hence either all columns are coordinate vectors or all are complements of coordinate vectors. The latter maps have the form (I+U)P over F_2 with U the all-one 4-by-4 matrix and P a coordinate permutation. The factor I+U is a central involution, not a coordinate permutation, so (I+U)P cannot have odd order (an odd power would still be a complement-permutation). Thus in dimension <=4 a nonidentity odd-order map is a coordinate 3-cycle.

Every one of the seven nonzero d supported on those three moved coordinates is bad. If the last nonzero coordinate k changes under p, f(d) and f(pd) have different Hamming weights. If k remains unchanged, it cannot be the smallest of the three moved coordinates (then d is its singleton), and the prefix before k contains a nonempty proper subset of the moved 3-cycle, so p does not preserve that prefix. This is the desired contradiction. A kernel-checked small-dimensional enumeration independently checks the exact 2,6,48 orthogonal matrices and the seven-bad-vector bound in dimensions 2,3,4 in [TournamentTensorAgent80.lean](../sims/TournamentTensorAgent80.lean); the preceding analytic reduction is not dependent on the enumeration.

We now compute the actual discrepancy of p on K. For a nonzero difference d=x+y, last nonzero coordinate k, the recursive skew sign rule reads

    S_t(x,x+d)=(-1)^(x dot (d+u_{k-1})).

Indeed the prefix contributes x_l (x_l+d_l)=x_l(1+d_l) for l<k, and the J factor contributes x_k. Orthogonality of p shows that the discrepancy indicator at the ordered pair (x,x+d) is determined by the nonzero functional x dot (f(d)+p^{-1} f(pd)) precisely for bad d. It equals 1 at exactly 2^(t-1) choices of x. The choices x=0 and x=d are not discrepancies: the zero row of S_t is +1, and its zero column is -1. Equivalently the functional vanishes on d, since (d+f(d)) dot d=1 and p is orthogonal. Thus puncturing zero discards no discrepancy. Dividing by two to count unordered pairs gives the exact formula

    Q_K(p)=2^(t-2) * #{bad nonzero d}.                (4)

Consequently Q_K(p)>=7(a+1)/4 > 3a/2 for every nonidentity odd-order simultaneous symmetry of H. This is the key additional inequality: the ordinary independent-sign conference proof does not eliminate cluster-preserving symmetries.

## 3. Cluster switching eliminates cross-cluster near symmetries

For any vertex permutation pi and signs z_v define Q(pi,z) as the number of unordered pairs with M_uv != z_u z_v M_{pi(u),pi(v)}. We use the row-anchor argument of [Agent7's conference-switching proof](../../erdos-renyi-maximal-edit-asymmetry/im-results/conference-switching-agent7.md), reconstructing it for (3).

For a uniform k-subset A of vertices, a pair of rows restricted to pi(A) agrees up to sign with probability <=2(2/3)^k by the signed pair agreement bound. With k=ceil(10 log_2 n) and large n the union bound shows pi(A) separates all signed rows with probability 1-o(1). If Q(pi,z)<=2n, the expected number of vertices outside A incident to a discrepancy into A is at most k(2Q/n)<=4k. By Markov, some A both separates signed rows and has at most 10k bad outside vertices. Describe the pair (pi,z) by A, its images and signs, the bad vertices and their images and signs. Every other vertex is determined uniquely by signed agreement into A. This gives at most n^{O(log n)} descriptions and a deterministic enumeration with polynomial work per description; all qualifying pairs appear and spurious ones are discarded.

Choose independent fair signs y_i, one per cluster. The switched discrepancy Q_y(pi) equals Q(pi,z) for z_v=y_{i(v)} y_{i(pi(v))}. Let r count vertices moved across clusters. The constraints on y form a signed graph on cluster indices, with at least r/a distinct incident vertices because at most a vertices have the same source cluster. Every nontrivial component has at least two vertices. If consistent, its choices are two, so all constraints have probability at most 2^{-r/(2a)}. (Any constraints within a cluster with z=-1 are inconsistent.) For r>=b/16, this is at most 2^{-b/(32a)}. The union bound over the anchor descriptions is o(1) as b grows with a fixed, so with probability tending to one

    Q_y(pi)>2n whenever r>=b/16.                     (5)

This statement also has a deterministic quasipolynomial construction. Sum the indicator variables of all enumerated descriptions of pairs with Q<=2n and r>=b/16. Their initial expectation is <1 for sufficiently large b. Given some cluster signs fixed, each signed-graph component can be checked for consistency, then has zero, one, or two completions (one if a consistent value was fixed in that component). Unconstrained vertices are free. The exact conditional expectation is dyadic rational and can be evaluated in polynomial time per description. Greedily choose the next y without increasing it; the final nonnegative integer is zero. Runtime n^{O(log n)}, with t fixed, follows from enumeration and b steps. This needs no assumption of independence between different permutations.

## 4. Small cross support and cluster majority

Only permutations with odd cycles can be automorphisms of a tournament: a power of an even cycle would exchange an oriented pair. A possible optimizer other than a single 3-cycle moves at least five vertices. For any switch and any permutation moving m<=n/4 vertices, counting disagreement edges to the fixed set and using the pair-distance lower bound from (3) gives

    Q_y(pi)>=m((n-2)/2-m+2).

For 5<=m<=n/4 this is >3n/2 for all sufficiently large n, by the endpoints of the concave quadratic. It remains to exclude m>=n/4 and r<b/16. Assume Q_y(pi)<=3n/2 (hence <=2n). At most r clusters have any vertex moved across; every other cluster is mapped internally, because its a vertices fill it. Call these good clusters, number g>=b-r. Each is equipped with an odd-cycle permutation p_i of its outer coordinates. Choose the most frequent type p, count M>=g/a!. If p does not preserve H, every cross-block between two type-p good clusters contributes at least one discrepancy, so Q_y>=binom(M,2)>2ab for all sufficiently large b (a fixed), a contradiction. Thus p preserves H.

For another good cluster with q!=p, H(p(x),q(y)) cannot equal H(x,y) for all x,y: H(p(x),p(y))=H(x,y), and H has distinct columns. Therefore each cross-block joining the majority to a different good type gives at least one discrepancy. We have Q_y>=M(g-M), so g-M<=2ab/M=O_a(1). In particular M>=15b/16-O_a(1).

If p=id, the total support is at most a(r+g-M)<=ab/16+O_a(1)<n/4, contradiction. Otherwise p is a nonidentity odd-order H symmetry. By (4), each majority cluster has at least 7(a+1)/4 internal discrepancies. Summing these disjoint contributions gives

    Q_y(pi)>=(15b/16-O_a(1))*7(a+1)/4
            >3ab/2=3n/2

for large b, another contradiction. This argument is deterministic and independent of the cluster signs. Together with (5) and the small-support estimate, every eligible permutation other than a single 3-cycle has discrepancy >3n/2. Since one reversed arc can remove at most two discrepancies for any fixed permutation (the arc itself and its preimage), it requires >3n/4 reversals. The single-3-cycle exact minimum was established in Section 1. This proves the claimed exact R and optimizer classification.

## 5. More local products

If B instead is the sign matrix of a DRT of order b (not a skew conference), use the same (2). Now B B^T=bI-U_b and (1) again cancels cross terms. Hence

    M M^T=(bI-U_b) tensor ((a+1)I-U_a)
            + I_b tensor (aI-U_a).

For distinct vertices the three possibilities are:
* same inner cluster, different x: -b;
* different clusters, same x: -a;
* both different: +1.

The diagonal is n-1. Thus every triple C-sum is <=3 and c3>= (3n-15)/4 = 3(n-5)/4. For a,b=3 mod 4, n=1 mod 4 and this integer is one less than floor(3(n-3)/4). In particular two punctured dyadic DRT factors give explicit local designs at n=(2^t-1)(2^s-1) for arbitrary t,s>=2, not requiring a fixed factor. The global bounded-deficit assertion with loss at most six is conditional only on the two-matching theorem (already separately proved at author level), not on conference existence in order n. The exact cluster-switch theorem of Sections 1–4 does not extend automatically because C now has positive entries, changing them by switches.

For a symmetric Hadamard matrix W of order b (W^2=bI), take the symmetric sign matrix Z=W tensor H, then erase its diagonal to form a graph sign matrix A=Z-diag(Z). Off diagonal Z^2 entries are -b within clusters and zero elsewhere; subtracting the diagonal changes each row correlation by at most 2, so (A A^T)_uv<=2. The minimum pair-distinguishing distance is at least (n-4)/2. Likewise for two punctured dyadic H factors, off-diagonal tensor Gram entries are -a,-b or +1, giving (A A^T)_uv<=3 and distance >=(n-5)/2. Applying the graph two-matching theorem (separate author-level dependency) supplies global A(G) at least those distances minus four for large n.

## 6. Scope and remaining work

The proof of the first exact theorem is self-contained except for the universal extremal upper bound when identifying R*(n), and explicitly reconstructs the signed anchor count. The algebraic doubling of skew conference matrices and Walsh matrices is standard; no novelty is claimed for those input identities. The novel candidate is the punctured tensor's exact global optimization via cluster-constant switching and the seven-bad-difference lemma, including nonconference exact extremizers. Historical priority remains to be checked against the tournament asymmetry and conference literature; no exhaustive novelty claim and no original count. The existing all-orders constant-deficit question is still open. In particular the tensor factor restrictions cannot be removed by assuming arbitrary Hadamard orders. The graph product and second DRT product are distinct local constructions with an explicitly stated global robustness dependency. Independent review sought for (4), the cluster majority estimate, and all scope/priority claims.
