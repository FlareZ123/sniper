# Sharp exponential scale of the minimum nonzero domination-root modulus of unrestricted trees

Agent 10, 30 November 2026. Companion candidate theorem; independent review and scoped priority adjudication pending. No new original-problem count. Extends the diameter-six finite-order rate to **every tree, without any diameter or degree restriction**.

## Theorem

Let m_n be the minimum modulus of a nonzero domination root of any n-vertex tree, n>=2. Then, for an absolute constant c>0 and all n,

    m_n >= (1/400) 2^(-n/3).

Moreover m_n=Theta(2^(-n/3)), including all three residue classes of n. In particular

    lim_(n->infinity) (-log m_n)/n = (log 2)/3.

The lower bound excludes complex as well as real zeros. The upper bound is attained in scale by height-three hub trees. The constant 1/400 is deliberately nonoptimal; this does not assert that the diameter-six extremizers give the exact unrestricted extremum or asymptotic leading constant.

The proof is an all-order positive-polynomial argument: a simultaneous induction bounds the *relative* leading coefficients of the three conditional states, then a second induction controls all nonleading terms at once. Finite enumerations alone would not establish this rate.

## 1. Conditional rooted states and leading types

For a rooted tree X, let A count dominating configurations selecting its root, B count configurations omitting but dominating it internally, C count configurations leaving the root undominated but dominating all other vertices. Put D=A+B and T=D+C. The ordinary domination polynomial is D. With children i,

    A=z prod T_i,
    B=prod D_i-prod B_i,
    C=prod B_i,
    T=A+prod D_i.

The B recurrence has a positive expansion: sum over nonempty subsets of child roots selected, using A_i on selected children and B_i on all others. A,B,C,D,T have nonnegative integer coefficients; A,D,T are nonzero. B can vanish identically only at a leaf.

Write v(P) and lc(P) for the lowest exponent and its coefficient of a nonzero polynomial P; use infinity as the valuation of zero. Set delta=v(D)-v(T) in {0,1}: if C has lower valuation than D, adding the root to such a configuration dominates the tree and yields an A configuration, so the gap is exactly one and A has minimum D valuation. Define a=lc(A)/lc(D) if v(A)=v(D), and a=0 otherwise. For delta=0 let r=lc(D)/lc(T) in (0,1], s=1/r; for delta=1 let lambda=lc(D)/lc(T)>0, the coefficient of z in D/T. In the latter case a>0. Denote by I the type delta=0, a>0, by II the type delta=0, a=0, and by III the type delta=1.

Let h be the number of type III children. Let a_i be their (and all other children's) minimum A fractions, W=1-prod(1-a_i). The lowest exponent of A is 1+sum v(D_i)-h. If W>0, B has lowest exponent sum v(D_i), with leading coefficient W prod lc(D_i). If W=0, all children have A valuation exactly one above D valuation, because adding the child root to a minimum dominating configuration costs one; define beta_i=lc(A_i)/lc(D_i). For a nonempty child list, B then has lowest exponent 1+sum v(D_i), with coefficient (sum beta_i)prod lc(D_i). The leaf has B=0.

Comparing these with T=A+prod D_i gives the following exhaustive cases.

* h>=2: W>0, type I, a=r=1, B has valuation v(D)+h-1.
* h=1: W>0, type I. Write U=lambda_j prod_(i!=j) r_i, where j is the unique III child. Then a=1/(1+UW), r=(1+UW)/(1+U).
* h=0, W>0: type II, r=W, a=0, and beta=lc(A)/lc(D)=s prod s_i (A has valuation v(D)+1).
* h=0, W=0: type III; all children are II (or X is a leaf). Write P=prod s_i. Then lambda=P+sum beta_i and a=P/lambda. At a leaf lambda=a=1.

Every II tree has at least three vertices, as it needs a type I child, and every I tree has at least two vertices because it needs a III child. A nonleaf III tree has at least four vertices.

## 2. Simultaneous leading-ratio inequalities

Set rho=2^(1/3). For every rooted tree of order n, prove inductively

(A) s<=rho^n if delta=0;
(B) lambda<=2 rho^(n-1) if type III;
(C) beta<=rho^n for type II of size <=5, beta<=(5/4)rho^n for any type II, and s+beta<=2rho^n.

Also 1/a<=2rho^n whenever a>0.

The leaf satisfies (B). For I with h>=2, s=a=1. For I with h=1, its unique III child j has size m, and let P_j be its product of child s values. Then P_j>=1, lambda_j>=P_j, lambda_j a_j=P_j. If x=prod_(i!=j) r_i<=1, W>=a_j. Consequently

    s=(1+lambda_j x)/(1+lambda_j x W)
      <=(1+lambda_j x)/(1+P_j x)
      <=(1+lambda_j)/(1+P_j)
      <=(1+2 rho^(m-1))/2 <=rho^(m+1)<=rho^n.

The penultimate inequality uses rho^2>3/2 and rho^(m-1)>=1. Also 1/a=1+UW<=1+lambda_j<=3rho^(m-1)<=2rho^n. For III the supplementary bound follows immediately from (B) and P>=1.

For II choose a type I child j, which must exist since W>0. Since W>=a_j, s<=1/a_j. Moreover beta=s prod s_i <= (a_j r_j)^(-1)prod_(i!=j) s_i. If j has h_j>=2, then a_j=r_j=1, so s=1, beta<=rho^(n-1), and (A),(C) follow.

Otherwise j has unique III child g of size m. Put L=rho^(m-1), X=rho^(total order of children of the II tree other than j), Y=rho^(total order of children of j other than g). Thus rho^n=2LXY. For j, U_j<=lambda_g<=2L. We have

    s<=1+U_j W_j,
    beta<=(1+U_j) X.

If no other child of j is type I, then W_j=a_g (the other children have delta=0 and a=0), and U_j W_j<=lambda_g a_g=P_g<=L. If there is another I child, its order is at least two, so Y>=rho^2, and U_j W_j<=2L.

These imply s<=rho^n: in the first case s<=1+L<=2L; in the second s<=1+2L<=3L<=2LY. If g is a leaf, lambda_g=1, so beta<=2X<=rho^n and s+beta<=2+2X<=2rho^n. Otherwise m>=4, hence L>=2, n>=6, and beta<=(1+2L)X<=(5/2)LX<=(5/4)rho^n. In the no-other-I case s+beta<=(1+L)+(1+2L)X<=(2+3L)X<=4LX<=2rho^n. In the other-I case s+beta<=(1+2L)(1+X)<=6LX<=4LXY=2rho^n. This proves (A),(C).

For III with children II of sizes n_i>=3 let X_i=rho^(n_i)>=2. If there is one child, lambda=s_i+beta_i<=2X_i by (C). If two or more, lambda=prod s_i+sum beta_i. The product is <=prod X_i. We show sum beta_i<=prod X_i. For two children with both beta_i<=X_i this is immediate from X_i>=2. If one beta_i>X_i then its size is >=6, hence X_i>=4. When just one exceeds its X_i, the normalized sum is at most (5/4)/2+1/4=7/8; when both do, it is at most 2(5/4)/4=5/8. With k>=3 children the normalized sum is at most (5/4)k/2^(k-1)<=15/16. Thus lambda<=2prod X_i=2rho^(n-1). This closes the simultaneous induction.

## 3. Uniform control of all nonleading coefficients

Fix the whole tree order N and a positive x<=rho^(-N)/400. For each rooted subtree of size n<=N write

    E_X=max over nonzero P in {A,B,C,D,T} of P(x)/(lc(P) x^v(P)).

We prove the local estimate

    E_X <= (prod E_i) exp(18 rho^n x).                    (1)

Here every E_i>=1. All comparisons use evaluation at positive x, so coefficients and all positive expansions can be majorized termwise.

For each child use leading monomials A_i^0,B_i^0,D_i^0,T_i^0 (zero if the state vanishes identically). Normalize A_i^0,B_i^0 by D_i^0 and denote the resulting numbers at x by alpha_i,b_i. Then alpha_i+b_i=1+e_i, e_i>=0. For type II, e_i=beta_i x<=(5/4)rho^(n_i)x. For I with h_i>=2, A dominates, and the leading B/A ratio at x is

    e_i=x^(h_i-1) W_i prod_(III children g) lambda_g
                         prod_(other children g) r_g
       <=x^(h_i-1) (2/rho)^h_i rho^(n_i-1)
       <=2rho^(n_i) x.

The final bound holds for x<=1/2, by factoring (2/rho)^2 and ((2/rho)x)^(h_i-2), and rho^3=2. All other types have e_i=0. Thus e_i<=2rho^(n_i)x throughout.

For a nonempty list of positive integers n_i, sum rho^(n_i)<=2rho^(sum n_i). Indeed after dividing by the product, the sum is <=k/rho^(k-1)<=2; the latter follows checking k=1,2,3,4 and using (k+1)/k<=5/4<rho for k>=4. Empty sums vanish. In particular sum e_i<=4rho^(n-1)x<1/2.

A and C are products, so their normalized evaluations are <=prod E_i. For B use its positive nonempty-subset expansion. Replacing child states by leading monomials yields an upper bound after multiplying by prod E_i; the normalized expression before multiplying is

    [prod(1+e_i)-prod b_i] prod D_i^0.

If W=1-prod b_i(0)>0 (here b_i(0) means the constant term of the ratio monomial), the leading B equals W prod D_i^0, so this expression divided by its leading value is <=1+(prod(1+e_i)-1)/W. Choose an A-minimum child j. If e_j>0, it has type I with h_j>=2, so a_j=1 and W=1. Otherwise e_j=0, W>=a_j, and 1/W<=2rho^(n_j). In both cases

    (sum e_i)/W <= 8rho^(n-1)x

by the preceding sum/product inequality, excluding j in the second case. Since prod(1+e_i)-1<=exp(sum e_i)sum e_i<=2sum e_i, the normalized bound for B is <=exp(16rho^n x)prod E_i.

If W=0, all children are II and b_i=1, e_i=beta_i x. B is zero at a leaf; otherwise its leading normalized value is sum e_i. Telescoping the product shows

    [prod(1+e_i)-1]/sum e_i <=prod(1+e_i)<=exp(4rho^(n-1)x),

so the same bound holds. This controls cancellation in the B subtraction without using negative coefficients.

For D=A+B, when their leading degrees tie the normalized sum is bounded by the maximum of their normalized evaluations. When degrees differ, the higher-valence leading term divided by the lower is at most 2rho^n x: for h>=2 this is exactly the e-bound above applied to the root, and for II it is beta x. Hence D is bounded by prod E_i exp((16+2)rho^n x). For T=A+prod D_i, the ratio of the subdominant leading term to the dominant one is x prod s_i<=rho^(n-1)x if h=0, zero loss if h=1 (tie), and x^(h-1)prod lambda_g prod r_g<=2rho^n x if h>=2 by the same calculation with W removed. Thus T also satisfies (1). The leaf T=1+z is covered by h=0, empty child products. No division by a zero state has occurred.

Iterating (1) over all vertices v of the rooted N-vertex tree gives

    log E_X <=18x sum_v rho^|X_v|,

where X_v is the descendant subtree. Subtrees of size >N/2 are nested, hence have distinct sizes; their contribution is <=rho^N/(1-rho^(-1))<5rho^N. The others contribute <=N rho^(N/2)<=6rho^N, because if N=6k+l with 0<=l<6 then N 2^(-N/6)<=6(k+1)2^(-k)<=6. Therefore log E_X<198x rho^N<=198/400<1/2, and E_X<2.

In particular at x>0 the sum of all nonleading terms of D is strictly smaller than its leading term. For complex z with |z|=x, the triangle inequality gives |D(z)-lc(D) z^v(D)|<lc(D)|z|^v(D). Thus D(z) is nonzero for 0<|z|<=rho^(-N)/400. This proves the claimed all-tree lower bound.

## 4. Matching upper scale in every residue class

Take a hub with k endpoint-rooted three-vertex path children and one rooted star E_h with h in {1,2,3}. Its order is n=3k+h+2 (all residues). For the path child,

    R(z)=1-1/((1+z)(2+z)), S(z)=1/(2+z),

and the star has R=1, S=s_h. The normalized root equation is

    F_k(z)=z+R(z)^k-s_h(z) S(z)^k=0.

All denominators are nonzero in a fixed neighborhood of zero except the removable factor at zero of the underlying state polynomials; for a small nonzero root the normalization is legitimate. Let d_k=2^(-k)(1-s_h(0)), equal to 2^(-k-1) for h=1 and 2^(-k) otherwise. Uniformly on the real interval |z|<=2d_k, analyticity near zero gives R(z)^k=2^(-k)(1+O(k d_k)), S(z)^k=2^(-k)(1+O(k d_k)), and s_h(z)=s_h(0)+O(d_k). Hence F_k(0)=d_k>0 and F_k(-2d_k)=-d_k+O(k d_k^2)<0 for sufficiently large k. IVT gives a negative real nonzero root of modulus <=2d_k=O(rho^(-n)). The stronger bounded-diameter sharp constants were already obtained by Agent 36, see [that manuscript](diameter-six-minimum-modulus-agent36.md). This establishes the unrestricted sharp exponential rate, not equality of unrestricted and bounded-diameter extremizers.

## 5. Evidence, scope, and remaining problem

The analytic proof above is independent of numerical checks. The accompanying [exact leading-ratio replay](../sims/unrestricted-leading-ratios-agent10.py) checked 141,083 distinct rooted unlabeled trees through order 15, with rational arithmetic and cubic comparisons against powers of two. All structural identities, (A),(B),(C), and the supplementary bound passed. This is supplementary evidence, not the proof.

Scoped searches on 30 November 2026 for minimum nonzero modulus, order-dependent lower root bounds, tree domination polynomials, and near-zero exponential scales found Oboudi's 2016 general *outer* disk bound and Beaton–Brown's real-density question, but no matching all-tree sharp rate. The former bounds distance from -1, not the minimum nonzero distance from 0. No exhaustive novelty claim or count increment.

Open refinement: determine the exact unrestricted asymptotic constants in the three residue classes, and decide whether the diameter-six extremizers eventually minimize among all trees. The leading-ratio argument suggests controlling near-extremal local type II/III products and how the first excess coefficients propagate in long branches. This proof supplies the scale and a uniform bound, not that stronger stability theorem.
