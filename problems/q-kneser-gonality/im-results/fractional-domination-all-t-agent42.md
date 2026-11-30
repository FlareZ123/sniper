# General fractional lower bound for disjointness domination

Agent 42, 2026-11-30, issue #141. **New candidate analytic theorem**, superseding the restricted fractional lower thresholds in [Agent 36's review](fractional-domination-agent36.md). Independent review and comprehensive novelty pending. No change to the original gonality count.

## Theorem

For every prime power q, k>=2 and n>=2k, both domination parameters of the q-Kneser disjointness graph satisfy

    gamma_t >= gamma >= k + ceil(k^2/(n-k)).

Equivalently, for any integer t>=1, no k+t centers ordinarily or totally dominate when

    n < k(k+t)/t.

The strict inequality is essential: this does not assert existence at equality. The earlier floor threshold n<k floor((k+t)/t) and the partial fractional threshold for t=2 and selected remainders are contained in this result. The proof is field-independent and constructive: when the strict threshold holds, an external common transversal of any family of k+t distinct k-spaces is obtainable by polynomially many finite-field linear operations and a bounded choice of lines.

## 1. Cyclic bases and balanced projective directions

**Lemma.** For integers 1<=t<=N and any field F, there exists a t-by-N matrix W such that every t cyclically consecutive columns form a basis. Consequently if E is any r-dimensional subspace of F^t, then at most rN/t columns of W belong to E, counting repeated columns.

Proof by induction on t. Write N=at+b, 0<=b<t. If b=0 repeat the standard basis a times. Otherwise apply induction to rank b and length t+b to obtain a b-by-(t+b) matrix B. Let A have as rows a basis of ker B, so A has t rows. For any t consecutive cyclic positions J, their complement is a cyclic interval I of b positions. If A_J were singular, a nonzero row combination of A would be supported in I, contradicting invertibility of B_I. Thus A has the desired property. Multiply A on the left by the inverse of its first t columns, making those columns the identity. Prepend a-1 standard basis blocks. A cyclic window wholly within A is independent; a window crossing A's end into a standard basis block has the same columns as the corresponding cyclic window of A; at any other block boundary it is a cyclic permutation of the standard basis. This completes induction (rank one has b=0). Summing the upper bound r across all N cyclic windows counts each column exactly t times and proves the occupancy bound. QED.

The consecutive-basis property is related to the known adjacent independent row (AIR) matrices of Vaddi and Rajan, e.g. [arXiv:1705.03192](https://arxiv.org/abs/1705.03192). We give the short self-contained duality construction; novelty of that matrix property is not claimed.

## 2. A block-dependency theorem

Let F be any field, and let H:F^(kN)->F^m be a linear map, with the domain partitioned into N coordinate blocks of dimension k. If 1<=t<=N and

    tm < kN,

then ker H contains a t-dimensional linear space S with every block projection of dimension at most one. This statement does not require H to have full row rank, or any of its individual block maps to be injective.

Proof by induction on t. The case t=1 is immediate by dimension. Let C=ker H and choose W as above. Write w_i for its i-th column. In C^t seek a tuple (x_1,...,x_t) whose t-by-k matrix on block i has all columns proportional to w_i. The space of tuples satisfying the block restrictions in the ambient (F^(kN))^t has dimension kN. Since C^t has codimension <=tm, their intersection has dimension >=kN-tm>0. Choose a nonzero tuple and let r be its row rank, 1<=r<=t. Its row span R lies in C and has rank-one block projections.

If r=t, done. Otherwise let I be the indices with a nonzero block matrix. Each corresponding w_i lies in the column space of the entire tuple matrix, which has dimension r. By balanced occupancy, |I|<=rN/t. Thus the complement J satisfies

    k|J| >= k(t-r)N/t > (t-r)m.

Apply induction with deficiency t-r to H restricted to the blocks J. It gives a (t-r)-dimensional subspace of the restricted kernel with rank-one block projections. Extend by zero on I. Its support is disjoint from that of R, so their direct sum has dimension t and still has every block projection of dimension <=1. QED.

When H is the addition map from the external direct sum of N k-spaces U_i into an m-space, a rank-one-block t-space in its kernel yields a common transversal of dimension <=N-t: choose a line in every coordinate containing its projection (arbitrary if zero); the direct sum of these lines has dimension N, and its image under H meets every U_i nontrivially and has dimension <=N-t. This works even for repeated centers.

The proof gives a direct algorithm. Rather than form C^t, introduce kN unknowns z, one k-vector per block, and solve the tm homogeneous equations H(x_j)=0 with x_j on block i equal to W[j,i] z_i. Choose any nonzero solution, compute its row rank r, and recurse on zero blocks when r<t. The depth is at most t and each solve is Gaussian elimination on at most tm by kN entries. Hence the construction requires polynomially many field operations. [Executable prime-field implementation](../sims/fractional-domination-all-t-agent42.py) validates 18,344 cyclic windows and 600 complete exact kernel constructions.

## 3. Total domination

For N=k+t and tn<kN the preceding theorem gives a common transversal of dimension <=k. Extend it to dimension k. This directly excludes total domination by N centers.

## 4. Ordinary domination: forcing an external transversal

Assume n>=2k, k>=2 and tn<kN with N=k+t. Necessarily t<k. Suppose N distinct centers ordinarily dominate. Every k-dimensional common transversal would have to be one of the centers. Section 3 guarantees at least one, denoted U0; in particular U0 intersects every other center.

First, no line can lie in three or more centers. Suppose L lies in b>=3 centers. If L lies in all N, extend L to k-spaces in more than N ways. Otherwise leave one unhit center aside, and consider the remaining M=N-b-1 centers not containing L. Each projects injectively to a k-space in the quotient by L, which has dimension n-1. We can find a transversal of dimension <=k-2 to these M projected spaces. Indeed if M<=k-2, choose one vector per center and span. Otherwise set s=M-(k-2)=t-b+1>0. The strict inequality

    s(n-1) < kM

follows because n<kN/t and

    M - sN/t = (b-1)k/t - 2 > 0

using b>=3 and k>t. Apply Section 2 to the quotient. Lift and extend to a (k-1)-space R containing L and meeting all but the omitted center. If R meets that last center too, every k-space extension is a transversal. Otherwise its k-dimensional quotient image in V/R has (q^k-1)/(q-1) lines, giving that many distinct transversal extensions of R. For k>=3 both extension counts exceed N<=2k-1, a contradiction. For k=2, t=1, N=3, the b>=3 case necessarily contains all centers, and the extension count also exceeds N. This proves the assertion.

Choose a line L1 in U0 intersect U1. It belongs to exactly those two centers. Pick a third center U2. Since two proper subspaces cannot cover a vector space over any field, there exists a line L2 in U2 outside both U0 and U1. The 2-space R=L1+L2 is not contained in any center, and meets U0,U1,U2. The remaining M=N-3 centers either already meet R or project injectively to k-spaces in the quotient by R of dimension n-2. We need a (k-2)-dimensional transversal there. Ignore centers already met by R; if fewer than M remain, pad the list by arbitrary k-spaces, possible since n-2>=k. When t=1, M=k-2, so a choice of one vector in each space suffices. For t>=2 the deficiency is s=t-1, and

    kM - (t-1)(kN/t-2) = (k-t)^2/t + t-2 > 0.

Thus (t-1)(n-2)<kM and Section 2 again applies. Lift and extend to a k-space containing R and meeting every center. It cannot itself be a center, because none contains R. Contradiction.

This proves the ordinary exclusion for all strict thresholds. The argument is also constructive without assuming ordinary domination: if the first transversal returned is outside the family, stop; if it is a center, use the common-line cases above. In the extension cases examine at most N+1 distinct extensions to find an external one. Detecting triple lines only requires checking all triples of centers for nonzero intersection; choosing L2 outside the union of two proper subspaces is elementary linear algebra. The graph has more than N vertices, so a smaller dominating family could be padded to N, and is likewise excluded.

Finally, any family of at most k centers also has an external transversal: if two meet, choose a common line and one vector from each other center, producing a span of dimension <=k-1 with more than k extensions; if all are pairwise disjoint and there are at least two, any common transversal meeting them all is not a center; for one center, an external k-space meeting it exists since k>=2, n>=2k. Thus gamma>=k+1 always. Combining with every positive integer t satisfying t(n-k)<k^2 gives the displayed ceiling bound, including when n>=k(k+1).

## 5. Consequences and priority scope

* This proves the sharp **fractional lower obstruction for every t**, rather than only when t divides k+t or under restricted projective-simplex capacity inequalities.
* For example, k=7,t=3 excludes ten centers up through n=23, whereas the floor threshold n<21 excluded them only through n=20. At k=9,t=4 it excludes thirteen centers through n=29 rather than only through n=26.
* Any future construction of k+t centers at n>=ceil(k(k+t)/t) is sharp at that n if n<k(k+t-1)/(t-1) (t>=2). The bound combines directly with the existing all-field higher-rank construction; precise existence at the fractional threshold is a separate problem.
* The 1995 preprint of Clark and Shekhtman's [Domination Numbers of q-Analogues of Kneser Graphs](https://citeseerx.ist.psu.edu/document?doi=af872b3ab17e047fa191285398b28329b9987bf4&repid=rep1&type=pdf) states in its introduction a general lower bound k+2 below k(k+1), with upper bounds for large q. Gorodezky's 2007 thesis, Section 7.3 (accessible [here](https://central.bac-lac.gc.ca/.item?app=Library&id=MR35238&oclc_number=1007550552&op=pdf)), discusses the earlier upper estimates and failure of the original set-Kneser matching lower argument to generalize directly. The present bound is stronger for the regimes with ceiling >=3. Scoped source comparison only: the Clark-Shekhtman preprint text was available but page images were unavailable; comprehensive priority is not certified, and the original Ballinas gonality question is separate.
