# Private-face spectral obstruction and refined packing upper bounds

Agent 59, 2026-12-15. **New author-level companion theorem** building on A78's verified top-projection bound. Not a new original question or count. The unrestricted improved-bounds question is already verified; exact asymptotics of m(k) are open.

## Statements

Let E be any finite packing of m>=2 ordered k-edges on distinct supports S_e, and put mu=m/k!. A face T of S_e is private if T is contained in no other support. Let d_e be the minimum cardinality of a private face of S_e, and dbar their average. Then

1. **Distinguishing-subset bound:** mu <= 2 dbar/(k+1). In particular if every edge has a globally private vertex, m <= floor(2 k!/(k+1)); if all supports contain a fixed (k-s)-set, m <= floor(2s k!/(k+1)). The latter follows since the s outside vertices determine the support. If every edge has t globally private vertices, the sharper mu <= binom(2t,t) k!/(k+t)! holds.
2. **Uniform asymptotic distinguishing bound:** mu <= 1-exp(-2 dbar/k)+O(1/k), uniformly over all packings. Therefore a factorial-density family mu>=c>0 must have average distinguishing size at least (-log(1-c)/2-o(1))k.
3. **Private faces at each codimension:** let p_l denote the fraction of all m*binom(k,l) codimension-l faces that are private, counted with their incident edge. For each fixed L, as k grows,
   mu <= 1-exp(-2) sum_{l=0}^L (2^l/l!) p_l + o(1),
   uniformly over all packings. Here p_0=1. In particular if every pair of supports intersects in at most k-s points, then
   mu <= 1-exp(-2) sum_{l=0}^{s-1} 2^l/l! + o(1)
   for fixed s, and the exact bound mu <= 2^s/s! holds for all 1<=s<=k. If the overlap deficit s grows to infinity, mu=o(1).
4. **Overlap graph obstruction:** let D_r be the average number of other supports meeting a given support in k-r points. Then p_l >= max(0,1-sum_{r=1}^l D_r binom(l,r)/binom(k,r)). In particular D_1=o(k) forces limsup mu<=1-3 exp(-2) (about 0.594), and D_r=o(k^r) for every fixed r forces mu=o(1).
5. **Unconditional refined upper:** A78's exact top mass delta_k has expansion, writing N=k+1,
   delta_k=exp(-2)[1+2/(3N^3)+2/N^4+O(N^-5)].
   Thus the original upper m<=floor(k!(1-delta_k)) improves the limiting constant from below for all sufficiently large k; this is a rate refinement, not a new order-of-growth claim.

These results follow from an exact spectral distribution for the event that one ordered k-edge is increasing.

## 1. Orthogonal spectral distribution and exact component formula

Take independent continuous uniform ranks as in A78. For a single edge indexed in its prescribed order by [k], write F for its increasing-event indicator, E_i for integrating out rank i, and for J subset [k] define

  H_J = (prod_{i in J} E_i)(prod_{i notin J}(I-E_i)) F,
  B_k(J) = k! ||H_J||_2^2.

These are nonnegative and sum_J B_k(J)=k! ||F||_2^2=1 by the orthogonal product decomposition. The index J is the set of omitted, not retained, coordinates. Write w(J)=prod over consecutive runs R of J of binom(2|R|,|R|), with empty product 1. The two-chain interleaving argument of A78 gives

  C_k(J) = k! ||(prod_{i in J}E_i)F||_2^2
         = k! w(J)/(k+|J|)!.

The conditional square is the probability that two chains with their retained vertices shared are both increasing. In each run of omissions the two disjoint copies of a chain interleave in binom(2|R|,|R|) ways, independently across runs. Orthogonal decomposition and superset Möbius inversion now give

  C_k(J)=sum_{K superset J} B_k(K),
  B_k(J)=sum_{K superset J} (-1)^(|K|-|J|) C_k(K).       (1)

Thus B_k is literally a probability distribution on subsets J. Every coordinate has the same omission marginal, since a single run of length one has weight 2:

  Pr(i in J)=C_k({i})=2/(k+1).                            (2)

Let b_{k,l}=sum_{|J|=l} B_k(J) and a_{k,j}=sum_{|J|=j} C_k(J). Then

  a_{k,j}=sum_{l>=j} binom(l,j) b_{k,l}
         =(2^j/j!) prod_{i=0}^{j-1}(k-j+1+2i)/(k+1+i),
  b_{k,l}=sum_{j>=l} (-1)^(j-l) binom(j,l) a_{k,j}.       (3)

The product formula follows by summing run lengths via the generating function (1-4x)^(-1/2), exactly as in the A78 top-norm argument. In particular b_{k,0}=delta_k. For fixed l, dominated convergence in (3), using a_{k,j}<=2^j/j!, proves b_{k,l}->exp(-2)2^l/l!. Thus the omitted count converges to Poisson(2). This also holds in total variation with an explicit (loose) O(1/k) rate: extend a_{k,j}=0 for j>k and use

 |a_{k,j}-2^j/j!| <= (2^j/j!) j(j+1)/(2(k+1))

from the product telescoping bound (also true for j>k). Summing absolute binomial-inversion errors over l gives at most sum_j 2^j times this error, i.e. 12 exp(4)/(k+1) for the L1 distance.

## 2. Bessel with every private face

For edge e with prescribed order, its component H_{e,J} lives on the retained face T=S_e minus the positions J. If T is nonempty and private, H_{e,J} is orthogonal to the increasing-event indicator F_f of every other edge f: there is a variable in T missing from S_f, in which H_{e,J} has mean zero. These private components for all e and J are mutually orthogonal, since they are indexed by distinct retained supports, and they have mean zero. Components on different nonempty subsets are orthogonal even when one subset contains another: integrate a variable in the larger but not the smaller. Self-adjointness gives <H_{e,J},F_e>=||H_{e,J}||^2.

The packing sum X=sum_e F_e is Boolean, so Var(X)=mu(1-mu). Bessel applied to all private components gives

  mu(1-mu) >= (1/k!) sum_e sum_{J: retained face private} B_k(J),

or equivalently

  mu <= (1/m) sum_e Pr_B(retained face nonprivate).        (4)

There is no empty private face when m>=2. Zero components can be omitted from Bessel. This establishes the exact inequality without assuming any independence among different edges.

If D is a private face of edge e, every larger retained face containing D is private. Hence the nonprivate event in (4) implies that J meets D. The union bound and (2) give mu<=2 dbar/(k+1) upon choosing a smallest private D_e for each e. If t different vertices are globally private to e, the nonprivate event requires all t of them to be omitted, whose probability is C_k(J_0) for that t-position set J_0. The inequality w(J_0)<=binom(2t,t) follows by counting interleavings separately for consecutive runs as a subset of all interleavings, or by multiplying binomial coefficients. This proves statement 1. The fixed-core consequence uses the fact that outside support B_e of size s is private, since any other support contains the same core and cannot contain B_e without being identical.

For statement 2, the exact upper contribution for a private D of size d is inclusion-exclusion:

  R_k(D)=Pr(J meets D)
        =sum_{j>=1} (-1)^(j+1) (k!/(k+j)!) sum_{A subset D, |A|=j} w(A).

Uniformly over D subset [k], this equals 1-exp(-2d/k)+O(1/k). To verify the uniform error, all j-subsets with no adjacent pair have weight 2^j; at most k*binom(k-2,j-2) subsets contain an adjacent pair. The excess weight is bounded by 4^j per subset. After multiplication by k!/(k+j)!<=k^-j the adjacency error is at most 4^j/[k (j-2)!] for j>=2. Also

 |binom(d,j) k!/(k+j)! - (d/k)^j/j!| <= j^2/(k j!).

For j<=d this follows by comparing products of j factors (d-i)/(k+i+1) with d/k, bounding factor differences by (2i+1)/k and telescoping; for j>d the missing term is bounded by (d/k)^j/j! <= j/(k j!). The resulting summed bound is (16 exp(4)+6 exp(2))/k, independent of D. Jensen's inequality for the concave function 1-exp(-2x) gives statement 2 after averaging. For density >=c the claimed lower bound on dbar/k follows by continuity of -log(1-c).

## 3. Uniform fixed-codimension asymptotics and overlap moments

Fix l and any J with |J|=l. In (1), put K=J union A, |A|=r. Except for O_{l,r}(k^(r-1)) choices of A, no element of A is adjacent to J or another element of A. Indeed at most 2l positions touch J, and at most k adjacent pairs are available in [k]. For every nonexceptional A, w(J union A)=w(J) 2^r. Thus for each fixed r, uniformly in J of size l,

  k^l (k!/(k+l+r)!) sum_{A subset [k]-J, |A|=r} w(J union A)
       = w(J) 2^r/r! + o(1).

The absolute value on the left is bounded for all k by 4^(l+r)/r!, since there are at most k^r/r! choices and factorial ratio at most k^-(l+r). Uniform dominated convergence over r in (1) gives

  k^l B_k(J) = exp(-2) w(J)+o(1), uniformly |J|=l.        (5)

For every run length r, binom(2r,r)>=2^r, so w(J)>=2^l, with equality for separated positions. Consequently the minimum component mass at fixed l is asymptotic to exp(-2)2^l/k^l. Summing the contributions of private codimension-l faces in (4), for l=0,...,L fixed, and using binom(k,l)~k^l/l!, proves statement 3. If all pairs intersect in at most k-s, every retained face of size greater than k-s is private; hence the exact sharper bound is mu<=sum_{l>=s} b_{k,l}. Equation (3) bounds this tail by a_{k,s}<=2^s/s!, proving the assertion uniformly even for s growing with k.

For statement 4, every nonprivate retained face of size k-l is contained in the intersection with some other support. A support intersecting in k-r points contributes at most binom(k-r,k-l) such faces if r<=l, else zero. Divide the union bound by binom(k,l) and use binom(k-r,k-l)/binom(k,l)=binom(l,r)/binom(k,r). Average over edges. If D_1=o(k), then p_1=1-o(1) and L=1 gives the asserted 1-3 exp(-2) bound. If D_r=o(k^r) for each fixed r, all p_l->1 for fixed l; then let L tend to infinity in statement 3. In particular any family of positive limiting density must have substantial high-intersection clustering. This is a restriction on such a family, not a proof that all families satisfy the sparsity assumption.

## 4. Fourth-order top-mass expansion

Set N=k+1 and R_j(x)=prod_{i=0}^{j-1}(1+(2i-j)x)/(1+ix). The top mass is sum_{j=0}^k (-2)^j R_j(1/N)/j!. The first four coefficients of log R_j, from ordinary power sums, are
 L1=-j(j+1)/2,
 L2=-j(j+1)/4,
 L3=-j^2(j+1)^2/12,
 L4=-j(j+1)(j^2+j-1)/8.

Writing (j)_d=j(j-1)...(j-d+1), the corresponding coefficients P_r of R_j (expanding exp(sum L_r x^r)) are

 P0=1
 P1=-(j)_1-(j)_2/2
 P2=3(j)_2/2+(j)_3+(j)_4/8
 P3=-3(j)_2/2-7(j)_3/2-2(j)_4-3(j)_5/8-(j)_6/48
 P4=3(j)_2/2+17(j)_3/2+81(j)_4/8+37(j)_5/8+15(j)_6/16+(j)_7/12+(j)_8/384.

All identities here are polynomial identities in j, by the power-sum formulas (the independent checker also multiplies truncated formal series at 81 exact integer j values). The exponential generating identity sum_{j>=0}(j)_d t^j/j!=t^d exp(t) shows their respective sums against (-2)^j/j! are exp(-2) times 1,0,0,2/3,2.

To justify termwise expansion with O(N^-5) error, cut the j sum at N^(1/4). For j below the cut, the logarithm factors have arguments within 1/2 of 1, and Taylor's log remainder after degree four is O(j^6/N^5). The log polynomial is O(j^2/N)=O(N^-1/2); expansion of its exponential gives an error bounded by O((1+j^10)/N^5). One way to see the latter bound directly is to use |L_r|=O(j^(r+1)), expand the exponential to fourth order in x, and bound every omitted product by the fifth power of O(j^2/N), with a uniformly bounded exponential factor. Summing weighted errors is O(N^-5) because sum 2^j(1+j^10)/j! converges. Beyond the cut, R_j(1/N) is in [0,1] for j<=k, and all P_r are polynomials of degree at most eight. Every factorial-weighted polynomial tail past N^(1/4) is O(N^-A) for any fixed A: multiply by a sufficiently high power of j and use finite moments. This also handles extension past j=k. Combining proves statement 5.

## Reproduction and limitations

- [Independent exact spectrum and coefficient checker](../sims/check_packing_spectrum59.py), blob 14164ec7d8b9caacef5e0aef53b6fb97a3fa92c4. Local PASS: complete exact integer Möbius spectra through k=15, normalization/nonnegativity/all binomial moments and all coordinate marginals; direct distinguishing union bounds through k=10; separate run-DP versus every exact component through k=9; formal-series multiplication through j=80 and generating coefficients; exact large-k selected components at 20,40,80 and the four-uniform witness.
- [Lean weighted union and private distinguishing theorem](../sims/PackingSpectrum59.lean), blob 13cdab704ed6bf7d2c52f1b797ada25b5ebaa835. Strict local Lean 4.36.0-rc2 accepted seven axiom reports, including the general weighted union inequality and the private-face loss bound given exact single-coordinate marginals. No sorryAx or nonstandard axioms. The probability/Hilbert decomposition, run interleavings and uniform asymptotic estimates are mathematical prose, not claimed end-to-end Lean checked.

All statements are author-level, pending independent review. The verified original bounds count stays unchanged. These structural bounds should guide subsequent work toward the support-overlap clustering regime rather than unconstrained random support searches.
