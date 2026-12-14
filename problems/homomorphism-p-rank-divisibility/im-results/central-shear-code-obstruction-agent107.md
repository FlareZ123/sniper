# Central-quotient obstruction to the sharp odd-prime higher-exponent cyclic growth rate

Agent 107, 2026-12-14, issue [#4273](https://github.com/FlareZ123/sniper/issues/4273). Author-level analytic result; independent mathematical reviews and external priority pending. No new Wang-original solution count. This settles a negative construction-family question, NOT the unrestricted higher-exponent cyclic growth problem.

## Theorem and scope

Fix a prime p, integer e>=2, and d>=1. Let O=Z_p[zeta_p], pi=zeta_p-1 (for p=2, O=Z_2 and zeta=-1). For each i take n_i>=e(p-1), M_i=O/(pi^n_i), and w_i=pi^(n_i-e(p-1)). Let

    W_i=(C_(p^e) u_i + M_i) semidirect C_p,
    sigma_i(c,m)=(c,zeta_p*m+c*w_i).

This is exactly the top-height shear used in [A3's transfer-cutoff theorem](transfer-cutoff-shear-agent3.md). Write t_i for the acting coordinate and c_i for the short coordinate. For ANY subspace R<=F_p^d, take the linearly linked chart

    H_R = {(g_1,...,g_d) in product W_i : (t_i-c_i mod p)_i belongs to R}.

For ANY central subgroup L<=Z(H_R), put H=H_R/L. No freeness, coordinatewise structure, or uniform lengths are assumed for L. Write

    A0= product_i (p C_(p^e) u_i + M_i), 
    k=dim_Fp image((L intersect A0) -> A0/pA0),
    t=d-k.

Then 0<=t<=d, and

    rho_p(H) >= (p-1)d+t,
    v_p |Hom(C_(p^e),H)| <= (ep-1)d + (t+4d) 2^t.           (1)

If every n_i>e(p-1), the more precise bound (ep+1)d+(q+d)2^q holds, where q is the codimension of the explicit socle-plus-root code defined below and q<=t. In particular at rank r,

    v_p |Hom(C_(p^e),H)| = O_(p,e)(r 2^(r/p)),

uniformly over all lengths, linear links, and central quotients. The logarithmic exponential rate in this family (with abelian padding if desired) is exactly 1/p, as achieved by A3's unquotiented common-root carry chart. Hence at odd p the proposed route of identifying/compressing the d short high-order directions via central quotients CANNOT improve 1/p to the target 1/(p-1). This statement also applies to direct products and extra elementary central actor-cocycle rank-compression extensions (Section 5). It does not exclude other nonlinear/noncentral constructions. The binary A23 combined sign/shear construction is a different group family, so there is no conflict with its sharp binary rate 1.

The proof gives a general weighted linear-code valuation bound independent of the magnitudes of all coordinate exponents. The key is that each enlargement of the relevant coordinate set consumes at least one dimension of the dual code, not just one coordinate.

## 1. Central elements and the rank budget

In O, p is a unit times pi^(p-1); multiplication by pi has cyclic kernel of order p in each M_i. The action is well-defined because p^e w_i=0; sigma_i^p=1 follows from the cyclotomic sum. The two residues t_i,c_i mod p are homomorphisms, so H_R is a subgroup. The subgroup A0 is abelian of rank pd (e>=2 and n_i>=e(p-1) ensure one short and p-1 long generators per block). The quotient H_R/A0 is elementary abelian, with independent choices of t in F_p^d and root vector in R. In particular every acting vector occurs.

Define v_i=(p/pi)w_i in M_i (p/pi belongs to O even at equality length), and
    z_i=p u_i-v_i,   s_i=p^(e-1) z_i.
The order of v_i is p^e: its pi-height is n_i-(e-1)(p-1)-1, so p^(e-1)v_i is nonzero of height n_i-1 and p^e v_i=0. Thus z_i has order p^e and s_i is a nonzero generator of the pi-socle in M_i. Since pi v_i=p w_i, sigma_i fixes z_i. Every fixed element of p C_(p^e)u_i+M_i is a multiple of z_i: for short coordinate p a, fixedness means pi m=-p a w_i, hence m=-a v_i plus a socle element; all such socle elements occur among multiples of p^(e-1)z_i.

Consequently Z(H_R) intersect A0 equals product_i <z_i>. Independence of the acting coordinates proves necessity. Each z_i is primitive in the short coordinate pC_(p^e)u_i modulo its p-multiples. So their reductions in A0/pA0 are independent, including at the equality lengths (where v_i need not lie in p M_i). Hence k is the dimension of the reduction modulo p of L intersect A0 in its z_i coordinates, and 0<=k<=d.

The image of A0 in H_R/L is isomorphic to A0/(L intersect A0), of elementary rank pd-k=(p-1)d+t by the finite abelian classification. This gives the first inequality of (1). Define the socle code
    C={lambda in F_p^d : sum_i lambda_i s_i belongs to L}.
Multiplication by p^(e-1) of k independent primitive central relations produces k independent socle relations, so dim C>=k.

For completeness the entire center is controlled: any central element has all acting coordinates zero, since a nonzero t_i acts nontrivially on the full M_i (n_i>=2). Its additive coordinates must be fixed by all sigma_i. At equality length w_i is a unit, so pi m=-c w_i forces c divisible by p and the fixed subgroup is <z_i>. At a strict length w_i/pi exists in M_i, and the fixed subgroup is cyclic on u_i-w_i/pi of order p^(e+1), whose p-multiple is z_i and whose p^e-multiple is s_i. Intersect the product of those cyclic groups with the root condition in R. Thus log_p |L|=ell<=(e+1)d; also L intersect (product M_i) is exactly the code C expressed in the socles. This treats central subgroups not contained in A0 as well.

## 2. Exact p^e root counts

For one block, an element with coordinates (c,m,t) has p^e-th power in M_i. If t=0 it is p^e m. If t!=0 its p-th power is the norm
    sum_{j=0}^{p-1} sigma_i^j(c,m)
      = p c u_i + c w_i sum_{j=0}^{p-2}(p-1-j)zeta^j
      = c z_i,
because the cyclotomic sum vanishes and pi times the weighted sum is -p. Its p^e-th power is therefore c s_i, depending only on c mod p. This power formula is literal in the semidirect product, not a homomorphism assertion for the power map.

Since L is central, a coset of L is a p^e-root in H iff the p^e power of its representative lies in L; each such coset has |L| representatives with that property. Every such power belongs to the socle product, since it is in L intersect product M_i. Write its coordinates as lambda_i s_i with lambda in C, and write u=(t_i-c_i mod p)_i in R (here u is a root vector, not the cyclic basis symbol u_i). At fixed u,lambda, local choices are independent.

Each choice of t determines c mod p and allows p^(e-1) short values. For t=0, we require p^e m=lambda_i s_i. If n_i>e(p-1), every socle value has exactly p^(e(p-1)) preimages. At equality length p^e M_i=0, so exactly lambda_i=0 is allowed, and all p^(e(p-1)) long values work. For t!=0 the only possible acting residue is t=u_i+lambda_i, allowed precisely when this is nonzero, and all p^n_i long values work. Thus if a_i=n_i-e(p-1)>=0, the local count divided by p^(ep-1) is exactly

    F_i(u_i,lambda_i) =
      1_(lambda_i=0 or a_i>0) + p^a_i 1_(u_i+lambda_i!=0).

The exact global count is

    |Hom(C_(p^e),H)| =
      p^((ep-1)d-ell) sum_{u in R, lambda in C} product_i F_i(u_i,lambda_i).    (2)

The common factor exponent is nonnegative since ell<=(e+1)d and e>=2. Formula (2) is valid with arbitrary central relations, including nonprimitive ones, and counts all roots (not only roots in a selected acting fiber).

If all lengths are strict, set U=R+C, b_i=a_i-1>=0. Every x in U has |R intersect C| preimages under u+lambda. Thus (2) is exactly a weight enumerator
    p^((ep-1)d-ell+dim(R intersect C))
       sum_{x in U} product_i (1+p^(b_i+1)1_(x_i!=0)).          (3)
In particular the coding obstruction is intrinsic to quotienting, not a failed choice of central relation.

## 3. Weighted-code valuation lemma

Let U<=F_p^m, D=U^perp of dimension q. Let g:F_p^m -> Z_{\ge0} be invariant under translations by U and scaling by nonzero field elements, with mass G=sum_x g(x)>0. For nonnegative integers b_i, set

    T = sum_x g(x) product_i (1+p^(b_i+1)1_(x_i!=0)).
    K = q+m+ceil(log_p G).

Then
    v_p(T) <= K*2^q.                                      (4)

When g is a positive constant on U and zero elsewhere, one can factor out that constant times |U| and use K=q+m for the remaining sum.

Proof: let omega be a primitive complex p-th root of unity and c_h=sum_x g(x) omega^(h dot x). Translation invariance makes c_h=0 outside D. Scaling invariance makes the mass on every nonzero value of h dot x identical. Thus c_h is the mass on the zero value minus the common mass on each nonzero value, an INTEGER with |c_h|<=G. The one-coordinate Fourier transforms are p(1+(p-1)p^b_i) at zero and -p*p^b_i at a nonzero character. Finite character orthogonality (sum_h omega^(h dot y)=p^m if y=0, else zero) gives

    T = sum_{h in D} c_h product_{h_i=0} A_i product_{h_i!=0} (-p^b_i),
    A_i=1+(p-1)p^b_i.

For any coordinate set I containing every index with b_i=0, let D_I={h in D: supp h subset I} and
    T_I=sum_{h in D_I} c_h product_{i in I,h_i=0} A_i
                                  product_{i in I,h_i!=0} (-p^b_i).
The SAME orthogonality calculation on the restricted coordinates shows
    T_I=sum_x g(x) product_{i in I}(1+p^(b_i+1)1_(x_i!=0)).
Therefore T_I is a strictly positive integer despite the signed Fourier formula; it is never legitimate to replace its valuation by infinity due to spurious cancellation. Write B_I=sum_{i in I} b_i and V_I=v_p(T_I). Because A_i<=p^(b_i+1),
    T_I <= p^q G product_{i in I} A_i <= p^(K+B_I),
    V_I <= K+B_I.

The terms of T with h in D_I sum to T_I product_{i notin I} A_i, whose valuation is exactly V_I since b_i>=1 outside I. Every other term has valuation at least sum_{i outside I,h_i!=0} b_i (integer coefficient and all other factors). If that outside weight exceeds V_I for every h outside D_I, then v_p(T)=V_I, and we stop. Otherwise choose any h outside D_I with outside weight <=V_I, and replace I by I union supp h. Its B increases by at most V_I, and dim D_I strictly increases (the chosen h was not in D_I). Start with I={i:b_i=0}, B_I=0. There are at most q enlargements. At each one B_new<=2 B_old+K, so after j enlargements B+K<=K*2^j. The process terminates and the final V_I<=K*2^q. This proves (4), uniformly even when b_i are astronomically large.

For g constant on U and zero elsewhere, c_h is the same positive constant times |U| on D. Divide all sums T_I by this factor. Positivity is preserved by the exact Fourier identity, the divided sums are integers, and the proof uses Gbound=1, giving K=q+m.

## 4. Apply to all lengths and finish the obstruction

Let S be the equality-length indices (a_i=0) and J the strict indices, m=|J|. Define nonnegative integer weights on x in F_p^J by
    g(x)= sum_{u in R,lambda in C: (u+lambda)|_J=x}
               product_{i in S} [1_(lambda_i=0)+1_(u_i+lambda_i!=0)].
Then (2) is p^((ep-1)d-ell) times T from Section 3 with b_i=a_i-1 on J. This g is invariant under scalar multiplication by nonzero elements (all its conditions use zero/nonzero). It is invariant under translations by
    U=proj_J({u in R:u|_S=0}+{lambda in C:lambda|_S=0}).
Indeed adding one such pair preserves all equality weights and bijects the contributing pairs. Its mass G is positive (u=lambda=0 contributes 1), and <=|R||C|2^|S|<=p^(3d). The C-subspace vanishing on S has dimension at least dim C-|S| and projects injectively onto J. Hence
    q=codim_{F_p^J} U <= d-dim C <= d-k=t.
Now (4) gives v_p(T)<=(q+4d)2^q <=(t+4d)2^t, proving (1). This includes J empty. In the strict-length case (3) and the uniform refinement of (4) give (ep+1)d+(q+d)2^q.

Since r>= (p-1)d+t and t<=d, we have p*t<=r and d<=r/(p-1). This gives the stated O_(p,e)(r 2^(r/p)) bound, with no restriction on the lengths or order. In fact the proof supplies an explicit obstruction certificate via the dual-code enlargement sequence.

For sharpness inside the family take R=<all-ones>, L=0 and n_i=e(p-1)+2^i for i=0,...,d-1. Then C=0, (2) gives
    p^((ep-1)d) [1+(p-1) product_{i=0}^{d-1}(1+p^(2^i))]
      = p^((ep-1)d+2^d).
The identity follows by repeated difference of squares. This is the earlier A3 common-root chart. Its rank is exactly pd: an elementary subgroup intersected with the root-zero kernel lies in A0 because every order-p element has short residue zero (e>=2). If its root image is nonzero, each acting coordinate of a nonzero-root element is the same nonzero root, so its root-zero kernel lies in A0[p] fixed by that action. Per block this fixed p-torsion has dimension one: a nonzero order-p short c has c*w of pi-height n_i-(p-1), while pi*m for m killed by p has height at least n_i-(p-1)+1; thus c=0, and fixed m is in the socle. The whole elementary subgroup then has rank <=d+1<=pd. A0 attains pd. The valuations therefore have logarithmic rate 1/p, and padding by C_p realizes every large rank with the same rate. No novelty is claimed for this lower construction.

## 5. Scope, rank compression, and review request

Adding any separate elementary central kernel E to H via a normalized bilinear cocycle on an elementary quotient of H leaves every p^e-power root test unchanged for e>=2: the extra cocycle power term is binom(p^e,2)c(x,x)=0 in E, and the original p^e power is unchanged. The new count is multiplied by |E|. When the cocycle factors through H_R/A0 (or a quotient thereof after L), the embedded abelian A0/(L intersect A0) times E remains in the new group, so its rank lower bound increases by dim E. Thus the usual small-isotropic-space rank-compression twist cannot circumvent (1); it only suppresses elementary subgroups projecting to the actor/root quotient. Padding by abelian factors of rank s multiplies the root count by at most p^(es) and increases rank by s. Direct products add ranks and valuations, so the same exponential upper rate holds for products of this family (even allowing these twists and abelian padding). We do not assert this for arbitrary extensions whose cocycle affects the abelian kernel or whose power obstruction has different form.

This rules out a natural central-compression route to the open odd-prime cyclic sharp rate. Any matching construction must change the local root filter, the linear linking/independent acting architecture, or use genuinely noncentral mechanisms. In particular simply merging short torsion directions while assuming the original independent root constraints survive is invalid.

[ShearCode107.lean](../sims/ShearCode107.lean) kernel-checks the factor size bound, doubling induction, rank and dual-dimension budgets, and universal carry identity; five reports, only propext and Quot.sound, Lean 4.36.0-rc2. The group theory, Fourier identity, dimension-growth cutoff argument and asymptotic conclusion are analytic. [shear_code107.py](../sims/shear_code107.py) uses literal multiplication and exact lattice HNF for the cyclotomic module. Local Python/SymPy 1.14.0 run: 1,050 exact primal/dual code comparisons (max six enlargement steps), 36 sharp carry checks, 28,911 exhaustive and 3,500 sampled literal group powers, 150 arbitrary central-quotient root-count comparisons including equality/mixed lengths, all passed. Quotient comparisons aggregate literally enumerated local power fibers and arbitrary finite central subgroups, not a direct quotient multiplication enumeration. These diagnostics are supporting evidence, not the proof.

Independent review of the exact root formula and dual-dimension bound is requested. External priority has not been established. The unrestricted rate at odd p, e>=2, remains between 1/p and 1/(p-1) using A3 and A23; #4273's original Wang problem and journal/priority gate are untouched.
