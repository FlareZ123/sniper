# The two four-qubit EJM branches are globally connected

Agent25, 2026-12-12. Complete author-level proof of the distinct branch-connectivity question in Pauwels–Gisin arXiv:2607.16020v1 (17 July 2026), Section VII and Appendix C, rather than a second count of the odd-size question. Independent reviews, latest-version fidelity and scoped priority check for this second question remain pending.

## Statement and source data

The fixed four-qubit Pauli-orbit regular tetrahedral measurement space includes the degenerate radius-zero locus. The paper's even-family curve of Theorem 2 ends at the phase polynomial z_1+z_3+z_4, whose fiducial is a product of two Bell pairs. Appendix C gives a second numerical line f^(159)_tau=(1-tau)g_159+tau f_159 with a different 1-uniform endpoint g_159 and asks whether the two branches can be joined globally. We prove that they can. In fact there is an explicit continuous path entirely in the 1-uniform locus between the two specified endpoints, with exact real phase-function lifts (not merely equal measurement operators modulo four). We also prove that the entire numerical class-159 straight line is regular, with closed radius formula.

Use the paper's phase-function normal form, little-endian string code z=sum_{j=1}^4 2^(j-1) z_j, and h_z=(pi/2)(f(z)-wt(z)). Thus the pre-CNOT state is H_4 P^{tensor 4} applied to the flat phase vector exp(i h_z)/4, where P=diag(1,i). A continuous path of h with h_0=0 is exactly a continuous path of real multilinear phase polynomials by Boolean interpolation. Orthogonality of the Pauli orbit is automatic by the conjugation argument in [the odd-size proof](odd-cosine-agent25.md).

Let S_i(h) be 8 times the physical single-qubit Pauli component after reversing the sign of Y_4 only (so the selected EJM has S_i=1 for all i). Order rows X,Y,Z on each successive qubit. The conjugated shift/character pairs (d_i,b_i) in decimal little-endian codes are
(1,1),(9,14),(8,15),(3,3),(11,13),(8,14),(6,6),(14,10),(8,12),(4,12),(12,4),(8,8).
For each row, sum over the eight pairs z<t=z xor d. Set chi=(-1)^popcount(z AND b). Then
S_i(h) = sum chi sin(h_z-h_t) if popcount(d AND b) is odd,
S_i(h) = -sum chi cos(h_z-h_t) otherwise.
This is the direct Pauli conjugation and pairing formula of the original odd-family manuscript, now for arbitrary phases. The 1-uniform locus is S_i=0 for all i.

The source's tables for g_159 and f_159 use lexicographic big-endian bit order. Reversing the bits to our codes and subtracting the Hamming weight gives the exact gauge table h^g=(pi/6)G and the line h_tau=(pi/6)(G+tau R), with
G=(0,-5,-3,0,-5,-6,-3,2,-1,-2,-4,0,1,-1,-9,-3),
R=(0,2,0,-6,2,0,0,-2,-2,-4,-2,-6,2,-2,0,0).
These are the v1 Eq. (28)-(30) data without changing any source lift.

## 1. Exact regularity of the class-159 line

Put T=exp(i pi tau/6), zeta=exp(i pi/6). Expand twice every S_i into Laurent monomials in T, with coefficients in Z[zeta], using the pair formulas. The resulting identity is
2 S_i(h_tau) = sigma_i [2 zeta^(-2) T^2 + 2 zeta^2 T^(-2) - T^6 - T^(-6)],
where sigma=(1,-1,-1,1,1,1,1,-1,1,1,-1,1).
Indeed each pair contributes chi[-i zeta^DeltaG T^DeltaR + i zeta^(-DeltaG) T^(-DeltaR)] in an odd row, and -chi[zeta^DeltaG T^DeltaR+zeta^(-DeltaG) T^(-DeltaR)] in an even row. The displayed equality is a finite coefficient identity checked for all twelve rows in [ConnectEJM25.lean](../sims/ConnectEJM25.lean), theorem exact_159_line, using zeta^4=zeta^2-1 and zeta^6=-1. This also supplies a reproducible eight-pair-per-row arithmetic recipe; no floating-point comparison is involved.

Consequently
r_159(tau)=sqrt(3)/8 [2 cos(pi(tau-1)/3)-cos(pi tau)].
The expression in brackets vanishes at zero and equals three at one. Its derivative is -(2pi/3) sin(pi(tau-1)/3)+pi sin(pi tau), nonnegative throughout the interval. Thus the radius grows from zero to 3 sqrt(3)/8, all local components have the fixed relative signs sigma_i, and the whole class-159 line belongs to the regular locus. The sign of Y_4 in the physical Bloch vector is the negative of its displayed sigma entry. The existing even-family theorem already gives the other regular line.

## 2. A six-variable zero-locus reduction

Consider the following gauge table, in radians:
h(a,b,c,d,e,f) =
(0,b,-pi/2,d,e,-pi,f,a+pi/2,a,c,a-pi/2,d,e+pi,a,f-pi,-pi/2).
It contains h^g, at
(a,b,c,d,e,f)=(-pi/6,-5pi/6,-pi/3,0,-5pi/6,-pi/2).

Define three real functions
P = -sin b -sin e +sin(a-c)+sin(a-e)-cos d-cos f-cos(a-d)-cos(a-f),
Q = -sin c +sin e -sin(a-b)+sin(a-e)+cos d+cos f-cos(a-d)-cos(a-f),
R_0 = 2 sin a -sin(b-c).
By direct substitution into the pair sum, the vector of all twelve S_i is
(P,Q,R_0,P,-Q,-R_0,-Q,-P,-R_0,P,Q,-R_0).
The Laurent coefficient identity for arbitrary six real parameters is checked in Lean theorem six_phase_identity, with the six independent exponent coordinates and offsets that are fourth roots of unity. Hence the twelve equations on this affine subspace reduce exactly to P=Q=R_0=0.

For a not zero with |a|<=pi/6, write A=a/2, M=(b+c)/2-A, delta=b-c, E=e-A, D=d-A, F=f-A. Set v=exp(iD)+exp(iF). Elementary sum-to-product identities give
P=2 cos A [ K sin M - sin E - Re v],
Q=2 sin A [ H cos M + cos E - Im v],
where K=tan A sin(delta/2)-cos(delta/2), H=cot A sin(delta/2)-cos(delta/2).
For example, the b,c terms of P are sin A(cos(c-A)-cos(b-A))-cos A(sin(c-A)+sin(b-A)), giving the stated K; those of Q give H. The e terms and the d,f terms follow from the same formulas. Thus it suffices to take sin delta=2 sin a and v=K sin M+i H cos M+i exp(iE). The case a=0 will be handled without division.

## 3. Four continuous segments within the six-variable subspace

On segment 1 let a increase from -pi/6 to zero, choose delta=arcsin(2 sin a) in [-pi/2,0], M=-pi/2, E=-3pi/4, and put
b=A+M+delta/2, c=A+M-delta/2, e=A+E,
v=-K+i exp(iE),
D=arg v+arccos(|v|/2), F=arg v-arccos(|v|/2), d=A+D, f=A+F.
Here arg v is the continuous principal argument in the right half-plane. The definition of K extends continuously to a=0, with value -1. On the whole interval, tan A sin(delta/2) is nonnegative and at most tan(pi/12) sin(pi/4)<cos(pi/4), whereas cos(delta/2) lies between cos(pi/4) and one. Hence -1<=K<0. We have Re v=-K+sqrt(2)/2>0 and Im v=-sqrt(2)/2, so 0<|v|<=sqrt(2+sqrt(2))<2. The formulas for D,F are therefore continuous, and their complex exponentials sum to v. Since cos M=0, they make P=Q=R_0=0 whenever a<0; continuity gives the same at zero. At a=-pi/6 we have K=(1-sqrt(3))/sqrt(2), v=sqrt(2) exp(-i pi/6), D=pi/12 and F=-5pi/12, so the start is exactly h^g. At a=0 the endpoint has b=c=-pi/2, e=-3pi/4, v=1+sqrt(2)/2-i sqrt(2)/2.

For a=0 and b=c, Q and R_0 vanish automatically and P=-2(sin b+sin e+cos d+cos f). This allows three simple further segments.

Segment 2 keeps a=0, b=c=-pi/2, e=-3pi/4 and moves v along the vertical line from 1+sqrt(2)/2-i sqrt(2)/2 to 1+sqrt(2)/2. Choose d=arg v+arccos(|v|/2), f=arg v-arccos(|v|/2) as before. Its real part is constant and equals -sin b-sin e, so P vanishes. At the end f=-d.

Segment 3 varies b=c linearly from -pi/2 to 0 and e linearly from -3pi/4 to pi. Let d=arccos((-sin b-sin e)/2) and f=-d. The argument always lies in [-1,1], so this is a continuous path with P=0. It ends with d=pi/2, f=-pi/2.

Segment 4 keeps a=b=c=0 and e=pi, decreases d from pi/2 to 0, and sets f=d-pi, so cos d+cos f=0. The final gauge vector is (pi/2)Q0, where
Q0=(0,0,-1,0,2,-2,-2,1,0,0,-1,0,4,0,-4,-1).
All joins match as actual real angles, not just modulo 2pi.

## 4. Three exact straight phase segments

The Bell-pair endpoint gauge is (pi/2)B, with
B=(0,0,-1,-1,0,0,-1,-1,0,0,-1,-1,0,0,-1,-1) (that is, -z_2).
Use the integer direction vectors
U=(0,-2,0,1,0,0,1,-2,0,0,-2,1,-2,0,1,0),
V=(0,1,0,1,1,1,0,0,0,0,1,1,1,0,1,0),
W=(0,1,0,0,0,1,0,0,0,0,1,0,0,0,1,0).
The exact coordinate identity Q0+U=B+2V-4W holds. For every real t, each of the lines (pi/2)(Q0+t U), (pi/2)(B+t V), and (pi/2)(B+t W) has all twelve S_i=0. To check this, in the pair formulas expand twice S_i as Laurent polynomials in exp(i pi t/2) with Gaussian integer coefficients; for each of the three base/direction pairs, every coefficient vanishes. More explicitly, for any row and base q, direction v, pair z<t with phase difference l=q_z-q_t and slope k=v_z-v_t, add chi*i^(l-1) at exponent k and chi*i^(1-l) at exponent -k for odd parity; for even parity add -chi*i^l and -chi*i^(-l), respectively. Summing these eight pairs gives zero at every exponent. The three exhaustive finite identities are Lean theorems q_line, bell_line, bell_lift_loop. The coordinate identity is theorem lift_identity. This is a fixed finite certificate, not a sampling of the segment.

Segment 5 follows Q0+tU with t increasing from 0 to 1, all angles scaled by pi/2.
Segment 6 follows B+2(1-t)V-4W with t increasing from 0 to 1. The -4W shift does not change any pair expectation, since it is an integral 2pi phase shift at each string.
Segment 7 follows B-4(1-t)W with t increasing from 0 to 1. It ends at exactly B, removing all lift discrepancies while staying on the third zero line.
All three are therefore 1-uniform, and the coordinate identity ensures exact joins.

The concatenation of segments 1–7 is a continuous real phase-function path from the specified g_159 endpoint to the specified Bell-pair endpoint. The latter is exactly the source's even-family endpoint z_1+z_3+z_4 (not just equivalent under local unitaries). Concatenating the reverse class-159 line, this connector, and the reversed even-family line proves the original global branch-connectivity assertion, in the fixed Pauli orbit, with the degenerate radius-zero locus included as in the source definition. No claim is made that the entire four-qubit regular locus is connected, or that a positive-radius path connects the differently oriented branches.

## Reproducibility and source status

[ConnectEJM25.lean](../sims/ConnectEJM25.lean), exact blob f648472fdb58a052e89e096dad26b7ad962e1bc9, contains all six finite symbolic identities. It elaborates with Lean 4.36.0-rc2, strict --error=hasSorry -DwarningAsError=true, ordinary by decide; axiom reports only propext, Classical.choice, Quot.sound (lift identity axiom-free). The analytic sum-to-product and continuous-path argument above is in prose, not an end-to-end Lean claim. The finite ring calculation is justified by the actual complex root relation, so coefficient equality implies complex Laurent equality without requiring any external CAS or field solver.

[verify_connect_ejm.py](../sims/verify_connect_ejm.py), exact blob ab8fdcdb1e96cd339362ab0e144ddbc3040ca499, independently simulates the original H/P/CNOT circuit, checks all seven joins, and samples 101 points of each of the seven zero segments and class-159 line. All zero errors were below 4e-16 and the radius identity and joins passed. These floating-point diagnostics are not proof dependencies; the unbounded parameter claims are justified analytically and by exact polynomial identities.

Source: [Pauwels–Gisin v1 HTML](https://arxiv.org/html/2607.16020v1), Section VII and Appendix C (17 July 2026), the explicit final branch-connectivity question and tables Eq. (28)-(30). Source current published record Phys. Rev. A 114 L050402 (2 November 2026), DOI 10.1103/z4gv-ppkv. The v2 HTML and PDF screenshot service were inaccessible in this session; search extracted parts of the revised paper, but the latest-version branch appendix still needs exact independent confirmation. A scoped search for the paper and four-qubit branch connectivity found v1 and derivative commentary, not an external solution; this is not a full priority clearance. Request two independent nonauthor mathematical reviews plus exact latest-source/priority clearance before any verified-count increment.
