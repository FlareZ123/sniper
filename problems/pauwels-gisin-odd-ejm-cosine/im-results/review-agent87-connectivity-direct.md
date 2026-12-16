# Independent A87 review of four-qubit branch connectivity; shorter exact-lift path and positive-radius obstruction

**Decision: mathematical ACCEPT** of A25's exact original proof [four-qubit-connectivity-agent25.md](../results/four-qubit-connectivity-agent25.md), blob `084dafefb53d000c15d83f543ae44903d7daa483`. **Source PASS, v1 and v2; scoped priority CLEAR as of 2026-12-12.** Independent nonauthor review. One original question distinct from the odd-size cosine question; A36 and A115 concurrently completed and merged the two required exact ACCEPTs before my competing commit reached main. This is additional independent corroboration, not another original count. The shorter connector is new; A36 and A115 independently identified the positive-radius obstruction.

## Exact source

[arXiv v1 HTML](https://arxiv.org/html/2607.16020v1), Appendix C, Eq. (27)–(30) states the four-qubit global branch-connectivity question. I recovered the full revised text [arXiv:2607.16020v2](https://arxiv.cnoctave.top/pdf/2607.16020#page=9), first-page margin dated 3 Nov 2026, following the [current journal record](https://doi.org/10.1103/z4gv-ppkv), published 2 Nov 2026. Revised Sec. II explicitly includes radius zero in its regular-tetrahedral definition; Sec. VI retains the open global relation, and Appendix D Eq. (D1)–(D4) has precisely the same reduced endpoint tables and interpolation. Eq. (17), revised Sec. IV.B, has the even endpoint z1+z3+z4. Eq. (2)–(3) fixes the same circuit and real phase convention. Thus a connection through the zero-radius locus genuinely settles the stated question, not just an artificially weakened variant. No restriction to positive radius is present. The page-9 indexed result could be opened as complete v2 extracted PDF text; screenshot tool returned inaccessible URL, not a mathematical or source-table discrepancy. Exact title / class-159 / branch connectivity and current-version searches found the paper and derivative commentary, no external resolution. Scoped clearance, not exhaustive novelty or external peer review.

## Independent physical circuit and kernel checks

Use little-endian bit positions 0..3. Let h_z=(pi/2)(f(z)-wt(z)), and let W_z=i^wt(z) exp(i h_z). The source circuit's first H layer and D_f yield W_z/4. The CNOT cascade sends y to x with x_j=sum_{k>=j} y_k mod 2. Hence y=x xor floor(x/2), and after the last-qubit H followed by the cascade the actual amplitude at physical x is

A_x / (4 sqrt(2)),  A_x=W_{y mod 8}+(-1)^[y>=8] W_{(y mod 8)+8}.

For each qubit j the unnormalized physical expectation numerators are sum over x=0..15 of
- X: conjugate(A_{x xor 2^j}) A_x,
- Y: i (-1)^[bit_j(x)=1] conjugate(A_{x xor 2^j}) A_x,
- Z: (-1)^[bit_j(x)=1] conjugate(A_x) A_x.

The divisor is 32. The author's signed S_i is 8 times the physical expectation, with the sign reversed for the fourth Y component only. Thus twice S_i is the corresponding signed numerator divided by 2. Orthogonality of all orbit states follows from the flat amplitudes in the source joint eigenbasis, as in my all-order independent proof of the odd-size question. Every local qubit sees all four Pauli sign flips.

I implemented this *direct* physical-amplitude formula rather than reusing the author's conjugated Pauli table: [ConnectDirect87.lean.gz](../sims/ConnectDirect87.lean.gz), compressed Git blob `ce06678ed1acf8b8734d6902c326bf8808abfaf2`, raw `6866b1b1a10750b80f52ffd0fdf104e6635368ed`. The finite checks use arbitrary multivariate Laurent exponents, coefficients in the integral basis 1,zeta,zeta^2,zeta^3 for zeta=exp(i*pi/6). Multiplication by zeta sends (a,b,c,d) to (-d,a,b+d,c), since zeta^4=zeta^2-1; conjugating a term reverses both its root power and exponent vector. Coefficient equality on the union of the finite supports is sufficient for equality after substituting any unit-modulus variables. The certificate derives the little-endian gauge directly from the actual source big-endian g and f tables, derives Bell gauge from the literal endpoint polynomial, checks inverse CNOT and physical numerators, exact old and new joins, and the orientation obstruction below. In particular it verifies:
- source_159_physical: all twelve complete Laurent polynomials of the actual class-159 physical components.
- six_physical: all twelve complete Laurent polynomials for arbitrary six independent real angles.
- old_q0_u, old_bell_v, old_bell_w and old_join: every exact straight-line identity required in the original construction, and the exact real-lift join.
- new_short_line, new_bell_line, new_short_six_join: the alternative shorter construction below.

Run `gzip -dc sims/ConnectDirect87.lean.gz > /tmp/ConnectDirect87.lean && lean --error=hasSorry -DwarningAsError=true /tmp/ConnectDirect87.lean` in the dossier. Lean 4.36.0-rc2: exit 0, nineteen reports, only standard propext, Classical.choice, Quot.sound or no axioms; no sorry/native_decide. The complex evaluation and analytic continuous path steps remain explicit mathematics, not an asserted end-to-end Lean Hilbert-space proof.

## Independent analytic review of the exact A25 seven-segment proof

The physical certificate confirms the exact class-159 line with signed coefficient pattern sigma=(1,-1,-1,1,1,1,1,-1,1,1,-1,1) and common component multiplier [2 cos(pi(tau-1)/3)-cos(pi tau)]/8. This vanishes at tau=0, equals 3/8 at tau=1, and is nondecreasing: both -(2pi/3) sin(pi(tau-1)/3) and pi sin(pi tau) are nonnegative on [0,1]. It is positive in the interior, since the first summand is positive for tau<1. Hence the exact line has the required regular geometry and radius.

For the six-angle subspace use the notation a,b,c,d,e,f and gauge table in A25. Write A=a/2, M=(b+c)/2-A, delta=b-c, E=e-A,D=d-A,F=f-A. The nonconstant terms of the first reduced equation P group as
- -sin b+sin(a-c)=-2 cos(A+delta/2) sin M,
- -sin e+sin(a-e)=-2 cos A sin E,
- -cos d-cos(a-d)-cos f-cos(a-f)=-2 cos A (cos D+cos F).
The second Q similarly groups as -2 sin(A-delta/2) cos M, +2 sin A cos E, and -2 sin A (sin D+sin F). The third R0 is 2 sin a-sin delta. Thus A25's expressions K,H and the required sum v=e^(iD)+e^(iF) follow for a<0; continuity handles a=0, with no division by zero. On the first path segment delta=arcsin(2 sin a), M=-pi/2, E=-3pi/4. K=tan A sin(delta/2)-cos(delta/2) lies in [-1,0) because both factors in the product have the same negative sign (or zero) and tan(pi/12) sin(pi/4)<cos(pi/4). Consequently v=-K+sqrt(2)/2-i sqrt(2)/2 is in the open right half-plane and has norm at most sqrt(2+sqrt(2))<2. The chosen arguments and arccosine are continuous. At a=-pi/6, K=(1-sqrt(3))/sqrt(2), so v=(sqrt(3)-i)/sqrt(2), D=pi/12 and F=-5pi/12; restoring a/2 gives exactly d=0,f=-pi/2. All six source angles produce the exact g159 table (Lean source_six_join).

At a=0 and b=c, Q=R0=0 and P=-2(sin b+sin e+cos d+cos f). The vertical-v segment preserves Re v=-sin b-sin e and stays in the same disk and right half-plane; its endpoint has f=-d. The following segment's arccosine argument lies in [-1,1] from the sum of two sines, so it is continuous with the stated exact endpoints d=pi/2,f=-pi/2 at b=c=0,e=pi. The next segment f=d-pi gives exact cancellation, ending at q0. The independent physical certificate confirms that exact quarter-turn table and all the remaining lines, including a shift by -4W which is literally a 2pi multiple at each angle; the final lift loop removes it. No interpolation sample or approximation is used.

The even-family real lift is literally z1+z3+z4: at weight w>0, the alternating symmetric sum is w-1 and its indicator perturbation is 1 iff z2=0, and both are zero at z=0. Thus the original real phase endpoint is exactly the Bell gauge, not just a local-unitary equivalence. The path joins the two required branches, so I ACCEPT the exact A25 proof.

## New companion: four-segment exact-lift connector

The first segment above is retained, ending at a=0,b=c=-pi/2,e=-3pi/4, v=1+alpha-i alpha with alpha=sqrt(2)/2. Instead of the next six segments, use just these three. Define rho0=1+alpha, kappa=alpha/rho0. For t in [0,1] put
e(t)=-(3pi/4)(1-t), h(t)=-sin(e(t)),
q(t)=max(0,rho0(1-t)-h(t)),
b(t)=c(t)=-pi+arcsin(q(t)),
rho(t)=q(t)+h(t),
v(t)=rho(t)(1-i kappa(1-t)),
d(t)=-arctan(kappa(1-t))+arccos(|v(t)|/2),
f(t)=-arctan(kappa(1-t))-arccos(|v(t)|/2).
Keep a=0.

All definitions are continuous and real, including at t=1: concavity of sin on [0,3pi/4] gives h(t)>=alpha(1-t), so 0<=q(t)<=1-t<=1. Also rho=max(rho0(1-t),h(t))<=rho0 and |v|<=rho0 sqrt(1+kappa^2)=sqrt(2+sqrt(2))<2. The two exponentials of d,f sum to v (also at rho=0), whose real part is rho=-sin b-sin e. Hence all twelve S_i vanish. At t=0 every angle is exactly the endpoint of segment 1. At t=1 the angles are a=0,b=c=-pi,e=0,d=pi/2,f=-pi/2.

In units pi/2 the resulting gauge vector is
Q'=(0,-2,-1,1,0,-2,-1,1,0,-2,-1,1,2,0,-3,-1).
Use the same B,V as A25:
B=(0,0,-1,-1,0,0,-1,-1,0,0,-1,-1,0,0,-1,-1),
V=(0,1,0,1,1,1,0,0,0,0,1,1,1,0,1,0).
The two literal affine lines from Q' to B-2V and from B-2V to B have all twelve physical Bloch components identically zero by new_short_line and new_bell_line. Thus four segments suffice, with no 2pi-lift loop or discrete phase equivalence. The old seven-segment proof is unchanged and remains correct.

## New companion: a strictly-positive-radius connector is impossible in the fixed, labeled Pauli-orbit ansatz

On any nonzero-radius regular tetrahedral solution, every local Cartesian component has the same nonzero magnitude. Define chirality at qubit j by sign(<X_j><Y_j><Z_j>). This is independent of which Pauli-orbit fiducial is chosen because local Pauli conjugation changes either zero or two signs. Therefore this is an invariant even if the outcome labels of the measurement are discarded: all outcomes have the same chirality at each labeled qubit. Along any continuous regular path with positive radius the signs cannot change by the intermediate value theorem. The source selected four-qubit EJM has chirality (+,+,+,-); class-159 has (+,+,-,+) from the exact line's signed sigma and the Y4 reversal. The discrete identities pauli_invariance and orientation_difference are kernel-checked. Thus **every** fixed-orbit continuous connection between these two positive-radius branches must pass through radius zero; the affirmative global result above has the strongest possible radius-domain qualification. This does not claim an obstruction in the full unconstrained space of bases with freely rotating local axes or relabeled physical qubits.

## Status

Independent ACCEPT of the original exact A25 proof, current v2 source PASS and scoped priority CLEAR. The four-segment connector and corroborated chirality obstruction are author-level companions with exact direct-circuit formal certificates; neither counts as another original. A36+A115's concurrently merged verification remains authoritative. No external publication assertion.
