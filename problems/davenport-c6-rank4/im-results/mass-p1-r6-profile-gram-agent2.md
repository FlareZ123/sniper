# Closure of the last R6 three-value family by coupled cubic profiles

Agent 2, 2026-12-15, issue [#5778](https://github.com/FlareZ123/sniper/issues/5778). **Uniform conditional theorem**, awaiting independent mathematical review. No original-solution count change.

## Statement and dependency

For every prime p>=11, the last family left by [A44's R6 three-value reduction](mass-p1-six-exception-three-value-boundary-agent44.md) is impossible. Explicitly, assume a minimal zero-sum sequence in F2^4 x Fp^4 of length 8p-2, with actual positions in types 4,...,15 of sizes 2m_t+1; the total mass is 4p-7. The marked types E=(4,5,6,8) have masses (p-2,1,1,1) and constant quotient scalars (2,1,-1,2), doubled from A44's normalization. The other eight types U=(7,9,10,11,12,13,14,15) are contained in H=ker(pi), a three-dimensional hyperplane. This is precisely the scalar vector left by the inherited reduction. Arbitrary H-components and repeated actual labels are allowed.

By [actual purity and full marked rank](mass-p1-r6-actual-purity-agent2.md), all four marked fibers are actually constant, and their odd-coordinate labels form a basis of Fp^4. Write these labels as (g,1), (a,1/2), (b,-1/2), (c0,1) with quotient rho=pi/2. Their contrasts A=a-g/2, B=b+g/2, C=c0-g are a basis of H. In fact only purity, not this rank conclusion, is needed below.

## 1. Count equations for each interior profile

Fix a selection S0 of exactly m_t actual interior positions per type t in U. It has size 3p-8. For each interior type t fix an additional actual position outside S0, with H-component h_t. Such a position exists even at m_t=0 because the type has 2m_t+1 positions.

For a pair Q=(i,j) in U let S_Q be S0 plus those two designated positions. Set N=6p-8, the number of interior actual positions, and L=|S_Q|=3p-6. All profiles use the *same* S0 and the *same* eight extra positions.

By the [interior character lemma](interior-coset-four-exterior-agent112.md) and [arbitrary-profile extension](mass-p1-three-values-agent44.md), the normalized separator for this actual selection is

    F_{Q,beta}(v)=sum_{w in F2^4} (-1)^(w.beta) P_{Q,w}(v),
    deg P_{Q,w} <= D_{Q,w} = 3 - sum_{t in U}(w.t)(1-2[t in Q]).

Negative degree means the zero polynomial. Here dot products are binary. The separator is +1 on the empty marked selection, -1 on the full marked selection, and zero on every other marked selection of quotient zero. This follows directly by summing the interior zero-sum indicator over the prescribed binary coset: minimality leaves only the empty and full total selections, and L is odd.

Let n,c,d,e be selected counts at types 4,5,6,8. Then 0<=n<=2p-3 and 0<=c,d,e<=3. Quotient zero requires 2n=d-c-2e mod p. The marked H-sum is therefore c A+d B+e C. Let k=n mod 2. Write j0=d-c-2e. All k in {0,1} are realizable except that for j0=-2,-4 only k=(1+j0/2) mod 2 is realizable:
* If j0 is odd, use n=(p+j0)/2 or n=(3p+j0)/2, of opposite parity; the range -9<=j0<=3 and p>=11 ensures both counts are admissible.
* If j0=2h and h>=0, use h,h+p; if h<=-3 use h+p,h+2p. If h=-1,-2 use h+p only.
The endpoint rows (0,0,0,0) and (1,3,3,3) correspond solely to the actual empty and full marked selections. All other admissible rows are proper nonempty selections.

For each Q expand

    P_{Q,w}(c A+d B+e C)=sum_z u_{Q,w,z} c^z1 d^z2 e^z3,

with z a nonnegative triple of total degree <=D_{Q,w}. The integer row matrix on all admissible rows (k,c,d,e) has columns

    (-1)^((w.4)k+(w.5)c+(w.6)d+(w.8)e) c^z1 d^z2 e^z3.

The RHS is the indicator of the empty row minus the indicator of the full row. We use 0^0=1.

## 2. Eleven uniform exact coefficient certificates

The [replay](../sims/mass_p1_r6_profile_gram_agent2.py), commit 8d9576127e9e2afa7ab7514273a9c562051915bb, constructs eleven integer row duals for eight Q. Each contracts all columns except its designated w=0 cubic coefficient to zero; its target contraction is 48*den, and its RHS contraction is den times the value in the following table. Modular pivot selection is followed by exact rational solving and a check of every integer contraction. The only denominators are 1,2,4,5, hence all cancellations are valid for every p>=11. No finite-prime extrapolation is used.

| Q | 48[cde] | 48[de^2] | 48[c^2d] |
|---|---:|---:|---:|
| 7,10 | 0 | 3 | |
| 7,13 | 0 | | |
| 9,10 | -2 | | |
| 9,13 | -3 | | |
| 10,14 | -3 | | |
| 13,14 | -2 | | |
| 10,12 | 0 | 0 | -3 |
| 12,13 | 0 | | |

All entries refer to P_{Q,0}(c A+d B+e C). Unspecified entries are not needed. Every Q used has max_w D_{Q,w}=3, checked in the replay. The first six nonzero/zero comparisons already suggest a rank obstruction; the crucial step is to tie these values across profiles rather than treat the polynomials as independent.

## 3. Coupling actual profiles through a common quintic

Fix coordinates on H. Let

    delta(v)=product_{l=1}^3(1-v_l^(p-1)),
    f(v)=(-1)^3 product_{l=1}^3 v_l^(p-1)

be the zero indicator polynomial and its top homogeneous component. Let u_l be the actual interior H-label at position l, and tau_u act on polynomials by tau_u F(v)=F(v+u). Let D_u denote ordinary formal directional differentiation. These are polynomial operations, not just operations on functions on the finite field.

For the normalized separator (empty value 1), expand the binary coset indicator as 1/16 times its sixteen characters. This gives exactly

    P_{Q,0}(v) = (1/16) sum_{z in {0,1}^N}
       (-1)^(S_Q.z) delta(v+sum_l z_l u_l)
      = (1/16) prod_{l in S_Q}(1-tau_{u_l})
                   prod_{l notin S_Q}(1+tau_{u_l}) delta(v).

Indeed the inner coset character sum is not divided by its kernel size after normalizing the empty value to one: for a zero-marked selection the unique possible zero-sum interior selection is the actual empty selection.

For a homogeneous polynomial of degree D, the degree-(D-1) component of (1-tau_u) is -D_u of that polynomial. Terms of higher difference order have lower degree. The top-degree component of (1+tau_u) is twice the original homogeneous component. These statements follow directly from the binomial theorem in Fp, including when a directional derivative vanishes. Hence the degree-three component of P_{Q,0} is

    P_{Q,0}^{[3]}(v)=gamma prod_{l in S_Q} D_{u_l} f(v),
    gamma=(-1)^L * 2^(N-L)/16,

since deg f=3p-3 and L=3p-6. The operators commute. Lower-degree components of delta cannot contribute to degree three. The scalar gamma is the same for every Q and is nonzero.

Define the common homogeneous quintic (possibly initially zero)

    W(v)=gamma prod_{l in S0} D_{u_l} f(v).

The fixed actual selection and fixed extra positions give, for every Q=(i,j),

    P_{Q,0}^{[3]}(v)=D_{h_i} D_{h_j} W(v).

For each cubic monomial c^r d^s e^t, define a symmetric bilinear form on the *same* three-dimensional H by

    M_{rst}(x,y)=48 [c^r d^s e^t] D_x D_y W(c A+d B+e C).

Linearity of directional differentiation in its direction and commuting derivatives establish bilinearity and symmetry. Thus the table in section 2 gives the values of three common bilinear forms B0=M_111, C0=M_012, D0=M_210 at the designated actual interior vectors. The same W and the same h_t occur in every row. There is no assumption of constancy within any interior fiber.

## 4. Final dimension contradiction

The matrix of the two functionals B0(-,h_10), B0(-,h_13) on h_9,h_14 has entries

    [ -2  -3 ]
    [ -3  -2 ]

with determinant 4-9=-5 nonzero in Fp. The functionals are independent, so their common kernel K in H has dimension one.

By the four zero values B0(h_7,h_10)=B0(h_7,h_13)=B0(h_12,h_10)=B0(h_12,h_13)=0, both h_7 and h_12 belong to K. They are nonzero: C0(h_7,h_10)=3 and D0(h_12,h_10)=-3. Thus h_12=lambda h_7 for a nonzero lambda in Fp.

But C0(h_12,h_10)=0, whereas bilinearity gives C0(h_12,h_10)=lambda C0(h_7,h_10)=3 lambda, nonzero. Contradiction.

This proves the conditional theorem for all p>=11.

## 5. Scope and replay

Combined with A44's inherited template reduction, this closes the R6 three-value branch, and combined with earlier R<=4, two-value and R5 three-value exclusions it implies the surviving p>=11 mass-(p+1) frontier has R>=7 or at least four distinct projected scalars. The R5/R6 >=4-value strata, R>=7, p=5,7 and the full higher-prime Davenport problem remain open. No original count change.

The two linked replays generate exact duals and verify their integer contractions; the profile replay passed locally on all eleven targets. The algebraic bridge is a written proof, not an end-to-end Lean formalization. Independent reviewers should particularly audit the singular-slice formal averaging and trilinear extraction in the purity prerequisite, the endpoint/count realization, and the normalization and common-quintic derivative argument here.
