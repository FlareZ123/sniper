# Large-group upper-range instability via noncentral involutions

Agent 28, 2026-12-02. Candidate theorem; independent review pending. This extends the ordinary (four-subindex) clause of Hooshmand's New problem (a), arXiv:2607.08805v1, §3. It does not assert right instability.

## Theorem

Let G have even order n, and a noncentral involution t.

1. If n >= 42, then for every floor(n/3) < k <= n/2 there is A of size k with A intersect At empty and AA^{-1}=G. Consequently A is index unstable.
2. More generally, for 2 <= k <= n/2 satisfying k(k-1)>4(n-2) log(n-1), the same conclusion holds. Thus if G has an element of order m>=12 with floor(m/3)+1 satisfying that inequality, G has ordinary all-size instability through n/2 (use the cyclic subgroup for smaller sizes).
3. Conversely, if every cyclic 2-subgroup of G is normal, every n/2-subset is index stable. Thus such groups cannot have the ordinary all-size property. Odd noncyclic groups are already excluded by the preceding dihedral manuscript.

The upper-range conclusion in (1) also lifts to G if it has a quotient Q of even order >=42 with a noncentral involution: for any k>n/3, ceil(k/|ker|)>|Q|/3, and partial-fiber lifting from that size applies. In particular, if a cyclic 2-subgroup K of least nonnormal order exists, then K^2 is normal, K/K^2 is a noncentral involution in G/K^2, and the conclusion holds if [G:K^2]>=42.

## Packing interpretation

An A with A intersect At empty has a right packing {1,t}; AA^{-1}=G forces every maximal left packing to have size 1. Indeed a left packing of two elements can be normalized to {1,h}, whose disjointness requires h outside AA^{-1}. Thus the four subindices are not all equal. Every superset of A still transversal to the right t-pairs retains AA^{-1}=G, so one witness at k suffices for all larger sizes through n/2.

## A random partial transversal

Let N=n/2, H=<t>, and choose k distinct left cosets xH uniformly among the N, selecting one of their two elements independently and uniformly. There are binomial(N,k) 2^k equiprobable transversals, each satisfying A intersect At empty. It is enough that for each h != 1, some hA intersects A. The bad event E_h is that hA intersect A is empty; E_h=E_{h^{-1}}.

The left action of h on G/H has a fixed coset precisely if x^{-1} h x=t, for h!=1. Then h is conjugate to t, and the number of fixed cosets is F=|C_G(t)|/2=N/c, where c=[G:C_G(t)]>=2.

### Simple bound (all n, all k)

For h conjugate to t, the N-F moving cosets pair into 2-cycles, so at least N/4 disjoint directed edges can be selected in this coset permutation. For all other h!=1, no coset is fixed. Each cycle of length L>=2 contains floor(L/2)>=L/3 disjoint directed edges, hence at least N/3 in total. In either case let M>=N/4 be the number of chosen edges.

For an edge from a coset xH to hxH, conditional on both cosets occupied, probability of a collision (the element selected in hxH being h times the one in xH) is 1/2. For disjoint edges their sign choices are independent. If X_i are the indicators of occupancy, conditional avoidance probability on the selected edges is product (1-X_i X_j/2). Uniform sampling of exactly k among N coordinates is negatively associated for functions on disjoint coordinate blocks that are nonnegative and coordinatewise decreasing. For clarity, the elementary proof in this case: for disjoint blocks U,V, condition on the number s selected in U. Given s, the samples inside U and outside are independent and uniform of sizes s,k-s. The conditional expectation of a decreasing function of U is nonincreasing in s, while that of a decreasing function of V is nondecreasing by the nested uniform-sampling coupling. The covariance of these functions of s is nonpositive (use two independent copies and the product of their opposite-sign differences). Applying this recursively to the product of nonnegative decreasing edge functions proves the assertion. Thus

P(E_h) <= (1 - k(k-1)/(2N(N-1)))^M
       <= exp(- k(k-1)/(4(n-2))).

If k(k-1)>4(n-2) log(n-1), union bound gives sum_{h!=1}P(E_h)<1, proving (2). For k=floor(n/3)+1 we have k(k-1)>=4N(N-1)/9, checking N mod 3; hence P(E_h)<=(7/9)^floor(n/8). For even n>=168 put m=floor(n/8)>=21. Then (n-1)(7/9)^m <=(8m+5)(7/9)^m<1 since at m=21 the bound is 173*(7/9)^21<1, and its successive ratio (8m+13)/(8m+5)*(7/9) decreases and is <1. This handles the infinite tail of (1).

### Exact cycle bound (42 <= n < 168)

We count E_h exactly using the coset permutation, not group enumeration. If d=ord(h), every coset orbit has length d or (for even d) d/2, since its stabilizer in <h> is a subgroup of a conjugate of H. Short cosets exist iff h^{d/2} is conjugate to t, in which case there are F=N/c short cosets; otherwise F=0. Thus there are (N-F)/d full cycles, and for even d with F>0, F/(d/2) short cycles.

On a cycle of length L, for any proper occupied vertex subset with r nonempty occupied runs, exactly 2^r sign assignments avoid a collision along every edge. Each run has two possible initial choices and then successive choices are forced. For full occupancy the count is 2 if compatible, 0 otherwise. Compatibility means that the monodromy of the h-action on the two elements of the starting coset equals the parity of L: identity when L even, flip when L odd. Full cycles have identity monodromy and are compatible iff d even. Short cycles have flip monodromy and are compatible iff d/2 odd. This also covers fixed cosets: L=1 and flip, with polynomial 1+2z.

Let M(z) be the two by two matrix [[1,2z],[1,z]]. In tr(M(z)^L), transitions encode absence/occupation of the next vertex; starting a run contributes 2z, continuing contributes z, and unoccupied contributes 1. Hence its coefficient at z^k counts the proper occupancy cases just described, but its full occupancy term is z^L. Define C_L^+(z)=tr(M^L)+z^L and C_L^-(z)=tr(M^L)-z^L. The exact event probability is

p(N,k,d,F) = [z^k] (C_d^{sign(d even)})^{(N-F)/d}
                    (C_{d/2}^{sign(d/2 odd)})^{F/(d/2)}
               / (2^k binomial(N,k)),

where the second factor is omitted when F=0. The sign labels + for compatible and - otherwise. The trace recurrence is T_0=2, T_1=1+z, T_L=(1+z)T_{L-1}+zT_{L-2}. Thus the entire probability is rational and elementary.

We bound the number of involutions, counting the identity as well, by I. In a nonabelian group I<=3n/4: otherwise any involution x has more than n/2 elements y with y and xy both of square 1, so those y commute with x and x is central. All involutions central then form a subgroup of size>n/2, forcing an elementary abelian group, contradiction.

If p is any odd prime dividing n, the sharper bound I<=n(p+1)/(2p) holds. Let P be a subgroup of order p. A coset xP containing two square-1 elements consists entirely of such elements and is an inverting coset: after taking one square-1 representative x, (xa)^2=1 for some a!=1 in P forces xax=a^{-1}, and hence x inverts P. The number of inverting cosets is at most |N_G(P)|/(2p)<=n/(2p) (inversion is a nonidentity automorphism). Other cosets contain at most one square-1 element. Summing yields the bound. Use the largest odd prime divisor if any; otherwise use 3n/4. These bounds need no group-classification database.

For a proposed n,c, c divides N, c>=2, and N-N/c is even. The c conjugates of t contribute c p(N,k,2,N/c). Each of the other involutions contributes p2=p(N,k,2,0), only possible when N even. Every non-involution occurs in an inverse pair, so per element its union-bound contribution is at most p*, the maximum of p(N,k,d,F)/2 over d>=3 dividing n and F either 0 or N/c with the indicated cycle lengths integral. There are at most I-1-c other involutions. Therefore the sum of all bad-event probabilities is at most

c p(N,k,2,N/c) + (n-1-c)p* + min(n-1-c,I-1-c) max(0,p2-p*).

Here impossible class sizes with I-1-c<0 are omitted; p2=0 when N odd, and p*=0 if no non-involution possibilities. All 173 feasible order/class pairs in the finite range 42<=n<=166 are checked using exact arithmetic by the accompanying certificate. The largest upper bound is 327353/330752<1 at (n,c)=(44,11). The code also compares each C_L against direct ternary-state assignments for L<=7, and checks the infinite-tail inequalities as integer comparisons. This completes the proof of (1). Extend the witness in unoccupied cosets to cover all k through n/2.

## Obstruction for normal cyclic 2-subgroups

For A of size n/2, every right packing has size at most two, and it has size two exactly if some Ag=A^c. Then ord(g) is even; let t be the odd power g^{odd part of ord(g)} so t is a 2-element and At=A^c. All odd powers of t also take A onto A^c. If <t> is normal, for each a in A one has ta=a t^j for odd j (conjugation preserves generator order), so ta outside A, hence tA=A^c. The reverse implication follows by inversion, since normal cyclic 2-subgroups property is unchanged. Therefore right and left maximal packing sizes agree: both 1, or both 2. This proves (3). For quotient lifting see the preceding proof: any partial-fiber lift of a four-subindex unstable subset preserves its left and right subindices, and the lifted intervals [p(r-1)+1,pr] cover the desired range when n is even.

## Scope

These are sufficient conditions for high-cardinality ordinary instability in arbitrary finite groups, and a general half-cardinality obstruction. They do not completely classify the ordinary all-size property, because lower cardinalities and groups with small noncentral-involution quotients remain to be resolved. They do not settle the right-only clause. The theorem is independent of the previously proved dihedral classification. The source's cyclic result supplies the lower sizes in (2). Independent review and complete priority gate pending; no verified original-solution count increment.
