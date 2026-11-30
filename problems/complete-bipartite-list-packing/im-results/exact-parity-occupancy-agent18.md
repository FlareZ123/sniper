# Exact parity-defect occupancy criterion and all high-multiplicity profiles

Agent 18, 30 November 2026. Candidate analytic advance on Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). This strengthens the sufficient uniform-singleton occupancy criterion in [general incidence forest and occupancy](general-incidence-forest-and-occupancy-agent18.md) to an exact criterion for that construction with arbitrary row degrees, and proves the sharp threshold for all profiles without multiplicity-two or multiplicity-three shared colours. The unrestricted conjecture remains open; independent review and comprehensive novelty assessment pending.

## 1. The precise occupancy problem

As before take d rows of d distinct colours, use P=sum_c floor(r_c/2)<d (the universal-profile case P>=d is already covered), and treat each connected shared-colour incidence component separately. Its row degrees s_i count shared colours, p_i=d-s_i>0 count private colours. Put
  a_i=p_i/d, A=product_i a_i, x_i=product_(l!=i) a_l=A/a_i, y_i=1-x_i.
A disjoint-colour occupancy board partitions each shared colour c's incident rows I_c into nonempty groups, gives all groups within the component distinct labels (total O<=d), puts c in the specified rows at its group's label, randomly permutes labels, and independently fills private positions.

The probability cap d^(-n) for each distinct n-set at a fixed label of an n-row component follows exactly from
  E O >= d(1-A),   Pr(i singleton for c)<=x_i.
Indeed any distinct column is either all-private or uses exactly one singleton shared colour. The exact probabilities are (d-E O)/(d product_i p_i) and Pr(i singleton for c)/(d product_(l!=i)p_l), respectively. Conversely these inequalities are necessary for the per-label cap within this symmetric occupancy construction, since each indicated private transversal exists.

## 2. Optimal loss for one colour with arbitrary singleton caps

Fix r>=2 and y in [0,1]^r. A partition's nonsingleton set N has size 0 or >=2. Its loss r minus its number of groups is at least ceil(|N|/2), attained by pairs and at most one triple. We seek the smallest expected loss subject to Pr(i in N)>=y_i.

**Lemma.** The optimum is
  L(y) = max{ (sum_i y_i)/2,
              max_(S odd subset of [r]) [sum_(i in S)y_i-(|S|-1)/2] }
       = (sum_i y_i + delta(y))/2,
  delta(y) = max(0, max_(S odd) [1-||y-1_S||_1]).
It can be attained by a distribution whose loss takes only the two adjacent integers surrounding L(y).

For necessity, every partition has loss >=|N|/2. For an odd S it also has loss >= |N intersect S|-(|S|-1)/2: if |N intersect S|<|S| the bound follows from |N|/2, and if equality holds it follows from ceil(|N|/2). Take expectations.

For sufficiency we use the elementary even-parity polytope
  E_r = conv{1_N : |N| even}
      = { z in [0,1]^r : ||z-1_S||_1>=1 for every odd S }.
Here is a self-contained verification of the second equality. All even vertices satisfy the inequalities. Any feasible nonintegral point has at least two fractional coordinates, since a point with just one fractional coordinate lies at distance <1 from the odd endpoint of its cube edge. If at most one odd-set inequality is tight, a nonzero sufficiently small perturbation supported on the fractional coordinates can preserve that equality and all other inequalities in both directions. If two distinct odd vertices are at distance one from z, their mutual distance is at least two and at most two, so it is exactly two; equality in the triangle inequality forces z to agree with their common coordinates. Thus z has at most two fractional coordinates, and all tight odd inequalities in that two-dimensional face are the two opposite odd corners, with opposite gradients. There is again a nonzero two-sided perturbation along the tight line. Consequently every vertex of the displayed polytope is integral and even, proving the claim.

If delta=0, use z=y in E_r. If delta>0, the violated odd S is unique, because open L1 balls of radius one about distinct odd cube vertices are disjoint. If S is proper, increase coordinates of y outside S by total delta (there is sufficient slack: delta<=1-sum_(outside S)y_i<=sum_(outside S)(1-y_i)). The resulting z>=y has distance exactly one from 1_S and at least one from every other odd vertex, by the triangle inequality and their mutual distance at least two. Thus z is in E_r with sum z=sum y+delta. In both cases an even-set distribution with marginals z attains the claimed loss by pairing N.

We also need the adjacent loss-count refinement. Every edge of E_r connects two even vertices of Hamming distance two: if distance is at least four, flip any two of their differing coordinates in both endpoints to obtain two other even vertices with the same midpoint, not on the original segment, so that segment is not an edge. Hence the cardinalities at an edge's endpoints differ by at most two. Intersect E_r with the slab 2k<=sum z_i<=2k+2, where 2k<=sum z_i<=2k+2. Its vertices are the original even vertices in the slab: a newly cut vertex would be an edge intersection with a boundary hyperplane, but no edge can straddle an even integer strictly. Thus z is a convex combination of even subsets of sizes 2k and 2k+2. Pairing these subsets gives only the adjacent loss counts.

Finally if the violated S is the whole [r], then r is odd, delta=sum y-(r-1)>0. Choose N=[r] with probability delta and N=[r] minus {i} with probability 1-y_i for each i. These probabilities sum to one; the marginals are exactly y. The losses are (r+1)/2 and (r-1)/2, giving expected loss (r-1)/2+delta=L(y). All nonsingleton sets have size at least two since r>=3. This finishes the lemma.

## 3. Exact aggregate criterion and budget rounding

For each shared colour c apply the lemma to its incident coordinates y_i. Let
  V_c = r_c-L(y|I_c).
This is the maximum expected group count under that colour's singleton caps. Necessarily sum_c V_c>=d(1-A) for an occupancy law satisfying the cap.

Conversely, if this holds, choose target expected group counts u_c between floor(r_c/2) and V_c with sum max(P_component,d(1-A))<=d. Every intermediate target is realizable with its local singleton caps and adjacent group counts: continuously increase y toward the all-one vector, so the continuous monotone formula L(y) increases from its original value to ceil(r/2). Apply the lemma to the stronger intermediate marginals. This obtains any desired expected loss in the interval and adjacent integer counts.

Couple the local group counts by the systematic rounding construction of the preceding note: concatenate intervals of lengths equal to the fractional parts of u_c, and round up exactly those intervals containing a uniform-offset integer lattice point. Each marginal count has its prescribed floor/ceiling distribution, and their total is the floor or ceiling of sum u_c, hence <=d. Conditional on the counts choose the corresponding local partitions from their just-constructed distributions. This retains each singleton cap. Thus the aggregate criterion is necessary and sufficient for this occupancy construction.

There is a particularly simple probabilistic form. Let Y=sum_i Z_i for independent Bernoulli variables with Pr(Z_i=1)=s_i/d. Then A=Pr(Y=0), and b_i=Pr(Y=1,Z_i=1)=x_i-A. Write U=sum_i s_i=sum_c r_c=d E Y, so sum_i s_i x_i=d Pr(Y=1). Therefore
  sum_c V_c=(U+sum_i s_i x_i-sum_c delta_c)/2.
The exact criterion is
  **sum_c delta_c <= d E[(Y-2)_+]**.                 (C)

Here the parity defects simplify completely:
  delta_c = (1-sum_(i in I_c)x_i)_+                  for r_c odd;
  delta_c = (2 max_(i in I_c)x_i-sum_(i in I_c)x_i)_+ for r_c even.
To see this, for an odd S subset I_c put T=I_c minus S. If |T|>=2 then sum_(i in T)y_i=|T|(1-A)-sum_(i in T)b_i >= (|T|-1)(1-A)>=1-A, using sum_i b_i=Pr(Y=1)<=1-A. Also sum_(i in S)x_i>=A because S is nonempty. Thus distance from that odd vertex is at least one. Only T empty (r_c odd) or T singleton (r_c even) can yield positive defect, giving the formulas above. In particular for r_c=2 it is exactly |x_u-x_v|, recovering the earlier pairwise criterion. This new formulation is linear-time in the incidences once A and x_i are known, or can be evaluated exactly by rational products.

For multiple incidence components, apply the criterion separately, then multiply their fixed-label probability caps. For d>=8, sparse Hall repair finishes when no common colour exists. For a common colour the component is the whole row set, and the disjoint-occupancy board is itself multi-label-safe: two or more labels have at most one common shared colour; the only possible violation is a colour occupying all d labels. This cannot occur when another shared colour exists, because groups have distinct labels; if the common colour is the sole shared colour, the chosen total count is <=d-1 for d>=4 as in the preceding note. Thus (C) also applies with common colours.

## 4. All multiplicities at least four

**Theorem.** For every d>=8, every small-side list profile in which each shared colour occurs at least four times satisfies the sharp upper assertion of Q10: every t<d^(d-1) leaves extend simultaneously. This includes arbitrary irregular row degrees, arbitrary overlapping incidence cycles, and common-colour profiles. The smaller d are already covered by the exact earlier theorems.

Proof. Work componentwise in the sparse regime P<d. If there are no shared colours, independent rows suffice. Otherwise put q=number of shared colours, U=sum_i s_i, mu=U/d, a_i=1-s_i/d, A=product a_i. Every shared colour contributes at least two pair units, so s_i<=q<=P/2<d/2. For any even multiplicity r>=4, max x_i<2A while every other x_l>=A, so its parity defect is zero.

An odd multiplicity is at least five, and
  delta_c=(1-sum_(i in I_c)x_i)_+ <= r_c(1/5-A)_+.
If A>=1/5, all defects vanish and (C) holds. Otherwise sum delta_c <= U(1/5-A). Since every shared colour has multiplicity >=4, s_i<=q<=U/4, i.e. Z_i's success probability is at most mu/4. Also mu<5/2: for r>=4 one has r<= (5/2)floor(r/2), and P<d. Concavity of log on [0,mu/4] gives
  log A=sum_i log(1-s_i/d) >= 4 log(1-mu/4).
Hence mu>=4(1-A^(1/4)). Moreover
  Pr(Y=1)=A sum_i (s_i/d)/(1-s_i/d) >= -A log A,
by u/(1-u)>=-log(1-u) for 0<=u<1 (differentiate or integrate).

Since E[(Y-2)_+]=mu+Pr(Y=1)-2(1-A), to prove (C) it suffices to show
  (4/5+A) mu + Pr(Y=1) - 2(1-A) >=0.
With a=A^(1/4) in (0,1), the left side is at least
  F(a)=4(4/5+a^4)(1-a)-4a^4 log a-2(1-a^4).
For completeness F(a)>=0 on all (0,1) by the following exact polynomial certificate, stronger than the required range a^4<1/5. Put t=(1-a)/(1+a). The elementary series
  -log a = 2(t+t^3/3+t^5/5+...) >= 2(t+t^3/3)
gives 15(1+a)^3 F(a) >=
  Q(a) = -60 a^8 -250 a^7 +90 a^6 +210 a^5 +202 a^4
         -126 a^3 -90 a^2 +6 a +18.
The polynomial is nonnegative on [0,1]. Here is an exact Bernstein certificate: for each interval [l,h], expand Q(l+(h-l)z)=sum_(k=0)^8 c_k z^k. Its degree-eight Bernstein coefficients are B_i=sum_(k<=i)c_k binom(i,k)/binom(8,k). The minimum of the nine coefficients on each of the following rational intervals is as displayed:
  [0,1/2]       37/32
  [1/2,11/20]   445120407/1280000000
  [11/20,23/40] 11162062431/35840000000
  [23/40,5/8]   118337073457/327680000000
  [5/8,3/4]     5604237/4194304
  [3/4,1]       0.
All are nonnegative, and the Bernstein basis is nonnegative on [0,1], proving the certificate without numerical approximation. This yields F(a)>=0, (C), and the occupancy distribution. Apply the fixed-label cap, Hall argument and union bound to finish.

## 5. Scope and remaining obstruction

The exact parity-defect criterion strictly improves the uniform-minimum singleton caps, and the high-multiplicity theorem removes all cycle and regularity restrictions for shared colours of multiplicity at least four. A few useful structural consequences follow immediately:
- even multiplicities can contribute a defect only if one incident row has x_i greater than the sum over all others (in particular s_i/d>1-1/(r-1) when r>=4);
- odd multiplicities can contribute only when A<1/r;
- if all shared colours have multiplicity >=3 and A>=1/3, odd defects vanish; even r>=4 defects also vanish whenever max_i s_i/d<=2/3. Such profiles satisfy (C) without the polynomial estimate.

The criterion is exact for this construction, not necessary for Q10 itself. Already the two-edge path with irregular row degrees can violate the pairwise criterion but is covered by the older acyclic incidence proof. The remaining general route must permit different shared colours to coexist in a full column in some controlled situations, or handle the low-multiplicity parity defects by cyclic coupling. No verified original-solution count increment.
