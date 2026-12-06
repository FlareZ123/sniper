# Sharp coordinate-local sextic threshold: four-coordinate SOS obstruction

**Author-level theorem.** The dimension-free common-coordinate locality guarantee is exactly three. The [ternary-local theorem](coordinate-local-sextics-agent35.md) gives a nonzero PSD quartic derivative for any nonzero coordinate-even sum of nonnegative sextics supported on at most three common coordinates, in arbitrary ambient dimension. In contrast there exists a positive-definite coordinate-even sextic, a sum of squares of cubics each supported on at most four common coordinates, invariant under a transitive permutation group, with **no nonzero PSD or NSD quartic derivative under any real homogeneous second-order constant-coefficient operator**. All coefficients can be made integers. The example has dimension 32,212,254,690, not claimed minimal; the unrestricted obstruction dimension interval [6,9] is unchanged.

**Dimension improvement:** [sparse-word finite-field construction](coordinate-four-local-sparse-agent35.md) reduces the explicit dimension to 535,822,336, with exact integer arithmetic verification.

## 1. Negative local moment
Write t_i=x_i^2. For a normalized fourth moment matrix with diagonal 1 and pair correlations c_ij, the normalized ordinary Laplacian functional on squared-variable cubics satisfies
```
T(t_i^3)=30
T(t_i^2 t_j)=2+12c_ij
T(t_i t_j t_k)=2(c_ij+c_ik+c_jk) (distinct indices).
```
These identities follow by differentiation. Choose c_0j=0 for j>0, c_12=0, c_13=(20/29)r, c_23=(21/29)r. Let L=20t_1+21t_2-29t_3 and F=t_0(L-(4/5)t_0)^2, a cubic square in x. Since 20^2+21^2=29^2, T(t_0 L^2)=4*29^2(1-r), T(t_0^2 L)=24, and T(t_0^3)=30. Thus T(F)=4*29^2(1-r)-2*12^2/15. With f_d=(d+1)(29-d) for d=0,...,28, set S=sum f_d^2=809999, K=sum_{d=0}^{27} f_d f_{d+1}=805504, r=K/S=896/901. This gives T(F)=-2396/4505.

## 2. Transitive finite-group realization
Set N=2^30-1. Let H consist of the affine permutations g_{d,z}: x -> 2^d x+z mod N, with d modulo 30 and z modulo N. The order of 2 modulo N is exactly 30 since 0<2^d-1<N for 0<d<30. Thus |H|=30N and g_{d,z}g_{e,w}=g_{d+e,z+2^d w}. Let A=g_{1,0}, B=g_{1,1}, C=g_{0,2^29}. Index coordinates by H. Define a nonnegative vector t with support d=0,...,28, 0<=z<2^d, by
```
t(g_{d,z})=f_d (20/29)^(d-w(z)) (21/29)^w(z)
```
where w(z) is binary Hamming weight; t=0 elsewhere. Let L_h t(g)=t(h^{-1}g). Multiplication by A or B appends a digit: the two translated supports are disjoint, at levels 1,...,29, even and odd z respectively, with z<2^29. The support of L_C t is disjoint from all three t,L_A t,L_B t because its z range starts at 2^29 and ends below N. All translates have equal norms. The sum of squared amplitudes on level d is f_d^2 since (20/29)^2+(21/29)^2=1. Pairing parents with their A- and B-children gives
```
||t||^2=S
<t,L_A t>=(20/29)K
<t,L_B t>=(21/29)K.
```
Define right-translation coordinate permutations (R_k x)_h=x_{hk}; they act transitively. Put v_h=sqrt(t(h)). At local labels (C^{-1},A^{-1},B^{-1},1), the corresponding squared coordinates of R_k v as functions of k are L_C t(k),L_A t(k),L_B t(k),t(k). Their Gram matrix divided by S gives exactly the normalized moment matrix above, since averaging over k yields a common diagonal S/|H|.

## 3. Obstruction
Define P_0(x)=F(x_{C^{-1}}^2,x_{A^{-1}}^2,x_{B^{-1}}^2,x_1^2) and
```
P(x)=sum_{k in H} P_0(R_k x)+(1/100)sum_{h in H}x_h^6.
```
This is a finite sum of squares of cubics on at most four common coordinates, coordinate-even, right-translation invariant, and PD by the pure-power term. Multiplying by 100 makes all coefficients integral. Permutations commute with the Laplacian, and the moment identities give
```
Delta P(v)/S=T(F)+30/100=-2089/9010<0.
```
The sphere integral of Delta P is strictly positive by homogeneity and P>0, so Delta P is indefinite. Suppose a real homogeneous order-two constant-coefficient operator D gave a nonzero PSD quartic DP. Average D over coordinate signs and right translations. Signs eliminate mixed terms, and transitivity makes every diagonal coefficient equal. The averaged operator is a scalar times Delta; its output is PSD and nonzero (each nonzero PSD summand has strictly positive sphere integral), a contradiction. Changing D to -D rules out nonzero NSD output.

Together with the ternary-local theorem this proves the sharp locality cutoff in unbounded dimension, already for SOS counterexamples. The large ambient dimension is an explicit finite formula, not a practical expanded polynomial or a minimum-dimension claim. No new verified-original count.

## Evidence
[Lean scalar core](../sims/LocalFourAgent35.lean) kernel PASS eight axiom-free declarations: level sums, Pythagorean identity, ratio, group size, negative margins. The finite-group construction, Gram calculation, differentiation and averaging are written mathematics. Independent review and scoped external priority pending.
