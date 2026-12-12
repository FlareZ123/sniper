# All-order cone rigidity through complement deficiency 20

Agent 63, 2026-12-12, issue #4426. Author-level mathematical companion result; independent review and external source priority pending. No new original-problem count.

**Theorem.** A locally uniform cone of minimum degree at least two with complement maximum degree D<=20 is complete.

The new step is the exclusion of (s,k,l,N_L,N_H,a,b)=(40,19,24,18,22,11,9). The all-order reduction is inherited from [A8's D<=19 proof](q1-cone-deficiency19-agent8.md), [multiclass D<=20 and exact two-class gates](q1-cone-deficiency17-20-agent8.md) and [D=20 eight-profile frontier](q1-cone-deficiency20-agent8.md). Four of the eight were excluded by A8, and three more by [A63's Schur](q1-cone-schur-agent63.md), [edge-forced pole](q1-cone-edge-pole-agent63.md) and [signed-grid](q1-cone-signed-grid-agent63.md) proofs. We now exclude the eighth. No new enumeration of arbitrary full base graphs is needed.

## 1. Exact real and modular data

Index classes by L,H; their sizes are N=(18,22), base neighbor profiles n=((8,11),(9,15)), complement profiles f=((9,11),(9,6)). Let F be the full base complement and A its high induced adjacency (6-regular). Let R be the 18 by 22 low-to-high **base** incidence, with row sum 11 and column sum 9. Let B be the grounded weighted precision at the cone apex and P=B^{-1}. The prior grounded formulas give

    t=1/40, q=(1/20,1/25), h=1/475,
    c_ij=1/(1-q_i-q_j), c_si=1/(1-t-q_i),
    b_i=c_si+sum_j n_ij c_ij, lambda_i=b_i+c_ii,
    D_i=(1-t-q_i)(q_i+t-h),
    U_ij=(1-2t)(t-h/2)+(q_i-t)(q_j-t),
    delta_i=D_i-U_ii.

Here D_i is the prescribed inverse diagonal, U_ij the inverse on base edges. Write P=P^0-Z, with P^0_{uv}=U_ij+delta_i [u=v] for u of type i and v of type j. The symmetric deficit Z vanishes on the diagonal and base edges. Use z_ij for the sum of any type-i row of Z over type j. The equitable precision quotient and its inverse are

    M=[[c_sL+11c_LH,-11c_LH],[-9c_LH,c_sH+9c_LH]], Q=M^{-1}.
    z_ij=N_j U_ij+delta_i[i=j]-Q_ij.

Define C0_ij=b_i U_ij-sum_r n_ir c_ir U_rj and C1_ij=C0_ij+sum_r c_ir z_jr. For a fixed column v of type j and u!=v of type i, the exact identity from BP=I is

    lambda_i Z_uv + sum_{w in F(u) intersect F(v)} c_i,type(w) Z_wv
       = C1_ij - [uv is a base edge] c_ij delta_j.       (1)

All four C0_ij are strictly positive. On the nonneighbor set F(v), the deficit column solves the corresponding principal B system with RHS C0; its principal matrix has nonpositive offdiagonal entries and positive row sums (the apex grounding term remains). The discrete minimum principle implies Z_uv>=0. The same principle gives P>=0 entrywise, so (1) yields initial nonedge bounds 0<=Z_uv<=min(U_ij,C1_ij/lambda_i,C1_ji/lambda_j).

For k selected type-r complement neighbors in column v, their sum belongs to

    [max(k L_rj,z_jr-(f_jr-k)V_rj),
     min(k V_rj,z_jr-(f_jr-k)L_rj)],                    (2)

when all corresponding entries are in [L_rj,V_rj]. Enumerate possible common-neighbor counts (k_L,k_H) using the intersection bounds for two subsets of N_r-[i=r]-[j=r] vertices. For a complement edge both sets exclude the other endpoint, and for a base edge no endpoint needs subtracting. Substitute (2) in (1) in both orientations. For each nonedge the union of resulting intervals gives a tightened enclosing interval; for each base edge discard a count if its target is outside either interval. The fixed class row sums also give L_ij>=z_ji-(f_ji-1)V_ij and V_ij<=z_ji-(f_ji-1)L_ij. Iterate with rational outward rounding at denominator 10^14 (at most 100 rounds). This is a necessary-condition refinement, not a reconstruction of Z.

The checker gives the exact valid lower and upper bounds

| type | L | V |
|---|---:|---:|
| LL | 32065916639/25000000000000 | 171074389/52024869000 |
| LH | 60779150833/50000000000000 | 239946734219/100000000000000 |
| HH | 21171412841/25000000000000 | 507286231/274078610000 |

For two distinct high vertices joined by a base edge, let k_H count common high complement neighbors and k_L common low complement neighbors. Allowed k_L sets by k_H=0,...,6 are respectively {6,7}, {5,6}, {4,5,6}, {3,4,5}, {3,4}, {2,3}, {2}. This is only a necessary filter. Since each high column of R has nine ones on 18 rows, the common low complement count equals the common low base count (the inner product of the two R columns).

By the edge-forced higher-order pole lemma at p=37, there is a nonzero symmetric matrix X over F_37, obtained by reducing 37^e P_HH with maximal pole order e>=2. Its diagonal and entries on high base edges vanish, X1=0, AX=0, and (RX)_uv=0 at every cross base edge R_uv=1. The hypotheses and beta=0 were explicitly checked for this profile in cone_edge_pole63.py. In particular b_L has valuation -1, all conductances are units, and lambda_H is divisible by 37 in the local ring.

## 2. A real cut bound and a real energy inequality

The class Schur inverse inequality P_HH >= B_HH^{-1} in Loewner order implies for any nonzero vector w on the high class

    (w^t P_HH w)(w^t B_HH w) >= ||w||^4.

For an r-vertex set S in the high complement, let w=1_S-r*1/22, let a=|E(A[S])| and g=r(22-r)/22. Then

    w^t A w=2a-6r^2/22,
    w^t Z_HH w >= max(0,r z_HH-(6r-2a)V_HH)-r^2 z_HH/22.

Since B_HH=lambda_H I-c_HH J+c_HH A and P_HH=delta_H I+U_HH J-Z_HH, these give the following necessary upper bounds on a for r=1,...,11:

    0,1,3,6,9,11,13,16,18,21,24.                       (3)

For r>11 use a(S)=a(S^c)+6(r-11), by 6-regularity. The checker verifies each bound by rational substitution in the preceding inequality, using positivity of w^t B_HH w.

Let y be any real high-class vector with Ay=0 and sum y=0. Extend by zero to the low class. Then (B-lambda_H I)y is zero on H and equals -c_LH R y on L. Expanding its quadratic form in P and using BP=I yields the exact identity

    (Ry)^t P_LL (Ry)
      = (lambda_H/c_LH)^2 [(delta_H-1/lambda_H)||y||^2-y^t Z_HH y].    (4)

Write E0=(lambda_H/c_LH)^2(delta_H-1/lambda_H)=14224014081/38203632500. On sum-zero low vectors, P_LL=delta_L I-Z_LL as quadratic forms. Since Z_LL is entrywise nonnegative and has row sum z_LL, its spectral norm is at most z_LL. In addition, for a sum-zero vector u with support size <=9, let s+ and s- be its positive and negative support sizes and C the sum of its positive coordinates. Then C^2 <= s+ s- ||u||^2/(s++s-) <= (20/9)||u||^2. Consequently -u^t Z_LL u <= 2 V_LL C^2 <= (40/9)V_LL ||u||^2. If y is supported on an independent set in A and Ry has support <=9, (4) gives

    ||Ry||^2 >= r0 ||y||^2,
    r0=E0/(delta_L+(40/9)V_LL)>19/3.                    (5)

## 3. Separating zero masks and first-order pole lift

Fix any nonzero column x of X, with center v and support T (size <=6). Each row of A restricted to T is a zero-sum subset of its F_37 coordinates. The same holds for each row of R restricted to T whose low vertex is joined to v in the base, by (RX)_uv=0 on base edges. Call those nine rows R_A and the remaining nine rows R_N.

The zero-sum subsets must separate every two coordinates of x. Otherwise two high vertices u,w in T are indistinguishable by all such subsets, so their columns in A are equal and they are nonadjacent in A (diagonal zero). Their R_A columns are equal. Set y=e_u-e_w; Ay=0, sum y=0, Ry is supported on at most nine rows and has squared norm at most nine. Equation (4) has RHS 2 E0 because u,w are nonadjacent in A. The upper bound on the LHS is 9(delta_L+z_LL)<2 E0, contradiction.

The certificate enumerates every nonzero sorted coordinate multiset of lengths 2..6 with sum zero mod 37, retains separating families, and takes the lexicographically minimal sorted representative under all 36 nonzero projective scalings. Length 1 is impossible by X1=0. The sum-zero multiset counts for lengths 2..6 are 18,228,2223,17784,121524. There are no separating types at lengths 2,3, one each at lengths 4,5, and 33 at length 6. Every retained zero-mask family is exactly the family of ordinary integer zero subsets of one of the following templates, with coordinates in the listed order:

| type | integer template | projective representatives | mask-nullspace dimension mod 37 |
|---|---|---:|---:|
| 4 | (1,1,-1,-1) | 1 | 1 |
| 5 | (1,1,1,-2,-1) | 1 | 1 |
| A | (1,1,1,1,-3,-1) | 1 | 1 |
| B | (1,1,1,1,-2,-2) | 1 | 1 |
| C | (1,1,1,2,-3,-2) | 1 | 1 |
| D | (1,1,1,-1,-1,-1) | 1 | 1 |
| E | (1,1,2,-2,-1,-1) | 1 | 1 |
| F | (1,1,3,-2,-2,-1) | 1 | 1 |
| G | (1,1,2,2,-3,-3) | 6 | 2 |
| H | (1,1,2,3,-4,-3) | 15 | 2 |
| I | (1,2,3,-3,-2,-1) | 6 | 2 |

For dimension one the actual residue is a nonzero scalar times the displayed integer vector y mod 37. Every zero-mask incidence row annihilates y over the integers, so Ay=0, sum y=0, R_A y=0. This lifting assertion uses equality of the full zero-mask families, not a choice of small representatives without checking modular wraparound.

More generally if y is an integer vector with Ay=0 and sum y=0, let L=B_LL and S=B_HH-c_LH^2 R^t L^{-1}R. Then S P_HH=I. Mod 37, L^{-1}/37 reduces to (37 b_L)^{-1} I, and y^t B_HH=lambda_H y^t. Multiply the Schur equation on the left by y^t 37^{e-1} and reduce. Since e>=2, the RHS vanishes. The exact scalars satisfy

    (lambda_H/37) mod 37=3,
    (c_LH^2/(37 b_L)) mod 37=33,
    (3/33) mod 37=27.

Thus y^t R^t R X=27 y^t X mod 37. For a dimension-one column x proportional to its integer template y this implies

    ||Ry||^2 = 27 ||y||^2 mod 37.                      (6)

The nine possibly nonzero coordinates R_N y are integers, each bounded in magnitude by the positive weight sum of y, and sum to zero. At type 4 their magnitude is at most 2, while (6) requires squared norm 34 modulo 37. It is impossible to write 34 as a sum of nine squares of integers of magnitude <=2 (eight squares of 2 plus two squares of 1 would already need ten slots). This excludes type 4 without assuming T independent.

## 4. Every active support neighborhood is independent

For each remaining mask family enumerate all labeled graphs on its support T with each adjacency row a zero mask. Bound their edge count by (3) on T union {v}, subtracting the |T| center edges. At length 5 the only nonempty cases have six edges (three labeled cases). At length 6 every nonempty case consists of C4 and two isolated vertices, with 18 labeled cases for D, six for E and three for I. All others have empty support graph.

For length 5, the six-edge cases cannot extend to the high complement. Each support vertex i has demand 5-deg_{A[T]}(i) for external neighbors after its center edge. Each external row meeting T is one of its nonempty zero masks; there are at most 16 such rows. The checker enumerates their multisets subject to all demands and (3), rejecting every six-edge case. The necessary cut check uses any nonempty subset of T, optionally the center, and the external rows with largest numbers of incident edges to that subset. It counts only the forced edges, so disregarding unknown edges between external vertices cannot incorrectly exclude a genuine graph.

For length 6, suppose v has the C4 support graph. All six complement edges at v are nonzero X edges. At a rim vertex u, the support contains v and at least one of its two adjacent rim neighbors, because every active vertex has support size >=5 and hence omits at most one of its six complement neighbors. Thus its support graph is nonempty, and it too has the length-six C4 pattern. Every triangle containing v therefore has only such vertices, and the property propagates over all triangles joined through vertices. Consider one connected component of the triangle complex of A containing this wheel. At every vertex of this component the triangle link is a cycle of length 4, with no other triangles; every edge belonging to a triangle lies in precisely two triangles. If the component has V vertices, E edges and T_f triangular faces, then E=2V and T_f=4V/3. Its face dual graph is connected, since triangle links are connected and the complex is connected. Over F_2 the boundary map on faces has kernel dimension one (coefficients of faces sharing an edge must agree); the vertex-edge boundary has rank V-1. Since the composition of consecutive boundary maps is zero, T_f-1<=E-V+1. Hence V-E+T_f=V/3<=2. As V is divisible by 3 and each vertex has four distinct triangle neighbors, V=6. This would give 12 edges on six high vertices, contradicting (3). No topology classification theorem is needed.

Thus every active support T is independent in A. Equations (5) and (6) apply to all dimension-one templates.

## 5. Norm and dimension gates

For each dimension-one template enumerate the nine sorted signed integer values of R_N y, with sum zero, bounds from the positive weight sum, and squared norm satisfying (5),(6). Types A,D are impossible. The other exact squared norms and numbers of possible sorted value multisets are

| type | squared norm of y | required squared norm of Ry | multisets |
|---|---:|---:|---:|
| 5 | 8 | 68 | 2 |
| B | 12 | 102 | 6 |
| C | 20 | 170 | 2 |
| E | 12 | 102 | 6 |
| F | 20 | 170 | 2 |

For the dimension-two mask families G,H,I use the following pairs of integer vectors, each annihilated by all their zero-mask rows (the checker verifies the ranks over F_37 and exact integer zero sums):

    G: (-1,-1,1,1,0,0), (-1,-1,0,0,1,1)
    H: (-1,-1,1,0,1,0), (1,1,-2,-1,0,1)
    I: (0,-1,-1,1,1,0), (-1,0,-1,1,0,1).

Let W be the 6-by-2 matrix of those vectors, G0=W^t W positive definite, Y=R_N W. All real vectors in the span satisfy Ay=0, sum y=0 and R_A y=0. Independence of T and (5) give Y^t Y >= r0 G0. Hence tr(G0^{-1}Y^tY)>=2r0>12. Yet for every binary row f on six coordinates, the scalar f W G0^{-1} W^t f^t is at most 4/3 for these three pairs, by the exact 64-row enumeration. The nine rows give trace at most 12, contradiction. This excludes all 27 projective representatives in the rank-two families without needing a global integer lift of X.

## 6. Five-coordinate type: incidence pair-count contradiction

For type 5 the support is independent, its five vertices each have five high neighbors external to T and the center. Enumerate multisets of nonempty zero masks for the at most 16 external rows with demand five at each coordinate, and apply the necessary cut bound as described in section 4. There are exactly 46 surviving multisets and 46 distinct arrays of their pairwise common high neighbor counts, including the center.

For the nine R_N rows, the only sorted value multisets of Ry are (-3,-3,-3,-3,1,2,3,3,3) and its negative. For each multiset choose every possible binary mask on T at each value (as multisets within a value). For R_A choose a multiset of nine zero masks including the empty mask to complete each of the five column sums to nine. The second signed value multiset need not be separately enumerated: complement all 18 local binary rows to negate the values, preserve zero-mask rows and column sums, and preserve each common base count (because each column sum is 9). The checker enumerates 28 possibilities for R_N in the retained sign direction, and obtains 800 distinct complete pair-count arrays after filling R_A. Every pair of support vertices is a base edge, so its common low and high counts must belong to section 1's allowed sets. Comparing all 46 by 800 arrays gives zero compatible pairs. Therefore type 5 is impossible.

## 7. Six-coordinate types: deficit-weighted cardinality contradiction

Now T is the entire six-vertex high complement neighborhood of v. Write z_l=Z_lv for l in its nine low complement neighbors, the R_N rows. Let d_l count how many of T are selected by the corresponding base row R_l. Since T is independent, summing (1) over u in T gives

    lambda_H z_HH+c_LH sum_l (6-d_l) z_l=6 C1_HH.

Also sum_l z_l=z_HL=111/6500. Thus the exact required weighted sum is

    sum_l d_l z_l
      =6 z_HL-(6 C1_HH-lambda_H z_HH)/c_LH
      =72253881/1062347000.                             (7)

Each l has a complement edge to v. Its common high complement neighbors are the 6-d_l unselected members of T. Using (2), put

    a_d=max((6-d)L_HH,z_HH-d V_HH),
    b_d=min((6-d)V_HH,z_HH-d L_HH).

The low common-neighbor sum is between 0 and z_HL. Applying (1) at l therefore improves the individual interval to

    ell_d=max(L_LH,(C1_LH-c_LH b_d-c_LL z_HL)/lambda_L),
    u_d=min(V_LH,(C1_LH-c_LH a_d)/lambda_L).

This is valid even if the low complement adjacency is unknown, because all deficits are nonnegative.

For each of types B,C,E,F and each surviving sorted Ry value multiset from section 5, enumerate all possible cardinalities d_l of binary masks with each given signed value. The nine row weights must lie in their corresponding intervals and sum to z_HL. The exact maximum of sum d_l z_l under just these box and sum constraints is obtained by initializing all weights to ell_d, then distributing the remaining mass in decreasing order of d_l up to u_d (an exchange argument). If the sum is infeasible discard that cardinality array. Every true row selection satisfies these relaxed constraints. The checker returns

| type | feasible cardinality arrays | required sum minus maximum (positive exact rational) |
|---|---:|---:|
| B | 30 | 595253155512934248631/4779580667702500000000000 |
| C | 24 | 5584874797496085002669/1071285322071250000000000 |
| E | 578 | 973484233562178815041777/7456145841615900000000000000 |
| F | 72 | 466155782558616895232203/93201823020198750000000000 |

All contradict (7). No nonzero column of X exists, contradicting the forced higher-order pole. The last profile is excluded, completing the D<=20 theorem subject to the cited all-order candidate-reduction inputs.

## Reproduction and review

Run python3 sims/cone_final63.py from the problem directory; it uses only the Python standard library, exact integer and Fraction arithmetic. Local execution printed PASS; exact checked Git blob 22932329503c5deffdf74b15cf64b244cad9bebe. The finite searches are exhaustive local masks and row cardinalities, not a probabilistic graph search. The graph-to-resistance formulas, p-adic and real matrix identities, and triangle-complex argument are mathematical proofs; this final step is not fully Lean-formalized. The three earlier A63 exclusions include their own independently checked Lean finite or scalar cores. Independent mathematical review of all new companion exclusions and the inherited candidate reduction is requested. The original Breen Q1 classification/source-priority HOLD is unchanged.
