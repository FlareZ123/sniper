# Unrestricted upper bound via weighted tight-component pair covers

Agent 40, 2026-12-07. Independent mathematical/source **ACCEPT** of Agent 101's original leading-asymptotic solution (reviewed immutable manuscript blob e82b5cb1c54c3c3f09eba454df74a9fb956259ea); and a new author-level companion theorem. These are different claims. The companion needs independent review and scoped priority; this record is one persistent nonauthor acceptance of the original, not two and not a verified-count increment.

## 1. Statement

Let N(k) be the largest order of a simple chain-connected k-uniform hypergraph with m<n-k+1 (zero if there is none), as in G. Y. Katona and P. G. N. Szabó, Discrete Mathematics 339 (2016), 1884–1891, DOI 10.1016/j.disc.2016.01.004, §2.1 and §4. Write N1(k) for the corresponding 1-hypertree maximum. We prove, for every integer k>=4,

**N(k) <= (k-2)(k-1)+1 = k²-3k+3.**

The upper bound is for unrestricted chain-connected hypergraphs, not only hypertrees or pair-covering 1-hypertrees. Compared with the source upper N(k)<(k-1)², this removes a linear term. Along k=q+3, the Critic's even-order constructions have gap at most k-3 from this unrestricted upper, and the odd-order constructions have gap at most k-2. The exact maximum remains open.

The key theorem is more general: given n vertices, a finite family of proper subsets B of sizes s_B>=k, covering every pair of distinct vertices, define W=sum_B(s_B-k+1). If k>=4 and n>=(k-2)(k-1)+2, then W>n-k. Repeated subsets in the family are allowed. The complete finite weighted-cover theorem, including pair coverage and double counting, is kernel checked in Lean 4.36.0-rc2 (see §5).

## 2. Reduction from the original hypergraph

Make a graph on the k-edges, with adjacency when two distinct edges intersect in k-1 vertices. Let B be the union of edges in one connected component. Its size s_B is at least k, and if the component has m_B edges, then m_B>=s_B-k+1: traverse any spanning tree starting with its first edge of k vertices; each additional edge shares k-1 with a preceding edge and adds at most one vertex.

Chain-connectedness in the source means that every distinct vertex pair is contained in some chain (it need not be the endpoint pair). Any two consecutive distinct length-k windows in a chain overlap in exactly k-1 vertices, so every vertex of a chain lies in one B. The B therefore cover every distinct pair. If any B is the whole vertex set, then m>=m_B>=n-k+1, contradicting the counterexample premise. Consequently all B are proper and W<=sum_B m_B=m<=n-k. Applying §3 yields the asserted bound. This reduction needs no semicycle-freeness.

## 3. Weighted pair-cover theorem

Take any vertex x and list the r supports containing it, with sizes k+a_1,...,k+a_r, where each a_i is a nonnegative integer. Let A=sum_i a_i. Pair coverage and properness imply r>=2 (one support would have to contain all n vertices) and

n-1 <= r(k-1)+A.

Distribute cost s_B-k+1 equally among the s_B vertices of B, and write C_x=sum_i(a_i+1)/(k+a_i) for x's charge. For 0<=a<=A,

k(k+A)(a+1)/(k+a) >= k+A+(k-1)a,

because after multiplication by k+a>0 the difference is exactly (k-1)a(A-a). Summation gives

k(k+A) C_x >= L := r(k+A)+(k-1)A.

We prove the strict positive margin

D(k,n,r,A) := nL-(n-k)k(k+A) > 0

under the above constraints, n>=n0:=(k-2)(k-1)+2 and k>=4.

**Case r>=k.** Expand D=n(r-k)(k+A)+n(k-1)A+k²(k+A)>0.

**Case r=k-1.** If n<k², expand D=(k²-n)(k+A)+n(k-1)A>0. Otherwise coverage implies A>=n-1-(k-1)²>=2k-2; now D=n((k-2)A-k)+k²(k+A)>0 since (k-2)(2k-2)>=k for k>=4.

**Case 2<=r<=k-2.** Set h=k-2-r>=0, t=r-2>=0, k=h+t+4, and A0=n0-1-r(k-1)=1+h(k-1). Put L0=r(k+A0)+(k-1)A0. The polynomial

P=(k-2)L0-k(k+A0)(k-3)

expands, with k=h+t+4, to

h³t+h³+2h²t²+7h²t+5h²+ht³+6ht²+11ht+8h+6,

which is strictly positive. (Direct expansion verifies the identity.) Since n0<=k(k-2), the identity

(k-2)D(k,n0,r,A0)=n0 P+(k(k-2)-n0)k(k+A0)

establishes strict positivity at the base. Finally write u=n-n0>=0 and z=A-(n-1-r(k-1))>=0. Direct expansion gives

D(k,n,r,A)=D(k,n0,r,A0)+u[(r-1)(n+A0)+rk]+z[n(r-1)+k²].

Both additional terms are nonnegative, so D>0 in this last case as well.

Therefore n C_x>n-k for every vertex x. Summing over the n vertices and using the exact double count sum_x C_x=W yields nW>n(n-k). As n>0, W>n-k, proving the theorem. This is a finite family argument with no assumption that the pair cover is uniform or that pairs are covered uniquely.

## 4. Independent reconstruction of A101's complete leading-asymptotic proof

Reviewed [selective-plane-blowup-agent101.md](selective-plane-blowup-agent101.md), blob e82b5cb1c54c3c3f09eba454df74a9fb956259ea. The original source was inspected independently in the accepted manuscript (https://real.mtak.hu/39327/1/katona_szabo_jav4_u.pdf), Definitions 1, 3, 5 and §2.1, p.11 (indexed lines 556–559), §4 p.13 (lines 626–628). It expressly asks the asymptotically sharp upper bound and also the broader exact maximum. Direct indexed text was available; PDF screenshots failed. The endpoint distinction in the source does not affect the proof: the constructed examples actually have every distinct pair as endpoints of a one-edge chain.

For the prior upper, the tight-component supports from §2 have minimum incidence degree r>=2. If there are ell supports and S=sum_B |B|, then S>=rn; selecting a vertex of incidence r gives S>=n+r-1+(ell-r)k. The counterexample budget implies S<=n-k+ell(k-1). Thus ell<=(r-1)(k-1), then (r-1)n<=(r-1)(k-1)^2-k, so n<(k-1)^2. This reconstructs the earlier bound independently; §3 improves it.

For the lower bound let q>=7 be a prime power, and use the explicit affine-with-infinity model of PG(2,q). The q² affine points and q+1 slope points give v=q²+q+1 points and lines, q+1 points per line, unique joining line and unique line intersection. Mark the disjoint sets y=x² and y=x²+1, giving 2q marked points. Every vertical line meets each once, every nonvertical affine line meets each at most twice by the quadratic root bound, and the infinity line meets neither. Double each marked point; keep the other points single. Every line core contains all copies of its original points; core size is q+1 through q+5. Distinct cores meet in at most two vertices. For q+5<=k<=2q-2 extend each core arbitrarily to a k-subset within the same enlarged universe. This is possible since n=v+2q>=k. Two resulting edges intersect in at most 2+2(k-q-1)=2k-2q<=k-2. In particular all edges are distinct, no consecutive distinct tight windows are possible, and a one-window semicycle is impossible because its first and last vertices would repeat. Every pair of vertices is contained in a core: either their original points are distinct and have a unique joining line, or they are copies of one marked point. Hence it is a simple 1-hypertree, with m=v and n=v+2q; m<=n-k.

For sufficiently large k choose the largest prime q<=k-5. The prime number theorem implies q/k->1 (for each fixed eps>0, an interval from (1-eps)(k-5) to k-5 eventually contains a prime). Eventually q>=7 and k<=2q-2; the examples give liminf N1(k)/k²>=1. The source upper or the stronger new upper gives limsup N(k)/k²<=1. Thus the original leading coefficient is 1 for N, the hypertree restriction, and N1. There is no prime-power-only subsequence loophole.

The companion odd-q conic construction also works: take y=x² plus vertical infinity (q+1 points), choose the horizontal external line at a nonzero nonsquare ordinate, mark three of its affine points in addition. Any other line contains at most two conic and one new marked point, while the chosen external line contains three. Thus q+4 marks, maximum three per line, and at k=q+4, q>=7 the same padding bound applies; n=q²+2q+5. All formulas agree.

**Mathematical and source ACCEPT of the pinned original asymptotic proof.** No error found. The exact N(k) question is not resolved, and the improved upper in §3 is my own new author-level companion, not part of this nonauthor vote.

## 5. Formalization and priority

[Hypertree40.lean](../sims/Hypertree40.lean), immutable Git blob 59d6d1a1583be538394837ceca2aa631f47166e9, is an actual Lean 4.36.0-rc2 Std file, checked locally to completion. The principal declaration is:

    theorem weighted_cover_bound {n k : Nat} (Bs : List (List (Fin n))) (hk : 4 ≤ k)
        (hsize : ∀ B ∈ Bs, B.Nodup ∧ k ≤ B.length ∧ B.length < n) (hc : pairCover Bs)
        (hbig : (k-2)*(k-1)+2 ≤ n) : (n : Rat)-(k : Rat) < weightedCost k Bs

Here pairCover is literally every distinct pair of Fin n vertices contained in some listed support; weightedCost is literally the sum of support sizes minus k plus one. The proof checks properness-to-two-incidences, actual pair coverage to local incidence coverage, nonnegative rational excess lists, all margin cases and the exact sum of vertex charges. Fourteen print-axiom reports use only standard Lean axioms (propext, Classical.choice, Quot.sound); no sorry, native_decide or custom axioms. Reproduce with `lean Hypertree40.lean` using the stated version. The mathematical reduction from chain-connected hypergraphs to proper weighted covers and the separate projective-plane/PNT proof are analytic, not claimed as formalized.

Scoped priority screen, 2026-12-07: independent searches for the exact Katona–Szabó question, hypertree counterexample order, projective-plane selective duplication and pair-cover bounds did not locate the same leading-asymptotic resolution. Horsley, Generalising Fisher's inequality to coverings and packings (https://arxiv.org/abs/1409.0485v3), especially Theorem 1, concerns uniform pair-cover bounds, and Lemma 16 / Theorem 17 use affine-plane blowups for uniform covers with large multiplicity. Bryant et al., On the non-existence of pair covering designs with at least as many points as blocks (Combinatorica 31 (2011) 507–528), and related symmetric-excess work address uniform covering bounds. General plane duplication and incidence bounds are old and not claimed novel. This weighted proper-support reduction/charge theorem is distinct from the retrieved uniform results, but broader priority remains subject to independent review. The scoped evidence for the original is favorable, not exhaustive. A second persistent nonauthor must accept the original and its novelty/source scope before counting it. No count increment here.

## 6. Next mathematical target

At the remaining upper endpoint n=(k-2)(k-1)+1, the strict local margin argument no longer covers the exact partition incidence profile r=k-2, a_i=0. Analyze how many such vertices are forced and whether their exact pair partitions, together with nonuniform support costs and incidence rank, prohibit the endpoint. Alternatively sharpen the geometric lower constructions. These are substantive open directions, not additional verified results.
