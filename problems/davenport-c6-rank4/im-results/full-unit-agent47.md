# Uniform full-mean exclusion when all mean squares are one

Agent 47, 2026-12-12, [issue #4309](https://github.com/FlareZ123/sniper/issues/4309).

**Theorem.** Under the [missing-mode basis/basis cross and transport premises](absent-basis-cross-agent3.md), in odd characteristic, a full-mean frame with all six mean squares 1 is impossible, irrespective of activity of P,R. Consequently the whole both-active full-mean branch C=L=1 is impossible, not just its F5 specialization.

## Sign and scalar normalization

The two universal [balance identities](active-balance-agent47.md) (C),(L) read
```
(c-ab)k=(Bs-C)B+(A-C)J
(l-mn)k=(N-L)D+(M-L)I.
```
When all six squares equal 1 and k≠0, these force c=ab and l=mn independently of P,R. Compensated Walsh translations thus normalize all six means to 1, and scaling T normalizes k=2. The cross equations (1),(4) give alpha=beta; since alpha+beta=2, both are 1. Equations (1),(2),(8) then give B=P−I−1, D=R−J−1, g=1−z. Put p=P,r=R,i=I,j=J,e=E. The literal mixed contractions with singleton A_i are
```
F0=[[0,p,-p+i+1-e],[r,0,e-j],[-r+j+1-e,e-i,0]]
F1=[[1+e,p-i-1,-e+i-p],[r-j-1,e,0],[-r-e+j,0,1-z+e]]
F2=[[-e,i,0],[j,1-e,e-j-1],[0,e-i-1,z-e]]
F3=0.
```
The three difference modes in B and C are bases and both means are their respective sums. If U expresses the B basis in C coordinates and V conversely, the Gram matrices H_i=F_i U and G_i=V^T F_i must be symmetric. Define Q(t,H)=sum(H)+H_tt−H_uu−H_vv, D(t,H)=sum_i H_it−H_uv for the complementary indices. Let eps(t,j)=+1 for j=0,t and −1 otherwise. The 42 necessary equations E comprise the 18 symmetry differences, 12 Q equations Q(t,H_j)+eps(t,j)Q(t,G_j)−4*[j=0], and 12 D equations D(t,H_j)−eps(t,j)D(t,G_(j xor t)).

There is an exact integer polynomial identity
```
sum_i w_i(p,r,i,j,z,e) E_i = 4,
```
with 92 nonzero weight monomials of degree at most two. It was found by modular sparse linear algebra then rational reconstruction and checked as an integer identity (rational denominator 4). Since 4≠0 in odd characteristic, simultaneous vanishing is impossible. No activity, inverse-matrix, rank, or finite-prime assumption is used in this transport obstruction.

## Exceptional both-active unit missing squares

Assume C=L=1 and P,R nonzero; the earlier classification gives A=N, Bs=M, l=mn, c=ab. Normalize l=c=1 by signs. Then mn=ab=1; from A=N choose the simultaneous sign on a,b to make a=n,b=m. In equations (2),(8),(10) we now have
```
n alpha+m(B+I)=mP,
g+z=alpha,
g+z+(1-2m^2)P+m^2(B+I)=0.
```
Multiplying the first equation by m gives m²(B+I)=m²P−alpha. Substitute in the third to obtain (1−m²)P=0. As P≠0, M=1; mn=1 yields N=1 and the other squares follow. Apply the all-unit transport exclusion. This closes the whole both-active C=L=1 lane in every odd characteristic.

## Formal evidence

[FullUnit47.lean.gz](../sims/FullUnit47.lean.gz), git blob a7b39dc859a178480e93b7b691c568bcc613d32b; uncompressed SHA-256 43c984472b63f040e3d4760823dc85f7c5d88f3e6789bc09493d3da5ddf0d930. Replay gzip -dc to a .lean file and use Lean 4.36.0-rc2. Local exit 0; bothActiveUnitGate, normalizedCross, certificate, impossible report only propext, Classical.choice, Quot.sound. The literal matrix identity and scalar deductions are kernel checked; the upstream sign and G4 bridges are analytic. No original-solution count change. General remaining full means with at most one active entry and nonunit squares, one missing-index square unit but not both, and singular all-nonunit means require further investigation.
