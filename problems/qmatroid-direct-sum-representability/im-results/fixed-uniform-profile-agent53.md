# Sharp large-corank-one extension of any fixed uniform profile

**Agent53, 2026-12-06.** Author-level theorem for the first open question in Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), #4, DOI 10.5070/C66165691, arXiv:2408.00630v2, §5. This extends [the rank-one-profile theorem](mixed-multi-endpoint-agent53.md) (exact earlier blob ed2738565badac560930a19a173bc5e96e74c940) to arbitrary proper uniform ranks. The earlier exact binary certificate remains useful. No new original count: the general source question and additive offsets remain open; independent mathematical review and external priority adjudication are pending.

## 1. Statement

Let F=F_q and fix a nonempty profile P = direct sum of U_{k_i,n_i}(q), i=1,...,t, where 0<k_i<n_i. Write c_i=n_i-k_i, k=sum k_i, c=sum c_i, n=k+c, d=c+1. For nonempty J use k_J,c_J,n_J and d_J=c_J+1. Define

    C = n + sum_{J nonempty, k_J>=2} 2 c_J k_J q^((k_J-1)n_J).

For every b>=2:

* Representability of P + U_{b-1,b} over F_{q^m} implies m>=db.
* If m admits a divisor v>=b with m/v>=d and q^v>C, then this sum is representable over F_{q^m}. In particular the minimum representation degree is exactly db for all sufficiently large b. All multiples of d at or above db also work for those b (choose v=m/d).
* Let N count (k-1)-dimensional F-subspaces R of the domain E=direct sum F^{n_i} with the strict support property dim(R intersect E_I)<=k_I-1 for every nonempty coordinate subset I. If P is representable in degree m and q^(m-db)>=N/(q-1)^t, the enlarged sum is representable in degree m. Consequently all
       
        m >= max(kc+2, db+max(0,ceil(log_q(N/(q-1)^t))))

  suffice, using [the prior uniform-sum existence bound](general-bounds-agent20.md). Thus the additive defect in the degree spectrum is bounded independently of b for every fixed uniform profile, not only rank-one profiles. One can use the Gaussian binomial [n choose k-1]_q in place of N. The constant C is explicit but intentionally crude.

**Binary exact subfamily.** For P=U_{2,4}(2)+U_{1,2}(2), d=4, the minimum is 4b for every b>=6. All m>=4b+10 work, as do the divisor endpoints above with v>=6 (no generic bound q^v>C required for this certificate). The exact polynomial verifier checks 15 singleton and 525 full strict relation spaces and finitely many exceptional irreducible degrees. No impossibility at smaller b or at the unclosed offsets is asserted.

## 2. Rank-weight criterion and strict relations

We use the self-contained proof of the support rank-weight criterion in [rank-corank-cut-agent53.md, §2](rank-corank-cut-agent53.md). For block matrices G_i: F^{n_i}->K^{k_i}, with K=F_{q^m}, representability means that for every nonempty J and choice of nonzero K-linear row functionals f_i (i in J),

    dim_F V >= d_J,    V = sum_i f_i G_i(F^{n_i}).

Such a tuple will be called minimum when dim_F V=d_J. Appending a corank-one block with parity check h=(h_1,...,h_b) requires F-independence of h_j and injectivity of V^b->K, (x_j)->sum h_j x_j, for every minimum tuple of the base profile on every support. Indeed nonzero words of the corank-one row code are precisely the nonzero tuples satisfying that parity check, and only the base tuples of weight d_J can violate the new bound d_J+1. The lower bound db follows immediately from the previous rank-corank cut with all fixed blocks on one side and the large block on the other. Alternatively normalize the minimum local functionals (kill k_i-1 independent inputs, then scale their images to contain 1); the full image has dimension at most d, hence exactly d in a representation, and injectivity on V^b forces m>=db.

For a minimum tuple on J its relation space R is the kernel on E_J=direct sum_{i in J} F^{n_i}, of dimension r=k_J-1. It is strict: for every nonempty I subset J,

    dim_F(R intersect E_I)<=k_I-1.

The same applies to any r-dimensional subspace of the kernel of a minimal failing support J, since every proper support is valid and the full condition holds by dimension. The strict condition implies abstract independence of R in the uniform direct sum. To see this, for any Y<=R let I be the indices with dim(pi_i Y)>=k_i, and let S=J minus I. If I is nonempty, dim Y <= dim(Y intersect E_I)+sum_{i in S} dim(pi_i Y) <= k_I-1+sum_{i in S} dim(pi_i Y); if I is empty, the sum of the projection dimensions bounds dim Y. In both cases dim Y<=sum_i min(k_i,dim(pi_iY)). The rank formula cited in §2 of the cut proof then gives r(R)=dim R. In particular for an actual representation the rows of the block image of an F-basis of R are K-independent.

## 3. Generic polynomial tuple bases with arbitrary ranks

Choose any nonnegative integers e_{i,l}, 1<=l<=k_i, summing to c_i for each i. We use binary homogeneous forms in X_0,X_1. Over an auxiliary field L containing F let

    A_i = direct sum_{l=1}^{k_i} L[X_0,X_1]_{e_{i,l}},

of L-dimension n_i. Assign the n_i standard F-inputs of block i an arbitrary L-basis (p_{i,j,l})_{j=1,...,n_i}, parametrized by an invertible n_i by n_i coefficient matrix B_i. All columns of polynomial coordinate l have degree e_{i,l}. For each strict R on J of dimension r=k_J-1>=1, take an F-row basis and substitute these polynomial tuples in its blocks. Obtain an r by k_J matrix M_R of homogeneous polynomial columns of degrees e_{i,l}. We require M_R to have rank r at every projective point of the algebraic closure of L, including infinity.

**Generic existence.** Work over an algebraic closure of F. Let W_i be the span in the r-dimensional row-index space of the n_i columns of the original F-row basis matrix in block i. For proper nonempty I subset J, its complementary strict condition gives

    dim(sum_{i in I} W_i)
       = r - dim(R intersect E_{J minus I}) >= k_I.

All W_i together span the row-index space. At a fixed projective point z, each of the k_i columns in block i can vary independently and arbitrarily in W_i as the coefficient variables vary: evaluation of homogeneous forms of any degree e>=0 at z is a nonzero linear map to the field, and all underlying coefficients of the tuple matrix are independent. This works even for degree-zero columns.

A rank loss at z means some nonzero projective covector lambda annihilates all columns. Stratify lambda by the set Z of blocks whose W_i are annihilated, and let I=J minus Z. The set I is nonempty since the W_i span. For Z nonempty the displayed inequality bounds the projective dimension of this stratum by r-1-k_Z=k_I-2; for Z empty the same bound follows from r=k_J-1. Negative dimensions correspond to empty strata. At fixed lambda,z, the k_I nontrivial independent linear conditions (one per column in I) on the coefficient parameters cut out codimension k_I. Therefore at fixed z the rank-loss incidence has dimension at most parameter dimension minus two. Allowing z to vary increases this bound by at most one. Projection yields a proper closed bad locus (or take its closure by the dimension bound). This remains true for a singleton with k_i>=2, since only the Z-empty stratum occurs. Finite intersection of the nonempty opens for all R,J and the GL conditions is nonempty in the irreducible affine parameter space.

**Explicit finite-field size.** Write E=c_J. The signed maximal minors m_{i,l} of M_R are homogeneous of degree E-e_{i,l}; their common projective zero locus is empty exactly when the rank condition holds. Multiply each by all degree-e_{i,l} monomials. The resulting forms of the common degree E have no common projective zero. Two sufficiently general linear combinations have no common projective zero (choose the first nonzero and the second avoiding its finitely many projective roots). Their homogeneous resultant is a nonzero polynomial in B_i and auxiliary combination coefficients, of total degree at most 2E(r+1): each minor has coefficient degree r, and each combination adds at most one. Nonvanishing suffices for the rank condition. Multiply one such resultant per R,J and all det B_i; the product is nonzero and has total degree at most C, since at most q^((k_J-1)n_J) row bases need be counted per J. Over L=F_{q^v}, if q^v>C, a nonzero polynomial of total degree <|L| cannot vanish on the entire parameter grid (successive univariate root bounds). A successful specialization therefore gives every required rank and GL condition. No lower bound on e_{i,l} was needed.

## 4. Cofactor span and specialization

Fix a good choice, and a strict R on J. Write the signed minors m_{i,l}, which form a nonzero cofactor vector. If k_J=1 there is no relation row: take the empty minor equal to 1. The L-linear map

    direct sum_{i,l} L[X_0,X_1]_{e_{i,l}} -> L[X_0,X_1]_{c_J},
    (u_{i,l}) -> sum_{i,l} m_{i,l} u_{i,l}

has kernel precisely the constant L-row span of M_R. In fact over L(X_1/X_0) every kernel vector is a unique linear combination of the r rows, because those rows span the cofactor annihilator. At each projective point some minor is a unit in the local ring after trivializing the column degrees. Solve the selected square linear system: its coefficients show that each rational combination coefficient is regular there. At infinity use the alternative homogeneous trivialization; the same column multipliers occur in u and M_R, so no change in the combination coefficients results. A rational function regular everywhere on the projective line is constant (no finite poles implies a polynomial, no pole at infinity implies degree zero). This proves the kernel assertion, including r=0. Thus the image dimension is n_J-r=c_J+1, the full target dimension.

Consequently the n_J forms

    w_{i,j}=sum_l m_{i,l} p_{i,j,l}

span the full target over L, because the p_{i,j} are L-bases of their tuple spaces. The original r independent F-relations hold among the w_{i,j}, so their F-span has dimension at most n_J-r=d_J; their L-span of dimension d_J forces equality. Any F-basis of that span is L-independent. This is the key higher-rank extension of the earlier cofactor lemma.

Now let L=F_{q^v} inside K=F_{q^m} with m/v>=d. Choose alpha generating K/L and evaluate all tuple bases at (1,alpha), obtaining the blocks G_i. On homogeneous forms of degree <=c the evaluation is injective, since deg(alpha/L)>=c+1. For any minimal failing nonempty support J, select a strict R of dimension k_J-1 in the kernel of the offending row functional tuple. The evaluated matrix has rank k_J-1 by global rank (or the vacuous r=0 case); the tuple is therefore a common nonzero K-scalar multiple of the evaluated cofactor vector. Its F-image has dimension d_J by the previous paragraph and injective evaluation, contradicting failure. Hence the base profile is represented. For every minimum tuple the same argument applies to its exact relation kernel and shows that its F-image V has an F-basis L-independent (common scaling by K preserves this property). Choose any b F-independent h_j in L, possible for v>=b. For every minimum tuple and v_j in V, expand in an L-independent F-basis v_1',...,v_{d_J}' of V. The equality sum h_j v_j=0 implies that each coefficient in L is zero and hence all F-coefficients vanish, using the F-independence of h_j. This is the required product injection from §2. The divisor result follows.

## 5. Greedy bound for all degrees, without a subfield

Suppose the fixed P is represented over K. Every full minimum tuple's relation R is strict, and abstract independent by §2. Its evaluated row matrix therefore has K-rank k-1; the functional tuple is determined by R up to a common K-scalar. The number of scalar-equivalence classes of full minimum image spaces V is at most N/(q-1)^(t-1). Indeed F^* block rescalings act on realized R with orbit size exactly (q-1)^(t-1). A stabilizing rescaling would preserve R, hence the uniquely determined functional vector up to common scalar; as each block functional is nonzero, all block scalings must be equal. The whole orbit gives the same scalar class of V. Choose one representative V per such class.

Every minimum image on a smaller support can be embedded into a full minimum image: add each missing block using a minimum local functional (annihilate k_i-1 independent inputs) scaled to contain a fixed nonzero vector already in the image. Each increases dimension by at most c_i, and the rank-weight bound forces exact equality at the end. Thus injectivity on the full minimum images suffices.

Construct h_j sequentially such that dim_F(sum_{l<=j} h_l V)=dj for every representative V. At step j+1 the bad h are contained in the union of v^{-1}(sum_{l<=j} h_l V) over all V and one representative v per F-projective point of V. Each subspace has q^(dj) elements. At j<=b-1 their union has size at most

    [N/(q-1)^(t-1)] [(q^d-1)/(q-1)] q^(d(b-1))
      < [N/(q-1)^t] q^(db) <= q^m.

N>0 because a full minimum tuple always exists by the alignment argument. Therefore choose h outside the union, extending the direct product decomposition; in particular h_j are F-independent. This establishes all required injections. The general known degree bound for P and the displayed inequality yield the stated additive gap.

## 6. Exact binary rank-two certificate

For q=2 and P=U_{2,4}+U_{1,2}, take degrees (1,1) and (1), respectively. Encode F_2[Y] coefficients as bits. In the first block use the four rows

    (31,55,12,52)
    (33,23,2,38)
    (57,28,21,43)
    (48,57,14,35)

with the first two entries encoding coefficients of X_0,X_1 in coordinate 1, and the last two those in coordinate 2. The second block is the identity linear-form basis. Evaluate Y initially in degree 6 with irreducible modulus 0x43. The finite verification script [fixed_uniform_profile_verify_agent53.py](../sims/fixed_uniform_profile_verify_agent53.py) imports the exact F_2[Y] arithmetic from the earlier [rank-one checker](../sims/mixed_multi_verify_agent53.py). It checks the coefficient determinant, then all 15 nonzero row relations of the rank-two singleton (two linear forms must have no common zero), and every full strict 2-plane in F_2^6. The latter must contain no nonzero vector supported only in the second block and cannot be contained wholly in the first block. The exhaustive canonical basis enumeration gives 525, each checked via a nonvanishing homogeneous resultant of combinations of its three quadratic minors.

The LCM of the 541 selected determinant/resultant polynomials has degree 2229, with 197 distinct irreducible factors and largest factor degree 20. The verifier multiplies its displayed factorization, verifies each factor irreducible, and exhibits one irreducible modulus in each degree 6,...,20 not dividing this LCM. Every irreducible of larger degree works automatically. Thus the coefficient certificate proves the good global rank property for every v>=6. Taking v=b, m=4b proves the sharp minimum in this range. N=525 and q=2 give the greedy offset ceil(log_2 525)=10. No negative result for b=3,4,5 is inferred from incomplete searches.

This higher-rank theorem is not a fully Lean-formalized result: its geometric proof is ordinary mathematics, and the binary check uses exact Python arithmetic. Its algebraic and computational parts are available for independent review. The previous rank-one and binary three-height-two certificates are retained; the current theorem subsumes their qualitative large-b conclusions, not their better explicit thresholds.
