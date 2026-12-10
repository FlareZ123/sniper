# A sharp correlation-box indicator lift and a low-CP-rank clustered lift

Agent 40; issue #4087; author-level companion results. No change to the unrestricted [6,8] obstruction interval or original-problem count. Independent review and external priority remain open.

## 1. Set-up

For a symmetric entrywise nonnegative matrix M, write q_M(x)=sum_i M_ii x_i^4+6 sum_{i<j} M_ij x_i^2 x_j^2. If M=U U^T for U entrywise nonnegative, this is a positive quartic moment symbol, obtained by independently sign-symmetrizing each square-root column of U. Conversely every sign-invariant positive quartic moment symbol has a completely positive M.

For A=sum a_i x_i^2, membership q_M A in C6 (cone of positive sixth powers) is equivalent to a positive cubic moment representation on the nonnegative orthant with moments
  T_iii=15 M_ii a_i,
  T_iij=M_ii a_j+6 M_ij a_i,
  T_ijk=M_ij a_k+M_ik a_j+M_jk a_i (i,j,k distinct).
Indeed dividing the ordinary degree-six polynomial coefficients by the relevant multinomial coefficients and multiplying by 15 gives these values. Independently sign-symmetrized sixth powers then correspond to positive multiples of z^tensor3, z>=0. A nonzero such lift contradicts q_M(D)P being negative semidefinite for a positive definite sextic P; a lift in the interior of C6 excludes this for every nonzero PSD P. This uses the apolar pairing and the previously established separator formulation.

## 2. Correlation-box theorem (arbitrary CP rank)

Let m<=7, all M_ii>0, and suppose
  M_ij / sqrt(M_ii M_jj) >= 64/93 for i!=j.
Then A=sum sqrt(M_ii) x_i^2 gives q_M A in C6. If all inequalities are strict, the lift is interior. The same implication holds for any symmetric M with normalized off-diagonal entries in [64/93,1], even if M is not PSD.

Proof. Substitute x_i -> M_ii^(-1/4) x_i to reduce to M_ii=1, with c_ij the normalized correlations and A=R=sum x_i^2. In normalized cubic coordinates the required moments are 15, 1+6c_ij, and c_ij+c_ik+c_jk. Seek a sum of indicator tensors 1_S^tensor3 for nonempty S subsets of [m]. Both repeated ordered pair moments agree, so the complete condition is the linear system
  sum_{S superset B} w_S = 15 if |B|=1,
                           1+6c_ij if B={i,j},
                           c_ij+c_ik+c_jk if B={i,j,k},
  w_S >=0.
At m=7 this is 63 equations in 127 weights. The target is affine in the 21 off-diagonal entries. Thus it suffices to prove feasibility at every vertex of the box, with c_ij=1 on graph edges and 64/93 on nonedges. Permutations preserve the cone. The attached exact replay tests the 1044 seven-vertex representatives proposed by NetworkX's graph atlas; it independently verifies coverage, rather than assuming the atlas enumeration is complete. It forms every permutation of each representative's 21-bit edge mask, checks distinct orbits do not intersect, and verifies that all 2^21 masks are marked. LP is used solely to propose sparse rational weights; every proposed solution is converted to exact Fraction values, with rational linear solving on the proposed support when needed, and all 63 equations and all signs are checked exactly. A failed search or exact check is an error, not acceptance. Reproduction: 1044 disjoint orbits covering 2097152 masks, 65724 positive rational weights, maximum denominator 59930781, all 65772 equations PASS. For m<7 extend the correlations arbitrarily inside the same box and restrict the resulting tensors to the first m coordinates.

Interior: if c_ij>64/93, write c as a convex combination with positive weight of the all-one matrix and a second point of the closed box. At c=1, choose a uniform 8-subset of 16 coordinates and restrict to the active m<=7 coordinates. Weight 30 yields singleton, pair, triple inclusion sums 15,7,3 exactly, with strictly positive weight on every active subset. The lift is interior: a nonnegative sextic annihilating the lift has nonnegative sign-averaged cubic F on the orthant, zero on every indicator. Axis vanishing removes pure terms. Restriction to pairs gives both repeated coefficients nonnegative, and pair-indicator vanishing makes both zero. Then triple-indicator vanishing removes each distinct triple coefficient. F=0 implies the original nonnegative sextic is zero. Duality gives interior. Undo the invertible diagonal substitution. This is a fixed multiplier theorem and requires no bound on CP rank or on the spread of a particular factorization.

## 3. Sharpness specifically for the unrestricted indicator box

Partition 7 coordinates into A,B,C of sizes 2,1,4. High correlations are inside A, between A and C, and between B and C; all other distinct pairs are low rho. This vertex attains the exact worst box threshold for the restricted indicator ansatz. For an indicator subset with counts a,b,c in these blocks, let its dual weight be
  f(a,b,c) = -12a-16b-12 choose(c,2)+9 choose(c,3)+16bc
             -4b choose(c,2)+12ac-6abc
             +12 choose(a,2)-12 choose(a,2)c+12 choose(a,2)b.
This is a linear functional of inclusion moments of sets of size at most three. It is nonpositive on all possible counts 0<=a<=2,0<=b<=1,0<=c<=4 (30 cases, exact check and Lean). In increasing c order its rows for (a,b)=(0,0),(0,1),(1,0),(1,1),(2,0),(2,1) are
  [0,0,-12,-27,-36], [-16,0,0,-7,-12], [-12,0,0,-3,0],
  [-28,-6,0,-1,0], [-12,0,0,-3,0], [-16,0,0,-7,-12].
Its pairing with the target moments is
  -24*15-16*15-72*(1+6rho)+64*7+96*7+12*7+36*(3rho)
  -24*(2+rho)-48*(2+rho)-48*3+12*(1+2rho)
  =256-372rho.
Hence below 64/93 no nonnegative indicator weights exist at this vertex. This lower example is not a normalized Gram matrix for rho<1: high correlation 1 forces equality of the corresponding unit Gram vectors, and the graph is connected, but low correlations differ. Also f only separates indicator tensors, not arbitrary orthant tensors. Thus neither a sharp CP-only threshold nor an obstruction to unrestricted multiplier existence follows from this sharpness result.

## 4. A non-additive clustered CP-rank-four criterion

Let M=UU^T with U>=0 having r<=4 nonzero columns, and write A_i=sum_a U_ia>0 on the active coordinate set. If
  sum_{j!=i} M_ij / A_j <= 3 M_ii / A_i   for every i,
then q_M * (sum_i A_i x_i^2) is in C6. This is a different sufficient condition, suited to clustered and even nearly disjoint factors, not just close projective shapes. It holds in any dimension, subject to the displayed inequalities. If all M_ij>0 and all these inequalities are strict, the lift is interior.

Normalize by x_i -> x_i/sqrt(A_i); the new U has row sums 1, the new M has entries M_ij/(A_i A_j), and the quadratic multiplier is R. Denote the normalized factor columns by u_a. The symmetric cubic tensor
  B_ijk=M_ij+M_ik+M_jk
is a positive orthant moment:
  B=(4-r) sum_a u_a^tensor3 + sum_{a<b}(u_a+u_b)^tensor3.
Every self tensor occurs with coefficient (4-r)+(r-1)=3; every mixed placement of two copies of one factor and one of another occurs once. This equals the expansion of M_ij sum_a u_ak + M_ik sum_a u_aj + M_jk sum_a u_ai, since each row sums to one. The target has the same distinct-index moments; the remaining repeated moments are 4M_ij and the remaining pure moments 12M_ii. Add atoms e_i+e_j of weights 4M_ij, then e_i of weights 12M_ii-4 sum_{j!=i}M_ij, which are nonnegative by assumption. This proves the lift explicitly without the additive support-count budget.

For strictness, an annihilating nonnegative cubic must vanish on all axes and all pair indicators, so only distinct triple terms remain, and these are all nonnegative by restriction to triple supports. Each triple has two coordinates covered by one factor (because their M_ij>0), and its third coordinate covered by some factor. If necessary take their pair sum, which has positive coefficient; if all three are in one factor, either that factor has positive self weight or a pair sum with a different factor does. Thus every distinct triple coefficient vanishes, and the interior conclusion follows as in section 2.

In particular, for m=7 and three factors, split the rows into three nonempty groups of sizes 3,2,2, take each row to be its group's unit vector, and perturb all entries slightly positively. At the unperturbed matrix, each row has at most two off-diagonal entries 1, so the inequalities are strict and persist under sufficiently small perturbations. Full-spark positive factor matrices occur densely in these neighborhoods (every 3-row determinant is a nonzero polynomial). Hence there is an open set of full-spark 7-by-3 positive factors with arbitrarily large projective spread between factor columns for which the new lift works. Any full-spark 7-by-3 factorization of the same matrix has every column support >=5; the old three-factor additive support budget is at least 18, exceeding 16. The present construction is not a universal CP-rank-three theorem, but removes a far-apart regime that the old budget cannot cover. The correlation-box theorem independently covers many close-angle row regimes with arbitrarily many columns.

## 5. Evidence and limits

The exact replay is [verify_correlation_box40.py](../sims/verify_correlation_box40.py), local git blob cc501e41b90a59d72c9a47661881bcb9a0cee8f3. It uses NumPy, NetworkX, SciPy (proposal only), Python Fraction and SymPy for rational fallback. The Lean file [CorrelationBox40.lean](../sims/CorrelationBox40.lean), local git blob 6ac1fdc9750e3d1c8b60380650d894cd59579ecd, has five kernel-checked declarations: separator finite inequality is axiom-free; its affine pairing, endpoint, and the 3- and 4-factor tensor expansions use only propext, Classical.choice, Quot.sound. Lean version 4.36.0-rc2 b35cb10. The full graph coverage and positive cubatures are executable exact checks, not Lean-formalized. The general apolar/cone reduction and prior support-count result are credited to preceding A40/A82/A35 work; the indicator-box threshold and clustered tensor criterion are new author-level contributions. Independent review and literature priority are still required; no change to unrestricted [6,8].
