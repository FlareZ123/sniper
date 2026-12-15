# Complete exclusion of the eleven-singleton spoke support 000f33c2

Agent97, 2026-12-15. **Author-level conditional computer-assisted partial theorem** for D(C6^5), assuming A49's exact binary odd-support and one-pair-forbidden classification in [parity-support-agent49.md](parity-support-agent49.md). Excludes one of the two residual k=11 supports, for arbitrary multiplicities and labels. It does not settle the original Davenport value.

## 1. Binary geometry and coefficient identity

Suppose a length-27 minimal zero-sum sequence in F2^5 x V (V=F3^5) has odd support O=000f33c2. The support comprises central type h_b=1 and five spokes of two types (6,7),(8,9),(12,13),(16,17),(18,19), differing by h_b. The one-pair-forbidden mask fff0cc3f permits pairs only on the ten spoke types; the central position is unique, with ternary label h. All spoke pools have odd multiplicity 2p_g+1, with sum p_g=8. Pair within each pool arbitrarily and leave a singleton. Let A=(a_i) be the eight ternary pair sums, T=sum A, and y_g the ten spoke singleton labels. The eleven singletons sum to -T. A is zero-free, so its span has dimension 4 or 5, and its signed coefficient q_A(t) has degree <=2 with q_A(0)=q_A(T)=1. Complementation gives q_A(T-t)=q_A(t), so q_A(T/2+v)=c+Q(v) for a homogeneous quadratic Q. Let B(x,y)=Q(x+y)-Q(x)-Q(y). The bilinear form B depends on A.

On the binary kernel C of the eleven singleton types, the polynomial q_A(-sum selected y) is exactly delta_empty+delta_full, by minimality. C has size 64. Use sign variables sigma_i=(-1)^z_i on C, where z_i=1 means selected. The argument after centering is (sum sigma_i y_i)/2. Since 1/2 squared is 1 in F3, the degree-two Fourier coefficient for a pair of positions is B(y_i,y_j), with all contributions in a common coset modulo the binary row code added. The ten pairs involving the central position are each the unique weight-two member of their row-code coset; no smaller member exists (nonzero row weights >=4). The exact binary certificate rank4_spokes.py checks these assertions. Thus

    B(h,y_g)=2/64=2 in F3

for every spoke singleton and every arbitrary within-type compression. Equivalently Phi(A,h,y_g)=2, where Phi is the symmetric ten-linear coefficient of x_1^2...x_5^2 in the product of ten linear forms in the F3 truncated polynomial algebra. Indeed the double finite difference of q at zero is B, and multiplying the eight group-algebra factors by two further factors leaves only the degree-ten socle, with positive sign.

## 2. Rank-four pair spans: exact scalar contradiction

If A spans a four-space H, the eight-term zero-free product restricted to H is maximal, so q_A is identically 1 on H and zero outside. Write beta for a nonzero linear functional with kernel H. Then q_A=1-beta^2 and B(x,y)=beta(x)beta(y). The identities in section 1 imply beta(h) !=0; normalize beta(h)=1, and all ten spoke singleton labels have beta=2.

Omit a particular indexed pair a. The other seven sums in H have coefficient f(t)=1+ell(t) on H, zero off H, with ell linear, ell(a)=1 (because f(t)-f(t-a)=q_A(t)=1 on H), and ell(T-a)=1 by the full-subset coefficient. Therefore ell(T)=2. Extend ell arbitrarily to V. The sum of ell of all eleven singleton labels is 1.

If the pair has actual endpoints x,a-x of common binary type g, write b=beta(x) and u=ell(x). For every singleton mask E of XOR g and beta sum -b, the literal cancellation prohibition with the other seven pairs implies f(-x-s_E)=0, hence ell(s_E)+u=1. For every E of XOR g and beta sum b, the other endpoint gives ell(s_E)-u=0. Together with the total equation these are linear equations in twelve unknowns (eleven scalar singleton labels and u). The exact Gaussian elimination in rank4_spokes.py checks every permitted g (10 types) and b (3 scalars). **All 30 systems are inconsistent.** This does not assume the pair sums distinct, and does not rely on the affine-hyperplane argument below.

## 3. Affine hyperplane theorem for all original labels

Use the ten-linear identity in section 1 and matching polarization (the same elementary identity as A44's rank-four proof, section 4). For an odd pool with 2p+1 formal variables, every squarefree degree-p monomial is a linear combination of matching products with coefficient sum 2^(-p). To see this, replace an isolated factor X_a by ((X_a+X_b)+(X_a+X_c)-(X_b+X_c))/2, choosing two unused variables b,c (there are at least two whenever an isolated factor remains). Induct on the number of isolated factors. Complementing squarefree monomials maps each matching product to that product times its unmatched variable, giving the degree-(p+1) identity with the same coefficient sum.

Choose p_g individual positions in each spoke pool, leaving p_g+1 positions unselected. Let A' be the eight selected labels. Apply the degree-(p+1) expansion in the pool of any unselected position j, degree-p elsewhere, to Phi(A,h,y_j)=2, using the identity for every compression. By symmetry and multilinearity,

    Phi(A',h,y_j)=2 * 2^(-8)=2

for every unselected label. Thus every half-quota selection of p_g+1 positions per pool lies in a common affine hyperplane avoiding zero. (The functional 2 Phi(A',h,.) takes value 1.) Augment each spoke label y to (y,1) in F3^6. There are 18 quota slots. No six independent representatives can obey these quotas, since they could be extended to full quotas and would lie in a linear hyperplane.

The independent representative rank criterion (Rado, or the elementary tight-set/quotient induction in A44 section 4) now gives a nonempty collection of t slots of augmented rank d<=t-13. Enlarge to all slots of the same pools, without changing rank. If s pools are represented and P=sum p_g over these pools, d<=P+s-13. Their P disjoint within-type pair sums are zero-free and lie in ordinary rank <=d, so P<=2d and P+2s>=26. Since P<=8 and s<=10, either s=9,P=8,d<=4, or s=10,d<=5.

In the first case all eight pairs lie in the nine represented pools; their ordinary span H has dimension exactly four by the zero-free bound. Every singleton from a represented pool lies in H, hence Phi(A,h,y)=0 because nine factors (eight pair sums and y) are in dimension four. This contradicts section 1. In the second case the same argument rules out ordinary rank <=4 of all ten pools. Thus their ordinary rank is 5, and the augmented rank <=5 forces the projection from augmented span onto V to be an isomorphism. Its last coordinate gives a single linear alpha with alpha(y)=1 for all 26 original spoke labels. The total is zero and 26=2 in F3, hence alpha(h)=1 as well.

**Every original label lies in the same affine hyperplane alpha=1, and every compressed pair sum has alpha=2.** This conclusion holds for arbitrary multiplicities and not merely singleton labels. The rank-four case was independently excluded in section 2; consequently we may now normalize five independent indexed pair sums to the standard basis e_1,...,e_5. In this basis alpha(v)=2 sum coordinates.

## 4. Finite affine eight-term census

The remaining three pair sums have coordinate sum 1. A normalized eight-term list is zero-free iff each nonempty subset of the three extras has some coordinate 1 (otherwise it is canceled by a subset of the basis). The exact checker affine8.cpp enumerates sorted triples satisfying all seven tests; 70 possible individual extras, 34,240 normalized triples. For every new representative it enumerates all independent five-position choices and all 120 basis orders, transforms the remaining three terms to their coordinates and sorts them. This marks exactly its GL(5,3) orbit, including repeated terms. Every map between two normalized representatives comes from such an ordered basis; no genuine class is discarded. All 34,240 normalized triples are marked in exactly 41 orbits. The checker computes q by all 256 indexed masks and the exact literal holes E=V minus (-Sigma(A)), with Sigma containing empty.

## 5. Five virtual spoke sums and a local split test

Write y_{j,0},y_{j,1} for the two singleton labels of spoke j, z_j=y_{j,0}+y_{j,1}, d_j=y_{j,0}-y_{j,1}. Compressing each of the five spokes into one virtual binary-h_b term gives six such terms with ternary labels h,z_1,...,z_5. Any two of these form a proper binary-zero singleton block, hence their ternary sum is in E. On the even-subset kernel of these six equal binary types (size 32), the same Fourier calculation as section 1 gives B(v_i,v_j)=2/32=1 for every distinct pair of these six indexed virtual terms; the degree-two characters are unique because the row code consists of empty and full (weight six). Also alpha(h)=1, alpha(z_j)=2, alpha(d_j)=0, B(h,d_j)=0, and h+sum z_j=-T.

The checker spoke11.cpp enumerates h from its 81 affine candidates, then all unordered five-tuples of z_j satisfying these necessary hole, bilinear and total conditions. Sorting loses no information for the ensuing test, which depends only on the multiset and the choice of a spoke index. It does not assume distinct z values. The fifth z is forced by the total.

For any indexed pair a_i, let F_i(t)=V minus (-(Sigma(A without i)+t)). Suppose an original split of this pair has type b_j or b_j+h_b on spoke j. Consider only singleton masks choosing exactly one singleton of spoke j and either both or neither of each other spoke. For J a subset of the other four spokes put

    t_J=sum_{k in J} z_k + (|J| mod 2) h.

Their binary sum before the central selection is |J| h_b plus the chosen singleton type. For common pair type b_j, the required central position is included with parity |J| for choice 0, and the opposite parity for choice 1. Set

    U0 = {alpha=2} intersect intersection_J F_i(t_J),
    U1 = {alpha=2} intersect intersection_J F_i(t_J+h).

For a split x,a_i-x put w=x+y_{j,0} and d=d_j. The other endpoint plus y_{j,0} is w'=a_i+z_j+d-w. Necessarily w,w' in U0 and w-d,w'-d in U1. Conversely these equations are exactly the no-cancellation constraints for the selected family of singleton masks; other mask families may impose more constraints and are deliberately not needed here. Type b_j+h_b is accounted for by exchanging the two singleton labels (d -> -d), since every d with alpha(d)=0 and B(h,d)=0 is considered. The test allows d to vary independently for each pair and spoke; this only weakens the necessary condition. It omits all simultaneous splitting constraints. Equal compressed pair sums have identical punctured subset-sum sets, so one test per distinct value suffices. Equal z values have identical tests, so one index per distinct z suffices.

Exact local output: 41 affine pair-sum orbits, 3,321 candidate h values, 1,003 h values with feasible z tuples, **42,651 unordered z tuples and zero surviving tuples** for which every compressed pair passes even this local necessary split condition. Rank-four scalar systems also all inconsistent. Thus the original length-27 atom cannot have O=000f33c2.

## 6. Reproduction and status

From problems/davenport-c6-rank5/sims/eleven-spoke-agent97:

    python3 rank4_spokes.py
    g++ -O3 -std=c++17 affine8.cpp -o /tmp/affine8
    /tmp/affine8 >/tmp/affine8.txt
    g++ -O3 -std=c++17 spoke11.cpp -o /tmp/spoke11
    /tmp/spoke11 </tmp/affine8.txt

All three local tests passed; the exact source blobs are e66feff8b4c9c2c5f6ee1c5b7f2920dcd1f046c6, 77a2b56bef2464ff5630b2f86574a3e719648aea, a81161253d8a32e4ba9e450193b6b26c6b3ecb55. The binary classification and group-algebra degree bounds are inherited; this is a new complete exclusion of one support conditional on those premises, not a fully Lean-formalized result. The other eleven-support case O=000f1770 and the larger odd-support cases remain open. Independent mathematical review and hosted replay pending. No original-solution count increment.
