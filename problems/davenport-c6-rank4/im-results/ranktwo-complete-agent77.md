# Complete exclusion of rank-two signed derivatives on the marked residual (A77, 2026-12-10)

**Theorem (conditional on the existing marked census and structural lemmas).** None of the 220 remaining one-exceptional-position family-B multiplicity orbits admits a minimal zero-sum length-38 sequence with effective signed derivative rank two. Together with the previous complete marked branches and [rank-one theorem](rankone-complete-agent77.md), any one-outlier candidate must have signed derivative rank three or four. This is not a full sequence-orbit exclusion or a complete solution of D(C10^4).

## 1. Signed quotient and all projection witnesses

Notation and hypotheses are those of [signed rank](one-outlier-signed-rank-agent77.md) and [the earlier rank-two packing screen](rank-two-derivative-agent77.md). Put P=product L_y^m, D=(P/L_(y_t))L_d, d=z-y_t=-sum_g (2m_g+1)y_g, with m_t>=1. The full rank of P and d nonzero imply D L_(y_t)=P L_d nonzero. Let H be the radical of D, of dimension two, h_g the image of y_g in W=V/H, delta the image of d. Then h_t!=0, and the active majority labels (m_g>0) span V: P nonzero would otherwise have degree 13 in a subspace of socle degree at most 12. In particular their projections span W.

The exact centered signed polynomial is B(v,v,v)+ell(v), for symmetric trilinear B on W, with
ell=sum_g (m_g-[g=t]) B(h_g,h_g,-)+4B(delta,delta,-).
It vanishes at half-signed sums of the twelve labels after negating the marked label. The 116 minimum triple character classes yield homogeneous polar equations. Singleton terms give B(h_g^3)+b(h_g)=0 with b=sum_j B(h_j,h_j,-)+ell/2. Fourth-power capacities and the A56 no-seven-plane/no-ten-hyperplane theorems impose the earlier projected bounds.

Unlike the earlier existence screen, the new [projection generator](../sims/ranktwo-projected77.cpp) retains **every** normalized centered tuple. There are four GL2-times-scalar rank-two binary cubic types, as verified in derivative_input77.py. Sort the three unmarked projective entries in row A; choose B as the lexicographically least translated row among B and C, which ensures B translation-minimal and B<=C. This is permitted by the mark stabilizer. The expanded multiplicity list contains all 48 stabilizer images. Fix the nonzero signed marked scalar to 1 by common scaling (the homogeneous tensor may be scaled). For each projective pattern enumerate scalar logs modulo 4 using unit pivots on the two-term class equations, enumerate all free logs, enforce the remaining rows and three-term equations, solve for b from two independent signed labels, and literally check all 256 signed sums. The output restores the marked sign.

| Binary cubic | Projective patterns | Scalar trials | Centered tuples | Covariance-compatible records |
|---|---:|---:|---:|---:|
| repeated root | 3145 | 828160 | 24928 | 1504728 |
| split distinct | 4890 | 1326144 | 8160 | 172068 |
| linear times irreducible quadratic | 3326 | 2415872 | 7936 | 152066 |
| irreducible | 3831 | 1015296 | 576 | 11520 |
| Total | 15192 | 5585472 | 41600 | 1840382 |

The [compatibility pass](../sims/ranktwo-compat77.cpp) checks every one of the 41600 tuples against all 7248 stabilizer-expanded multiplicity strings from the frozen 220-orbit input. It applies the individual fourth-power bounds, projected plane/hyperplane bounds, exact delta and ell, and the additional derivative hyperplane bound when B is nonzero on the corresponding line. There is no early skip after finding a witness for an orbit.

## 2. New full-profile and leading-degree filters

The [full-profile census](../sims/ranktwo-fullprofiles77.py) extends the punctured argument to all 38 actual positions, including exceptional-label membership. For a profile e=(e_g) of integers summing to 3, degree-16 selections have total type counts m_g+e_g. They are minimum representatives of their binary character precisely when 2 sum_(g in w)e_g<=|w| for all sixteen rowwords w. As in A9/A77, the three row sums lie in [-1,5], each low-bit Walsh contrast in [-3,3] (average paired weight-six inequalities), so inverse Walsh gives e_g in [-2,3]. Enumerate these row possibilities and retain all sixteen inequalities: 30112 profiles, 5824 orbits of sizes 1..9. Equality flips replace e_g by 1-e_g on w. Distinct equality flips give distinct integral profiles because a fixed coordinate would require e_g=1/2.

For each feasible representative and exceptional inclusion epsilon in {0,1}, the other representative's epsilon becomes epsilon xor [t in w]. Let S be the type subset whose majority labels lie in a subspace U, and let j be 1 if z lies in U. The full degree-16 Fourier coefficient identity (A9, or the proof in punctured-profile-agent77.md with full kernel dimension 34 and two deltas) says the sum of top products over the equality orbit equals 3. Thus
  sum_(g in S)m_g + min_orbit (sum_(g in S)e'_g + epsilon'*(j-[t in S])) <= 4 dim(U).
Feasibility of the representative counts m_g+e_g-epsilon*[g=t] in the majority multiplicities is invariant under the equality flips. The bitset pass checks this inequality for H and the six preimage hyperplanes, using all feasible full profiles and both inclusion choices. It first checks the no-seven/no-ten capacity on the actual mixed pair list, whose weights differ by deleting one pure marked pair and adding 2y_t+d. [Source](../sims/ranktwo-fullcap77.cpp). Counts after mixed capacity and full profiles: 696898 remain after both.

**Leading-degree factorization lemma.** Let R(V)=F5[X_1,...,X_4]/(X_i^5) and U be a linear subspace. Choose a complement W' and use the induced bigrading R(U) tensor R(W'). In a nonzero product of linear factors, separate the factors in U (number a). Their product is nonzero; the component of U-degree a is their product tensor the product of the images of all other factors in R(V/U). Hence if the latter projected product is nonzero, the minimum U-degree is exactly a. This statement remains true for repeated factors, since it is simply the unique lowest component of their product. A linear change preserves the truncated ideal by characteristic five.

Apply it to D and H. Since D is annihilated by both independent H-linear forms, in adapted coordinates its H-degree is exactly 8 (both powers four). At most seven D factors lie in H, by the pure weight bound six and possible addition of d. Therefore the product of all nonzero projected D factors must vanish in R(W). The program computes this in the 25-dimensional truncated ring, no lifts required.

Apply it also to U=preimage of a quotient line spanned by v. Choose any independent u in W. If the number b of factors outside U is <=4, their one-variable quotient product is nonzero, so the minimum U-degree is 13-b. On the other hand the actual minimum U-degree of D is 12-j, where j is the largest of 0,1,2,3 with B(v^j,u^(3-j)) nonzero. This follows directly by pairing degree-13 monomials with the three complementary linear factors to obtain the top coefficient. Thus 13-b must equal 12-j, a stronger test than the previous one-sided capacity. [Exact source](../sims/ranktwo-factor77.cpp). After both leading-degree filters, 351158 records remain. These filters use no conjectured factorization or heuristic bound.

## 3. Exact radical lifts

The [canonicalizer](../sims/ranktwo-canonical77.py) acts on each projected majority tuple and multiplicities by all 48 mark stabilizers and GL2(W). For each binary permutation, choose the first independent pair of projected labels and send it to the standard basis; this determines a unique GL2 map and removes all quotient coordinate freedom. Take the lexicographically least tuple, and then the least multiplicity string among ties. This is an equivalence of the lift problem, independent of the tensor and delta (which is forced by the total); hence it can merge across binary cubic types. Exactly **26122** canonical cases result.

For every case, delete the exceptional position and search for a zero-sum-free majority sequence of length 37. Write y_i=(h_i,w_i), w_i in H=F5^2. The majority count is n_i=2m_i+1-[i=t]. Among active labels pick the first independent projected pair in decreasing count order. A shear of the kernel coordinates by a linear map of W sets both lifts to zero. The remaining active kernel lifts span H (since the active majority labels span V). Enumerate which is the first nonzero remaining lift and first subsequent independent lift, in the same fixed order. A GL2(H) map sets these to (1,0) and (0,1); all before the first are zero and all between lie on the first coordinate line. All other lifts are arbitrary. This exhausts every actual assignment modulo invertible maps; no random search.

The [lift program](../sims/ranktwo-lift77.cpp) uses an exact 400-by-25-bit subset-sum representation: for projected binary/odd sum q in F2^4 x W, S_q records all kernel sums of assigned positions (including the empty selection at q=0). To append n copies of (q_i,w), precisely the candidates with
  -r*w not in S_(-r*q_i), for each 1<=r<=n,
are allowed. For r=5, the test is absence of kernel zero in that bucket, independent of w. For other r, a scalar permutation of its mask gives all forbidden lifts. Then update S'_q=union_(r=0..n)(S_(q-r*q_i)+r*w) and intersect the exact remaining domains; choose minimum remaining domain. This is sound and complete by induction: any new zero sum would use r>=1 copies of the appended type. All table arithmetic is mod 5 and binary XOR. It also removes zero actual labels, opposite actual singleton labels (odd affine cubic equation), and distinct proportional singleton labels in the same row (the two same-row good triple equations with the same other two labels force proportionality scalar 1). These conditions are justified by the actual mixed compression, not the signed projection. No packing, timeout or heuristic pruning occurs in the final exhaustive lift search.

All 26122 canonical cases terminated with no solutions:
- 211267 normalized kernel basis cases
- 8522777 DFS nodes
- 95436316 tested lift labels
- 87124806 domain-empty rejections
- 0 complete majority assignments.

The local execution first finished a 2648-case subset surviving an optional packing screen, then the disjoint complement of 23474 cases. The final union was independently checked as exactly the 26122 canonical (projection,multiplicity) keys of the full algebraic pipeline; the optional packing program is not a dependency of the theorem or replay. Every DONE record had complete=0; no timed-out or unfinished case was counted. Since a minimal original sequence would leave a zero-sum-free 37-position majority subsequence, this excludes rank two for the frozen remaining 220 multiplicity orbits.

## 4. Replay and scope

In sims/:
    python3 marked_general77.py
    python3 ranktwo-residual77.py
    python3 ranktwo-fullprofiles77.py
    for p in projected compat fullcap factor lift; do g++ -O3 -std=c++17 ranktwo-$p"77.cpp" -o ranktwo-$p; done
    ./ranktwo-projected
    ./ranktwo-compat
    ./ranktwo-fullcap
    ./ranktwo-factor
    python3 ranktwo-canonical77.py factor_pass.txt > lifts_all.txt
    ./ranktwo-lift lifts_all.txt 0 26122 > ranktwo-lift.log

For parallel replay split the final index range into disjoint intervals. Assert each ID 0..26121 occurs in exactly one DONE record and every complete count is zero. Intermediate SHA256 (exact bytes):
- current_profiles.txt f1f14867163222e6c5c9b2cff2b6a29da8559799dd2cfcaa6ff0163cb0ae4d68
- current_expanded.txt 75f8e0e39841c64e6f7b5b6409005b36fc6aa89f69a569be4be638d8ebb0529f
- projections.txt ff5d53daf723c4ff3c35c505d2272c8b41d14c848b23aa9651d41248a6287342
- compatible.txt f4ac231329acfe35b343372b691972081d1fcd9cdcae03a6fe83ebf5fabf5f27
- full_profiles.txt 87d5ce22b05b8976405f3fafc95febeeef7bdb7d28c06f4c452aa81312a1de7d
- capacity_pass.txt 00837d550976138f4105ae42e72d284f73a8c9f426e26dd9fc9dbf94a15bc952
- factor_pass.txt 81bb9cf40ecb2a63b5814f13a4bc698599045e74a39df450002c325bc63cede1
- lifts_all.txt e82cd27c5556208e85856b2dd7042e03ef8d59ff0de723d7c0e93b5d8cfcacd7

Frozen residual ranges are exactly the [previous marked handoff](marked-handoff-agent77.md); the result adds no fully excluded multiplicity orbit beyond that handoff, since rank 3/4 remain. All enumerations use finite integer arithmetic and have been executed locally. This is an author-level computer-assisted conditional theorem, not an end-to-end Lean formalization; independent review requested. No change to the original solved-problem count.
