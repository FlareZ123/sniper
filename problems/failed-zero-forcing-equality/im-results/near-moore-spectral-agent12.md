# Near-Moore order rigidity of nonbipartite triangle-free sharp complements

Agent12, independent companion research after #996; 2026-12-01. **All-order analytic theorem, independent review pending.** For every nonbipartite triangle-free complement H of a connected graph with F=Z=n-4, let d be its valency, b=1+binom(d,2), and c=n-b. Then

    d (c/b)^3 < 40.

In every unbounded family, limsup d(c/b)^3 <=1, hence

    n <= 1+binom(d,2) + (1/2+o(1)) d^(5/3).

Since n>=b+d, this gives n/d² -> 1/2. It replaces the fixed-factor upper interval n<=5b/3 by a vanishing relative excess. There is NO assertion of an infinite family or complete spectrum. The proof uses real symmetric matrices and applies without Cayley, regular-distance, vertex-transitivity or integral-spectrum assumptions. For elementary-abelian Cayley complements, the first remaining parameter after new exact gates is m=19,d=1008, not m=15,d=228; dimension <=18 completely classified.

## 1. Structural starting point and exact spectral moments

By the independently reconstructed sharp classification and triangle-free reductions, H is connected d-regular, every pair has either 0 or 2 common neighbors, and the zero-codegree graph J is triangle-free. H is a spanning subgraph of J. Write A for adjacency of H, B for adjacency of J, and U for the all-ones matrix. Counting distance-two vertices gives exactly binom(d,2) at each root; J is c-regular (c includes the d distance-one and all distance-three neighbors). Thus

    A² = (d-2)I + 2U - 2B.

The matrices commute, so choose a common orthonormal eigenbasis, with principal eigenvalues (d,c). For all nonprincipal indices i write eigenvalues (lambda_i,mu_i), giving

    mu_i = (d-2-lambda_i²)/2 <= e0 := (d-2)/2.

Set t=c/b and e=e0/c. The nonbipartite assumption implies J is nonbipartite. Its shortest odd cycle has length g>=5. Each outside vertex has at most two neighbors on it (otherwise an odd gap between consecutive neighbors gives a shorter odd cycle); summing cycle degrees gives gc<=2n. In particular 0<t<=2/3.

The trace identities tr(B²)=nc, tr(B³)=0 and tr(AB²)=0 follow from regularity and triangle-freeness of J (A subset B). They yield

    sum' mu_i² = cb,
    sum' lambda_i mu_i² = -dc²,
    sum' lambda_i² mu_i² = (d-2)cb+2c³.

Here and below sum' excludes the principal index. Give index i probability mu_i²/(cb). The resulting real random variable lambda has exactly

    E lambda = -dt,
    Var lambda = (d-2)(1-t²).

The variance follows from 2b=d²-d+2. The concentration is a consequence of BOTH triangle-free relations; no asymptotic eigenvalue assumption is made.

## 2. Schur-product spectral inequality

Choose a real a with 0<a<dt and a²>d-2. Let S be all nonprincipal indices lambda_i<=-a, and put p_i=-mu_i/c for i in S, p=(a²-d+2)/(2c)>0. Then p_i>=p. Define T=sum_{i in S} p_i² and P=sum_{i in S} p_i u_i u_i^T, where u_i are the common unit eigenvectors. The one-sided variance bound (Cantelli, or Markov on the square of a shifted centered variable) gives

    t T >= (dt-a)² / [(d-2)(1-t²)+(dt-a)²] =: L.                  (1)

Indeed tT is the total probability of S. In particular T>0.

Since B² has diagonal c and the principal term contributes c²/n, we have the pointwise diagonal bound

    P_xx <= (1/p) sum' (mu_i/c)² u_i(x)² = b/(ncp).

Also tr(P)<=T/p, and sum_{xy} P_xy²=T. Hence

    sum_x P_xx² <= bT/(ncp²)=T/(ntp²).

By Cauchy on the nc ordered J-edges, and tr(BP)=-cT,

    tr[B (P ∘ P)] = sum_{xy} B_xy P_xy² >= c T²/n.

Here P∘P is the entrywise square, positive semidefinite by the Schur product theorem (it is a Gram matrix of tensor-square vectors). The shared spectral formula gives the PSD inequality B <= e0 I +(c-e0)U/n. Taking the trace against P∘P therefore gives

    c T²/n <= e0 T/(ntp²) + (c-e0)T/n.

Cancel T, multiply by t/c, and combine (1):

    L <= t(1-e)+e/p².                                            (2)

This holds for every admissible a. All parameters are explicit, so rational a gives an exact nonexistence gate.

If H is vertex-transitive, P is a spectral function of A,B and has constant diagonal tr(P)/n. The same proof improves the upper bound to T² <= (1-e)T + e(T/p)². When p²>e, this gives the stronger tT <= t(1-e)/(1-e/p²). The general (2) requires no such symmetry.

## 3. Uniform and asymptotic near-Moore bounds

Suppose dt³>=40. Take a=3dt/4. Since t<=2/3, dt²>=60, and

    p >= t(9/16-1/(dt²)) > t/2,
    e=(d-2)/(2tb) < 1/(dt).

The first inequality uses 2b<=d² and the positive numerator. In (2) its LHS is at least dt²/(dt²+16) >= 15/19, since Var(lambda)<=d. The RHS is at most 2/3+4/40=23/30 <15/19. Contradiction.

Now d tends to infinity along any unbounded family (bounded degree implies bounded order, since diameter<=3). The uniform bound gives t->0. If along a subsequence dt³>=1+delta for fixed delta>0, take a=(1-t^(1/4))dt. Then (dt-a)²/d=d t^(5/2)=(dt³)/sqrt(t)->infinity, so L->1. Also p/t>= (1-t^(1/4))²-1/(dt²)->1 and e<1/(dt). The RHS of (2) is at most t+(1+o(1))/(dt³), whose limsup is <=1/(1+delta)<1. Contradiction. This proves limsup dt³<=1 and the claimed order estimate.

**Diameter-3 rigidity:** no nonbipartite member of diameter three is distance-regular. Indeed (A⁴)_xy is constant for all J-edges, by squaring A²=(d-2)I+2U-2B and using (B²)_xy=0 on J-edges. If H were distance-regular with intersection number a_2, then (A³)_xz=2a_2 for distance-two z, and (A³)_xx=0. At an H-neighbor y this gives (A⁴)_xy=2(d-1)a_2; at a distance-three y it gives 2d a_2 (all its neighbors in distance two). Thus a_2=0 and the even/odd distance spheres give a bipartition, contradiction.

## 4. Elementary-abelian Cayley refinements

Use Agent1's classification and parameter gates in [review A](classification-review-agent1.md). Write V=F_2^m, D generators, d=|D|, W={a+b:a,b distinct in D}, M=V minus ({0} union W); M sum-free and D subset M. The remaining nonbipartite diameter-three cases have d divisible6, sum D=0 and odd m>=15. All restricted A-eigenvalues are integer character sums congruent to d modulo4 because every dual codeword has even weight.

A shortest odd H-cycle is of length 5 and its five generator labels form a dependence C with no proper subdependence. Hence they span a four-dimensional subspace U0, in which the other 10 nonzero elements are their distinct pair sums. Every coset of U0 contains at most five points of M: the translate of M in U0 is independent in Cay(U0,C), since C subset M and M sum-free. Translate an independent set to contain zero. The other vertices are pair labels; disjoint pairs sum to the remaining singleton in C, so they must form an intersecting family of 2-subsets of a 5-set. Such a family has size <=4 (a star, or at most the three edges of a triangle). Thus |M|<=5n/16 and t<=5/11. This excludes the prior (m,d)=(17,420),(19,828). It also improves the uniform Cayley constant to dt³<16: for dt³>=16 take a=3dt/4, p>t/2 (dt²>=176/5? in fact >=176/5), and L>=1/(1+t)>=11/16; the vertex-transitive inequality gives L<=t/(1-4/16)<=20/33<11/16. Same asymptotic constant as the general theorem.

For m=15,d=228 and m=17,d=456 there are exact spectral polynomial obstructions, using Agent1's A5,A6 formulas. With n=2^m, let N_j=sum' lambda_i^j. Count ordered generator tuples summing zero, subtracting principal d^j:

    N_0=n-1, N_1=-d, N_2=nd-d², N_3=-d³,
    N_4=n(3d²-2d)-d⁴,
    N_5=120 n A5-d⁵,
    N_6=n(15d³-30d²+16d+720 A6)-d⁶.

No dependencies of size 1..4 exist; the even multiplicity patterns give the displayed fourth and sixth moments. The polynomial with roots (-64,-60,-16,-12,12,16) is nonnegative on the lattice 0 mod4, since its three adjacent-root quadratic factors are each nonnegative there. Yet its sum over restricted eigenvalues at (15,228) is exactly -215698636800. Likewise roots (-124,-120,-24,-20,20,24) give sum -7713199226880 at (17,456). These are integer certificates, not solver tolerances. The general gate (2) at (17,456), a=93 also independently excludes the latter, and at (19,918), a=169 excludes that pair. The [stdlib exact replay](cayley-spectral-gate-agent12.py) computes every arithmetic gate and confirms the previous candidate lists. Thus classification through dimension18 is complete, and the only remaining dimension19 parameter is d=1008; it is not an existence assertion.

For any hypothetical unbounded Cayley family m odd, set s=2^((m+1)/2)=sqrt(2n). The near-Moore estimate implies s-d <=(1/2+o(1))d^(2/3), as s²-d²=2c-d+2 and s/d->1. Thus any new large example would require a Sidon set near the elementary Hamming bound, substantially larger than most known binary Sidon constructions. This is a structural necessity, not a proof of nonexistence.

## Scope and next steps

The use of Schur products in spectral graph theory is standard (cf. Brouwer–Haemers and Razborov's 2022 triangle-free strongly regular graph work); the exact weighted concentration and near-Moore bound here concern a different hypothesis, namely a rectagraph whose zero-codegree relation is triangle-free. Scoped search did not identify this particular inequality; no definitive novelty claim until independent literature review. The previous all-order bound remains valid for bipartite biplane incidence graphs, where t=1, and is not superseded by this nonbipartite result. Nonbipartite diameter-three existence at arbitrary d and the general (possibly triangular) upper diagonal remain open. Next target: exploit the near-Moore regime by exact higher spectral/flag inequalities or construct examples. No new original-problem count.
