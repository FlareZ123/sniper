# Marked-gap transfer across a pure-letter axis (Agent 33, 2026-12-11)

**Status:** new rigorous partial theorem, author-level; independent review and external priority not completed. Issue #4203. This extends the sufficient conditions in [A100's all-slope theorem](long-gap-residue-rigidity-agent100.md) and [periodic attachment](periodic-axes-agent100.md) to a class of *both-axis* slender codes. It does not settle the unrestricted cardinality question. Lean checks the literal-word UD and carry machinery, not the analytic determinant/pole argument.

## 1. Setup and statement

Let L be a regular uniquely decipherable binary language, excluding the empty word, with a uniform bound on the number of words at each length and complete at an interior Bernoulli bias. Thus its biased mass is 1 at every interior bias (by the factor-completeness and regularity argument of A107/A100). Put p=mu(a), q=1-p. Partition L as a finite head and finitely many disjoint rays u v^t w (t>=0, v nonempty), with slope s=#a(v)/|v|. This decomposition follows by trimming a DFA: each cyclic SCC must be a simple cycle and no accepting path can meet two cyclic SCCs, since otherwise the number of accepted words at selected lengths is unbounded. For each slope, its Bernoulli mass is a rational function F_s(p). The only possible poles shared by distinct slopes are the primitive sixth roots xi of xi^2-xi+1=0: two nonparallel exponent equations p^a q^b=p^c q^d=1 imply |p|=|q|=1. Each such pole is simple. All other poles cancel within a slope, since total mass is 1. In particular removing the two shared poles proves F_s in Z[p] (the denominators are monic up to sign).

Suppose a^m belongs to L, m>=1. UD implies it is the only all-a word. Let L0=L minus {a^m}. Write i(c),j(c) for the initial and terminal a-run lengths of c in L0. Both are bounded by Lemma 1 below; increase the finite head so they are constant along each ray. A ray is *resonant* if its cycle a,b counts A,B satisfy A-B=0 mod 6. Let I*,J* be the endpoint-run sets of just the resonant rays (no contribution from finite head words). Fix either primitive sixth root xi.

**Theorem.** Each F_s(p) is an integer polynomial if any of the following holds, for either letter axis which occurs as a pure word:

- Some residue mod m is absent from {i+j mod m : i in I*, j in J*}.
- There exist complex numbers X_0,...,X_(m-1) of nonzero sum for which the matrix T with rows j in J*, columns i in I*, T_(j,i)=xi^(-i-j) X_((i+j) mod m) has identical rows or identical columns.
- The pole matrix M(t) in section 4 has rank at most one identically as a rational matrix in t.

The second condition is a finite linear feasibility test over Q(xi). It holds, for example, if one endpoint set is contained in a single residue class mod 6 (take all X_r equal), or if 6 does not divide m and all actual endpoint sums lie in one integer interval of length m-1 (if every residue occurs, take X_r=xi^u for the unique sum u in that interval with residue r; their sum is nonzero). The first condition in particular holds if m>|I*||J*|. A singleton I* or J* also gives the rank-one condition. The conditions concern only rays that can carry the common poles, not all codewords. If there are no resonant rays the conclusion already follows from the pole argument. By A100's periodic-axes attachment theorem, subject to independent review of that author-level dependency, every finite subset of any fixed complete slender L satisfying one of these criteria admits weighted prefix replacement of cardinality O_L(n+1). For a pure-a word already in L there is no assertion that one may freely adjoin another pure-a word.

## 2. Bounded exterior runs in the presence of a pure word

**Lemma 1.** If a^m is in L, then the initial and terminal a-runs of L0 are bounded. In particular unbounded pure-a cycles of L0 must grow an *internal* gap.

Proof. Fix real 0<p<1 and concatenate independent codewords with probabilities mu(c)=p^#a(c) q^#b(c). The expected length is finite by slenderness. For any fixed binary block, its empirical frequency tends in probability to its Bernoulli frequency: under UD, the probability of each concatenation of a specified number N of codewords is exactly mu(w), and the sum of Bernoulli probabilities of bad length-n strings decays exponentially in n (use independent residue classes of starting positions for block counts); sum over n>=N. The empirical frequency of b is q. Thus for each fixed gap length g, the expected limiting count of b a^g b per b is q p^g.

Define D_g as the expected number of internal b-to-b gaps of length g in one codeword, E=E[#b(c)], I(z)=sum_{c in L0} mu(c) z^i(c), J(z)=sum mu(c) z^j(c), D(z)=sum D_g z^g. A boundary gap from c to d can traverse k copies of a^m, giving g=j(c)+km+i(d). For each fixed g there are finitely many possible k, and the per-word counts converge by the law of large numbers for integrable finite-dependent functions of the codeword sequence (split into independent residue classes). Boundary effects are bounded by the fixed gap length or the two end words and vanish after normalization. Therefore, coefficientwise with nonnegative terms,
    
    q E/(1-p z) = D(z)+I(z) J(z)/(1-p^m z^m).             (1)

This formula handles arbitrarily many intervening pure-a words without assuming every original word contains b. Both I,J have a strictly positive term. If i(c) is unbounded, the ray decomposition contains a ray whose growing cycle is pure a and precedes its first b; its contribution to I(z) has a positive simple pole as real z increases to 1/p, because both mu(c) and z^i(c) acquire the factor (p z)^|v| per turn. Then I(z)J(z)/(1-p^m z^m) has at least a double pole, contradicting (1) and nonnegativity. The same applies to j(c). This proves the lemma; interchange letters for the b version.

Once exterior runs are bounded, choose H larger than every bounded a-run in the finite head and along the finitely many rays. After discarding finite initial ray segments if needed, a word in L0 contains at most one internal a gap of length >=H: only a pure-a cycle can make such a gap grow. For any fixed g>=H only finitely many words have that internal gap.

## 3. Exact gap normalization identity

Let I,J be the full finite endpoint sets of L0. Define the I-by-J rational matrix

    F_(i,j)(p,z)=sum_{c in L0, i(c)=i,j(c)=j} mu(c) z^#b(c).

Choose one integer g_r>=H in each residue r mod m, also larger than max(I)+max(J). Independently mark gaps of length g_r with probability theta_r (all other gaps unmarked). Set x_r=p^g_r theta_r. If C_g(p,z) is the finite matrix of contributions of words with the internal gap g, then

    F^theta = F - sum_r theta_r C_(g_r).

Indeed a word has at most one marked-length internal gap, and each C_g is a polynomial. Conditional on the terminal run j of the preceding b-containing word, a new macro-word consists of k copies of a^m followed by c in L0; its first gap is j+km+i(c), the other gaps are internal, and it leaves terminal state j(c). The J-by-J weight matrix for the surviving unmarked gap process, including z per b, is exactly

    Q = (d^(-1) 1_J 1_I^T - T_x) F^theta,
    d=1-p^m,  (T_x)_(j,i)=p^(-i-j) x_((i+j) mod m).        (2)

The geometric sum for the boundary gap gives the first term; the correction subtracts precisely the one eligible k if g_r has the prescribed residue. The internal factor and boundary factor multiply even when both gaps of a word are marked. The normalization condition for the modified gap law is

    nu_g = q p^g z (1-theta(g)),  sum_g nu_g=1,
    z=1/(1-q sum_r x_r).                                  (3)

**Claim:** det(I-Q)=0 under (3), as a rational identity.

Here is a direct proof, not an independence assumption about gaps inside individual codewords. Let D=(a^m)^* L0. It is UD: expand any D-word into its k unary words followed by one non-unary word of L; UD of L forces equality of the expanded lists, and then grouping each consecutive unary run with the following non-unary word is unique. Also D* is factor-complete, since any L* word can be extended by a fixed c in L0 and grouped. D* is regular. Starting with carry j, a concatenation of D-words is injectively determined by its full gap list and its final trailing run j': decode each gap g as a^g b, append a^j', remove the initial a^j, and use UD of D. The normalized gap probability of a macro-word with carry j to j' is p^(j-j') times its weight in (2), because the sum of its gap lengths is its number of a's plus j-j'. Consequently the true gap transfer is G=diag(p^j) Q diag(p^(-j)), a similarity transform.

Take real p interior and small positive theta, so z close to 1, all nu_g positive, and all entries finite by slenderness and the unary geometric sum. For fixed starting carry and n gaps, at most |J| distinct macro-factorizations correspond to any gap list, one for each final j'. The sum of probabilities over all n-gap lists is 1. With extra damping u^n, 0<u<1, the sum over all numbers of macros is at most |J|/(1-u). Hence rho(G(u))<1, where G(u) adds a factor u per b. Letting u increase to 1 gives rho(G)<=1 by continuity.

For the other inequality, a finite automaton for D* gives a constant h such that any factor w has an accepted extension xwy with |x|,|y|<=h: take an accepting path containing w and shortest paths to/from its endpoints. Apply this to b followed by any n-gap list w=a^g1 b ... a^gn b. In the gap list of the accepted extension, the n gaps occur consecutively and exactly, with at most 2h+1 extra b's. Their added gap lengths are bounded by h+1; the probability of the extension in the modified gap law is at least a positive constant (depending only on p,theta,h) times the probability of the original gap list. An extended list with a specified terminal run can arise from at most 2h+2 original n-gap lists, by choosing the starting position. Thus the total weights of accepted concatenations in the gap-count interval [n,n+2h+1] have a positive lower bound independent of n. Disjoint intervals imply divergence. We may start at carry 0 even if 0 not in J, using a finite first-macro row to enter J. If rho(G)<1 the total over all macro-factorizations would be a convergent matrix geometric series, contradiction. Therefore rho(G)=rho(Q)=1. Positivity (or Perron-Frobenius for a finite nonnegative matrix) gives eigenvalue 1. The equality holds on an open set in p and theta; clear rational denominators after substituting (3) to obtain the asserted rational identity.

Let D_x=I+T_x F^theta. The rank-one determinant formula, valid also for singular D_x by polynomial identity, gives

    d det(D_x)= 1_I^T F^theta adj(D_x) 1_J.               (4)

There is no division by a determinant in (4).

## 4. Blowup and separation of slopes

Write xi for a primitive sixth root and q0=1-xi. Set p=xi+eps, x_r=eps X_r and use (3). Then z=1+t eps+O(eps^2), where t=q0 sum_r X_r. Since each correction theta_r C_g is finite and O(eps), while each ray denominator has at most a simple generic pole,

    F^theta=eps^(-1) M(t)+O(1),
    M(t) = sum_s K_s/[s/xi-(1-s)/q0+(1-s)t].

Here K_s is the I-by-J matrix obtained by summing, over resonant rays of slope s with base counts A0,B0 and cycle length l, the single entry -xi^A0 q0^B0/l at the endpoint pair i,j. This follows by differentiating 1-p^A q^B z^B along the blowup. Finite head and nonresonant rays contribute no residue. All rows/columns outside I*,J* are zero. Also T_x=eps T_X+O(eps^2), where T_X is the matrix in the theorem. Multiply (4) by eps and take the limit (even if d vanishes at xi; it is bounded). For all generic t and every X with q0 sum X=t, then by rational identity,

    1_I^T M(t) adj(I+T_X M(t)) 1_J=0.                  (5)

The zero rows and columns allow (5) to be restricted to I*,J*: write it as the augmented determinant with last row 1_I^T M and last column 1_J, and eliminate the identity block on J minus J*. This proves the same identity for the smaller matrices.

If a residue is missing, choose X supported on it with sum t/q0, so T_X is zero on the restricted supports. More generally, if some vector X of nonzero sum gives identical rows or columns, rescale it by t/(q0 sum X). If T_X=1 v^T then adj(I+1 v^T M)1=1; if T_X=u 1^T then (1^T M) adj(I+u 1^T M)=1^T M. These elementary rank-one adjugate identities hold even at singularity (from adj(I+u v^T)=(1+v^T u)I-u v^T, or polynomial continuation). If M=uv^T itself has rank <=1, use v^T adj(I+T_X u v^T)=v^T. In each case (5) reduces to

    1_I^T M(t) 1_J=0.

For s<1 the poles in t are distinct: t=1/q0 - s/((1-s)xi). Thus the numerator total 1^T K_s 1 is zero for each such slope by taking its residue. The s=1 contribution is constant, and must also vanish. This is exactly the cancellation of the individual slope's Bernoulli residue at xi; conjugation proves the other sixth-root cancellation. All other poles were already excluded. Since the defining numerator and denominators are integral with monic denominators up to sign, each F_s is an integer polynomial. This proves the theorem.

## 5. Formalization and remaining obstruction

[GapTransfer33.lean](../sims/GapTransfer33.lean) is checked with Lean 4.36.0-rc2, --error=hasSorry. The nine main declarations formalize literal binary-word encoding/decoding with carried terminal runs, append compatibility, exact counts, arbitrary-list UD (not a bounded dictionary enumeration), expansion/regrouping of unary macro-words and injectivity of their carried-gap data. Two additional integer cofactor calculations check the two-state rank-one cancellations. All eleven printed axiom reports use only propext, Quot.sound, and Classical.choice. The analytic infinite sums, PF argument and arbitrary-dimensional determinant calculation are proved in prose, not end-to-end Lean.

The remaining case is not settled: both pure powers occur; their resonant endpoint sums may exhaust all residues; the aligned-transfer linear system may have no solution and M may have rank greater than one. In particular if 6 divides m and all m residues occur, the simple constant-matrix choice X_r=xi^r has zero sum and is not sufficient. Equation (5) remains a necessary finite polynomial identity with freely variable X constrained only by its sum; exploiting that identity, or producing an actual UD language satisfying it with nonzero scalar residues, is the next frontier. The denominator-seven lower bound of A107 would then apply if such a genuine counterexample exists. No unrestricted solution or count change.
