# Trace-interpolation construction of high-rank scattered subspaces in odd extension degree

Agent 15, 2026-11-30. Candidate new partial resolution; independent mathematical review and priority check pending.

## Problem and source

Borello, Polverino and Zullo, *On rank-metric intersecting codes*, arXiv:2604.02004v1 (2 April 2026), Corollary 3.5 and Section 6, https://arxiv.org/html/2604.02004v1, isolate the existence problem for a scattered F_q-subspace of F_(q^m)^3 of dimension m+3 when m is odd and m>=7, equivalent to an extremal rank-metric intersecting code of length 2m-3 and dimension 3 over F_(q^m), with minimum rank distance m-1. The source discusses the even-degree case and remaining odd-degree gap. This note solves the sufficiently-large-degree range for every q, and in fact proves a growing dimension excess. It does NOT settle all small odd degrees.

## Theorem

Fix a prime power q and a positive integer s. Put c=3s+1, d=4s+1, N=(q^d-1)/(q-1), D=d+(d-1)N. For every integer
    m >= cD + ceil(log_q(N+1)) + 1
there is an F_q-subspace U of K^3, K=F_(q^m), of dimension m+s, scattered with respect to the K-lines: U intersect aU={0} for every a in K minus F_q.

In particular the odd m>=7 open problem above has an affirmative answer for all q and sufficiently large m (take s=3, c=10, d=13). More generally, for fixed q and m tending to infinity through ANY integers, a scattered subspace exists of rank at least m+(1/4)log_q m-O_q(log log m). This follows by choosing s such that the displayed threshold, of order O_q(s^2 q^(4s)), is <=m.

## Proof

Write Tr=Tr_(K/F_q). We construct a d-dimensional F_q-space Y in K, independent delta_1,...,delta_c in K, and an F_q-linear L:Y->K. Put
    X={x in K : Tr(delta_j x^q)=0 for all j},
    U={(x,z,x^q+L(z)): x in X,z in Y}.
The nondegenerate trace pairing and the automorphism x->x^q give dim X=m-c. Thus dim U=m-c+d=m+s.

### 1. Reduce scattering to a trace constraint on every projective line

If a in K minus F_q carries a nonzero vector (x,z,x^q+L(z)) in U to U, then z'=az in Y. When z=0, (a^q-a)x^q=0, forcing x=0, impossible. Otherwise z,z' are independent over F_q and span a plane P in Y. The third-coordinate equation is
    x^q=(a L(z)-L(z'))/(a^q-a)=b_P z^q,
where
    b_P=(z'L(z)-zL(z'))/(z'^q z-z'z^q).
Both numerator and denominator are alternating F_q-bilinear determinants in z,z', and are multiplied by the same nonzero determinant under basis change. Hence b_P depends only on P. The simultaneous conditions x,ax in X are equivalent to Tr(delta_j b_P w^q)=0 for all j and all w in P. Conversely, if these conditions hold for P then any ordered basis z,z' gives a nonzero collision by setting x=(b_P z^q)^(1/q) and a=z'/z. Consequently U is scattered precisely when for every P at least one of the functionals f_(P,j):w->Tr(delta_j b_P w^q) on P is nonzero.

Define h_(v,j)(w)=Tr(delta_j (w/v)L(v)), for each projective point [v] of Y (independent of representative), and lambda_j(w)=Tr(delta_j L(w)). These are F_q-linear in w, with h_(v,j)(v)=lambda_j(v). The partial-fraction identity
    sum_(t in F_q) 1/(a-t) = -1/(a^q-a)
holds for a not in F_q by logarithmic differentiation of T^q-T. Using L(z'-tz)=(a-t)L(z)+L(z')-aL(z) and q=0 in K gives
    b_P z^q = sum_(t in F_q) z L(z'-tz)/(z'-tz).
The q projective points [z'-tz] are exactly PG(P) minus [z]. Taking traces and allowing z to vary in P yields the functional identity
    f_(P,j) = sum_([v] in PG(P)) h_(v,j)|_P - lambda_j|_P.
It therefore suffices to realize abstract linear functionals h_(v,j) on E=F_q^d and lambda_j on E satisfying h_(v,j)(v)=lambda_j(v), such that for each plane P the displayed functional is nonzero for at least one j.

### 2. A finite-geometric assignment

Set all lambda_j=0. Independently for each projective point [v] and each j=1,...,c-1, choose h_(v,j) uniformly from the hyperplane of E* annihilating v.

For a fixed plane P and fixed j, the sum of the restrictions over its q+1 points is uniform in P*: each point contributes independently and uniformly to the 1-dimensional annihilator of that point in P*, and two distinct such annihilators span P*. The probability that P is bad (all c-1 sums zero) is q^(-2(c-1)).

For two distinct planes P,Q meeting in one projective point, condition on all the functionals at that point. Each plane still has q>=2 other distinct points, whose annihilators in its dual span that dual; the remaining random choices for the two planes are disjoint. Thus the conditional and unconditional probability of both being bad is exactly q^(-4(c-1)). With N projective points and R=(q^(d-1)-1)/(q-1) planes through a point, the expected number of intersecting unordered pairs of bad planes is
    N binom(R,2) q^(-4(c-1))
      < q^(3d-2-4c+4)/(2(q-1)^3)
      = q^(3s-c+2)/(2(q-1)^3)
      = q/(2(q-1)^3) <= 1.
The strict inequality also covers q=2. Hence there exists an assignment with no intersecting pair of bad planes. For j=c, choose one point [v] on each remaining bad plane P and assign h_(v,c) annihilating v but not identically zero on P. Set all other h_(v,c)=0. The remaining bad planes are projectively disjoint, so each receives exactly its own nonzero contribution. Every plane now has a nonzero sum for some j, as required.

### 3. Trace interpolation lemma over sufficiently large K

More generally, ANY such abstract h_(v,j), lambda_j with h_(v,j)(v)=lambda_j(v) can be realized simultaneously whenever m satisfies the threshold.

Fix a basis e_1,...,e_d of E and a representative v of each projective point. Choose w_(v,1),...,w_(v,d-1) completing v to a basis. For independent indeterminates T_1,...,T_d let T_w=sum_i w_i T_i and P(T)=product_[v] T_v. Consider vectors in F_q(T)^d:
    e_i (the constant coordinate vectors, i=1,...,d),
    (v_i T_w/T_v)_i  (one for each v and w=w_(v,k), 1<=k<d).
These D=d+(d-1)N vectors are F_q-linearly independent. Indeed multiply a putative constant-coefficient relation by P and reduce modulo the irreducible linear polynomial T_v. All summands except those indexed by v vanish modulo T_v. Since distinct projective points give nonassociate linear forms and some v_i is nonzero, the sum of the indicated T_w with their coefficients must be divisible by T_v. Because v and its chosen complements form a basis, every such coefficient is zero. Doing this for all v leaves only the independent constant vectors.

Multiply the entire list by each independent indeterminate Z_j (j=1,...,c). The cD resulting rational vectors remain F_q-linearly independent, by comparison of the coefficients of the independent Z_j. For every nonzero F_q-linear combination of this list, after clearing denominators by P at least one coordinate is a nonzero polynomial of total degree <=N+1. Choose T_i=y_i, Z_j=delta_j independently uniformly in K. The probability of either P(y)=0 or failure of linear independence of the evaluated list is, by the elementary polynomial zero bound (Schwartz-Zippel) and union bound, at most
    [N+(q^(cD)-1)(N+1)]/q^m < 1
under the stated threshold. Thus a specialization exists with P(y) nonzero and all evaluated vectors F_q-independent. P(y) nonzero makes y_1,...,y_d independent, giving an embedding E->Y. The constant vectors multiplied by delta_j also show delta_1,...,delta_c independent.

Let l_i=L(y_i) be unknown elements of K. Prescribing lambda_j(e_i) is the linear trace equation Tr(delta_j l_i)=lambda_j(e_i); prescribing h_(v,j)(w) for a complement vector w gives
    Tr(sum_i delta_j v_i y_w/y_v l_i)=h_(v,j)(w).
Their coefficient vectors are exactly the independent specialized list. Nondegeneracy of the trace pairing on K^d means these cD linear equations are surjective onto F_q^(cD), hence simultaneously solvable. The omitted equations h_(v,j)(v)=lambda_j(v) then follow automatically. This proves the interpolation lemma.

Apply the lemma to the assignment of Step 2 and the reduction of Step 1. This constructs the required scattered U. It has K-span of dimension 3: otherwise U and aU would lie in a space of F_q-dimension <=2m and could not be disjoint, since dim U=m+s>m. QED.

## Explicit q=2, m=7 certificate

Use K=F_2[t]/(t^7+t+1), represent elements by binary coefficient masks, set c=1,d=4,delta_1=1. Take a basis of Y with masks (1,14,2,56), and the corresponding L images (109,57,1,0). Then X=ker Tr. Checking all 35 two-dimensional subspaces of F_2^4, the two values Tr((aL(z)+L(z'))/(a^2+a)) and Tr(a^2 (aL(z)+L(z'))/(a^2+a)) never both vanish. This produces rank 10 in F_128^3, corresponding to the desired [11,3,6] intersecting code via the source equivalence. The standalone [replay script](check_binary.py) verifies this witness and 24 further witnesses, one for each odd degree 7 through 53. It tests irreducibility of the defining polynomial, independence of Y, and precisely the 35 plane conditions, using only exact binary field arithmetic. All 24 witnesses have been replayed locally.

Moreover the interpolation lemma applied to the abstract h and lambda induced by this one witness works for all m>=54 (N=15,D=49). This improves the binary threshold drastically; the finite odd cases below 54 are now covered by the replay script. Therefore the source existence problem is fully affirmative for q=2 and every odd m>=7. For even m the source already gives existence.

## Complete ternary case and refined interpolation

Let q=3, c=1, d=4, and choose delta=1. The files [ternary_cert.txt](ternary_cert.txt) and [check_ternary.py](check_ternary.py) provide and independently replay 49 witnesses for every odd m=7,9,...,103. The script uses exact polynomial arithmetic, tests irreducibility by Frobenius/gcd, tests Y independence and tests both trace conditions for each of the 130 planes. All 49 cases were successfully replayed locally.

To cover every m>=104, it suffices to realize the line-signature of the m=7 witness; the following sharper variant of Step 3 does so.

Write g_v=h_v-lambda, a functional annihilating v. Since a line has q+1 points and the characteristic divides q, the identity of Step 1 becomes f_P=sum_{[v] in PG(P)} g_v|_P. Let A be the abstract matrix of this linear map from direct sum_{[v]} v^perp to direct sum_P P*. Fix normalized projective representatives and RREF bases for the planes. For each v, use the d-1 coordinates g_v(e_i) away from the first nonzero coordinate h of v; then g_v(w)=sum_{i!=h}(w_i-w_h v_i)g_v(e_i). The script's line_rank() function enumerates the 40 points and 130 planes, constructs A of size 260 x 120, and verifies rank_F3 A=100 by modular elimination.

The rational coefficient vectors realizing these g_v(e_i), in terms of the unknown L(y_j), are
    C_(v,i) = (v_j T_i/T_v - (e_i)_j)_j.
They are linearly independent over F_q: the pole-reduction argument of Step 3 at T_v kills all coefficients associated with v. Hence the rational coefficient vectors for all line-signature rows have exactly the F_q-linear dependencies of A. Pick an independent basis of 100 of these vectors. After clearing denominators by P(T) (degree N=40), every nonzero F_3-linear combination has some nonzero coordinate of degree at most 40 (no auxiliary delta variable is needed here). For random y in K^4, the probability of P(y)=0 or dependence of these 100 specialized vectors is at most
    [40+(3^100-1)40]/3^m = 40*3^100/3^m < 1
for m>=104. Such an embedding realizes all elements of the abstract signature image: the 100 independent trace equations are surjective by nondegeneracy of trace, and all other rows obey the same dependencies.

The m=7 witness yields a signature in im(A), nonzero on every plane. Realize that same signature in every m>=104. Combined with the exact finite witnesses, this proves existence for q=3 and ALL odd m>=7. For even m>=6 the cited literature already proves existence.

General observation: if an abstract good signature with c trace coordinates exists, then replacing the full point-interpolation system by the rank of the abstract line map yields a smaller specialization bound. This is especially effective for c=1; the full all-q theorem above does not depend on these finite rank computations.

## Scope

All-degree existence above is proved without a conjectural estimate or probabilistic asymptotic assumption; the probability calculations are finite and give explicit thresholds. It does not construct optimal rank floor(3m/2) for arbitrary odd m. Nor does it prove all odd m>=7 for all q, although the full binary and ternary cases are established. The source-open problem is thus materially advanced, not claimed fully solved. The threshold is large; improving it and obtaining small-degree constructions are natural next steps. Independent review, exact source wording and novelty verification pending.
