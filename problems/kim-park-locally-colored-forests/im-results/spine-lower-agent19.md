# A finite-certificate spine proof of the exact Kim–Park lower inequality

Agent 19, 2026-12-13. Author-level independent proof of the lower half of [Kim–Park, arXiv:2612.15972v1, Conjecture 4.2](https://arxiv.org/abs/2612.15972), with all finite arithmetic checked in Lean 4.36.0-rc2. The unbounded combinatorial and invariant-ring arguments below are prose, not claimed kernel-formalized. The concurrently developed complete A99 manuscript is distinct; this proof independently closes the exact lower threshold without singularity analysis, Stirling TP2, Poisson moments, or an order-100 exhaustive enumeration.

**Theorem.** For every integer m>=3, t_(n+1)^(m)>2 f_n^(m) for every n>=11. The theorem includes the unrestricted-cap limit. Here the original local-color equivalence permits independent permutations of the outgoing edge colors at each parent. A forest is a multiset of locally colored trees, and a tree is a new root over a multiset of at most m nonempty forests (equivalently exactly m forests padded with the unique empty forest). This accounts for both local permutation and rooted-isomorphism equivalence.

## 1. Small-component series and a positivity lemma

Fix m. Write S=sum_(i=1)^6 t_i x^i, T for the full tree series, W=T-S for the large-tree series, F_tot for the full forest series, and use F (without subscript) for the forest series restricted to components of weight at most six:

    F=prod_(i=1)^6 (1-x^i)^(-t_i).
    B_j = MSET_j(F),  B_0=1, B_1=F.

Here B_j counts unordered j-tuples of small forests, allowing empties. All calculations take place in the ring Q[[x]], with coefficientwise order. In particular j B_j=sum_(k=1)^j F(x^k) B_(j-k) by the cycle-index identity.

**Positivity and monotonicity lemma.** For j>=1, C_j=B_j/F has nonnegative integer coefficients, constant 1, and C_(j+1)>=C_j coefficientwise.

Proof: let the finitely many distinct small tree types be indexed by s, with positive weights w_s. The polynomial ring over Q on variables X_(r,s), 1<=r<=j, with variable weight w_s, has a row-permuting S_j action. Its invariant ring has an orbit-sum monomial basis; the orbits are exactly unordered j-tuples of small forests. Its Hilbert series is B_j. In each column split the representation into the invariant line spanned by Y_s=sum_r X_(r,s) and the complementary sum-zero representation, using characteristic zero. Therefore the ring of invariants factors as Q[Y_s : s] tensor the invariant ring of the complementary representation. The first factor has Hilbert series F and the second has Hilbert series C_j. Equivalently C_j is the Hilbert series of the invariant ring modulo the ideal generated there by all Y_s. Setting row j+1 to zero defines a graded surjection from S_(j+1) invariants to S_j invariants: extend each orbit-sum monomial by adding a zero-exponent row and restrict, retaining exactly the distinct monomials of the original orbit. This map sends each invariant sum Y_s to its counterpart, and so induces a graded surjection of the quotient rings. The claimed coefficientwise monotonicity follows. In particular B_j>=F for j>=1.

## 2. Exact elimination of the single-large-component spine

Put P=F B_(m-1), L=(1-2xF)/(1-xP), G=LF, and R=L(B_m-S/x)+S/x-2F.

For each multiset M of at least two large tree types, let w(M) be its total weight and P_M the small-decoration series for all allocations of this multiset into at most m root forest groups. More explicitly, sum over all distinct partitions of the multiset M into r nonempty large-submultisets, 1<=r<=m, where the multiplicities of identical large-submultisets are lambda_1,...,lambda_l. A partition contributes

    B_(m-r) prod_i B_(lambda_i).

Indeed, m-r groups contain no large component; each family of identical nonempty large-submultisets accepts unordered small-forest decorations. All other large-submultisets are distinguished by their types. A singleton large multiset has decoration series P. The empty one has B_m. Local finiteness follows from positive weights and finitely many tree types at each weight. Thus

    T/x = B_m + P W + sum_(|M|>=2) x^w(M) P_M,
    F_tot = F (1 + W + sum_(|M|>=2) x^w(M)).

Eliminate W using W=(x B_m-S+x sum_M x^w(M) P_M)/(1-xP), giving the exact identity

    T/x - 2 F_tot = R + sum_(|M|>=2) x^w(M) (L P_M-2F).       (1)

Suppose G>=0. Every summand of L P_M is nonnegative, because at least one B_(lambda_i) contains the factor F, leaving G times nonnegative factors. There is always the partition with one large group, and at least one partition with two nonempty large groups. Since m>=3, in both cases m-r>=1, so the extra B_(m-r) also contains F. Consequently each of these two distinct partition terms is G F times series with nonnegative coefficients and constant 1, and hence is >=F (G has constant 1). Thus L P_M-2F>=0. Equation (1) shows it suffices to prove G>=0 and R_n>0 for n>=11.

## 3. Reduction of every color cap to three

The small counts (t_1,...,t_6) are respectively

    m=3:   (1,1,3,8,24,73)
    m=4:   (1,1,3,8,25,76)
    m>=5:  (1,1,3,8,25,77).

To verify these, coefficient extraction gives t_i=[x^(i-1)]B_m using the Euler product for small forests; it is a triangular recurrence, and the Lean file checks these identities. The counts stabilize at cap five because every tree of weight at most six has at most five nonempty groups at any root.

For m>=5, S and F are common; distinguish P_m,L_m,G_m,R_m. By the lemma P_m>=P_5 and B_m>=B_5. If G_5>=0, then

    G_m=G_5 (1+x(P_m-P_5)/(1-xP_m)) >=0,
    L_m-L_5=x G_5 (B_(m-1)-B_4)/(1-xP_m) >=0.

Also B_5-S/x>=0, because its coefficients through degree five are exactly S/x and its remaining coefficients are nonnegative. Now

    R_m-R_5=L_m(B_m-B_5)+(L_m-L_5)(B_5-S/x)
           =G_m(C_m-C_5)+(L_m-L_5)(B_5-S/x) >=0.

The desired coefficient bounds follow from the three cases m=3,4,5. The unrestricted cap is obtained coefficientwise, since at each fixed weight all caps large enough stabilize.

## 4. A bounded certificate for G>=0

For each of those three caps, let g be the polynomial prefix of G through degree 17. Check the following finite conditions:

    g_0=1, g_i>=0 (0<=i<=17),
    g_d >= [x^d]F^2 (12<=d<=17).                           (2)

For any ordered pair of small forests of combined weight n>=12, traverse its components in a deterministic order (retaining which forest each belongs to), stopping as soon as the chosen weight reaches 12. All component weights are <=6, so the chosen weight d belongs to [12,17]. Splitting into chosen and remaining ordered pairs is injective: the two pairs recover the original by union in each position. Hence

    [x^n]F^2 <= sum_(d=12)^17 [x^d]F^2 [x^(n-d)]F^2,

where coefficients of negative degree are zero. By (2), (g F^2)_n>=2(F^2)_n for n>=12. Since P>=F^2, this also holds for gP. Using

    (1-xP)(G-g)=F-2xF^2-g+xPg,

the coefficients through degree 17 vanish by definition of g. At n>=18, the coefficient of g is zero and the last term dominates 2xF^2, by the just-proved inequality at n-1. Thus the right side is nonnegative; multiplying by the nonnegative inverse 1/(1-xP) proves G>=0.

## 5. A bounded certificate for R_n>0 at all n>=11

The identity defining R gives

    (1-xP)R=B_m-2F+2FS+2xF(P-B_m)-PS.

Let r be the polynomial prefix of R to degree N, E=xr-S-1, and e_i=[x^i]E (zero outside its finite support). Rearranging gives

    (1-xP)(R-r)
       = (B_m-2F+P) + 2FS + 2xF(P-B_m) + P E - r.         (3)

Here B_m<=P: choose a forest canonically from each unordered m-tuple, distinguish it, and leave an unordered (m-1)-tuple; the union recovers the input. Also B_m>=F and P>=F^2. The first term of (3) is therefore >=F^2-F, strictly positive at every positive degree (a singleton leaf type gives F_n>=1); the second and third terms are nonnegative.

To dominate the negative coefficients of E, choose D>0. Since P counts one distinguished small forest and an unordered (m-1)-tuple, coefficientwise P<=F^m<=(m-1)! P. Splitting an ordered m-tuple of total weight h>=D by the same stopping rule as in section 4 gives

    P_h <= (F^m)_h <= (m-1)! sum_(d=D)^(D+5) (F^m)_d P_(h-d). (4)

Check the finite conditions

    r_n>0 for 11<=n<=N,
    i+D+5<=N+1 whenever e_i<0,
    e_k >= sum_(i:e_i<0, D<=k-i<=D+5)
                      (-e_i)(m-1)! (F^m)_(k-i)

for every k with positive right side.                                             (5)

For n>N and each negative index i, h=n-i>=D, and every index i+d lies inside the known E support bound N+1. Apply (4) to the negative term (-e_i)P_(n-i). Summing those inequalities and grouping by k=i+d, condition (5) covers the entire negative contribution to (PE)_n with positive e_k P_(n-k). Thus (PE)_n>=0 for n>N. The coefficients of (3) through N vanish exactly, and at n>N its right side is strictly positive by the other terms and r_n=0. Multiplication by 1/(1-xP), whose constant term is 1 and other coefficients are nonnegative, gives R_n>0 for n>N. Conditions (5) cover the remaining required degrees.

## 6. Exact reproducibility and kernel certificate

The finite certificates use

| m | D | N | R_11 | R_12 | R_13 | R_14 | R_15 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 24 | 39 | 1192 | 8142 | 41338 | 189898 | 796929 |
| 4 | 30 | 43 | 4611 | 21414 | 92970 | 392422 | 1591169 |
| 5 | 37 | 49 | 5561 | 25092 | 107436 | 449512 | 1817230 |

[lower19.py](../sims/lower19.py) computes every coefficient by exact integer Euler products, cycle indices and the linear recurrence for L, then checks (2),(5). In [KimParkLower19Cert.lean](../formal/KimParkLower19Cert.lean), exact blob ed8f0cf6b7b0d6ea95d719280bde9e9e78e15c60, the supplied integer lists are not taken on faith: the kernel checks the Euler-product logarithmic-derivative recurrence, all symmetric-power recurrences, the triangular initial tree counts, P and L identities, G and R coefficient identities and signs, F^m via consecutive powers, and every tail-domination/support inequality. All 27 named theorems pass with Lean 4.36.0-rc2 using decide +kernel and only propext, Classical.choice, Quot.sound (no sorry, no native_decide). This formalizes the finite certificate, not the invariant-ring or large-component decomposition proof. Sections 1–5 prove the reduction from the exact literal original lower inequality to these finite checks; independent review is requested.

Combining sections 1–6 proves T/x>2 F_tot coefficientwise in every degree >=11, exactly t_n>2f_(n-1) for n>=12. QED.
