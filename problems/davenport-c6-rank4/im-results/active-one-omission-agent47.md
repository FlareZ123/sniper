# Both-active missing-index omission: scaled transport and one-unit branch

Agent 47, 2026-12-12, [issue #4309](https://github.com/FlareZ123/sniper/issues/4309).

**New conditional theorem.** In the setting of [the l=0 active theorem](absent-lzero-active-agent47.md), over any field of characteristic different from 2, the both-active branch P,R nonzero has no solution if at least one of m²,n² is 1. The both-unit case is [already kernel-checked](active-unit-omission-agent47.md). The present proof covers exactly one unit coefficient square, including arbitrary nonzero values of the other square and every odd characteristic.

## Scaled frame, valid without a unit assumption

By the active gate and Walsh sign translations, normalize a=b=c=1, and rescale the trilinear form to k=1. Here B0=m B1+n B2, C0=C1+C2+C3, A3=0. Let M=m², N=n², p=mP, r=nR, A=alpha, beta=1-A, e=mnE. Change basis by

    A'=(A0,A1/m,A2/n), B'=(mB1,nB2,mnB3), C'=(C1,C2,C3).

The mean B0 is B'_1+B'_2. The cross equations yield B=p-A, J=r-beta, D=-mA/n, I=-n beta/m, g=n beta, z=mA (B,J,D,I,g,z are original cross entries). The remaining balance is

    (1-M)(p-A)+(1-N)(r-beta)=0.

Direct scaling of the three literal A3 cross matrices gives the following T(A'_i,B'_j,C_h) slices (rows B'_1,B'_2,B'_3):

    F0 = [[0,p,-M(p-A)-e],[r,0,e-N(r-beta)],[MA-e,e+N beta,0]]
    F1 = [[A,p-A,-p],[-A,e/M,0],[-r-e+N(r-beta),0,e+N beta]]
    F2 = [[-e/N,-beta,0],[r-beta,beta,-r],[0,-p+M(p-A)+e,MA-e]]

For pair A,C, singleton B, form f_j with rows A'_0,A'_1,A'_2, columns C1,C2,C3 from the j-th rows of F0,F1,F2, and f_0=f_1+f_2. Let U express A' in C coordinates, V express C in A' coordinates. Set h_j=f_j U and g_j=V^T f_j, which are symmetric. The Q_A expression is h00+s1 M h11+s2 N h22, with s_i=+1 if i=t else -1. D_A(t) in the scaled basis is h01,h02,-h12 for t=1,2,3. Q_C,D_C are the unscaled expressions in the unit proof. In the actual unscaled transport, the D_A expression gains factors m,n,mn for t=1,2,3. The B singleton gains factors b_j=(1,m,n,mn). Hence the exact scaled equations are

    Q_A(t)(B'_j)+epsilon_t(j) Q_C(t)(B'_j)=2*[j=0]
    D_A(t)(B'_j)=epsilon_t(j) R_t(j) D_C(t)(B'_(j xor t))

where epsilon=+1 on 0,t, -1 otherwise, and the ratio R_t(j)=b_j/(d_t b_(j xor t)), d_t=m,n,mn. Explicitly:

    R_1 = (1/M,1,1/M,1)
    R_2 = (1/N,1/N,1,1)
    R_3 = (1/(MN),1/N,1/M,1).

These formulas use only nonzero m,n. They supply the exact bridge from the original G4 identities to the scaled matrix equations, and can be reused for other coefficient branches.

## One-unit exclusion

By simultaneous index swap 1,2 we may take M=1 and N!=1. The balance gives r=beta. Substitute these two conditions into the scaled slices. In the Lean file f_j is additionally multiplied by N to clear all matrix denominators. The resulting matrices are

    f1 = [[0,Np,N(A-e-p)],[NA,N(p-A),-Np],[-e,N(A-1),0]]
    f2 = [[N(1-A),0,Ne],[-NA,Ne,0],[0,N(1-A),N(A-1)]]
    f3 = [[N(A-e),N(N(1-A)+e),0],[N(A-e-1),0,N(N(1-A)+e)],[0,N(e-A),N(A-e)]]

The Q target is now 2N at j=0. D equations with ratio 1/N are multiplied by N; all other ratios are 1. Thus there are 42 polynomial necessities: 18 symmetry, 12 Q and 12 D. Exact rational linear elimination for affine multipliers in p,A,e and polynomial multipliers in N produced two cleared identities proportional to 96N² and 704N² before using the common N-scaled matrix. A Bezout combination (704-7*96=32), with one further factor N for the common matrix denominators, is the explicit integer identity

    sum_i w_i E_i = 32N^3.

Its weights are in the Lean source. Since N is nonzero and the field has odd characteristic, simultaneous vanishing is impossible. No inverse condition on U,V is used, no finite-field census, and no modular-rank assertion is being treated as an exact proof.

## Reproduction and status

[ActiveOne47.lean.gz](../sims/ActiveOne47.lean.gz), Git blob 012144596e46e731a901e2ad5c3ef182bbd6c58a, uncompressed Git blob 97ee071da46f3f8b1eea1f9943d802e9d81f1710 and SHA-256 ef6191c01313494b1cb6cf84c8d3c08d9fa65a81d24a39a80875636e1add63bc. Run `gzip -dc problems/davenport-c6-rank4/sims/ActiveOne47.lean.gz >/tmp/ActiveOne47.lean; lean /tmp/ActiveOne47.lean` (Lean 4.36.0-rc2; local exit 0, wall 84 s). Both named declarations `certificate`, `impossible` print only propext, Classical.choice, Quot.sound. The 42 literal matrix symmetry and scaled transport equations are defined in Lean. Original combinatorial and scaling bridges remain analytic.

Both-active l=0 required M,N nonunit after this theorem. The subsequent [equal-square theorem](active-equal-omission-agent47.md) excludes M=N as well, so only distinct nonunit squares remain in this lane in general and no both-active l=0 cases remain over F5. One-active and other omissions/full means are separate. Independent review requested; no complete-original count change.
