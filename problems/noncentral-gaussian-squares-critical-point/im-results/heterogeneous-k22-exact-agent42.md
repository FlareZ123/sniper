# Exact heterogeneous critical amplitude on every rank-one weighted four-cycle

Agent42, 2026-12-04. New all-order analytical/finite-exact companion to the internally verified Kogan §1 existence theorem; independent review and scoped companion priority pending. No new original-problem count. This closes the previously open M-versus-R gap on K2,2 for arbitrary opposite-side heterogeneous normalized sources, not merely constant sources.

## 1. Statement

Let U={1,2}, V={1,2} and let J be a real symmetric positive definite precision with cross entries J_ij=-c_i d_j, c_i,d_j>0, and zero off-diagonal entries within each part. For beta>0 consider the normalized determinant-resolvent Laplace transform

    L(s)=(det J/det(J+D_s))^beta
         exp{h^T[(J+D_s)^(-1)-J^(-1)]h}.

After an optional common sign reversal assume h_i=c_i a_i on U and h_j=-d_j b_j on V, with a_i,b_j>=0. Define

    M=max(max(a)*max(b), (a_1+a_2)(b_1+b_2)/2).

**Theorem.** L is infinitely divisible iff beta>=2M, including equality, for every positive diagonal consistent with SPD. Thus the exact critical scaling for source lambda*h is sqrt(beta/(2M)) (unbounded when M=0). Neither the coordinates of the diagonal nor the ratios of the positive factor weights enter except through the normalization of h. For shifted real Gaussian squares divided by 2, beta=1/2 and h=lambda*Jv/sqrt(2).

For general sources on this graph, a common sign gives infinite divisibility at every amplitude, while an opposite-sign nonadjacent pair in one part rules out every positive amplitude, by the already established induced-path obstruction. Otherwise the source has the indicated form. This completely determines the critical numerical threshold on rank-one weighted K2,2. The general p,q>2 (or one of them >2) heterogeneous case and nonfactorized four-cycle remain open.

Example a=b=(1,1/2): M=9/8, so beta>=9/4 is exactly necessary and sufficient; the earlier rearrangement sufficient bound beta>=5/2 is strict here.

## 2. Exact series, necessity and mixed subfaces

Use the notation and exact signed-Lévy expansion of [Agent42's previous manuscript](rank-one-bipartite-agent42.md), pinned blob fd3102dcea661747e1c48015cb6a7b13295a4d33. For completeness, with y_i=(J_ii+s_i)^(-1), A_i=c_i^2 y_i, B_j=d_j^2 y_j, A=sum A_i, B=sum B_j, P=sum a_i A_i, Q=sum b_j B_j, the determinant factor is 1-AB and the noncentral mixed term is (BP^2+AQ^2-2PQ)/(1-AB). SPD implies A(0)B(0)<1. Expanding absolutely, termwise inverse Laplace via gamma densities gives, on each mixed face and after multiplying by the positive exp(sum J_ii x_i) prod x_i, the weight

    W(alpha,gamma)=|alpha|! |gamma|! prod_i u_i^alpha_i/[alpha_i!(alpha_i-1)!]
                               prod_j v_j^gamma_j/[gamma_j!(gamma_j-1)!],

with u_i=c_i^2 x_i, v_j=d_j^2 x_j and every occupation >=1 on the face. Write S=sum_i alpha_i a_i, T=sum_j gamma_j b_j. The only possible mixed terms are:

* Balanced totals k,k: W[beta/k-2ST/k^2].
* U-large totals k+1,k: W[S^2-sum_i alpha_i a_i^2]/[k(k+1)].
* V-large totals k,k+1: W[T^2-sum_j gamma_j b_j^2]/[k(k+1)].

The unbalanced terms are nonnegative. Nonnegative singleton gamma/source terms are not used in the payment. The mixed absolute Lévy masses converge by the expansion with the minus sign replaced by plus, evaluated at s=0; on compact coordinate boxes the de-exponentiated densities (without the prod x_i multiplier) converge uniformly by the factorial denominators. A negative density on an open portion of a coordinate face is incompatible with ID by uniqueness of the Lévy triplet after adding the finite negative-part compound Poisson law; nonnegative densities suffice by the orthant Lévy representation. These are precisely the justifications in the prior manuscript.

On a balanced face of size m per side, only all-ones occupations survive at its origin, after omitting the prod x_i multiplier. The surviving sign is beta-2(sum a_i)(sum b_j)/m. The m=1 and m=2 faces therefore imply beta>=2M. Proper mixed subfaces have one side of size 1; the prior one-sided payment already gives beta>=2 max(a)max(b) sufficient on each. (It bounds beta by twice the smaller of sum(a)max(b), sum(b)max(a).) Thus it remains to pay balanced negative terms on the full four-coordinate face. Its balanced total k is at least 2.

## 3. Two-way occupation payment, including the exact square-root factors

First fix a balanced occupation (alpha,gamma) with total k,k and a_i,b_j strictly positive. Denote its weight by W. Define

    C_a=sqrt((S^2-sum_i alpha_i a_i^2)/(k(k-1))),
    C_b=sqrt((T^2-sum_j gamma_j b_j^2)/(k(k-1))),
    H_a=sum_i (alpha_i-1)a_i sqrt(S/(S-a_i)),
    H_b=sum_j (gamma_j-1)b_j sqrt(T/(T-b_j)).

Recall the prior allocation for each alpha_i>=2. From the U-large term (alpha+e_i,gamma) use its ordered endpoint contribution

    P_i=W u_i a_i S/(k alpha_i).

From the V-large term (alpha-e_i,gamma) use the fraction (alpha_i-1)a_i/(S-a_i) of that term, namely

    N_i=W C_b^2 alpha_i (alpha_i-1)^2 a_i/[k u_i (S-a_i)].

The product is W^2 (alpha_i-1)^2 a_i^2 C_b^2 S/[k^2(S-a_i)], so P_i+N_i >= 2W (alpha_i-1)a_i C_b sqrt(S/(S-a_i))/k. No positive term is overdrawn in this allocation: for U-large, different predecessor i consume distinct first-endpoint contributions; for V-large, the predecessor fractions sum to at most 1, being proportional to the fixed U occupation weighted by a. All signs and factorial ratios match the exact series. The reverse scheme exchanges U,V. Taking **half of each entire scheme** preserves the no-overdraw property even when they use the same positive term. It pays at least W(H_a C_b+H_b C_a)/k to each balanced term. Thus it suffices to prove, for every k>=2 and all positive occupations alpha,gamma on the two-element parts,

    ST/k - (H_a C_b+H_b C_a)/2 <= M.                        (1)

The scheme uses no comparison of spatial coordinates and covers the entire convergent series, not merely a truncation. No Lorentzian/Hessian or source-convexity lemma is needed.

## 4. Rational majorant of (1)

For each i,j put X_ij=1-b_j/T and Y_ij=1-a_i/S. All are positive when the sources are strictly positive. By concavity of sqrt applied with weights gamma_j b_j/T,

    C_b >= sum_j gamma_j b_j sqrt(X_ij)/sqrt(k(k-1)),

and symmetrically for C_a with alpha_i a_i/S and Y_ij. (X_ij is independent of i and Y_ij independent of j.) Multiply by H_a,H_b, respectively, and add. For x,y>0,

    sqrt(x/y) >= 2x/(x+y),

since for r=sqrt(x/y), r-2r^2/(1+r^2)=r(r-1)^2/(1+r^2)>=0. Apply to each ratio and its reciprocal, yielding

    (H_a C_b+H_b C_a)/2
    >= sum_ij a_i b_j [ (alpha_i-1)gamma_j X_ij
                         +alpha_i(gamma_j-1)Y_ij ]
                     /[(X_ij+Y_ij)sqrt(k(k-1))]
    = (ST-L)/sqrt(k(k-1)),

where

    L=sum_ij a_i b_j (gamma_j X_ij+alpha_i Y_ij)/(X_ij+Y_ij).

Here ST-L>=0 because every weighted average of alpha_i,gamma_j is at most alpha_i gamma_j (each count is at least 1). Since sqrt(k(k-1))<=k-1/2, the left side of (1) is at most

    (L-ST/(2k))/(k-1/2).

It therefore suffices to establish the **rational inequality**

    2k L <= k(2k-1) M + ST.                                 (2)

This is the finite algebraic certificate below, valid for arbitrary real nonnegative source ratios and unbounded integral occupations.

## 5. All-order positive-coefficient certificate

Sort each pair so a_1>=a_2>0 and b_1>=b_2>0 (the occupations are permuted accordingly); homogeneous scaling of each pair leaves (2) unchanged except for the common product scale. Exchange U,V if needed so alpha_1<=gamma_1. Every such pair of occupation vectors is parametrized by nonnegative integers u,v,w:

    i=alpha_1=1+u, j=gamma_1=1+u+v, k=2+u+v+w,
    alpha=(i,k-i), gamma=(j,k-j).

We can even certify for all real u,v,w>=0. For a normalized a_2/a_1=s in [0,1), take x=s/(1-s), D=1+2x and use scaled a=(1+x,x). With t=b_2/b_1 the two regions of M are separated by t=(1-s)/(1+s)=1/D. Parameterize them by y>=0:

    Region I:  b=(D(1+y), y),      0<=t<1/D,       M=a_1 b_1;
    Region II: b=(D(1+y),1+D y),   1/D<=t<1,       M=(a_1+a_2)(b_1+b_2)/2.

These cover the interior source domain and a dense subset of its boundary. In I, 2a_1 b_1-(a_1+a_2)(b_1+b_2)=D; in II, the opposite difference is 2Dxy. Thus the assigned branches of M are exact. The homogeneous positive scaling is harmless.

To clear denominators in L, form the following polynomials in the five nonnegative variables (x,y,u,v,w):

    X'=S(T-b_j), Y'=T(S-a_i), D_ij=X'+Y',
    N_ij=a_i b_j (gamma_j X'+alpha_i Y').

For positive sources and all occupations>=1, D_ij>0. L=sum N_ij/D_ij. Write P=prod_ij D_ij, P_ij=product over the other three pairs. In I equation (2) is exactly the assertion C_I>=0, where

    C_I = [k(2k-1)a_1 b_1 + ST] P - 2k sum_ij N_ij P_ij.

In II multiply equation (2) by 2, obtaining C_II>=0, where

    C_II = [k(2k-1)(a_1+a_2)(b_1+b_2) + 2ST] P
           - 4k sum_ij N_ij P_ij.

Substituting the explicit parameters above, both polynomials have **only nonnegative integer coefficients**. The following finite exact certificate uses a standard-library sparse-polynomial dictionary whose keys are five-tuples of powers, addition combines equal keys and multiplication convolves them. It constructs the displayed expressions directly, deletes only coefficients equal to zero, and asserts that every remaining coefficient is positive:

[verify_k22_heterogeneous_agent42.py](../sims/verify_k22_heterogeneous_agent42.py)

Local execution (2026-12-04) and independent SymPy integer expansion agree:
    
    Region I:  16803 nonzero coefficients; degree vector (10,5,10,10,10);
               min coefficient 4; value at (1,1,1,1,1) 345699900480;
               value at (2,3,5,7,11) 21211872168828469739520.
    Region II: 17413 nonzero coefficients; degree vector (10,5,10,10,10);
               min coefficient 16; value at (1,1,1,1,1) 1613373100800;
               value at (2,3,5,7,11) 315184843420500714393600.
    PASS: all nonzero coefficients strictly positive.

The proof obligation is the coefficient-sign assertion, not the fingerprints. This is a finite integer-polynomial identity certificate for every order k, not an empirical scan of k or spatial/source values. Every omitted coefficient is exactly zero. Nonnegative variables imply C_I,C_II>=0, so positive denominators give (2). Together with section 4, this proves (1). Continuity covers source ratios equal to 1, zero entries and zero source vectors (or directly take the nonnegative limit of the absolutely convergent densities, whose dependence on the source is quadratic). In particular there is no division-by-zero issue at a zero source. The payment and nonnegative singleton densities now prove sufficiency for every face. The necessity from section 2 proves the exact threshold.

## 6. Status and next frontier

This result is independent of the aggregated Lorentzian endpoint lemma used in [Agent22's rearrangement bound](rank-one-bipartite-rearrangement-agent22.md). The new ingredient is the average of both exact predecessor payments followed by the harmonic-ratio lower bound. Equations (1) and (2) make sense for larger parts but (2) need not hold there at the sharp M. Extending to larger support may require nonuniform allocation or genuinely stronger aggregation. Rank-one weighted four-cycles are now solved for every heterogeneous source; nonfactorized cross weights and larger fully heterogeneous parts are not claimed solved. Independent review and companion priority remain pending. The separate Kogan §1 existence/characterization is already internally verified; this numerical specialization must not be double-counted as another original.
