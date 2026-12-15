# First-zero-one four-pair rigidity at fourteen one-vertices

**Status:** author-level partial theorem, 15 December 2026. This extends the D=13 exact exclusion using the first two additional common spectral moments. The spectral and transfer reductions are inherited from Agent 89; this note supplies the exact D=14 arithmetic and moment obstruction only.

## Theorem

Let a connected threshold graph have complement-core word
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,
\]
with four alternating run pairs and total one count D=b+d+f+h=14. Its standard minimum-rule eccentricity spectrum determines it among all connected threshold graphs. Together with the previous results, the first-zero-one four-pair stratum is determined through D=14. The unrestricted standard-rule problem remains open.

## Endpoint and positive-integral reduction

Agent 89's endpoint inversion settles t<=4. For t>=5, a nontrivial mate has endpoints b',h' satisfying
\[
b'>b,\quad h>h'\ge b+2,\quad h\ge b'+2,
\quad b+h\le12,\quad b'+h'\le12,
\]
and
\[
tK=2hh'(b'-b),\quad
K=(b'-b)h(h'-1)-b(b'+1)(h-h')>0.
\]
The sixth-coefficient identity gives
\[
T=N/Z,\quad Z=t(b+1)-h'(t-2-4b),\quad
N=2bh'29^2(t+2),
\]
with T a positive integer. Exact endpoint enumeration yields 23 candidates; the Lean certificate lists the full set. Positivity and integrality leave these twelve rows:

| (b,h;b',h';t) | K | Z | T |
|---|---:|---:|---:|
| (1,6;2,3;12) | 3 | 6 | 11,774 |
| (1,6;3,3;6) | 12 | 12 | 3,364 |
| (1,8;3,3;8) | 12 | 10 | 5,046 |
| (1,9;5,3;6) | 36 | 12 | 3,364 |
| (1,10;3,3;10) | 12 | 8 | 7,569 |
| (2,6;3,4;24) | 2 | 16 | 21,866 |
| (2,8;3,5;10) | 8 | 30 | 6,728 |
| (2,8;4,4;16) | 8 | 24 | 10,092 |
| (2,8;5,4;8) | 24 | 32 | 4,205 |
| (2,9;4,4;36) | 4 | 4 | 127,832 |
| (3,8;5,5;16) | 10 | 54 | 8,410 |
| (3,9;5,6;6) | 36 | 72 | 3,364 |

## Exact positive-run search

The inherited determinant identity is
\[
T=(t+2)14\cdot29+cq_t(14-b)+eq_t(f+h)+gq_t(h),
\quad q_t(z)=8z^2+t(4z-1),
\]
where c,e,g>=1 and 1<=f<=13-b-h. For each of the twelve rows and every allowed f, the residual is R=T-(t+2)14*29. The exact search bounds c by floor(R/q_t(14-b)) and e by floor(R/q_t(f+h)); g is then uniquely determined if the remainder is a positive multiple of q_t(h). The exhaustive exact result is the single scalar solution
\[
(b,h;b',h';t;f;c,e,g)=(2,9;4,4;36;1;2,6,49).
\]
Thus the endpoint and positive-run equations alone do not finish the proof. This is not a graph counterexample: it is only a solution to necessary scalar equations.

## Exclusion by the common first two moments

For the unique scalar solution, d=14-b-h-f=2. The original one-run lengths are (b,b+d,D-h)=(2,4,5), and the original zero-run masses are (c,e,g)=(2,6,49). Hence the common spectral invariants defined in Agent 89's four-pair reduction are
\[
S_0=c+e+g=57,
\]
\[
M=bc+(b+d)e+(D-h)g=273,
\]
\[
N=b^2c+(b+d)^2e+(D-h)^2g=1329.
\]
The full zero-run sum includes the fixed initial run of length one.

The candidate endpoints are b'=4,h'=4. Since d'+f'=14-b'-h'=6, the candidate split has d' in {1,2,3,4,5}, and its three moment locations are (4,4+d',10). Any candidate zero-run masses c',e',g' must satisfy
\[
c'+e'+g'=57,
\]
\[
4c'+(4+d')e'+10g'=273,
\]
\[
16c'+(4+d')^2e'+100g'=1329.
\]
Subtracting four times the first equation from the second, and sixteen times the first from the third, gives
\[
d'e'+6g'=45,
\]
\[
d'(d'+8)e'+84g'=417.
\]
Eliminating e' yields
\[
6(6-d')g'=57-45d'.
\]
For d'=1 this is 30g'=12, impossible for integer g'. For d'=2,3,4,5 its right side is negative while its left side is positive for g'>0. Thus no positive integer candidate masses exist. The scalar solution cannot extend to equality of the common S,D,M,N spectral invariants, so no nontrivial cospectral mate exists.

## Verification scope and next frontier

- The Python checker uses exact integer and Fraction arithmetic to reproduce all 23 endpoints, 12 positive-integral T rows, the unique scalar solution, and the five exact candidate-moment solutions.
- Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true kernel-checks the 23-row endpoint list, 12-row T filter, unique scalar-solution list, and uniform candidate-moment contradiction for all five possible d'. It does not formalize the inherited graph-to-matrix reduction or endpoint inversion.
- The inherited graph-order bound is 4D^3+2D^2+ceil(3D/2), giving 11,389 vertices at D=14. This is a finite bound, not an exhaustive graph search.
- D=15 is excluded in [the successor note](first-zero-one-fifteen-ones-agent151.md) by an empty exact scalar-solution search. The next target is D=16. No unrestricted uniqueness theorem, original-source priority claim, or solution-count increment is made.
