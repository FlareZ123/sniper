# Weighted relative rank bounds, and order-seven line partitions

Agent 13, 2026-12-06. Author-level partial results. The unrestricted Q7 infimum remains open. Use the relative gadget notation in [the gluing theorem](all-field-limit-agent13.md) and [the relative rank manuscript](hyperoval-and-relative-rank-agent13.md): marked direction K of dimension k>=1, at least one marked block, m unmarked blocks. On a complement U to K, unmarked projections P_i cover H, with each fiber profile S_x a partition of K into proper affine cosets of normal spaces N_i <= K*, of codimension c_i=dim N_i>=1. Tightness implies dim(sum N_i)=k.

## 1. Weighted rank-deficiency lemma

Let an arbitrary finite vector space over GF(q) be partitioned into proper affine flats indexed by S. Let N_i be their normal spaces and R=dim(sum N_i). Quotient out the common annihilator, so the ambient dimension is R. Then for every independent transversal basis I of the normal spaces (a subset of R indices and one representative f_i in each N_i forming a basis), one has

    sum_{i in S minus I} (q-1)^(-c_i) >= 1.       (1)

Such bases exist, and for every prescribed j there is one omitting j.

Proof of existence: write delta(T)=|T|-dim(sum_{i in T}N_i). The rank-deficiency lemma from the previous manuscript shows delta(S)>delta(T) for every proper T: otherwise choose a proper maximizing G containing T, and by Rado select independent representatives outside G modulo its span, permitting a point outside all blocks while keeping the coordinates on sum N_i for i in G fixed. The partial independent transversal rank formula (Rado) now gives maximum size |S|-max_T delta(T)=R. Applied to S minus {j}, its maximum is at least |S|-1-(delta(S)-1)=R.

Proof of (1): in the coordinates f_i for i in I, each block i is contained in the hyperplane f_i=a_i for some field element a_i. Let G be the grid of points avoiding these R hyperplanes: in every coordinate there are exactly q-1 allowed values, independently. None of the basis blocks meets G. An affine flat of codimension c intersects G in at most (q-1)^(R-c) points: solve its c independent affine linear equations for c pivot coordinates after the other R-c coordinates are fixed. Every point of G is covered by one of the omitted blocks. Summation gives (1).

In particular,

    |S|-R >= (q-1)^(min_i c_i) >= q-1.           (2)

For q>=3, equality |S|-R=q-1 is possible only for a partition into the q parallel hyperplanes of one normal direction (R=1). Indeed every omitted weight in (1) is at most 1/(q-1); if there are exactly q-1 omitted indices all must have codimension one. Since each index can be omitted by some independent transversal basis, all blocks have codimension one. Disjoint affine hyperplanes are necessarily parallel, proving the assertion. Consequently every profile of rank at least two over q>=3 has deficiency at least q.

## 2. Consequences for relative gadgets

Start a profile-cover sequence with any chosen profile S_x, appending profiles that contribute previously unused indices until all m indices appear. The strict relative rank-deficiency lemma shows that every appended profile adds at most its number of new indices minus one to the rank. There is at least one appended profile, since no individual profile can contain every index: then every projection contains x and, if there were only one profile, all projections would equal H, making H x K a proper reducible closed flat. More precisely, if S_x consists of every index and another profile differs, the positive fiber weights would sum to strictly less than one there, impossible. Therefore

    m-k >= (|S_x|-rank(S_x))+1 >= q.

If all unmarked blocks have fiber codimension at least c then the stronger bound m-k >= (q-1)^c+1 holds. If q>=3 and some profile has rank at least two then m-k>=q+1.

The case of exclusively rank-one profiles is much more restrictive. Every unmarked normal space is then one-dimensional. If two projected blocks intersect, they occur in a common profile and have the same normal direction. Thus each connected component of the graph of intersecting projected blocks has one common normal direction. The projected supports of distinct components are disjoint. Since the span of all normals has rank k, there are at least k such components. Each component has a q-fold projected cover of its support, and its inclusion-maximal projections must intersect other maximal projections within that component (otherwise their full inverse image is a proper reducible affine flat). The maximal-projection argument in [the sharp projection bound](maximal-projection-and-trace-agent13.md) applies separately to each component. With B_q=q+(q-1)ceil(q/2),

    m >= k B_q.

For odd q>=5, its stronger counting proof applies component by component as well and gives m>=k(q²+4q-3)/2. For even q, B_q=q(q+1)/2. In particular for even q an improved gluing slope below the sharp one-direction slope (q²-1)/2 requires a profile of rank at least two: for rank-one profiles the inequality m>=k B_q implies (q-1)m/((q-1)k+1)>=(q-1)B_q/q, since k>=1.

For every q>=3,k>=2, the two cases imply the uniform m>=k+q+1. This supplements but does not replace the stronger absolute projection bound m>=q(q+1)/2.

## 3. Exact maximum number of parallel lines in tight irreducible line partitions of AG(3,7)

The result here is restricted to partitions entirely into affine lines in dimension three. It is not the unrestricted one-direction optimum at q=7.

Let S in AG(2,q) be the base points of all vertical lines of such a partition, s=|S|>0. Irreducibility implies S contains no entire base line. The line-only projection diagnostic in [the sharp projection manuscript](maximal-projection-and-trace-agent13.md), Section 6, proves that for each direction d, every occupied line has the same number h_d of S-points, where

    h_d divides s,
    ceil(s/q)<=h_d<=q-1,
    sum_d h_d=s+q.

For completeness, denote the weight of an empty projected line L by c_L, the number of unmarked lines projecting onto L, and let C_d=sum_{dir L=d} c_L. The q-fold cover on the complement of S implies q|L minus S|=q c_L+C-C_d with C=q²-s. For every occupied line c_L=0, hence its number of S-points is constant in its direction. Count the lines through a point in S to obtain sum h_d=s+q.

We add a centroid obstruction valid in any odd characteristic. Suppose s is nonzero modulo the characteristic. Let v=s^(-1)sum_{x in S}x be its affine centroid. If a direction has exactly q-1 occupied parallel lines (so h_d=s/(q-1), an integer), its unique empty line contains v. Indeed for any coordinate linear functional f with that direction as kernel, sum_{x in S}f(x)=h_d sum_{a!=a0}a=-h_d a0, where a0 is the empty-line coordinate, and s=(q-1)h_d=-h_d in the field. Thus f(v)=a0. If there are n such directions and h=s/(q-1), then v is outside S, and its other direction lines cover S exactly once, giving s<=sum_{other d}h_d=s+q-nh. Therefore

    n h <= q.

Take q=7. From the general one-dimensional odd-field bound m>=(q²+4q-3)/2=37 and m=q²-s, we obtain s<=12. If s=7,11, their only admissible divisor is 1 (and 1 is not even admissible for s=11), so the conditions cannot hold. For s=8 the minimum h=2 forces sum h_d>=16>15. For s=9 minimum h=3 forces sum>=24>16. For s=10 the only h=2,5 give sum 16+3j, never 17. For s=12 the admissible h are 2,3,4,6. The sum must equal 19, only three above the baseline 16. Thus at least five of the eight directions have h=2 and exactly six occupied lines. The centroid obstruction gives 2*5<=7, impossible.

Hence s<=6. The explicit collinear-anchor construction in [the sharp projection manuscript](maximal-projection-and-trace-agent13.md), Section 4, attains s=q-1=6. This proves the exact maximum parallel class size is six in tight irreducible line partitions of AG(3,7), with minimum unmarked count 43 in that restricted class. Higher dimensional or mixed-dimensional one-direction gadgets may still have 37<=m<=43; no claim closes that gap.

## Status

All proofs are analytic. Independent review and external priority pending. No new verified-original count. The weighted rank bound and centroid test provide new necessary conditions for future unrestricted and odd-field searches.
