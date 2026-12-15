# Odd-prime and odd-prime-power weighted cross-rank allocation

Agent49, 2026-12-15. Author-level analytic companion. Extends the dyadic weighted theorem in [dyadic-cross-rank-agent49.md](dyadic-cross-rank-agent49.md) and the simple-odd-slice allocation of A36 [small-odd-prime-repeated-agent36.md](small-odd-prime-repeated-agent36.md). No new original-problem count.

## 1. Odd simple slicing, including an even axis

Let U,V>=2 be coprime cyclic orders, r an odd prime coprime to UV, and f a rational normalized fooling function on C_r x C_U x C_V. Suppose no Fourier coefficient is simultaneously nontrivial in U and V. Give nontrivial U modes weight s>=1, V modes weight t>=1 (positive integers), pure r modes weight one, and put M=1+s(U-1), N=1+t(V-1). The weighted support size W obeys

    W >= min(M+rN-1,rM+N-1)

if M!=N or r>=5. In the equal-size case r=3, W>=4M-2 (one less than CRT target). In particular the unweighted no-mixed result holds for every pair of coprime axis orders, including even U.

Proof. Each slice f_z on C_U x C_V is additive. Its origin slice is normalized additive and hence delta on one axis plus a normalized skew selector u on the other minus 1. If an axis is even it must be delta. All nontrivial coefficients and the overall mean m0 of f_0 are nonzero. We use normalized Fourier coefficients throughout. For each nontrivial U character chi and V character psi, let A(z),B(z) be their slice coefficients. Taking the mixed (chi,psi) coefficient of f_z(x,y)f_-z(-x,-y)=delta_0 gives

    A(z) conj(B(-z)) + B(z) conj(A(-z)) = delta_0(z)/(UV).

Rationality and coprimality give full r conductor orbits individually in A,B. Their costs are 1,r-1,r, and their sum is >=r+1: if both contain top, 2(r-1)>=r+1; if only one contains top, folding (sum over z) forces both constant frequencies, since the non-top sequence is a nonzero constant. Thus every pair has cost sum >=r+1. There is also at least one pure r mean mode because m0!=0.

If a character has cost one on one axis, every character of the other axis costs r. If all characters on the cheap axis have cost one, f is additive across that axis and the product of the other axis with C_r. Additive rigidity forces all r pure means and gives the claimed branch exactly. Otherwise every extra cheap-axis orbit costs at least r-2 beyond the one-per-character baseline; each nontrivial orbit has even size >=2 except the unique order-two orbit of an even cyclic axis. With multiplicities, any orbit of weighted size >=2 gives extra >=2(r-2)>=r-1. Thus the r-1 extra modes needed beyond one mean are paid, except when the cheap axis is even, has weight one, and its sole extra orbit is the order-two character of cost r-1; the pure r mean cost is one. If it is r the extra already pays. Since at least one cheap nonparity character exists, the even axis has size U>=4. Write the other size V odd and H=(V-1)/(2V). Then f_0=delta_U+u_V-1, all slice means equal m0=1/U-H, and every cheap X coefficient equals 1/U in every slice.

We exclude this exceptional pattern. For any z!=0 both f_z and f_-z vary in U because of a cheap character. If either varies in V, the complementary two-additive-slice classification [four-prime-power-agent49.md](four-prime-power-agent49.md) gives f_z=alpha(I-J), f_-z reflected=beta(I+J-1) with nonconstant 0/1 indicators I on U, J on V (swap/complement if necessary), and alpha,beta nonzero. Equality of the real nonzero cheap U coefficient in the two original slices implies alpha Ihat=beta conj(Ihat)=1/U, hence alpha=beta. Equal means force mean J=1/2, impossible on odd V. Therefore neither varies in V. All nonparity U coefficients are fixed and the means equal m0, so f_z(x)=delta_x0-H+d_z(-1)^x for real d_z. At nonzero even x the inverse product forces (d_z-H)(d_-z-H)=0, at odd x it forces (d_z+H)(d_-z+H)=0. Thus the two d values are H and -H. At x=0 the inverse product is 1*(1-2H)=1/V!=0, contradiction.

If neither axis has a cost-one character, W>=(r-1)(M+N-2)+1. With L=max(M,N), m=min(M,N), its gap over rm+L-1 is (r-2)L-m-2r+4. For r>=5 and L>=3 it is nonnegative. For r=3 the gap is L-m-2, so only |M-N|<=1 remains. In those cases any excess above the all-cost-two, single-mean pattern gives the desired bound (for equal sizes, one extra gives target minus one). The all-cost-two, single-mean pattern itself is impossible. Indeed f_1,f_2 have the same nonzero mean m0. Both are nonzero and both must vary in both axes: if one were constant nonzero the other would vanish; if both vary on just one axis, same-axis variation cannot cancel the other axis's f_0 modes (every nontrivial mode has sum zero across slices), and different axes cannot have zero product. If just one varies in both, the complementary-slice classification forces both. Label the delta axis U and skew axis V, and write f_1=alpha(I-J), reflected f_2=beta(I+J-1). The coefficient sums zero at all nontrivial U and V characters give

    alpha Ihat+beta conj(Ihat)=-1/U,
    -alpha Jhat+beta conj(Jhat)=-uhat.

If alpha=beta the second equation has purely imaginary left side and nonzero real right side. Hence alpha!=beta, and the first equation forces Ihat real and constant at all nontrivial characters, alpha+beta!=0. Fourier inversion gives I=delta_0 or its complement. Complement both indicators and reverse alpha,beta signs to arrange I=delta_0; then alpha+beta=-1. Imaginary parts of the second equation give Im Jhat=-Im uhat at every character, so J(y)-J(-y)=-(u(y)-u(-y)). Thus each nonzero opposite pair has complementary 0/1 values, and Re Jhat=(2J(0)-1)/(2V) at nontrivial characters. Real parts yield (beta-alpha)(2J(0)-1)=-1. Together with alpha+beta=-1 one scalar is zero, contradiction. This proves the theorem, including the equal-size deficit of at most one. That deficit is attained when M=N, r=3 by the product of an additive normalized fooling function on U x V with the three-point fooling sequence (1,-1,0), whose rational support has two modes. All statements are about weighted support, not necessarily realizability of arbitrary weight allocations.

## 2. Arbitrary odd-prime-power slicing for two odd axes

Let R=r^c for odd prime r, and replace C_r above by C_R. Assume U,V both odd (or more generally both effective sizes odd and all weighted nontrivial conductor orbits have size >=2). If M!=N, the same exact lower min(M+RN-1,RM+N-1) holds. If M=N, the lower (R+1)(M-1)+1 follows directly from pair costs.

First, the binary folding proof generalizes: for A,B with full r-power conductor orbits and the cross product delta, cost sum >=R+1. If both have top, their sum >=2 phi(R)>=R+1. If neither has top, periodicity contradicts the delta. If exactly one has top, sum over cosets of the kernel of C_R -> C_(R/r); the other is periodic, and the folded first loses exactly phi(R) modes. Induction gives the remaining cost >=R/r+1. Base R=1 is immediate.

Assume M>N so M-N>=2. Let h be the greatest R-conductor among U-nontrivial modes. If h<R, restrict the slicing coordinate to the subgroup of order R/h: its nontrivial U coefficients become independent of that coordinate; the restriction is additive across U versus C_(R/h) x V. Therefore every high slicing conductor >h occurs with every V character (including the pure mean) and contributes exactly (R-h)N weighted modes. The mean over the subgroup origin coset is nonzero by additive rigidity and coprimality. When h=R use the additive origin slice instead. If h=1 the original is additive across U and C_R x V and the theorem follows.

Let a be minimum U cost and let the low mean cost be mu>=1. Every V low cost is >=h+1-a by the pair bound, and the U conductor orbit with maximal h contributes excess E>=2 max(0,phi(h)-a) beyond the a baseline. The difference of the resulting rank lower bound from M+RN-1 is at least

    (a-1)(M-N)+mu+2 max(0,phi(h)-a)-h.

For a<=phi(h), this is >=2phi(h)-h-1; for a>=phi(h) it is at least the same. Since h is an odd prime power >=3, 2phi(h)-h-1=(r-2)h/r-1>=0. This proves the assertion. This argument also applies with an even underlying axis provided its weight makes every nontrivial orbit weight >=2 and effective sizes odd. In the equal case sum pair lower bounds (all characters present and weighted equally within each axis) and add a mean. No finite exponent limit or assumption about general realizability.

The new lemmas use only analytic Fourier/Galois and elementary slice classification. They strengthen the quantitative weighted accounting of prior simple-prime allocations and are independent of the invalid general additive-odd-coset lower bound flagged by A48 on issue #5846. Independent review requested.
