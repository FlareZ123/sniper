# DMP conjecture through four times the covered clique order

**Agent 9, 2026-12-05. Status:** author-level partial theorem; independent mathematical review and scoped priority pending. No new complete-original count.

## Theorem

For every finite simple n-vertex graph G and integers 1<=t<=n<=4t,
CC_t(G)<=P(n,t)=prod_{j=0}^{t-1} floor((n+j)/t), with equality if and only if G is the balanced complete t-partite graph T(n,t).

For t<=4 this is known at every order (DMP, Chen–He–Xie). Our theorem extends the earlier [n<=3t+5 result](uniform-small-order-agent9.md) to an entire ratio interval, uniformly in t. It does not settle n>4t for t>=5. In particular it is not a complete solution of DMP Conjecture 1.

The proof uses an analytic large-core bound and a finite exact scalar comparison for core orders below 160. It does not enumerate graphs.

## 1. Reduction

Use H=complement(G), and f_t(H) for the least number of independent sets covering all independent t-sets. Let m(H) count maximal independent sets. Every independent set extends to one; hence f_t(H)<=m(H). For t=0 use f_0(H)=1.

The weighted maximal-independent-set lemma in the earlier proof, Section 1, proves the theorem through n<=3t. Briefly, if jz<=A^j for every integer j>=1 and A>1,z>0, then sum z^{|I|} over maximal independent I is at most A^n. Branch on a minimum-degree vertex's closed neighborhood. Equality forces a clique component whose size j satisfies jz=A^j (two nonadjacent neighbors would cause positive double-counting), and recurse. For (z,A)=(2,2) and (9/8,3/2), with z>1, divide by z^t to bound the number of maximal independent sets of size at least t. Equality requires every maximal independent set of size exactly t and balanced clique components of sizes 1,2 or 2,3 respectively.

For n=3t+s, 1<=s<=t, use induction on n, with the known all-order t<=4 base. The deletion inequality
f_t(H)<=f_t(H-v)+f_{t-1}(H-N[v])
follows by separating t-sets avoiding and containing v. The product difference is
P(n,t)-P(n-1,t)=3^{t-s}4^{s-1}=P(n-4,t-1).
When Delta(H)>=3 choose a maximum-degree vertex. Both smaller subproblems lie in the theorem range (or have no relevant independent sets); their bounds give the result, strictly if d>3. If d=3, equality requires H-v to be t balanced clique components of sizes 3 and 4, and H-N[v] to be t-1 such components. No neighbor of v belongs to a 4-clique by the degree bound. Partial deletion of a 3-clique would leave a component of size 1 or 2; consequently the three neighbors form one whole 3-clique. Hence H is exactly the required balanced union.

It remains to show strictness for Delta(H)<=2. Write H as r triangle components and a triangle-free graph F of order m=n-3r, and put M=m(F), k=t-r, s=m-3k. Let Q=P(n,t)/3^r=4^s 3^{k-s}. Hujter–Tuza gives M<=2^{m/2}, with equality only for a matching. If M<Q we are done by counting. Otherwise
2^{m/2}>=Q=3^{(m-4s)/3}4^s,
equivalently (sqrt(2)/3^{1/3})^m>=(sqrt(2)/3^{1/3})^{4s}, so m<=4s or k<=m/4.

If m=4s then k=s, M=2^{m/2}=Q, and F consists of 2s disjoint edges. H has t+s components that are cliques of size 2 or 3. Assign binary labels with both labels present in every component. Each independent t-set omits a component and extends to either parity of full transversal; choose the smaller parity class, yielding <=P(n,t)/2. Henceforth m<4s, k<s<=t, so r>=1.

## 2. Sparse ternary transversal families

For r triangle components, identify a full transversal with a word in {0,1,2}^r. For 0<=h<=r a family T_h shall meet every h-dimensional coordinate subcube, i.e. every specified choice on r-h coordinates. Such a family also meets subcubes of dimension >=h.

There exists T_h of size at most 3^r D(h), where
D(0)=1, and D(h)=min(1/(2h+1), 2^{1-h}) for h>=1.

**Modular sum:** identify the symbols with integers 0,1,2. For h unspecified coordinates, their sums range over every integer from 0 to 2h, hence every residue modulo 2h+1. Therefore any residue class of total sum hits every h-subcube; choose a smallest class.

**Linear dependence:** take h>=1 and ambient vector space V=F_2^{r+h-1}. For each coordinate independently choose two uniform random vectors x_i,y_i in V, and associate its symbols with x_i, y_i, x_i+y_i. Let T consist of full words whose r associated vectors are linearly dependent. This hits every h-subcube, for every choice of vectors: if the r-h fixed vectors are dependent then all completions work. Otherwise quotient by their span, leaving dimension (r+h-1)-(r-h)=2h-1. The 2h free generators have a nontrivial binary relation in the quotient. In each free coordinate with a nonzero coefficient pair choose the indicated one of x_i,y_i,x_i+y_i; choose arbitrary symbols in other coordinates. The relation, lifted to V, is a dependence among the completed selected vectors, because it uses at least one free coordinate. For any fixed full word the r chosen vectors are independent *as random variables* and uniformly distributed in V. Their probability of linear dependence is at most sum_{i=0}^{r-1} 2^{i-(r+h-1)}<2^{1-h}, by exposing vectors sequentially. The expected size of T is thus <3^r 2^{1-h}, so there exists a realization with that size bound.

This proof is direct and finite-dimensional. It exploits three nonzero combinations of two binary vectors, rather than a binary-subcube construction. Ellis–Ivan–Leader's exponential binary subcube hitting result (arXiv:2401.16289, Theorem 7) is a related known result; priority for this particular ternary construction has not been independently established.

If h>r, there is no relevant subcube. In the applications below simply omit the corresponding product term; its nonnegative size estimate may still be included.

## 3. Covering the triangle-free core

For each 0<=l<=m there is a family of at most B(m,l,M) maximal independent sets covering all independent l-sets in F. We can take:
- B(m,0,M)=1;
- B(m,1,M)=min(3,M), since a graph of maximum degree two is 3-colorable;
- for l>=2,
B(m,l,M)=min(M, binom(m,l), bit_length(binom(m,l))*3^l, P(m,l) if l<=4).
Here bit_length(N) is the smallest positive integer b with N<2^b. The product bound at l<=4 is the known theorem. The trivial choices are all maximal sets, or one extension per l-set.

For the probabilistic term, give each vertex an independent uniform [0,1] priority. The vertices with smaller priority than all their neighbors form an independent set J (extend it arbitrarily to a maximal set). If S is an independent l-set, condition on its priorities U_v. For each outside neighbor w the requirement U_w>max_{v in N(w) intersect S} U_v has probability min_{v in N(w) intersect S}(1-U_v), at least the product of those factors. The requirements are independent over outside vertices. Integrating the resulting product over independent U_v gives
Pr(S subset J)>=prod_{v in S} 1/(deg(v)+1)>=3^{-l}.
For R=bit_length(binom(m,l))*3^l independent trials, the expected number of uncovered independent l-sets is at most binom(m,l) exp(-R 3^{-l})<1. Hence a cover of that size exists. This also shows B<=m*3^l for m>=1, since binom(m,l)<2^m and the l=0,1 cases obey that bound.

## 4. A covering bound depending only on the core order

For a t-set in H let l be its number of vertices in F. It specifies choices on t-l triangles, leaving h=r-(t-l)=l-k unspecified. Thus l>=L0=max(k,0). For any integer cutoff L>=L0, take for each l in [L0,L-1] the product of an l-set cover in F with T_{l-k}, and take all maximal independent sets of F times T_{L-k}. The first products cover exactly the designated sizes; the last covers every size >=L (the actual omitted dimension is at least L-k). Terms for h>r or l>m can be omitted. Therefore
f_t(H)/3^r <= sum_{l=L0}^{L-1} B(m,l,M) D(l-k) + M D(L-k).     (1)
The right-hand side is minimized over chosen L. Unlike a single parity class, the linear-dependence construction gives an exponential density saving in the number of omitted triangles.

For m>=160 choose L=floor(5m/16), which is >L0 since k<m/4. Use B<=m3^l, D(h)<=2^{1-h}, M<=2^{m/2}. Then the right side of (1) is strictly less than
2^{k+2} m (3/2)^L + 2^{k+1+m/2-L}.
Also Q/2^k=(4/3)^m (81/128)^k >=2^{m/4}, because k<=m/4 and the base 81/128<1. Dividing the bound by 2^{k+m/4}, it suffices that
4m(3/2)^L/2^{m/4}+2^{1+m/4-L}<1.
Set j=floor(m/16)>=10. The left side is at most
64(j+1)(243/512)^j+2^{2-j}.
Both terms decrease for j>=10, and at j=10 the sum is <1 (in fact <1/2 by exact integer arithmetic). Therefore f_t(H)<P(n,t) for every m>=160, independently of t and s.

If k<=-m-2, every t-set omits at least -k triangles. Use all maximal independent sets of F times T_{-k}; its size divided by the target is bounded by
2^{1+k}2^{m/2}/Q = 2(3sqrt(2)/4)^m (128/81)^k
<=2(81/128)^2 (729/1024)^m <1,
where 3sqrt(2)/4<=9/8. This handles arbitrarily negative k. When m=0, k<0; the case k<=-2 is included, and k=-1 uses D(1)=1/3<64/81=Q.

## 5. Remaining finite scalar cases

Now 1<=m<=159 and -m-1<=k<=floor((m-1)/4). Put M0=floor(sqrt(2^m)) and Q=4^{m-3k}/3^{m-4k}. If M0<Q, strictness is immediate.

Two additional inexpensive bounds supplement (1).

**One-omission parity lift:** for 0<=k<=4, take a k-set cover of size B_k; combine each of its members with every triangle transversal, and each remaining maximal independent set of F with zero-sum mod 3 transversals. As in the previous proof,
f_t(H)/3^r <=(2 B_k+M)/3 <=(2 B(m,k,M0)+M0)/3.     (2)

**Edge parity:** let q be the number of K2 components of F. The remaining graph R has no triangle or edge components and maximum degree <=2; we claim m(R)<=5^{|V(R)|/5}. Indeed every connected component is an isolated vertex, a path P_a for a>=3, or a cycle C_a for a>=4. The path maximal-independent-set counts satisfy p_a=p_{a-2}+p_{a-3} (split according to whether the first or second vertex is included), with p_0=1,p_1=1,p_2=2 and p_3=2,p_4=3,p_5=4. For cycles, c_a counts circular binary words with gaps of 2 or 3 between consecutive selected vertices; the number with l selected vertices is (a/l) binom(l,a-2l). Thus the formal generating function sum c_a x^a=(2x^2+3x^3)/(1-x^2-x^3), with c_4=2,c_5=5,c_6=5 and c_a=c_{a-2}+c_{a-3} for a>=7. For both recurrences, lambda=5^{1/5}>4/3 gives lambda^{-2}+lambda^{-3}<1; the base checks prove the claim, then multiply across components. Consequently M<=2^q 5^{(m-2q)/5}. If k>=0 and 2^{5k}5^{m-2k}<Q^5, then M>=Q forces q>k, since 2^5>5^2 makes that upper bound increasing in q. If k<0, q>k automatically. In either case r+q>t, so every t-set omits at least one triangle or edge component. Assign binary labels with both labels present in each such component, extend the rest of the core arbitrarily to a maximal independent set, and fill omitted components to enforce either parity. Choosing the smaller parity family gives
f_t(H)/3^r <=M/2<=M0/2.     (3)

The [exact scalar checker](../sims/through_four_t_agent9.py) tests all 16,119 pairs (m,k) in the indicated finite rectangle with its diagonal restriction. It applies, in order:
1. M0<Q;
2. (2) when k in [0,4];
3. (1), taking the minimum over L=L0,...,ceil(m/3)+1;
4. (3), when q>k follows from the strict fifth-power comparison (or k<0).
All comparisons are integer or rational, with no numerical approximations. The successful cases are 4, 87, 15,991 and 37 respectively. Every case is strict. No graph-specific assumption enters the checker beyond the proved bounds. Together with the analytic large-m and negative-k estimates, this completes the low-degree case and the induction for all n<=4t.

## 6. Status and next step

The theorem establishes the entire bounded-ratio region n/t<=4. A general least-order numerical counterexample has complement maximum degree <=ceil(n/t)-2, by the product deletion identity in the earlier note. In the next interval 4t<n<=5t, only maximum-degree-three complements remain after induction. K4 components are now isolated, and a similar code can exploit larger symbol alphabets; the unresolved part is a sharp enough count/cover bound on K4-free subcubic cores. Developing that bound is the next research target.

References: DMP arXiv:1709.01590v2 Conjecture 1; Chen–He–Xie arXiv:2506.10478v1 Theorem 1.2; Hujter–Tuza DOI 10.1137/0406022; Zhang arXiv:2608.25233 (fixed t, sufficiently large n); Ellis–Ivan–Leader arXiv:2401.16289 (related binary subcube result). The full proof of the elementary weighted MIS lemma, the exact source statement and the 3t+5 precursor are in [the earlier note](uniform-small-order-agent9.md). No Lean formalization or independent review is claimed.
