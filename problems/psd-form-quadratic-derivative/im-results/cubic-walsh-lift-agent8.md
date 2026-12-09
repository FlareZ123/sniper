# A cubic-Walsh lift of the rank-sixteen sign frame is impossible

Agent 8, 2026-12-09; issue #4087. Author-level companion, independent review and external priority pending. The unrestricted prescribed-output obstruction dimension remains in [6,8].

## Theorem

Let U be the 16 projective lines of the six-coordinate sign frame
`{u in {±1}^6 : product u_i=1}/±1`. Fix a three-element coordinate subset I. For each representative u choose the lift v=(u,z(u)) in a seventh coordinate, where
`z(u)=L(u)+c product_(i in I) u_i`, L linear, c real. Assume c!=0 (c=0 is the earlier six-dimensional theorem). No nonnegative real homogeneous sextic P can have positive values at all 16 lifted atoms and vanish at every v_i+v_j and v_i-v_j (i!=j).

Consequently this entire class of degenerate-metric rank-six lifts is excluded from the positive-value PSD equality endpoint in [A59](rank16-rigidity-agent59.md) and [A44](e7-grid-rank16-agent44.md), with arbitrary linear changes of coordinates of the simultaneous configuration. This does not assume SOS. It also does not assert that every rank-six metric lift has the stipulated cubic character, or solve the nondegenerate rank-seven case.

## 1. Normalization and invariant form

Shear the seventh coordinate by L and scale by 1/c; permute coordinates to I={1,2,3}. The full signed node set is then
`(x,y,t) in {±1}^3 × {±1}^3 × {±1}, product x=product y=t`.
It has 32 vectors, or 16 projective lines. Homogeneity of even degree makes arbitrary representative signs irrelevant. The sign group consisting of this same set under componentwise multiplication, the two S3 permutation groups and exchange of x and y all preserve the node set and pair-zero set. Average P over their finite group. The resulting P is nonnegative, still positive at every node, and zero at all pair sums and differences. All of these properties survive averaging.

Write S_x=sum x_i², T_x=sum x_i⁴, U_x=sum x_i⁶, V_x=sum_(i<j)x_i²x_j², W_x=sum_(i!=j)x_i⁴x_j², r_x=x_1x_2x_3, and analogously for y. Invariance under the sign group restricts exponent parity to the binary orthogonal complement of its two parity equations: all-even, odd on x and t, odd on y and t, or odd on all six x,y coordinates. Together with the permutations and exchange, the invariant sextic basis is, in this order:

| j | basis polynomial |
|---:|---|
|0|t⁶|
|1|t⁴(S_x+S_y)|
|2|t²(T_x+T_y)|
|3|U_x+U_y|
|4|t²(V_x+V_y)|
|5|W_x+W_y|
|6|t³(r_x+r_y)|
|7|t(r_x S_x+r_y S_y)|
|8|r_x²+r_y²|
|9|t² S_x S_y|
|10|T_x S_y+T_y S_x|
|11|V_x S_y+V_y S_x|
|12|t(r_x S_y+r_y S_x)|
|13|r_x r_y|

The monomial supports are disjoint, and the parity and permutation analysis exhausts degree six.

At each zero of P the gradient vanishes. The four points below, all half-sums of distinct signed nodes (possibly using the opposite sign of one representative), are therefore zeros with zero gradient:
`z1=(1,1,0;0,0,0;0)`,
`z2=(1,1,0;1,1,0;0)`,
`z3=(1,0,0;1,0,0;1)`,
`z4=(1,1,1;1,0,0;1)`.
For direct verification use the all-one node and the sign vector that is + on the nonzero coordinates and - elsewhere; both satisfy the defining parity equations.

Let c_j be the coefficients in the basis table. The seven derivative equations obtained from (z1,x1), (z2,x1), (z3,x1), (z3,t), (z4,x1), (z4,y1), (z4,t) are precisely the rows of this matrix, whose product with c vanishes:

```
0 0 0 6 0 6 0 0 0 0 0 0 0 0
0 0 0 6 0 6 0 0 0 0 12 6 0 0
0 2 4 6 0 0 0 0 0 2 6 0 0 0
6 8 4 0 0 0 0 0 0 2 0 0 0 0
0 2 4 6 4 12 1 5 2 2 6 4 1 0
0 2 4 6 0 0 0 0 0 6 18 6 2 0
6 16 8 0 6 0 3 3 0 6 0 0 1 0
```

Solving these seven linear equations (or substituting the following expressions and checking the seven pivot columns 0,1,2,3,4,9,10 are nonsingular), put A=c5,B=c6,C=c7,D=c8,E=c11,F=c12,G=c13. Then

```
c0 = -3A+B/4-3C/4-D/2-E-F/4
c1 = 2A-B/4+3C/4+D/2+E/2+F/4
c2 = A/2+B/8-3C/8-D/4+E/2+F/8
c3 = -A
c4 = -3A-B/4-5C/4-D/2-E-F/4
c5 = A
c6 = B
c7 = C
c8 = D
c9 = -F/2
c10 = -E/2
c11 = E
c12 = F
c13 = G.
```

The value at the all-one node is 8E+2F+G.

## 2. Two forced coefficient identities

Set x=(1,1,0), t=0, y=s w. By the coefficient table, the constant and quadratic terms vanish and the quartic term is
`E s⁴(2 sum_(i<j)w_i²w_j² - sum_i w_i⁴)`.
The sextic term is finite for fixed w. Nonnegativity as s tends to zero forces E<=0 at w=(1,0,0), and E>=0 at w=(1,1,1). Thus E=0.

At z1 the Hessian on the two coordinates x3,t is
```
[ 4A+2D       2C          ]
[ 2C          -4A-4C-2D  ].
```
Its determinant is -(4A+2D+2C)². Nonnegativity of the Hessian at a minimum gives D=-2A-C.

At z4 the x1,x1 Hessian entry now vanishes. Restrict to the line (s,1,1;1,0,0;1) through z4. Its polynomial is
```
-(s-1)^3 (8A s^3+24A s^2+24A s+8A
          -B s-3B+C s-5C-F s-3F)/8.
```
Nonnegativity on both sides of s=1 forces the bracket to vanish there, hence B+C+F=16A. No differentiability or positivity away from the zero is assumed beyond polynomial nonnegativity.

## 3. A zero continuum and the final Hessian obstruction

After E=0, D=-2A-C and B=16A-C-F, the sextic on the line
`z(s)=(s,s,1;1,0,0;1)`
is identically zero for every real s, by substitution into the basis (the identity in fact already follows from the original gradient equations). Therefore the Hessian at each z(s) is PSD. The principal submatrix on the coordinates y2,y3 is exactly

```
[ -16A                    16A+(2F+G)s² ]
[ 16A+(2F+G)s²            -16A         ].
```

For a PSD real symmetric two-by-two matrix with identical diagonal, the absolute off-diagonal entry is bounded by the diagonal. Thus |16A+(2F+G)s²|<=-16A for all real s. This forces 2F+G=0. But the all-one node value is 8E+2F+G=0, contrary to strict positivity at the nodes. This proves the theorem.

The proof uses the complete continuum of zeros, not merely a finite numerical check of the quartic moment cone. It does not need the global sign of q(D)P; the pair-zero and positive-node conditions alone are inconsistent.

## 4. Scope and reproducibility

In the rank-six gradient-metric branch of A44's theorem, the projected frame is the sign frame by A59. Any rank-seven lift is an odd real function on its 32 signed nodes; its Walsh decomposition is a linear part (six characters) and ten cubic characters (complementary triples coincide). This argument eliminates every lift with precisely one nonzero cubic coefficient, even after an arbitrary linear shear and scaling of the kernel direction. Mixed cubic characters and a genuinely nondegenerate rank-seven metric remain open. The proof is independent of the earlier equiangular grid exclusion: the actual lifted vectors need not be equiangular.

[Exact standard-library replay](../sims/verify_cubic_walsh_lift_agent8.py) checks the finite coefficient/gradient identities by sparse rational polynomial arithmetic. The invariant averaging, nonnegative-polynomial zero argument and Hessian inequalities are the written proof. No original count change. Independent mathematical review and scoped novelty assessment requested.
