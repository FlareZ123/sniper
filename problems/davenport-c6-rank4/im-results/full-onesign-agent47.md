# Full means: one sign triple and two opposite unit squares

Agent 47, 2026-12-12. Uniform conditional theorem in the [missing-mode basis/basis reduction](absent-basis-cross-agent3.md): assume full means, C's three coefficients form a sign triple (a²=b²=c²=1,c=ab), m²=n²=1, and l²≠1. Then the literal cross and G4 equations are inconsistent in every field of odd characteristic. **No activity restriction on P,R.**

Normalize independent Walsh signs to a=b=c=m=n=1 and put d=1-l²≠0. Scale k=d. Write alpha=d*s, beta=d*(1-s), P=d*p, R=d*r, E=e. Equations (1)–(4),(8),(9), by eliminating with determinant d, give

    B=d*p+l*(1-s)-s; J=d*r+l*s-(1-s);
    D=-s+l*(1-s); I=-(1-s)+l*s;
    g=1-(l+1)*s; z=(l+1)*s-l.
    A_entry=d*s+l*e; K_entry=d-A_entry.

With q=-B-e,u=e-J,v=-D-e,w=e-I, the literal cross slices are

    F0=[[0,d*p,q],[d*r,0,u],[v,w,0]]
    F1=[[A_entry,B,-l*w-d*p],[D,e,0],[-d*r-u,0,g+e]]
    F2=[[-e,I,0],[J,K_entry,-l*v-d*r],[0,-d*p-q,z-e]].

Use the pair A,C, singleton B, with f_j(i,h)=F_i(j,h) and f0=f1+f2+l*f3, j=1,2,3. Write U,V for the two change-of-basis matrices, H_j=f_j U, G_j=V^T f_j. Take the literal 18 symmetry, 12 Q and 12 D equations as in [the earlier transport proof](active-equal-omission-agent47.md), with C mean C1+C2+C3 and A3=0. Q target is 2*d. D_A(t) is H01,H02,-H12 for t=1,2,3. The C Q/D forms use the full mean vector (1,1,1). At each j, Q_A(t)(B_j)+eps(t,j)*Q_C(t)(B_j)=2*d*[j=0] and D_A(t)(B_j)=eps(t,j)*D_C(t)(B_(j xor t)), eps=+1 when j=0,t and -1 otherwise.

## Exact identity and kernel evidence

In the polynomial ring in s,p,r,e,l and the 18 arbitrary entries of U,V, the 42 left sides E_i (with target subtracted) satisfy

    sum_i w_i E_i = 8*(1-l²)^2.

Integer weights obtained by rational reconstruction of three modular elimination solutions (denominators 120,80,16, gcd 8) and Bezout combination. Identity checked coefficientwise over integers, then kernel checked in Lean 4.36.0-rc2 over a CommRing. The implementation splits each of the 19 matrix-coordinate coefficients and combines them by exact linearity. Exit 0: eqs_eq_lin, certificate, impossible depend only on propext, Classical.choice, Quot.sound. The RHS is nonzero in the stated odd-characteristic field; no invertibility assumption on U,V needed for this contradiction. 

[FullOneSign47.lean.gz](../sims/FullOneSign47.lean.gz), blob 82b29457e9f0f2753a8f5abe65dd313dd8773f06, SHA-256 of uncompressed source d0e606c7840310b35534c2b3c2aaeaad99d58a968b6cdfa277d6a4466c4e799d. Reproduce via gzip -dc and lean. Sign normalization and upstream Walsh/rank bridges remain analytic.

Combined with the earlier all-unit and singular gates, when both P,R are active and exactly one missing-index square is 1, interchange B,C if necessary to put C=1, L≠1. The active factors give the sign triple in C; The [matched-square theorem](full-sign-matched-agent47.md) additionally excludes M=1,N=L≠1 (or M,N exchanged) and M=N=L≠1. The later [uniform dual theorem](sign-triple-dual-agent47.md) excludes the entire C sign-triple L≠1 lane, so all both-active full means are now excluded by the combined uniform gates. No complete original count change.
