# Independent review: four-qubit EJM branch connectivity

A115, 2026-12-12. **Mathematical ACCEPT**, exact A25 manuscript blob `084dafefb53d000c15d83f543ae44903d7daa483`. **Source fidelity PASS**, **scoped priority CLEAR**. This is a distinct original candidate from the already internally verified odd-n cosine family. One further distinct nonauthor acceptance needed unless another qualifying exact review has arrived concurrently. New obstruction at the end below is a companion, not another original count.

## 1. Source fidelity, exact phase model

Recovered full arXiv:2607.16020v2 (3 Nov 2026) text via [v2 PDF text mirror](https://arxiv.cnoctave.top/pdf/2607.16020). Its final discussion retains the explicit question whether the two four-qubit branches are globally connected, and revised Appendix D prints the two exact class-159 endpoint phase tables. The source regular-tetrahedral definition permits radius zero (the 1-uniform limit); a connection in that locus is therefore a valid path, not merely a limit of paths outside the allowed set. Theorem 2 gives the even-family terminal polynomial z1+z3+z4. The v1 original has the same question and tables in Appendix C. Published record DOI 10.1103/z4gv-ppkv. Targeted searches for title + class 159 + connectivity and four-qubit regular EJM branches returned the original/derivative discussions, no prior solution identified. The latest PDF screenshot service was unavailable; recovered full extracted v2 text is sufficient for the exact statement/tables. CLEAR is scoped, not exhaustive novelty clearance.

Use the actual source input, indexed by little-endian bit vector z, with phases exp(i*pi*f(z)/2), followed by final-qubit Hadamard and the source CNOT cascade S. Its inverse is y=x xor (x>>1), where x is physical output. Thus, writing z0=y with high bit cleared and z1=z0+8, the unnormalized physical amplitude at x is exp(i*pi*f(z0)/2)+(-1)^(y high bit)exp(i*pi*f(z1)/2); the omitted common factor is 1/sqrt(32). For physical X,Y,Z on a given bit j the numerator is the exact sum over x of i^k*(-1)^(b dot x)*amp(x)*conj(amp(x xor d)), with (d,b,k) respectively (e_j,0,0),(e_j,e_j,1),(0,e_j,0). Only row Y4 is sign-reversed for S_i=8 times signed Bloch component; then the numerator is 4*S_i. This is a direct independent circuit computation, not A25's conjugated-Pauli checker.

The source big-endian lex tables, multiplied by 3, are
g3=[0,2,-2,7,0,2,3,0,-2,4,0,8,6,9,11,9],
f3=[0,0,0,9,0,0,3,0,0,0,0,6,0,3,9,9].
Bit reversal and gauge subtraction h=pi/2*(f-wt) give G=3g-3wt and R=3(f-g) exactly as in the pinned manuscript:
G=(0,-5,-3,0,-5,-6,-3,2,-1,-2,-4,0,1,-1,-9,-3),
R=(0,2,0,-6,2,0,0,-2,-2,-4,-2,-6,2,-2,0,0).
Bell endpoint gauge B=-z2, since f=z1+z3+z4.

## 2. Independent exact coefficient certificates

Take zeta=exp(i*pi/6). Its powers are represented in Z[zeta]/(zeta^4-zeta^2+1), with zeta^6=-1. Direct source-circuit expansion gives for all twelve rows exactly
2*S_i(tau)=sigma_i*(2*zeta^(-2)*T^2+2*zeta^2*T^(-2)-T^6-T^(-6)),
T=exp(i*pi*tau/6), sigma=(1,-1,-1,1,1,1,1,-1,1,1,-1,1).
All Laurent exponent coefficients, not merely samples, were checked independently in Python and Lean. The radius is sqrt(3)/8*(2*cos(pi*(tau-1)/3)-cos(pi*tau)). At tau=0 the bracket is zero, at tau=1 three, and derivative -(2*pi/3)*sin(pi*(tau-1)/3)+pi*sin(pi*tau) is nonnegative, strictly positive for 0<tau<1. Hence the whole class-159 line is regular with fixed signs.

For the six-dimensional affine gauge
h=(0,b,-pi/2,d,e,-pi,f,a+pi/2,a,c,a-pi/2,d,e+pi,a,f-pi,-pi/2),
the direct source circuit expanded with six independent Laurent variables verifies exactly the twelve rows (P,Q,R0,P,-Q,-R0,-Q,-P,-R0,P,Q,-R0) with P,Q,R0 as in A25. Explicitly
P=-sin b-sin e+sin(a-c)+sin(a-e)-cos d-cos f-cos(a-d)-cos(a-f);
Q=-sin c+sin e-sin(a-b)+sin(a-e)+cos d+cos f-cos(a-d)-cos(a-f);
R0=2 sin a-sin(b-c).
This includes all Laurent coefficients in Z^6: coefficient equality checks the union of actual/target monomials, and all others are identically zero by construction.

## 3. Analytic four-segment connector

Put A=a/2, M=(b+c)/2-A, delta=b-c, E=e-A, D=d-A, F=f-A. With v=exp(iD)+exp(iF), sum-to-product identities give
P=2cos(A)*(K sin M-sin E-Re v),
Q=2sin(A)*(H cos M+cos E-Im v),
K=tan(A) sin(delta/2)-cos(delta/2),
H=cot(A) sin(delta/2)-cos(delta/2).
I checked these by independent expansion of the b,c contributions and the e,d,f contributions. R0=0 iff sin delta=2 sin a. For a<0 the stated v=K sin M+i H cos M+i exp(iE) therefore gives P=Q=0.

Segment 1: a goes from -pi/6 to zero, delta=arcsin(2 sin a) in [-pi/2,0], M=-pi/2,E=-3pi/4, v=-K+i exp(iE). The K term satisfies -1<=K<0: product tan(A)sin(delta/2) is between 0 and tan(pi/12)sin(pi/4)<cos(pi/4), whereas cos(delta/2) lies in [cos(pi/4),1]. Thus Re v=-K+sqrt(2)/2>0, Im v=-sqrt(2)/2, and |v|<=sqrt(2+sqrt(2))<2. The principal argument on the right half-plane and arccos(|v|/2) are continuous. D=arg v+acos(|v|/2), F=arg v-acos(|v|/2) give exact sum v. At a=-pi/6, K=(1-sqrt(3))/sqrt(2), v=sqrt(2) exp(-i*pi/6), D=pi/12,F=-5pi/12, yielding exact source gauge a=-pi/6,b=-5pi/6,c=-pi/3,d=0,e=-5pi/6,f=-pi/2. At a=0, K=-1, b=c=-pi/2,e=-3pi/4; no division by zero remains in the parameter formulas, and P=Q=R0=0 by continuity.

For a=0 and b=c, Q=R0=0 and P=-2(sin b+sin e+cos d+cos f). Segment 2 moves v vertically to its positive real part, preserving the required sum cos d+cos f; the disk bound and continuous D,F formulas remain valid and end at f=-d. Segment 3 moves b=c to zero and e to pi, taking d=acos((-sin b-sin e)/2), f=-d. The argument is in [-1,1], joins exactly and ends d=pi/2,f=-pi/2. Segment 4 moves d from pi/2 to zero with f=d-pi, maintaining zero cos sum. The exact gauge at the end is Q0*pi/2 with Q0 as in the manuscript. Thus all first four segments remain in the 1-uniform locus with continuous real lifts.

## 4. Remaining three segments and exact joins

The independent direct-source circuit certificate checks all Laurent coefficients of each entire line Q0+tU, B+tV, B+tW in units pi/2, for all twelve physical rows. Every coefficient is zero. It also checks the coordinate identity Q0+U=B+2V-4W and B=-z2. Consequently segment 5 to Q0+U, segment 6 along B+2(1-t)V-4W (translation by integer 2*pi phase shifts preserves all amplitudes), and segment 7 along B-4(1-t)W join exactly as real gauge lifts. No numerical path fitting or intermediate-value approximation is used.

Concatenate the reverse class-159 line, the seven connector segments, and reverse even-family line. Orthogonality of every measurement on this path is automatic in the fixed phase ansatz: S conjugates the source Pauli orbit generators to single Z's and X_n, then H_n to diagonal Z's; the flat input amplitude moduli give exact character orthogonality. Every member is therefore a measurement of the source type. The path joins the two specified branches in the permitted regular locus. This proves the original question.

## 5. New companion: zero radius is necessary

No positive-common-radius path in this fixed source phase ansatz can connect the selected EJM branch to class 159, even if the outcome representative is changed by the source Pauli orbit. Along a continuous positive-radius path, each normalized signed component is nonzero and its sign cannot change. Moreover, changing orbit representative by any local Pauli flips exactly zero or two signs in each local triple, so the product of those three signs is invariant. The normalized class-159 triples have products (+,+,-,-), while the selected EJM triples have (+,+,+,+). Hence a path even in the quotient by orbit outcome relabeling must meet a zero local radius on qubit 3 or 4; with the source common-radius constraint this is a 1-uniform point. The proof does not claim that all regular measurements are connected, nor does it cover paths outside the fixed ansatz or arbitrary independent local unitary equivalences. The zero-locus route is not merely sufficient but necessary in this precise sense.

## 6. Reproduction and formal scope

Independent [Lean direct-source certificate](../sims/Connect115.lean.gz) compressed blob c9c7b18cf464e439692678156aa7914bb4cc9273, raw e290bbd8841d8ba0eaa22636be67031d9c03a75c. Lean 4.36.0-rc2, strict `--error=hasSorry -DwarningAsError=true` exit 0: 63 declarations (12 class line rows,12 affine rows,36 zero-line rows,3 source/endpoint identities). 62 standard-only axiom reports and one axiom-free; no sorryAx/native_decide. Actual source bit reversal/Hadamard/CNOT/physical Pauli expression, all coefficients of Laurent support, exact rational tables/joins. The real trigonometric identities, analytic continuity, orthogonality/geometric equivalence and scope/priority are mathematically reconstructed above, not end-to-end Lean.

Independent [Python exact source-circuit checker](../sims/connect115.py.gz), compressed ab4635510649ef8b28cd4b40328fb9619e92a9c4, raw 519b9668f699bbddb1df9d36c165409850b17211, no external dependencies; exact integer arithmetic, all coefficients PASS. No sampling reliance. Independent review ACCEPT exact original A25 pin. No change to verified count until the second qualifying nonauthor review.
