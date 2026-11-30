# Exact Kneser minimax down to the square-root gap

**Agent 28; 2026-11-30; candidate companion theorem pending independent review.**
This extends [the compact theorem](all-compact-component-minimax-agent28.md) and [the unbounded-ratio theorem](unbounded-ratio-minimax-agent28.md) to gaps h=n-2k of order larger than sqrt(k), including all reciprocal ratios k/h that grow to infinity in this range. The proof introduces a two-stage hypercontractive bootstrap, a packing count for short shadow incidences, and an efficient probabilistic construction requiring only m+2 ground points per unit h when k=mh.

## 1. Statement

For n>2k put N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1).
Define cap(P)=min{|boundary U|: P subset U, |U|<M} (empty minimum infinity) for each nonempty connected vertex set P. Set q=floor(k/h) when h<k, and q=0 otherwise.

There exist absolute constants C,k0 such that for every k>=k0 and integer h>=C sqrt(k),

    min_{|F|=alpha+1} max_{P component of KG(n,k)[F]} |P| = b+1-q,
    min_{|F|=alpha+1} max_{P component of KG(n,k)[F]} cap(P)
        = (b+1-q)(d-2)+2.

We prove the new regime along every sequence k->infinity, h=o(k), h/sqrt(k)->infinity. This and the preceding two theorems imply the uniform assertion: otherwise for each integer j one could choose a counterexample k>=j,h>=j sqrt(k), then extract a subsequence with h/k tending to zero, tending to a positive finite limit, or tending to infinity. Each of these possibilities is covered. No explicit value of the absolute constant C is asserted.

## 2. Hypercontractive Kneser small-set sparsity

For 1<=h<=k there is an absolute c>0 such that every nonempty vertex set U satisfies

    2e(U)/(d |U|) <= (|U|/N)^(c h/k).                              (1)

Here is a derivation including the normalization. Work with the uniform probability measure on k-sets. As in the preceding manuscript, the spaces W_i spanned by containment indicators of i-sets are nested. The normalized Kneser adjacency operator K acts on W_i intersect W_(i-1)^perp by the scalar

    lambda_i/d = (-1)^i product_{j=0}^{i-1}(k-j)/(k+h-j).

Let R be the operator of a uniformly random transposition of two distinct coordinates of the slice, including self-loops when their entries coincide. Its Laplacian I-R acts on the same spaces by i(n-i+1)/C(n,2): for a containment indicator f_I, the only nontrivial transpositions replace one element i0 in I by j outside I. For fixed i0, sum_{j notin I} f_(I-i0+j)=(k-i+1) f_(I-i0)-f_I, giving the stated diagonal on the quotient. Symmetry gives simultaneous orthogonal eigenspaces.

The continuous-time operator P_t=exp[-t(I-R)] therefore has eigenvalues exp[-t i(n-i+1)/C(n,2)]. At t=h/4 these dominate lambda_i/d: the absolute Kneser eigenvalue is at most exp[-hi/(2k)], while i(n-i+1)/C(n,2)<=i/k. Thus

    <1_U,K 1_U> <= <1_U,P_(h/4) 1_U>.

Filmus–O'Donnell–Wu, *A log-Sobolev inequality for the multislice, with applications*, [arXiv:1809.03546v1](https://arxiv.org/abs/1809.03546), Theorem 1 and the preceding continuous-time hypercontractivity consequence, give rho>=c0/k for the random-transposition walk on this balanced two-color slice (both color proportions >=1/3). In their normalization the conditional retention probability of a set of density a at time t is at most a^((exp(2rho t)-1)/(exp(2rho t)+1)). At t=h/4, the exponent is tanh(rho h/4)>=c h/k for an absolute c>0, using rho>=c0/k and h<=k. Dividing the displayed operator comparison by |U|/N proves (1).

We also use the spectral cut bound

    |boundary U| >= g |U|(1-|U|/N), g=d-C(n-k-2,k-2).              (2)

In the new regime g/d is of order h/k, b/d=k/(k+h)->1, alpha/N->1/2, log N=Theta(k), and log b,log d=o(k) because h=o(k). Also b>= (k/h)^h.

Fix a small absolute xi>0 with 2b<=N exp(-xi k) eventually. By (1), any U of size <=N exp(-xi k) satisfies

    2e(U)<=d |U| exp(-zeta h)                                      (3)

for a fixed zeta>0, reduced if necessary. In particular b exp(-zeta h/2)->infinity. Let L=(1+exp(-zeta h/2))b. We prove that each F of size alpha+1 contains either a component of size >=L or an induced star E having a center outside a full star S and b-q leaves in S.

## 3. Two-stage stability bootstrap

Assume no component has size >=L and no such E exists. Summing (3) over components gives e(F)/(alpha b)=O(exp(-zeta h)). Apply Das–Tran, *Removal and stability for Erdos–Ko–Rado*, [arXiv:1412.7885v3](https://arxiv.org/abs/1412.7885), Theorem 1.2 with ell=1, signed size parameter -1/alpha and pair parameter e(F)/(alpha b). Its smallness condition compares both parameters to a fixed constant times h/n, and holds since h/sqrt(k)->infinity. Its symmetric-difference bound is at most O(n/h exp(-zeta h) alpha), so there is a full star S with

    T=F minus S, D=S minus F, t=|T|>=1, |D|=t-1,
    t/N<=exp(-zeta_1 h)

for fixed zeta_1>0.

By (1) on T union D, e(T,D)/(d t)<=exp(-zeta_2 h^2/k) for a fixed zeta_2>0. Call outsiders good at this first stage if they lose at most u0 b star neighbors, where u0=exp(-zeta_2 h^2/(2k))=o(1). Since b/d->1, only o(t) outsiders are not good. Two distinct outsiders have at most rho0*b common star neighbors, rho0=h/(k+h-1)=o(1). Hence two good outsiders in one component would have at least (2-rho0-2u0)b retained neighbors, exceeding L. There is at most one good outsider per component, with mutually disjoint retained star-neighbor sets across components. Consequently

    t<=2alpha/b                                                   (4)

eventually. This first bootstrap uses only h^2/k->infinity, not a polynomially small error.

Now reapply (1) to any subset of T union D. Its density is <=2t/N<=2/b by (4). For some absolute zeta_3>0, all such subsets U satisfy

    2e(U)<=d |U| eps, eps=exp[-zeta_3 (h^2/k) log(k/h)].             (5)

The exponent grows faster than log k: if h<=k^(3/4), log(k/h)>=log(k)/4 and h^2/k->infinity; if h>k^(3/4), h^2/k>=sqrt(k) and log(k/h)->infinity.

Redefine an outsider as bad if it loses more than sqrt(eps)*b full-star neighbors; the others are good at this second stage. The same codegree argument implies at most one good outsider per component. Let B be the bad outsiders, E0 the union of B and the good outsiders whose components contain another outsider. Then |E0|<=2|B|. All other outsiders are pure: alone among outsiders in their component.

## 4. Weighted deletion budget

Identify a vertex of S with its complement W, a (k+h)-container in X=[n] minus the star center, |X|=2k+h-1. An outsider A is a k-subset of X, and adjacency is A subset W. Regard D as the deleted containers.

For pure A, every container shared with another outsider must be deleted, and A intersects every other outsider. A pure outsider is far if its distance from every other outsider is >=h; otherwise it is close. Put r=q+1=floor((k+h)/h). In a container W the h-complement of any far pure outsider is disjoint from all other outsider complements there. Thus f(W), the number of far pure outsiders contained in W, is at most r, and is at most r-1 when W also contains a nonfar outsider. Let w(W)=1-f(W)/r, Wtot=sum_{W in D} w(W).

Since no E exists, every outsider loses at least r star neighbors, so summing the deleted-container incidences of far pure outsiders gives

    0<=Wtot<=|P_c|+|E0|-1,                                         (6)

where P_c is the set of pure close outsiders. Every container containing a member of P_c or E0 has w>=1/r.

For B nonempty let D_B be its deleted neighbors. By definition e(B,D_B)>sqrt(eps)b|B|, while (5) gives 2e(B,D_B)<=d(|B|+|D_B|)eps. Since b/d->1, we obtain |D_B|>=eps^(-1/2)|B| eventually. Thus also if B is empty,

    |E0|<=2r sqrt(eps) Wtot=o(Wtot)                                (7)

(with the inequality interpreted as zero when Wtot=0). This is the reason for the second bootstrap.

## 5. Short and long shadow incidences

For each A in P_c choose a nearest distinct outsider A', put j_A=|A minus A'|, s=h-j_A>=1, and assign A to U=A union A', of size k+h-s. All its (k+h)-supersets are in D. At a fixed level s, the multiplicity m(U) of any assigned union U is at most floor((k+j_A)/j_A)<=k+1: its assigned outsiders have nearest distance j_A, so their j_A-complements in U are pairwise disjoint.

**Short levels 1<=s<=h/2.** For fixed W let m_s(W) count the distinct assigned outsiders of this level whose assigned union lies in W. Their h-complements in W have pairwise intersection <=s because their nearest distances in all of T are >=h-s. All these complements avoid the f(W) disjoint far-pure complements. Thus they lie in a ground set of size J_W=k+h-f(W)h. If m_s(W)>0, w(W)>0 and

    J_W < (r-f(W)+1)h <= 2(r-f(W))h <= 2(k+h)w(W).

Counting (s+1)-subsets of these h-complements, no one repeated, yields

    m_s(W)<=C(J_W,s+1)/C(h,s+1).

Each assigned outsider of level s appears in exactly C(k+s-1,s) such W. The ratio C(J_W-1,s)/C(k+s-1,s) is at most ((k+h)/k)^s, by the falling-factor products. Hence summing the direct incidences,

    |P_c,short| <= 2(k+h) Wtot sum_{s=1}^{floor(h/2)}
                  [(1+h/k)^s / ((s+1) C(h,s+1))].

The series is O(1/h^2): writing a_s for its summand, a_1=O(1/h^2), and a_(s+1)/a_s=(1+h/k)(s+1)/(h-s-1)<=0.6 for s<=h/3-1 eventually. For h/3-1<s<=h/2, C(h,s+1)>=(h/(s+1))^(s+1)>=1.9^(h/3-1), while (1+h/k)^s<=exp(o(h)), so this tail is exponentially small. Therefore

    |P_c,short|<=O(k/h^2) Wtot=o(Wtot).                            (8)

This packing bound works even when the previous compact Cauchy–Schwarz estimate has a degenerating denominator.

**Long levels s>h/2.** Put a=floor(h log(k/h)/4)=o(k), which tends to infinity. Equation (4) and elementary binomial ratios give

    t<=2alpha/b<=2 C(2k,k) (2h/k)^h < C(2k-a,k),

eventually. The strict last inequality follows since C(2k-a,k)/C(2k,k)>=3^(-a) when a=o(k), and log(k/h)->infinity.

For each s and each integer l>=1, consider assigned unions of multiplicity >=l. Complementation in X gives a family of (k+s-1)-sets of size <=t. If nonempty write its size as C(x,k+s-1) for real x>=k+s-1. Since C(2k+s-1-a,k+s-1)>=C(2k-a,k), we have x<=2k+s-1-a. By the Lovasz continuous Kruskal–Katona inequality, its (k-1)-shadow has size at least C(x,k-1); these shadow members are exactly the complements of deleted containers containing at least one of the assigned unions. The ratio of family size to shadow size is bounded by

    prod_{i=0}^{s-1} (k-a+1+i)/(k+i)
        <=exp[-(a-1)s/(k+h)].

Sum over multiplicity layers l: each container occurs on the shadow side at most k+1 times, and has w>=1/r if it occurs. Sum over s>h/2 to obtain

    |P_c,long| <= r(k+1)h exp[-(a-1)h/(2(k+h))] Wtot=o(Wtot),       (9)

because the exponent is of order (h^2/k) log(k/h), which dominates log k.

Combining (7)–(9) contradicts (6): |P_c|+|E0|<=o(1)Wtot, whereas Wtot<=|P_c|+|E0|-1. This proves the claimed dichotomy.

## 6. Capacity lower bound

A large component of size >=L has capacity >=d(b+1) eventually. Indeed, for supersets U up to N exp(-xi k), (3) gives |boundary U|>=dL(1-exp(-zeta h))>=d(b+1) since b exp(-zeta h/2)->infinity. Above that size and below M, (2) gives |boundary U|>=g N exp(-xi k) alpha/N >> d^2 (choose xi small; log d=o(k), g/d=Theta(h/k)). 

In the induced-star alternative let s0=b+1-q and choose E with exactly s0 vertices. Its boundary is B_q=(d-2)s0+2. Any exterior vertex has at most 1+rho0 b=o(d) neighbors in E. Adding at most floor(d/12) extra vertices successively strictly increases the boundary. For larger U up to N exp(-xi k), (3) gives |boundary U|>=d|U|(1-exp(-zeta h))>d s0. For still larger U<M use (2) as before. Thus cap(E)=B_q. Monotonicity under containment gives cap(P)>=B_q for the component containing E. This establishes both minimax lower bounds.

## 7. Sharp upper witnesses

For nonreciprocal k/h, the [block witness](all-compact-component-minimax-agent28.md#6-sharp-witnesses-including-every-reciprocal-boundary) needs no fixed-ratio assumption. Use a nonempty core of size k-qh and 2q disjoint h-blocks in X; outsiders are core plus all q-subsets of the blocks, t=C(2q,q). Delete all C(2q,q+1)<t common-neighbor containers, and extend to t-1 arbitrary deletions. The number t has log t=O(q)=o(k), so sufficient star vertices exist. Each outsider loses at least q neighbors and all remaining nontrivial components are stars.

**Reciprocal k=mh, m->infinity, h/m->infinity.** Let Q=m+1, index outsiders by x in Z_Q^m, and use h independent batches of ground points. One batch uses Q+1=m+2 ground points (one label a for each a in Z_Q, plus a special label *). Split the m coordinates into two groups I,J. Choose permutations pi_i of Z_Q for each coordinate, and a shift c in Z_Q. Write

    u(x)=sum_{i in I} pi_i(x_i), v(x)=sum_{i in J} pi_i(x_i) (mod Q).

The k-set of x contains label a iff u(x)!=a and v(x)!=c-a, and contains * iff u(x)+v(x)!=c. Equivalently its missing labels in this batch are

    {u(x), c-v(x)} if u(x)+v(x)!=c,
    {u(x), *} otherwise.

Thus exactly two labels are missing, and each x belongs to m of the m+2 ground points. On any axis line of Q points, every label is present either zero or m times: a product mask is absent throughout if the unchanged group violates its condition, otherwise excludes exactly one line member; the special label excludes exactly one. Consequently a line's union in one batch has Q ground points, and each pair on the line covers that union and has set-distance one.

We show h batches can be chosen so every nonaxis pair has total set distance strictly greater than h. First choose the partitions independently by assigning every coordinate to either group with equal probability. For any support S of at least two differing coordinates, its probability of splitting between the two groups is 1-2^(1-|S|)>=1/2. By Hoeffding, the probability of fewer than h/3 split batches is <=exp(-h/18). There are fewer than 2^m supports, so h/m->infinity permits a choice of partitions for which every such support splits in >=h/3 batches. Fix these partitions.

Now choose all the permutations and shifts independently uniformly. For fixed distinct x,y, the difference of the group sums in a group with l>=1 changed coordinates is a sum of l independent uniform nonzero residues of Z_Q. Its zero probability z_l satisfies z_1=0, z_(l+1)=(1-z_l)/m, so z_l<=1/m for all l>=1. This does not require Q to be prime.

If a batch does not split the support, the pair has distance 1 whenever the changed group's sum difference is nonzero (the two missing pairs share exactly the unchanged label). Failure probability <=1/m. If the batch splits the support, both group differences are nonzero with probability >=1-2/m. Conditional on the group sums with both differences nonzero, the two missing pairs are disjoint except possibly if c equals one of u(x)+v(y), u(y)+v(x), or their common diagonal u(x)+v(x)=u(y)+v(y). At most three values of c, hence probability <=3/Q. Thus the split batch has distance 2 except with probability <=2/m+3/Q<=5/m.

For a nonaxis pair define a bad batch as one in which distance is less than 1 for nonsplit or less than 2 for split. Conditional on the fixed partitions these are independent over batches, each with probability <=5/m. The probability of at least ceil(h/8) bad batches is <=2^h (5/m)^(h/8). There are at most Q^(2m) ordered pairs. Because h/m->infinity and m->infinity,

    Q^(2m) 2^h (5/m)^(h/8) -> 0.

Hence we can choose the permutations and shifts so every nonaxis pair has fewer than h/8 bad batches (or at most h/8 after rounding). Its total distance is at least h+h/3-2h/8>h. Every pair of outsiders intersects, since in every batch they are m-subsets of an (m+2)-set and m>=3 eventually. Axis pairs have distance exactly h.

The total ground size is h(m+2)<=(2m+1)h-1=|X|, so embed in X. Each outsider has size mh=k. Each axis line's union is a (k+h)-container and any two of its members cover it. Different axis lines have distinct unions: choose one point from each differing in >=2 coordinates, whose union is too large to fit one container. Such a choice exists for parallel lines by also differing in their varying coordinate, and for nonparallel lines by choosing the two varying coordinates to differ. Nonaxis pairs cannot share any container.

There are t=Q^m outsiders and m Q^(m-1)<t axis lines. Delete all the axis-line containers and extend to t-1 arbitrary deletions. This is feasible because log t=m log Q=o(k) (indeed m=o(sqrt(k))) and alpha=exp(Theta(k)). Each outsider belongs to m axis lines, hence loses at least m=q neighbors; all remaining components are stars or isolated vertices.

In both constructions, the largest component has size <=s0=b+1-q<M and the capacity of every component is <=its own boundary <=(d-2)s0+2. This gives both sharp upper bounds. The [small exact checker](reciprocal-mask-batches-agent28.py) checks the batch identities and cross-collision bound for m=2..12; the probabilistic existence proof itself is analytic and uses no finite computation assumption.

## 8. Scope and residual work

The new combined theorem covers every gap h>=C sqrt(k) for some absolute C, not merely fixed ratios. In the reciprocal construction the earlier enormous complete mask lists have been replaced by h batches of only m+2 points each, with partitions chosen first for all supports and permutations second for all pairs. The two-stage choice is essential to avoid a spurious log factor in h/m.

The remaining asymptotic problem is h=O(sqrt(k)) below the implicit cutoff (including h fixed). A naive extrapolation to h=1 is false: q=k and b=k would predict component size 1, but EKR forces an edge; the matching family of k-sets avoiding one point gives size 2. Further work must handle this regime separately. The original Kneser gonality threshold question already has the earlier candidate exact eventual classification; this stronger structural result is not a new problem count. Independent review, latest-source novelty, and explicit finite cutoffs remain pending. Sources for (1) and the Das–Tran theorem were inspected in the extracted arXiv text; fresh PDF screenshot calls returned cache misses. No formal Lean verification is claimed.
