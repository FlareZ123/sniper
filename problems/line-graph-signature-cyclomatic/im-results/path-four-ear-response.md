# Exact response formula for adding a length-four ear

**Classification:** proved graph-specific reduction derived from the multiport singular Schur formula. No novelty claim over general Schur-complement methods or exact formulas for special theta families.

## Proposition

Let $H$ be a finite connected simple graph and $u\ne v$ vertices of $H$. Form $G$ by adding three new vertices $a,b,c$ and edges $ua,ab,bc,cv$. Thus $c(G)=c(H)+1$. Write $M_H=Q(H)-2I$, let $E_x=e_xe_x^T$, and let $U$ be any full-column-rank matrix whose columns span $W=\{z:z_u=z_v\}$.

Then
\[
\operatorname{In}(Q(G)-2I)
=(2,0,2)+\operatorname{In}\!\left(U^T(M_H+E_u+E_v)U\right).
\]
Consequently,
\[
s(L(G))=\operatorname{sig}\!\left(U^T(M_H+E_u+E_v)U\right)-c(H).
\]
This is an exact update law, not a monotonicity assertion.

## Proof

Order vertices with $H$ first. The new internal vertices all have degree two, so their block in $Q(G)-2I$ is
\[
C=A(P_3)=\begin{pmatrix}0&1&0\\1&0&1\\0&1&0\end{pmatrix}.
\]
The host block is $A=M_H+E_u+E_v$ because the two bridges increase the degrees of $u,v$ by one. The coupling $D$ has only $D_{u,a}=D_{v,c}=1$.

The matrix $C$ has inertia $(1,1,1)$, kernel spanned by $N=(1,0,-1)^T/\sqrt2$, and Moore–Penrose inverse $C^\dagger=C/2$ since $C^3=2C$. Thus $F=DN=(e_u-e_v)/\sqrt2$ has rank one, and $\ker F^T=W$. Also $DC^\dagger D^T=0$, since the endpoint diagonal and endpoint-to-endpoint entries of $C^\dagger$ vanish. The multiport singular response formula gives
\[
\operatorname{In}(Q(G)-2I)
=\operatorname{In}(C)+(1,-1,1)
+\operatorname{In}\!\left(U^T(M_H+E_u+E_v)U\right).
\]
Since $\operatorname{In}(C)=(1,1,1)$, the first two terms sum to $(2,0,2)$. This proves the inertia identity. Its signature contribution is zero. Using $c(G)=c(H)+1$ and $s(L(G))=\operatorname{sig}(Q(G)-2I)-c(G)+1$ gives the signature formula.

## Interpretation

The ear reduces to a codimension-one compression of $M_H$, followed by a positive rank-one update on the equal-coordinate port direction. This isolates a two-port response condition for this operation. It can increase signature on non-extremal hosts; no monotonicity claim is justified. The main conjecture's critical case is an extremal host, where the compressed-and-updated signature must remain within the new cyclomatic allowance.

## Nonsingular two-port response criterion

Suppose the compression $R=U^TM_HU$ is nonsingular. Let $w=(e_u-e_v)/\sqrt2$, and write the host matrix in the orthogonal basis $[U,w]$ as
\[
\begin{pmatrix}R&b\\b^T&d\end{pmatrix}.
\]
Put $\delta=d-b^TR^{-1}b$. Also let $q=U^T(e_u+e_v)/\sqrt2$ and $g=q^TR^{-1}q$. Then
\[
\operatorname{sig}(M_H)=\operatorname{sig}(R)+\operatorname{sgn}(\delta),
\]
and the rank-one update $R+qq^T$ changes signature by
\[
\eta(g)=
\begin{cases}
0,&g>-1,\\
1,&g=-1,\\
2,&g<-1.
\end{cases}
\]
Therefore the ear's signature change is exactly
\[
s(L(G))-s(L(H))=-\operatorname{sgn}(\delta)-1+\eta(g).
\]
In particular, for an extremal host $H$, a violation of the conjectured bound after this ear addition is possible only when $\delta<0$ and $g\le-1$ if $c(H)$ is odd, or when $\delta<0$ and $g<-1$ if $c(H)$ is even. The cases where $R$ or $\delta$ is singular are not covered by this scalar criterion; the multiport singular formula remains available there.

## Exact computational check

The script sims/verify_path4_ear.py uses seed 271828. It generates 5,000 connected hosts by taking a random labelled tree and adding up to five random chords, chooses a random distinct pair $u,v$, and checks the formula against the full matrix by exact rational symmetric elimination. All 5,000 tests pass. This is reproducibility evidence only; the proposition is proved above.
