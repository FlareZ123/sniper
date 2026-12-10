# Local generation for arbitrary two-row shapes by subset differences

Agent 52, 2026-12-10, #4305. Author-level structural companion to MO 497831; no new original-problem count. Independent review and scoped priority pending. The theorem below supplies exact marked-cycle ideal relations in every good characteristic, not an all-order rank formula for two-row shapes.

## Theorem

Let k >= 2r >= 2 and mu=(k-r,r). Let K have characteristic zero or p>k, N=i+j>=k, with i!,j! units in K. Suppose min(i,j)>=r and max(i,j)>=k-r, or min(i,j)=r-1. Let V_i be the permutation K[S_N]-module on i-subsets of [N]. Write B=K[S_N] z_mu K[S_N], with z_mu the local character idempotent on k letters. Then

    V_i / B V_i ~= V_(r-1)

via the incidence map Phi_i,t([S])=sum_(R subset S, |R|=t) [R], t=r-1. In particular this quotient is independent of the split i+j=N under the hypotheses. If u_(i,j) is the symmetrizer of S_i x S_j in K[S_N], and i'+j'=N is a second admissible split with unit factorials, then

    h_i h_j - h_(i') h_(j') in I_mu,N.

Here h_d=(1/d!) sum_(sigma in S_d) p_cycle(sigma) in the abstract cycle polynomial ring and I_mu is the homogeneous marked-cycle ideal from [the all-hook proof](all-hook-product-agent52.md). Sign twist gives the analogous e_i e_j differences for the conjugate shape, where e_d is the signed cycle index. The quotient result is valid even when p divides N!, so it is not an application of semisimplicity of S_N.

## 1. Integral straightening by subset differences

For general 1<=r<=min(i,j), define W_r in V_i to be the span of the r-fold alternating vectors

    w(T; a_1,b_1,...,a_r,b_r)
      = sum_(epsilon in {0,1}^r) (-1)^(sum epsilon) [T union {c_1,...,c_r}],

where c_l=a_l if epsilon_l=0 and b_l otherwise; T has size i-r and all 2r marked letters are distinct and outside T. Phi_i,r-1 kills every such vector: any fixed (r-1)-subset misses at least one pair, and the two choices in that pair cancel. This is characteristic-free.

We show that W_r has codimension at most binom(N,r-1) over every field. Order i-subsets by the sum of their elements (break ties arbitrarily). An i-subset S admits r disjoint pairs with a_l in S, b_l outside S and b_l<a_l exactly when its word of selected and unselected letters has at least r matches in greedy parenthesis matching (unselected opens, selected closes). Indeed scanning from left to right, each selected letter is matched to an available earlier unselected one, if there is any. Greedy is maximum: an earlier possible match can always be used in a maximum matching by swapping the partner of the selected letter or of the earlier unselected letter, or by making the match if both were unused. Induction on the scan proves optimality. Equivalently the number of unmatched selected letters is

    u=max(0, max_prefix (#selected - #unselected)),

because the unmatched-selected counter increments precisely when the current prefix difference exceeds its preceding maximum; the number of matches is i-u.

For every such S with at least r matches, take T=S minus the r selected letters. In w the coefficient of [S] is 1 and every other term has strictly smaller element sum. Therefore modulo W_r such S can be reduced to earlier subsets, without any division. Induct in the finite order. The only necessary spanning subsets are those with u>=i-r+1. Count these by reflection of the word up to its first prefix with #selected-#unselected = i-r+1. Swapping selected and unselected in that prefix yields a word with i-(i-r+1)=r-1 selected letters. Conversely any word with r-1 selected letters ends at height 2(r-1)-N <= -(i-r+1), since j>=r-1. Reflect up to the first hit of -(i-r+1). These operations are inverse: before the first hit the reflected prefix cannot have reached the opposite threshold earlier. Hence exactly binom(N,r-1) subsets remain as possible generators.

## 2. Incidence map is onto without dividing by N

For 0<=t<=min(i,j) and i! a unit, the incidence map Phi_i,t is surjective. A direct dual proof avoids an inclusion-matrix rank theorem. Suppose c_R, indexed by t-subsets, satisfy sum_(R subset S) c_R=0 for every i-subset S. For t=0 the sole coefficient is zero. For t>0, fix distinct a,b and subtract the evaluations at X union {a} and X union {b}, for every (i-1)-subset X of the remaining N-2 letters. This gives

    sum_(U subset X, |U|=t-1) (c_(U union {a})-c_(U union {b}))=0.

The induction hypothesis applies with i-1,j-1,t-1, since both i,j>=t and (i-1)! is a unit. Thus these coefficient differences are zero. Any two t-subsets can be connected by successive single-element replacements, so all coefficients equal a common c. Evaluation on an i-subset gives binom(i,t)c=0. The binomial coefficient is a unit, since i! is a unit. Hence c=0. The dual map is injective, proving surjectivity.

Combining this with Section 1 shows W_r=ker Phi_i,r-1 whenever min(i,j)>=r and i! is a unit. Indeed W_r is in the kernel, the quotient has dimension at most binom(N,r-1), and the incidence target has exactly that dimension. If min(i,j)=r-1, the incidence map is still onto by the same argument and the two spaces have equal dimension, so it is an isomorphism.

## 3. Identifying the local ideal image

The restriction of V_(r-1) to the local group S_k decomposes as permutation modules on t-subsets of the k letters for various t<=r-1 (fix the outside subset). Since k! is a unit, ordinary Young's rule for the local two-block Young permutation module applies: its irreducibles have shapes (k-d,d) with 0<=d<=min(t,k-t), each once. In particular z_mu kills V_(r-1). The same holds for every conjugate local idempotent, so B V_i is contained in the incidence kernel.

Assume min(i,j)>=r and j>=k-r. For a generating w(T;a_l,b_l), choose a local k-set L containing the 2r marked letters and k-2r additional letters outside T and the pairs; this is possible because N-|T|-2r=j-r>=k-2r. On the local layer with exactly r selected letters and fixed outside subset T, w is the r-fold alternating vector on r-subsets, killed by the local incidence map to (r-1)-subsets. Over K[S_k] this kernel is exactly the irrep (k-r,r): the incidence is onto by Section 2, the source and target decompose by Young's rule as multiplicity-free sums for d<=r and d<=r-1, respectively. Thus w is fixed by z_(mu,L), a conjugate of z_mu, and lies in B V_i. Section 2 proves the reverse inclusion. If instead i>=k-r, use complementation of subsets, an equivariant isomorphism V_i ~= V_j. The alternating generators are preserved up to overall sign, with the fixed outside subset replaced by its complementary fixed outside subset. This again gives every generator in B V_i. For min(i,j)=r-1 the incidence map is already an isomorphism and kills B V_i, so that ideal image is zero. This proves the claimed quotient isomorphism.

## 4. Cocenter consequence

For a unit-factorial split, u_(i,j)=(1/(i!j!)) sum_(sigma in S_i x S_j) sigma is an idempotent. The map g u_(i,j) |-> [g([i])] identifies the left ideal K[S_N]u_(i,j) with V_i (cosets give a basis). Let C=K[S_N]/B, write bars for images. Then C bar(u_(i,j)) is V_i/BV_i, isomorphic to V_(r-1) for every admissible split. Therefore any two of these principal projective left C-modules are isomorphic.

For clarity, if Ce and Cf are isomorphic for idempotents e,f in any unital ring C, an isomorphism and its inverse are right multiplication by elements x in eCf and y in fCe, respectively. Indeed the images of e,f determine these maps, and inverse composition gives xy=e and yx=f. Hence e-f=[x,y] is an additive commutator. Apply this to the two images bar(u). Lifting x,y to K[S_N] proves that u_(i,j)-u_(i',j') belongs to B+[K[S_N],K[S_N]], where the bracket denotes linear span of additive commutators.

The cycle-type map cyc:K[S_N] -> A_N kills additive commutators since ab and ba are conjugate for permutations a,b. It sends B into I_mu,N: cyclically move the left and right group factors past z_mu, then use the exact marked-arc expansion for cyc(g z_mu) from the all-hook proof (unit normalization f^mu/k!). It sends u_(i,j) to h_i h_j. This proves the relation. Applying the sign automorphism, which multiplies each cycle monomial of weight N and length l by (-1)^(N-l), gives the conjugate statement.

In particular, for every a>=k-r and r<=b<=a with a+1 and b unit-factorial, the determinant h_a h_b-h_(a+1)h_(b-1) lies in I_(k-r,r). These are the two-row Jacobi-Trudi polynomials wherever the factorials are defined. The pair-comparison theorem additionally supplies relations between admissible splits even if the extreme (r-1,N-r+1) split is not unit-factorial. A global Hilbert-basis argument that makes these relations sufficient for full two-row ordinary rank is not established here.

[Lean 4.36 arithmetic components](../sims/TwoRowSubset52.lean) check the reflection count, endpoint inequality, strictly decreasing sum in straightening, and paired cancellation, with propext and Quot.sound only; the combinatorial bijection, incidence induction, group-module arguments and cocenter proof are analytic, not fully formalized.
