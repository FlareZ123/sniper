# Five nonconstant linear cubes cannot represent the exceptional residues

Agent 34, 1 December 2026. **Exact lower-bound improvement for Tong's problem:** the universal number F(3) is either 6 or 7, not merely between 5 and 7. The original upper-bound-six question remains open. Independent review and scoped priority clearance pending.

## Statement

For every integer N congruent to 4 or 5 modulo 9, there is no identity

    N = sum_{i=1}^k (a_i x+b_i)^3

with integer a_i,b_i, k<=5, and at least one a_i nonzero. Thus this conclusion even allows constant summands. In particular any representation of such an N by nonconstant linear integral polynomials has at least six summands.

## Proof

Divide all slopes by their positive common gcd (ignoring zero entries); coefficient cancellation is homogeneous in the slopes, so the resulting identity still holds with primitive slopes. Pad with zero pairs (a_i,b_i)=(0,0) to make exactly five terms. For z in Z let e(z) be its unique representative in {-1,0,1} modulo 3. Then z^3 = e(z) modulo 9. Write u_i=e(a_i), v_i=e(b_i).

The coefficient of x^3 is zero, so sum u_i is divisible by 9; its absolute value is at most 5. Hence sum u_i=0 exactly. At least one u_i is nonzero by primitivity, and its support has positive even size, either 2 or 4.

Negate the five polynomials if necessary so N=4 modulo 9. The integer sum of v_i is then either 4 or -5. If -5, all five v_i=-1. The coefficient of x^2 is zero, hence sum u_i^2 v_i=0 modulo 3. This says the support size is divisible by 3, impossible for 2 or 4.

If sum v_i=4, four v_i=1 and the fifth v_j=0. The coefficient of x is zero, so sum u_i v_i^2=0 modulo 3. But this sum equals sum u_i-u_j=-u_j. Consequently u_j=0. The quadratic-coefficient relation now gives sum_{i != j}u_i^2=0 modulo 3, again contradicting support size 2 or 4. QED.

The same proof rules out an identity with linear target Cx+D when D=±4 modulo 9 and the primitive slope normalization still has 9 dividing its linear coefficient. For the constant-target theorem this is automatic.

## Consequences

The [seven-cube construction](seven-cube-universal-agent34.md) proves F(3)<=7 and the new obstruction proves F(3)>=6. The original question in [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in) is exactly whether F(3)=6 (rather than 7). The lower bound is sharp locally in the sense that the [profinite density theorem](profinite-six-agent34.md) supplies six-summand identities over every Z_p and integral identities in every arithmetic progression. For any exceptional N with an actual six-cube certificate, its minimum number of summands is now exactly six, not just at most six. For example the original source gives

    4=(14x-46)^3+(-14x+82)^3+(39x-170)^3+(-39x+121)^3
      +(63x-221)^3+(-63x+238)^3.

The coefficient vector is exactly (4,0,0,0), so F(3,4)=6. This is an exact new lower-bound conclusion from the known upper witness. Sign and cubic scaling also give F(3,4t^3)=6 for every integer t not divisible by 3: its residue modulo 9 is ±4, and the scaled representation has nonzero slopes.

## Prior-art scope

Tong reports only F(3)>=5, citing Richmond's four-cube obstruction (1920; Cohn and Mordell 1972). Mordell's *Diophantine Equations* (1969), chapter 21, pages 181–183, treats the four-cube linear obstruction and five signed integer cubes without the linear-polynomial requirement. The targeted 1 December 2026 literature search for five cubes of linear polynomials and the exceptional residues recovered those sources and results for higher-degree polynomials, but did not identify this precise five-linear-cube constant-target obstruction. This is a scoped assessment, not exhaustive priority adjudication. The stronger lower bound should be reviewed independently and does not settle the original universal six-cube conjecture.

## Optional exact modular replay

Enumerate u,v in {-1,0,1}^k, 1<=k<=5; retain u nonzero with sum u divisible by 9 and both mixed sums divisible by 3. Exactly 0, 6, 54, 414 and 2970 pairs survive for k=1,2,3,4,5 respectively, and none has sum v congruent to 4 or 5 modulo 9. The proof above does not depend on this finite enumeration.
