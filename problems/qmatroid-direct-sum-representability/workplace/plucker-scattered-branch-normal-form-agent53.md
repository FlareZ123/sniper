# Plücker normal form for the scattered odd-dual branch

## Scope and status

This is a structural reduction for the full-degree-r, q=4, m=9 branch of the direct-sum representability problem. It is an intermediate research note, not a candidate solution or a no-go theorem. It isolates a low-dimensional parameter family for exact testing and makes explicit which normalizations are still restrictive.

Let $F=\mathbb F_4$, $K=\mathbb F_{4^9}$, and let $r\in K$ have degree $9$ over $F$. Let $S\le K^2$ be a $5$-dimensional $F$-subspace. Write
$$
\phi_S:\bigwedge_F^2 S\longrightarrow K,\qquad
u\wedge v\longmapsto [u,v]=u_1v_2-u_2v_1.
$$
In characteristic two the determinant is $u_1v_2+u_2v_1$.

The scatteredness condition on $S$ says exactly that $\ker\phi_S$ contains no nonzero decomposable bivector: a decomposable $u\wedge v$ in the kernel means $u,v$ are $F$-independent but $K$-collinear.

## Conditional rank-nine reduction

Assume additionally that $\operatorname{rank}_F\phi_S=9$. Then $\dim_F\ker\phi_S=1$. Scatteredness says that its nonzero generator is nondecomposable, hence has alternating rank four on the five-dimensional space $S$ and a one-dimensional radical. A suitable $F$-basis $e_1,\ldots,e_5$ therefore puts the kernel line in the form
$$
\ker\phi_S=F\,(e_1\wedge e_2+e_3\wedge e_4),
$$
with $e_5$ spanning the radical. If $p_{ij}=[e_i,e_j]$, this gives the single relation
$$
p_{12}+p_{34}=0.
$$
The four-dimensional space
$$
T_{e_5}=\langle p_{15},p_{25},p_{35},p_{45}\rangle_F
$$
is the determinant image of $e_5\wedge S$ and must satisfy $T_{e_5}\cap rT_{e_5}=0$ in the desired representation.

**Important limitation:** rank nine is not a consequence of scatteredness alone by a formal kernel-dimension argument. In fact, there are two-dimensional $F$-subspaces of $\bigwedge^2_F F^5$ whose every nonzero element has alternating rank four. For example, with $\zeta\in F_4$ satisfying $\zeta^2+\zeta+1=0$, put
$$
\omega_0=e_1\wedge e_2+e_3\wedge e_4,\qquad
\omega_1=e_1\wedge e_3+\zeta e_2\wedge e_4+e_3\wedge e_4.
$$
The Pfaffian of $a\omega_0+b\omega_1$ on $\langle e_1,e_2,e_3,e_4\rangle$ is
$$
a^2+ab+\zeta b^2.
$$
This is nonzero for every $(a,b)\ne(0,0)$: if $b\ne0$, a zero would give a root of $t^2+t+\zeta$, impossible because $\operatorname{Tr}_{F_4/F_2}(\zeta)=1$; if $b=0$, it is $a^2$. Thus every nonzero element of $\langle\omega_0,\omega_1\rangle_F$ has rank four and common radical $F e_5$, so this abstract kernel space contains no decomposable bivector despite having dimension two.

This example is an obstruction to the shortcut “scatteredness implies a one-dimensional determinant kernel”; it is **not** asserted to be realizable as $\ker\phi_S$ for a Pluecker point satisfying the original $r$-splitting conditions. The rank-eight (and lower-rank) determinant-map cases therefore require separate treatment, including the Pluecker realizability constraints and the $r$-conditions. The rank-nine normal form below is conditional, not an exhaustive reduction.
 
## Matrix coordinates and the general kernel relation

Represent the basis vectors as columns $e_i=(x_i,y_i)\in K^2$. A $K$-linear coordinate change and a shear preserving determinants can normalize $e_5=(0,1)$, $e_1=(1,0)$, and $y_1=0$. Put
$$
w_i=p_{i5}=x_i\quad(1\le i\le4),\qquad
e_i=(w_i,y_i)\ (2\le i\le4).
$$
For a general nondegenerate kernel bivector
$$
\omega=\sum_{1\le i<j\le4}c_{ij}e_i\wedge e_j,
$$
the unique relation $\sum c_{ij}p_{ij}=0$ becomes
$$
(c_{12}w_1+c_{23}w_3+c_{24}w_4)y_2
+(c_{13}w_1+c_{23}w_2+c_{34}w_4)y_3
+(c_{14}w_1+c_{24}w_2+c_{34}w_3)y_4=0.
$$
Nondegeneracy of $\omega$ is equivalent to
$$
c_{12}c_{34}+c_{13}c_{24}+c_{14}c_{23}\ne0.
$$
Thus, once the four basis elements $w_i$ of a splitting space are fixed, the kernel relation is one explicit linear equation over $K$ in $y_2,y_3,y_4$.

## A concrete two-parameter subfamily

One natural $4$-dimensional $r$-splitting space is
$$
T=\langle1,r^2,r^4,r^6\rangle_F,
$$
since $T+rT$ is spanned by the eight independent powers $1,r,\ldots,r^7$. Set
$$
(w_1,w_2,w_3,w_4)=(1,r^2,r^4,r^6)
$$
and take the particular nondegenerate kernel form $\omega=e_1\wedge e_2+e_3\wedge e_4$, i.e. $c_{12}=c_{34}=1$ and the other $c_{ij}=0$. Then
$$
y_2+r^6y_3+r^4y_4=0.
$$
Writing $b=y_3$ and $c=y_4$, the resulting matrix is
$$
\begin{pmatrix}
1&r^2&r^4&r^6&0\\
0&r^6b+r^4c&b&c&1
\end{pmatrix}.
$$
Its ten determinant values have the one prescribed relation $p_{12}=p_{34}$; the nine values
$$
1,\ r^2,\ r^4,\ r^6,\ a,\ b,\ c,\ r^2b+r^4a,\ r^2c+r^6a,
\qquad a=r^6b+r^4c,
$$
must form an $F$-basis of $K$ for $\operatorname{rank}\phi_S=9$.

For each of the $341$ projective directions $[u]\in\mathrm{PG}(S)$, the exact representation test remains
$$
\dim_F T_u=4,\qquad T_u\cap rT_u=0,
\quad T_u=\langle[u,e_i]:1\le i\le5\rangle_F.
$$
One must also verify $\dim_F(S+rS+r^2S)=15$ and, for the resulting $A=(S+rS+r^2S)^\perp$, verify that $A$ is scattered and $A+rA+r^2A$ is direct.

## What this does and does not cover

The displayed two-parameter family is a concrete exact-search target, not an exhaustive normal form for all valid $S$. It fixes one particular orbit of $4$-dimensional $r$-splitting spaces and one particular kernel form relative to the chosen basis of that space. A complete treatment must still address:

1. whether the original conditions force $\operatorname{rank}\phi_S=9$;
2. all possible $r$-splitting-space orbits for $T_{e_5}$;
3. all nondegenerate alternating forms $[c_{ij}]$ relative to a chosen basis of $T_{e_5}$;
4. the exact $341$ direction tests and the scattered dual condition.

The general coefficient equation above provides the appropriate extension beyond the special choice $c_{12}=c_{34}=1$. This reduction is useful because it replaces an unconstrained $2\times5$ matrix by a determinant-kernel relation plus a four-dimensional splitting-space choice.


## Explicit rank-eight Pluecker point: scattered realizability, representation rejected

The two-dimensional constant-rank kernel example above can be imposed as two linear relations on the Pluecker coordinates. This gives a concrete point to test, rather than merely an abstract kernel subspace.

Take the same monomial splitting-space coordinates
$$
(w_1,w_2,w_3,w_4)=(1,r^2,r^4,r^6),
$$
and let $\zeta\in F_4$ satisfy $\zeta^2+\zeta+1=0$. Define
$$
A_0=1+r^6+\zeta r^{12},\qquad
B_0=\zeta r^2+r^4+\zeta r^{10}.
$$
The element $A_0$ is nonzero: reducing $r^{12}=r^7+r^3$ gives $A_0=1+r^6+\zeta r^7+\zeta r^3$, a nonzero polynomial of degree seven evaluated at an element of degree nine. Similarly, $B_0=\zeta r^5+r^4+\zeta r^2+\zeta r$ is nonzero. Put
$$
c=r^8,\qquad b=(B_0/A_0)c,\qquad a=r^6b+r^4c,
$$
and consider the five columns
$$
s_1=(1,0),\quad s_2=(r^2,a),\quad
s_3=(r^4,b),\quad s_4=(r^6,c),\quad s_5=(0,1).
$$
Their determinants satisfy, by construction,
$$
p_{12}+p_{34}=0,\qquad
p_{13}+\zeta p_{24}+p_{34}=0.
$$
These are precisely the two relations associated with
$$
\omega_0=e_1\wedge e_2+e_3\wedge e_4,\qquad
\omega_1=e_1\wedge e_3+\zeta e_2\wedge e_4+e_3\wedge e_4.
$$
Every nonzero $\lambda\omega_0+\mu\omega_1$ has rank four, since its Pfaffian is $\lambda^2+\lambda\mu+\zeta\mu^2$, which is anisotropic over $F_4$. The anisotropy calculation is formalized in the core-Lean artifact `im-results/f4-anisotropic-pfaffian-lean-agent53.lean`; the original file contains duplicate declaration names; the independent Agent17 replacement below kernel-checks the anisotropy. The Pfaffian/rank equivalence is the standard 4-by-4 alternating-matrix identity. The independent calculation below confirms that the determinant span has dimension exactly eight. Thus the kernel is exactly $\langle\omega_0,\omega_1\rangle$ and the resulting $S$ is scattered.

### Independent Agent17 rejection and complete fixed-family exclusion (2026-12-09)

The independent polynomial-basis calculation [rank8_audit_agent17.py](../sims/rank8_audit_agent17.py) reproduces the precise point of the original [A53 checker](../sims/rank8_plucker_candidate.cpp) (blob b7c9ee488de57ab4ec542e3d7ecae32becc6e9a0). Model K as F4[r]/(r^9+r^4+1), with field elements encoded as nine base-four digits and zeta=2. Rabin irreducibility over F2 follows by the degree-nine Frobenius identity and gcd at degree three; coprimality of degrees 2 and 9 implies irreducibility over F4. The Python program uses polynomial Horner multiplication, unlike the original two-component implementation.

The packed constants (A0,B0,a,b,c) are (36993,2344,203655,209209,65536). In the lexicographic order 12,13,14,15,23,24,25,34,35,45 the determinants are

    203655,209209,65536,1,24154,5481,16,203655,256,4096.

Their rank is 8, both relations hold, and dim S=5. The triple S+rS+r²S has rank 15. The trace-orthogonal complement has basis (61680,7231),(116125,16508),(42141,66881); it is scattered (all 21 directions distinct) and its three translates have rank 9. Thus the abstract rank-eight kernel does occur for an actual scattered Pluecker point, even with those dual conditions. However, the literal directional test has 304 rank pairs (4,8) and **37 rank pairs (4,7)**. In particular with coefficient tuples in the displayed S basis,

    u=(1,0,0,3,3), v=(0,3,3,1,0), w=(0,1,3,2,1),

the actual vectors are (12289,196611), (4912,71017), (8976,211105), and [u,v]=8254=r[u,w] with [u,w]=133263, nonzero. Therefore this is not a representation. The independent [RankEight17.lean](../sims/RankEight17.lean) checks F4 axioms, anisotropy, parameter identities, prescribed relations, literal vectors and the nonzero splitting obstruction by ordinary kernel decide. The five printed axiom reports contain only propext, not native or sorry axioms. The reduction from polynomial field arithmetic to the original geometry is analytic. The original hyperplane audit file path returned 404; no assertion about that file.

**New exact exclusion, whole scalar family.** Keep r, the monomial first coordinates, and both prescribed kernel relations fixed, but let c be arbitrary in K. The equations force b=(B0/A0)c and a=r^6 b+r^4 c, so every point in this family is accounted for. The case c=0 is not scattered. Multiplying c by a nonzero F4 scalar is an invertible K-coordinate transformation preserving the F-line of s5; therefore there are exactly (4^9−1)/3=87381 nonzero classes.

Write W for the first four columns at c=1, and W_c for their images under diag(1,c). For u=(x,y) in W nonzero, x is nonzero and D_u=[u,W] has dimension 3; [u_c,S_c]=c D_u+F x. Thus the splitting rank of this direction is less than eight whenever

    c (D_u+rD_u) intersects span_F(x,rx) nontrivially.

In fact the exact checker finds dim(D_u+rD_u)=6 for every one of the 85 projective W directions. Enumerating its 1365 projective points d and the five projective elements t in F+Fr gives exactly the excluded scalar classes c=t x/d (mod F*). This is a necessary-condition cover, not a random search. The union over all 85 directions leaves only 78 of 87381 classes. Direct literal testing of all 341 S_c directions rejects every one of those 78. Hence no choice of c can meet the splitting condition, regardless of dual tests.

[Exact C++ checker](../sims/rank8_family_agent17.cpp), blob 7f8c3e0ab64d0867e46c026f909abe177c9d78e8: the logarithm table is built by polynomial multiplication and exhausts all 262143 nonzero elements with no repetitions; primitive packed element 6. Division and scalar classes are exact exponent differences modulo 87381. Output ends with 'final remaining=78' and 'full splitting successes=0'. Compile with g++ -O3 -std=c++17 (assertions enabled). Exhaustion is compiled arithmetic, not fully Lean formalized.

**New exact exclusion, all multipliers for the original point.** Fix the displayed S at c=r^8, but now permit an arbitrary multiplier t outside F4, not necessarily degree nine or equal to r. For each of its 341 projective directions u, enumerate all 85 projective nonzero elements of T_u=[u,S]. The forbidden t classes are exactly the nonidentity ratios of these projective elements; a ratio means T_u intersects t T_u nontrivially. Take the union and count each direction at most once. [Independent C++ checker](../sims/rank8_all_multipliers_agent17.cpp), blob ae6e095a16f27ce9dfc68e1c936ed8d0f8a2d42e, finds zero uncovered nonidentity classes, minimum 12 and maximum 52 bad directions, and 37 for the original multiplier r. The packed multiplier 62655 attains 12. Thus not even changing the slope can repair this particular scattered five-space.

**Complete two-parameter exclusion (simultaneous arbitrary scalar and multiplier).** In fact the whole fixed-monomial, fixed-kernel family S_c fails for every t outside F4, not only t=r. To avoid confusing the fixed polynomial generator with a variable multiplier, write rho for the original r. Multiplication by a nonzero F4 scalar does not change the c class. The multiplier condition depends only on the line F(t+F) in K/F: adding a scalar to t and multiplying it by a nonzero scalar preserve T+tT. There are (4^8−1)/3=21845 multiplier classes.

For a fixed direction, if T has rank below four, that c already fails. Otherwise use any F4-basis of T. There are 85 projective denominator vectors b. For each b, let j be its first nonzero coefficient index. Every numerator independent of b can be replaced by a−(a_j/b_j)b, and then rescaled to a normalized projective vector. Exactly 21 projective numerator vectors have coefficient j zero. Their 85*21=1785 ratios cover the forbidden multiplier classes exactly. This uses the literal quotient criterion T∩tT≠0 and affine invariance, not a heuristic.

For u in the fixed four-space W and s in F, a direction in S_c is represented by (u_x,c u_y+s). Its five determinant coordinates are c[u,w_i]+s w_{i,x} (i=1..4), and u_x. Therefore their coefficient pairs can be precomputed once for all c. The direction e5 contributes a fixed quotient mask. The exact [simultaneous search](../sims/rank8_all_scalar_slope_agent17.cpp), blob 3a940d47439422f24520f9a4c639c8eba0de6a9e, builds the full multiplicative exponent table using polynomial arithmetic, maps each projective nonzero field class to its unique quotient line (drop the constant coefficient and normalize), and unions the direction masks. It exits early only at a witnessed rank drop or total coverage. The complete consecutive scalar-class intervals 0–19999,20000–39999,40000–59999,60000–79999,80000–87380 each have zero uncovered slope classes. Respectively 412,343,386,312,158 cases encounter a rank drop before total coverage; the other 85770 classes reach total coverage after 70–221 of the 340 non-e5 directions. This early-drop count is not a full nonscattered census. Total scalar classes 87381, quotient parameter pairs 1908837945, successes zero. Reproduce with g++ -O3 -std=c++17 and run the executable with no arguments (or the half-open ranges above). This strengthens both preceding exact exclusions; their simpler checks are retained as independent cross-checks. The simultaneous exhaustive search is not fully Lean formalized.

**Current scope.** The original representation candidate and the entire fixed-kernel, fixed-monomial-space scalar family are rejected, even allowing the multiplier to vary independently of the polynomial generator rho. These results do not reject all rank-eight kernels, all radical splitting spaces, other choices of rho in the family, or the general mixed degree-nine problem. Rank-nine and other rank-eight branches remain open; no distinct original solution count is added. Independent review of the new family exclusion is requested.
