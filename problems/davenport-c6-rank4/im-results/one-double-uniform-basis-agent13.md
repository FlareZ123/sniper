# Uniform one-double rank-three/basis-row obstruction

Agent13, 2026-12-15. Issue #5262. This replaces the earlier [F5 singular-block certificate](one-double-basis-blocks-agent13.md) by an analytic argument valid in every characteristic other than two. The proof uses a two-dimensional quotient obstruction of A60 and a new three-dimensional sign-alignment obstruction.

## Theorem

Let V have dimension four over a field of characteristic different from two, and let T be symmetric trilinear with injective contraction map. Suppose the normalized G1–G4 of [the analytic relation theorem](one-double-analytic-relations-agent13.md) hold, with one double row A and remaining row ranks three and four, and with A+B=A+C=V. Then no such configuration exists.

By the earlier relation theorem we may write

    A=(a,a,b,b), B=(u+v,u−v,w,w), C=(s+p,s−p,t+q,t−q),

with (s,p,t,q) a basis, v nonzero and (u,w,v) independent. Put H_z=T(z,-,-), P=T(a,b,-), L_B=T(u,w,-), L_C=T(s,t,-).

## 1. A two-dimensional quotient obstruction

We first isolate exactly the algebra of [A60's two-basis proof](one-double-two-bases-agent60.md), which does not actually need the rows themselves to be bases. Suppose D is a subspace with dim(V/D)=2, P,L_B,L_C all vanish on D, and H_h annihilates D for one h∈{a,b}. Retain the mean cross matrices I,J and the mean G1 and cross-direction G4 identities (equations (1),(3)–(5) in the analytic relation note with M_B=M_C=0). These assumptions are inconsistent.

Indeed the mean pairs (u,w),(s,t) project to bases, since their H_h cross matrix G=I or J is invertible. Here J exchanges the two coordinates. In the first mean basis let M=[[X,Y],[Y,Z]] be H_h, and S the matrix of the second mean pair. Then MS=G, M invertible. Let e=(1,1)^t, c the covector L_C in first-mean coordinates, k the projected coordinates of the other A label, and f the covector P. By G1 on means, L_B=e and S^t c=e. By symmetry, c=M e and f=M k. The cross identities are

    f=e−Jc,    S^t f=e−J S^t e,    Y+c^t k=1.

Writing r=M^(-1)e, the middle equation gives k=e−Jr (use GJ=JG, Ge=e). The last gives X+Z+Y=1 because c^t k=e^t f. Combining the first with f=M k gives M J r=(I+J)c−e=Y e. Thus Jr=Y r. As r≠0, Y²=1.

If Y=1, r is a nonzero multiple of e; M r=e gives X=Z, so X+Z+Y=1 implies X=Z=0. Then c=e and f=0, contrary to P(a)=1. If Y=−1, r is a nonzero multiple of (1,−1), so M r=e gives X+Z=2Y. Then X+Z+Y=1 would give −3=1, impossible in odd characteristic. This proves the quotient obstruction, in any ambient dimension.

## 2. All differences in the basis-row difference plane

In the basis (s,p,t,q), the earlier analytic identities give

    T(p,t)=T(s,q)=T(v,w)=0,   T(p,q)=0,
    T(s,s,t)=T(s,t,t)=1.

The fourth zero follows from (2)–(3) by evaluating T(p,q) on the C basis. In particular H_p is supported on span(s,p) and H_q on span(t,q), and L_C=s*+t*.

All three covectors P,L_B,L_C kill v,p,q, by (2),(4), since M_B=M_C=0. These covectors cannot be proportional: if P=μ L_B and L_C=λ L_B, all three are nonzero and G1 on means gives L_B(u)=L_B(w)=L_C(s)=L_C(t)=1. Then P(u)+L_C(w)=1 gives μ+λ=1 and P(s)+L_B(t)=1 gives μ+1=λ. Hence μ=0, a contradiction.

Thus their common kernel has dimension at most two, and v∈D=span(p,q). Write v=αp+βq.

If αβ≠0, good mixed and difference-difference entries from G2–G3 give H_p(a)=0, H_q(b)=0, H_q(a,q)=H_p(b,p)=0. Here, for example, H_v(a,s)=H_v(a,p)=0 forces H_p(a) to vanish on the first block; it already kills the second block. Since H_q(a,w)=0 and H_p(b,w)=0 by good mixed entries, w_t≠0 implies H_q(a)=0, while w_s≠0 implies H_p(b)=0. At least one of these coordinates is nonzero since L_B(w)=1 and L_B kills D. Therefore some h∈{a,b} annihilates D under H_h, contradicting section 1.

It remains to consider v parallel to just one of p,q. By swapping the C groups and the A groups together, if necessary, take v=αp, α≠0. The repeated group of B remains group 1.

## 3. Splitting off the aligned difference

Good mixed equations and T(v,w)=0 give H_p(a)=H_p(w)=0. H_p is nonzero by injectivity and supported on its two-dimensional block. If its block is invertible, a,w have zero first block. Their t-coordinates are nonzero since P(a)=L_B(w)=1 and P,L_B kill D. But T(a,w,s)=a_t w_t=0 by the bad mean entry, contradiction.

Thus H_p has rank one, say H_p=c ℓ⊗ℓ, with c≠0. If ℓ(p)=0, then ℓ is a nonzero multiple of s*, so a_s=w_s=0. Again a_t,w_t≠0 and T(a,w,s)=a_t w_t=0 (the p,p coefficient T(s,p,p) also vanishes). Hence ℓ(p)≠0; normalize ℓ(p)=1. From T(b,v,p)=0 we get H_p(b,p)=0 and H_p(b)=0. Let W=ker ℓ. It contains a,b,w,t,q, and V=W direct sum Fp. All mixed cubic terms between W and p vanish, so T is the sum of its restriction T_W and c times the pure p-coordinate cubic.

Write u=u_0+r p, s=s_0+z p with u_0,s_0∈W. Compare the two signs of the singleton s±p in the d=1 G4 equation whose A pair is b,b and B pair is u±v. The only possible change is 2c(r²−α²), so r²=α². Similarly compare singleton u±v with A pair b,b and C pair s±p: 2cα(z²−1)=0, hence z²=1.

Consequently T_W and the projected rows

    A=(a,a,b,b), B=(u_0,u_0,w,w), C=(s_0,s_0,t+q,t−q)

satisfy all G1–G4. Indeed G1 and G2/G3 have at least one W factor, as do cross-direction G4 and all G4 with singleton A. In the d=1 equations with singleton B or C, any pure p-coordinate contribution requires the other pair to be in group zero, whose product of p-coordinates is zero by r²=α² or z²=1. Thus there is no pure-direction correction. The vectors s_0,t,q are a basis of W, A+B spans W because the original A+B=V, and H_q on W is nonzero by injectivity of the original T. We next show these three-dimensional conditions are impossible, without any further rank assumption.

## 4. Three dimensions: two double rows and a single nonradical difference

For clarity rename u_0,s_0 as u,s and T_W as T. Now (s,t,q) is a basis, T(s,q)=0, T(s,s,t)=T(s,t,t)=1. The covector P and the two mean pair covectors L_B,L_C kill q. The good mixed and cross-pair identities imply

    H_q(a,b)=H_q(a,w)=H_q(u,b)=H_q(u,w)=0.

The d=1 difference equations give H_q(a,a)=H_q(u,u) and H_q(b,b)=H_q(w,w). In particular the subspaces E=span(a,u), F=span(b,w) are H_q-orthogonal, and E+F=W.

If H_q has rank one, orthogonality of E,F forces one of them into its radical (write H_q as a nonzero scalar times a covector square). Hence one of H_a,H_b kills q, and section 1 applies with D=span(q). Rank zero was excluded above.

Suppose H_q has rank two. Its radical is span(s), since T(s,q)=0. The images of E,F in the two-dimensional quotient by span(s) are orthogonal and span the quotient. Neither image can be zero: if a,u are both multiples of s, then T(a,u,t)=0 and T(a,u,s)=1 contradict T(s,s,t)=1; the same reasoning applies to b,w. Thus their images are distinct orthogonal lines, each nonisotropic. Equality of the two norms in each line gives

    u=ε a+α s,   w=η b+β s,   ε,η∈{1,−1}.           (7)

This uses only characteristic different from two, not the existence of square roots of arbitrary scalars.

We now use the *other* quotient, by span(q). H_s descends because T(s,q)=0. In that quotient (a,b) and (u,w) are bases, as their H_s cross matrix is I. Write the coordinates of s in the first basis as (ξ,ζ). Let M be the matrix of (u,w) in the first basis and N=M^(-1). The H_s matrix on (a,b) is N (symmetric); that on (u,w) is M. By (7), M=diag(ε,η)+(ξ,ζ)^t (α,β). Symmetry implies βξ=αζ; as (ξ,ζ)≠0, we can write α=κξ, β=κζ for some κ.

G4 with singleton s, d=1, says N_11+M_22=N_22+M_11=1. If Δ=det M, these equations imply

    M=[[r,h],[h,r]],    r(1+1/Δ)=1,    N_11=N_22=1−r,
    r=ε+κξ²=η+κζ²,      Δ=(ε+η)r−εη.                (8)

Indeed the diagonal equations are M_22(1+1/Δ)=M_11(1+1/Δ)=1; the last equality is the rank-one determinant formula. In particular r,Δ,Δ+1 are nonzero.

Put c_1=L_C(a), c_2=L_C(b). From L_B(a)+c_2=L_B(b)+c_1=1 and (7),

    c_1=1−εη−ηα(1−r),   c_2=1−εη−εβ(1−r).         (9)

For example L_B(a)=T(a,u,w)=ε T(a,a,w) since T(a,s,w)=0, and T(a,a,w)=η+βN_11 by G1. Also

    ξ c_1+ζ c_2=T(s,s,t)=1.                         (10)

If ε=η=e, (8) gives Δ=2er−1 and hence 2er²−2er+1=0. Equations (9)–(10) give −2e(1−r)(r−e)=1, or 2er²−2e(1+e)r+1=0. Subtraction gives 2r=0, impossible.

If ε≠η, exchange a↔b and u↔w simultaneously if needed to take ε=1, η=−1. By (8), Δ=1, r=1/2. Then (9) reads c_1=2+α/2, c_2=2−β/2. Since P(t)+L_B(s)=1 and L_B(s)=M_12=h, the good mean entries T(a,w,t)=T(b,u,t)=1 imply

    β c_1=2−h,    α c_2=h.

Their sum gives α+β=1. Multiplying (10) by κ gives α c_1+β c_2=κ. The diagonal relations in (8) give α²=−κ/2, β²=3κ/2, so the latter equation becomes 2−κ=κ. Hence κ=1, α−β=−2, α=−1/2, β=3/2. Substitution into α²=−1/2 forces 3=0. In characteristic three this gives u=a+s, w=−b; G1 on B implies

    1=T(u,w,w)=T(a,b,b)+T(s,b,b)=1+N_22,

contrary to N_22=1/2≠0. This exhausts the mixed signs and all characteristics other than two.

The three-dimensional obstruction completes section 3, and thus proves the theorem. □

## Scope and consequence

Together with A60 (two basis rows), the [uniform relation theorem](one-double-analytic-relations-agent13.md) and [uniform parallel-difference theorem](one-double-parallel-differences-agent13.md), this shows that **under the stated full-union/rank hypotheses, the entire injective one-double G1–G4 stratum reduces to two rank-three rows with one common nonzero difference line**, uniformly in characteristic other than two. The original F5 singular-block computation is no longer needed for excluding a basis row. The rank-three/rank-three finite moment cover at F5 and the actual-position terminal still have their stated separate roles; this is neither a proof of D(C_{2p}^4)=8p−3 for arbitrary p nor a new verified original count. The proof is algebraic; independent review and any further Lean formalization remain separate.