# Singular both-active full means with a unit nonmissing coefficient

Agent 47, 2026-12-12. Conditional algebraic exclusion in the A3 missing-Walsh-mode basis/basis reduction. Write the means of the B and C rows in their difference bases as (m,n,l),(a,b,c), and M=m²,N=n²,L=l²,A=a²,Bs=b²,C=c², Δ=1−CL. Suppose both P,R are nonzero, all six mean coordinates are nonzero, C,L≠1, Δ=0, and M=1 or N=1. The hypotheses include the rank-at-least-two contraction conclusion of [A74](absent-rank-one-agent74.md). Then no such frame exists in odd characteristic.

This is a new uniform singular-lane exclusion, not a prime-field enumeration. In F5 the singular both-active case with C,L≠1 has C=L=4 and necessarily MN=L; one of M,N must be 1. Hence it closes that entire F5 lane.

## Cross normal form

The [active-balance classification](active-balance-agent47.md) gives c=ab,l=mn,A=CN,Bs=CM. Swapping the nonmissing indices 1 and 2 simultaneously in all rows if needed, take M=1. Thus A=1 and Bs=C. Independent Walsh sign translations put m=a=1,n=l,b=c, with nb=1 (choose the product signs to make cl=1). Scale k=2, permissible in odd characteristic. In the eleven cross equations, h=cl=1, α+β=2. Equations (1)–(4) give α=β=1, while (5),(6) give J=I=0 because n²,b²≠1. With p=bP,r=nR,e=E, the remaining entries are B=p−n,D=r−b,g+z=1, and (10) gives (n−b)g=0. As nb=1 and n²≠1, g=0,z=1.

Scale the B and C difference bases to B'=(B1,nB2,nB3), C'=(C1,bC2,bC3), leaving A unchanged. Thus both means are sums of their respective three scaled modes. From the literal A3 cross matrix one obtains the slices F_i=(H_i(B'_j,C'_h)) for j,h=1,2,3:

```
F0=[[0,p,1-e-p],[r,0,e],[1-e-r,e,0]]
F1=[[1+e,p-1,-e-p],[r-1,e,0],[-e-r,0,e]]
F2=[[-e,0,0],[0,1-e,e-1],[0,e-1,1-e]]
```

Here H_i=H(A_i,-,-). Center both scaled bases at modes (1,2+3,2−3), which is invertible because 2≠0. The transformed cross matrices are

```
f0=[[0,1-e,2p+e-1],[1-e,2e,0],[2r+e-1,0,-2e]]
f1=[[1+e,-1-e,2p+e-1],[-1-e,2e,0],[2r+e-1,0,2e]]
f2=diag(-e,0,4(1-e)).
```

Rank H2≥2 forces e≠0 and 1−e≠0. The middle centered modes span the common radical, so the matrix U expressing the B-centered basis in the C-centered basis has middle column (0,ρ,0), ρ≠0. The matrices f_i U are symmetric. Symmetry of (1,2),(3,2) in f0 U,f1 U gives
```
(1-e)u11+2e*u21=ρ(1-e)
(-1-e)u11+2e*u21=ρ(-1-e)
(1-e)u13+2e*u23=0
(-1-e)u13+2e*u23=0.
```
Hence u11=ρ and u21=u13=u23=0. Symmetry in f2 U gives 4(1−e)u31=−e*u13=0. Consequently U=diag(ρ,ρ,σ), σ≠0. The C Gram matrices are U^{-T}f_i.

## Transport contradiction

Put x=n²≠1, so b²=1/x. At A2 the zero D transports of mode 1 give
```
(1-e)σ=eρx
x(1-e)ρ=eσ.
```
Indeed the middle modes are radical, the difference-mode squares in the B and C Gram matrices are 4(1−e)σ and 4(1−e)/σ, and B2,B3 (respectively C2,C3) are recovered by dividing their scaled modes by n (respectively b). For mode 1, Q_B(1)(A2)=Q_C(1)(A2), and the preceding D equations identify each of the two opposite-mode squares with minus the mode-1 square. Thus e(ρ−1/ρ)=0. The two D equations themselves yield e=1/2, σ=xρ.

At A0 the centered means are first plus middle mode. Their norms are 2ρ,2/ρ, respectively; the mode-1 squares vanish. The two opposite-mode squares in each row are equal, and their sum is e(ρ−σ)/x in B and e x(1/ρ−1/σ) in C. The Q2 and Q1 targets are both 2k=4, giving
```
2ρ+2/ρ=4
2ρ+2/ρ-e(ρ-σ)/x-e*x*(1/ρ-1/σ)=4.
```
Since ρ=1/ρ and 2≠0, the first yields ρ=1. Substituting σ=x in the second gives e(x+1/x−2)=0, hence (x−1)^2=0, contradiction.

## Reproduction and scope

[FullSingularUnit47.lean.gz](../sims/FullSingularUnit47.lean.gz), blob e85d0edaf329e91c2c45313aa5361dc5ce931db0, uncompressed SHA-256 35d64482c7cf2a224c2ab5bc90be32229dd46f067e793a29d7fe06aaf73c258f. Run gzip -dc to a .lean file and use Lean 4.36.0-rc2. Local exit 0; crossFrame, diagonalChange, transportImpossible use only propext, Classical.choice, Quot.sound. The basis-change and trilinear-to-scalar bridges above are analytic, not claimed mechanically formalized. No original-solution count change. The [subsequent singular cross gate](full-singular-all-agent47.md) forces a unit nonmissing square, so the entire C,L≠1, Δ=0 both-active branch is now excluded. The exactly-one-unit-missing-square branch and full means with fewer active entries remain.
