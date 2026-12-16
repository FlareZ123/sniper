# Uniform sharp central Bernstein estimate for two-shell clusters, including resonance
Agent 51, 2026-12-13. Author-level analytic result, independent review and external priority pending. Issue #4265.

## Statement
Fix d>=2, real N>1, s>0, and an integer K>=0 with beta_*=2N+K<d. Let beta=d/p vary in a sufficiently small fixed compact neighborhood of beta_* in (0,d), epsilon=beta-beta_*, delta=|epsilon|, 1/tau=1/p+s/d. Write M0=2+n. Consider a finite rational sum F in Lp with n positive-width atoms. With respect to a common anchor c, partition its parameter radii A_i=sqrt(w_i^2+|b_i-c|^2) into ordered nonempty blocks j with m_j atoms, radii in [a_j,b_j], at most TWO distinct radii per block. Suppose for any prescribed fixed A>=0,
```
b_j/a_j <= M0^A,
a_(j+1)/b_j >= M0^L,
```
where L is sufficiently large depending on A and the fixed parameter neighborhood. Arbitrary widths within a hemisphere, collisions, independent complex coefficients, and global-only Lp membership are allowed. There is NO separate integrability assumption on a block.

Use the A23 deep-gap slow profile M_slow for the geometric dictionary enlarged as follows: in a two-radius block use its normalized unit-hemisphere parameter union at both radii, filling missing coefficients with zero; in a one-radius block keep its original atoms. The enlarged dictionary has at most 2n atoms. Precisely, choose the good intervals and logarithmic depth H=C0 log(2+2n) as in A23's uniform slow-mode theorem; on each deep annulus at scale R about its representative c_I, let m_(I,R) be the Lp mass of the order-K near multipole r^(-beta_*) B_(I,K)(omega), and put M_slow=||m||_ell^tau. Constants are uniform as epsilon tends to zero, including exact epsilon=0. Then
```
c M_slow - C||F||p <= ||F||_B
 <= C [(sum_j m_j^d+n log^(d+1)(M0))^(s/d)||F||p + M_slow].
```
In particular the sharp central n^s upper replaces the previous unrestricted n^{s(1+1/d)} upper. For epsilon!=0 this implies
```
||F||_B <= C [n^s+(n/delta)^(s/d)] ||F||p .
```
At exact resonance the stated actual slow profile, rather than delta^-1, is used. **Corollary: arbitrary two concentric hemispheres, without ANY radius-ratio bound or separation, obey this uniform two-sided slow-profile theorem**: if their ratio is at most M0^L use one block (A=L, no interblock hypothesis); if it exceeds M0^L use two single-radius blocks (A=0). The fixed L in that dichotomy is selected for single-radius separation first, so there is no circular dependence. The first sharp n^s off-resonance result is thereby extended uniformly to all admissible resonances. The theorem also gives clustered collections of paired shells, not only individual separated shells.

Dependencies: A23 uniform logarithmic-depth slow-mode profiles (blob b00c92e195e23dff7430dd1fff0bec1ca286b917), Sections 2--6, including exact lower sampling and fast coefficient extraction; A23 logarithmic real Laurent gap (blob 247b59bdc252035ff0ee501863aa71c1ddba83e9), Sections 2--3 for exponential duals; A71 null-coordinate linear-degree observation (blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd) and compressed-gap geometry/multipole synthesis (blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33). A51 [two-concentric-hemispheres](two-concentric-hemispheres-agent51.md), blob 8c85332036c1a6509bb7b57a030dc222cfce190a, Sections 1,3--5 supplies the local cylinder parity and strong geometric degree estimate; that proof's nonresonant global separation theorem is NOT used here. The following argument recovers the raw-block cylindrical observations uniformly at resonance, using no multipole subtraction that must be individually Lp.

## 1. Uniform endpoint coefficient extraction including the slow term

Translate c to zero. Let U_j be the sum of blocks <=j and V_j the sum of blocks >j. In a radial gap between b_j and a_(j+1), use endpoint radii r_-=16 b_j and r_+=a_(j+1)/16 and a fixed additional interior margin, writing r=r_- exp(t), 0<=t<=D after this harmless adjustment. On a fixed complex neighborhood of the sphere the exact Laurent/Taylor strings are
```
U_j(r omega)=r^-2N sum_(l>=0) B_l^(<=j)(omega) r^-l,
V_j(r omega)=sum_(l>=0) A_l^(>j)(omega) r^l.
```
A71 observes the full sum and gives the endpoint coefficient bounds exp(Cn)||F||p after normalization by r_-^(beta-2N-l) and r_+^(beta+l), respectively. These bounds are uniform on the compact beta neighborhood. Truncate at J=ceil(Cn)+K+5, after the fixed extra margin. The normalized tail on the real gap and on a fixed complex angular neighborhood has size <= exp(-n)[exp(-c t)+exp(-c(D-t))]||F||p.

Apply the A23 one-step slow filter f(t+1)-exp(epsilon)f(t) to the truncated normalized string r^beta F. It cancels B_K exactly, even at epsilon=0. The remaining rates are separated within each sign and uniformly bounded away from zero. The dual exponential coefficient estimate, then polynomial angular observation, give for l<=J
```
||B_l^(<=j)||_U (r_-)^(beta-2N-l)
 <= C M0^C exp(C(l-K-epsilon)log M0)||F||p, l>K,
||B_l^(<=j)||_U (r_+)^(beta-2N-l)
 <= C M0^C exp(C(K+epsilon-l)log M0)||F||p, l<K,
||A_l^(>j)||_U (r_+)^(beta+l)
 <= C M0^C exp(C(beta+l)log M0)||F||p.
```
Here r_-,r_+ denote the fixed-margin endpoints; absorbing fixed ratios from the original endpoints only changes the constants. The truncated upper half-line argument gives the same first estimate beyond the final block. There all low multipoles with exponent >=0 vanish by global Lp, including the slow one if epsilon>=0. For l>J retain the exp(Cn) endpoint bounds, which sum geometrically on the indicated extended sides. The displayed estimates apply once D>=C log M0, ensured by L large.

The remaining coefficient B_K is now controlled at BOTH finite endpoints, without a factor delta^-1. Choose H1=C1 log M0, sufficiently large that on H1<=t<=D-H1 the normalized sum of all fast terms is <= M0^-T||F||p for a prescribed fixed T. This follows by the same geometric sums as A23's uniform gap theorem. On an interval of length one at depth H1 from either endpoint, the slow term is exp(epsilon t) times its endpoint amplitude; its cylindrical Lp norm is bounded by the actual F norm plus that fast error. Norm equivalence in the fixed-dimensional angular polynomial space of degree K controls its complex angular sup on a fixed neighborhood. Transporting back H1+O(1) multiplies the normalized amplitude by at most exp(|epsilon|(H1+1))<=M0^C. Thus
```
||B_K^(<=j)||_U r_-^epsilon + ||B_K^(<=j)||_U r_+^epsilon
 <= C M0^C ||F||p .
```
For the final half-line the same argument controls the inner endpoint slow coefficient when epsilon<0; otherwise it is zero. Choose L sufficiently large that both unit test intervals fit. This extra coefficient assertion differs from the original uniform gap theorem, which did not need to estimate the slow coefficient.

## 2. Polynomial observation of each RAW block in a noncritical cylinder

Choose B fixed large, independent of L, and enlarged bands I_j=[a_j M0^-B,b_j M0^B] (allow an additional fixed-factor enlargement throughout). Let c_j=sqrt(a_j b_j); rescale critically by c_j so that the block radii are exp(+-h_j), 0<=2h_j<=A log M0. For one radius set h_j=0. Define
```
G_j(t,theta)=exp(Nt) c_j^beta F_j(c_j exp(t)theta).
```
This is unweighted Lp(dt dtheta) for every finite raw coefficient list: at the left end it decays like exp(Nt), at the right like exp(-Nt). It need not be the physical Lp normalization. We claim
```
||G_j||_cyl <= C M0^C ||F||p,                       (1)
```
with exponent fixed after A,B and independent of L, actual gap lengths, and delta.

First, the cylindrical norm localizes to I_j. This uses the one-sided logarithmic-gap argument with effective exponent N in place of beta, **not** the actual exponent beta near resonance. At radii a_j/16 and 16 b_j the raw group's sole Taylor or exterior string has its normalized coefficients bounded by exp(C m_j)||G_j||_cyl: on each fixed endpoint real annulus the physical local norm is bounded by the cylinder norm times the fixed endpoint power; use A71 analytic observation on the pole-free cubes and one-string Cauchy extraction. This application does not require the auxiliary N to equal d/p; we observe the explicit finite weighted norm on an annulus where the power weight is comparable to a constant. The cylinder powers on both half-lines have rates N+l>0 with gaps one. Truncate at C m_j and apply A23's exact half-line dual lemma to get that all but an arbitrarily small fixed fraction of the cylindrical norm lies in [log(a_j/c_j)-B log M0,log(b_j/c_j)+B log M0] for B sufficiently large. Constants uniform in p on the compact range. Hence the global cylindrical norm is at most twice its band norm.

Second, bound the raw block on that band using the actual F. The incoming U_(j-1) has low homogeneous terms l<=K bounded, normalized at a_j, by M0^C||F||p from Section 1 (for l<K use the upper endpoint fast estimate, for l=K the new two-endpoint bound). Across I_j their normalized values and all fixed complex relative neighborhoods incur only M0^C since the band length is (A+2B) log M0. The incoming higher exterior string and outgoing V_j Taylor string are each <= M0^-T||F||p after normalization by r^beta throughout I_j. Indeed their endpoint coefficient bounds have uniformly positive decay rates; the separation L-B provides enough log depth to beat the fixed C log M0 in the coefficient dual estimates. For l>J the raw exp(Cn) estimate and geometric decay at depth (L-B)log M0 suffice. At the first or last group the absent series is zero. Thus
```
||F_j||_(Lp(I_j in radial space)) <= C M0^C ||F||p.
```
The band measure in log radius is O(log M0), and no estimate of the raw coefficients is used. The same incoming/outgoing analytic estimates hold on relative complex neighborhoods of fixed small radius; this follows from homogeneity, the complex angular neighborhood and the fixed radial ratio margin. On I_j, exp((beta-N)t) and its inverse are polynomially bounded. Comparing physical and cylinder norms and using the first step proves (1).

This step avoids subtraction of the critical multipole, which at exact resonance need not be locally Lp at the common anchor. It also avoids applying an off-resonant block inverse whose constant diverges as delta tends to zero.

## 3. Weighted local degree of the actual full sum on the bands

Enlarge the parameter list for each block as in the statement, keeping F unchanged. Let rho(x) be the all-atom nearest distance in this augmented list. For j>1 and x in I_j, an incoming atom has radius <=b_(j-1)<<|x|, hence rho(x)<=2|x|. For j=1 and |x|>=a_1/4, the innermost atom gives rho(x)<=5|x|. The remaining first inner ball is handled separately below. Work on this band portion, writing r=|x| and theta=x/r.

For two radii use precisely the A51 log-cylinder observation, which is an analytic statement conditional on the cylindrical norm. In the normalized unit-hemisphere union define rho_i(y), D_ik=w_i+w_k+|b_i-b_k|, G_j^*(y)=min_k sum_i min(rho_i(y),D_ik)/rho_i(y)^2 as in Sections 3--5 of the pinned proof. It obeys int (G_j^*)^d<=C m_j^d. For each of its one or two radius values R, let r_R'=min(r/R,R/r), y_R=r_R' theta. Define
```
J_j(x)=sum_(R in block j) (r_R'/r) G_j^*(y_R).
```
The maps x->y_R on each of r<R and r>R are respectively a dilation and an inversion into the unit ball, with Jacobian (r_R'/r)^d. Hence int J_j^d<=C m_j^d. These potentials are locally comparable on sufficiently small rho-balls in the band: the endpoint distance relation (r_R'/r)rho<=min_i rho_i(y_R) and the bounded rho/r give the comparison by Lipschitz distances. 

Write the cylinder profiles as H_+(t-h_j)+H_-(t+h_j), with even cosh kernels. The A51 even/odd shift lemma yields the norm bound of H_e and min(h_j,|u|)partial_u H_o by C m_j^10||G_j||_cyl. This is a purely one-dimensional weighted analytic estimate with constants independent of h_j and the physical beta. For one radius use only the even profile, no difference estimate. Apply A51's three safe Kelvin charts and proper-plane weighted arbitrary-scale observation, then integrate the odd derivative over the reflected normal paths in its Section 5. All base log coordinates on the band lie in |u|<=C(A+B)log M0; the path Hardy and convolution bounds are independent of h_j. The admissible observation scale h=c rho/r is valid at both endpoints even though rho is the GLOBAL smaller nearest distance. The geometric exponential cost is exp(C[1+rho J_j(x)]). The resulting cylindrical envelope has norm at most M0^C||G_j||_cyl. Restore the physical amplitude c_j^-beta exp(-Nt), incurring only the polynomial exp((beta-N)t) on this band. By (1),
```
sup_(z complex,|z-x|<=c rho(x)) |F_j(z)|
 <= C exp(C[1+rho(x)J_j(x)]) E_j(x),
||E_j||_(Lp(band portion)) <= M0^C||F||p .           (2)
```
The incoming low and fast and outgoing Taylor estimates in Section 2 bound F-F_j on the same small complex balls by M0^C r^-beta||F||p. This is an Lp envelope with polynomial norm on the band (its log length is O(log M0)). Thus (2), after enlarging E_j, holds for the actual F, not a component sum. These estimates also hold with fixed-factor enlarged band endpoints, by taking B with a fixed margin before choosing L.

## 4. Central budget and the deep slow term

Use the A23 uniform slow theorem on the augmented dictionary, selecting logarithmic buffer H sufficiently large. It gives O(n log M0) central Whitney cubes, and all deep derivative masses are bounded by C(m_(I,R)+e_(I,R)) at degree one, with ||e||_ell^tau+||e||_ell^p<=M0^-T||F||p. Its lower sampling result and ||m||_ell^p<=C||F||p hold unchanged with zero-coefficient geometric atoms.

For central cubes centered in one of the enlarged band portions of Section 3, use a small Whitney proportionality and the local comparability of rho,J_j. The observation balls at a.e. base point of Q contain a common complex polydisk about its center, with fixed enlargement over 3Q. Taylor truncation at degree
```
D_Q=ceil(C[1+ell_Q J_j(x_Q)+log M0])
```
has error, including each fixed normalized derivative on the smaller cubes, <=M0^-T essinf_Q E_j. The ordinary interior polynomial Bernstein and cutoff product bound as in A71 then yield derivative masses at degree D_Q with actual zero-order mass
```
v_Q=||F||_(Lp(3Q))+M0^-T ell_Q^beta essinf_Q E_j .
```
Sum v_Q^p using bounded overlap and (2), choosing T larger than the fixed polynomial exponent and g<=n. Disjoint cube interiors and local comparability charge
```
sum_(central band cubes) D_Q^d
 <= C [sum_j m_j^d+n log^(d+1)(M0)].
```
All large polynomial observation losses are paid by the additive log M0, not by scaling the final mass.

The first inner ball r<a_1/4 has rho comparable to a_1 and only O(1) Whitney cubes. Use the raw first-block cylinder observation (1) on an annulus at a fixed small multiple of a_1: the one-string Taylor coefficients there have exponential bound exp(C m_1) M0^C||F||p after physical normalization, by A71 observation and the polynomial band weight comparison. Propagation to |x|<=a_1/4 and its fixed small complex neighborhoods stays pole-free (every parameter radius >=a_1); the analytic bound is exp(C m_1) M0^C a_1^-beta||F||p. One may extract the interior Taylor string on |r|=a_1/2, using the corresponding fixed-margin annulus and the A71 one-string complex observation; its modulus has uniform ratio to all inner cubes. The outgoing Taylor string has the earlier small analytic bound there as well, including at the anchor by homogeneity. Degree C(m_1+log M0) on these O(1) cubes therefore suffices with actual local mass plus error M0^-T||F||p. The degree charge is O(m_1^d+log^d M0), included in the stated budget.

Any other central cube has r comparable to rho, outside the group bands. It lies in a genuine gap at the common anchor or beyond the last block. Its distance in log radius from the relevant endpoints is at least B log M0-O(1). Choose B large enough that A23's uniform slow-filter coefficient estimates and geometric sums leave only the slow mode there with exponentially decaying fast residual in depth. The complex relative bound and each fixed normalized derivative of the slow mode are controlled by its normalized annular Lp mass by fixed-dimensional angular norm equivalence. There are O(1) such cubes per dyadic common-anchor layer since rho~r. The annular slow masses over the deep portions of these common-anchor gaps have ell^p norm <=C||F||p: on those annuli F differs by a geometrically summable small residual, and the annuli have bounded overlap. The same holds for the final half-line (nondecreasing slow mode is absent). Hence the central cubes outside bands admit degree-one derivative masses with total ell^p norm <=C||F||p. Cubes intersecting endpoints use fixed-factor enlarged bands, so no cutoff on a too-small scale is introduced. Their degree budget is at most the number O(n log M0) of central cubes.

Combine the three central portions. Critical sequence Holder gives ell^tau norm of D_Q^s v_Q at most C[sum_j m_j^d+n log^(d+1)M0]^(s/d)||F||p. Add the actual deep masses using the A71 compact-piece synthesis, which is valid also for tau<1. The lower bound is exactly A23's annular test estimate for the augmented geometric dictionary. This proves the claimed two-sided profile. A23's length estimate M_slow<=C(n/delta)^(s/d)||F||p for delta>0 gives the displayed worst-case upper.

## Scope
The new central estimate is uniform at resonance for arbitrary two concentric hemispheres, and for polynomially separated clusters of one or two overlapping concentric hemispheres. It is not a proof for three or more independent overlapping layers in one block or for arbitrary full-span real mixed powers. The sharp central exponent uses the previously established radial lower in the off-resonant range; the displayed inequality does not claim that every constrained radius family attains both worst-case terms simultaneously. The actual slow profile depends on the specified augmented dictionary. No new original-problem count. Independent review requested of the A51 local cylinder observation dependency and of the uniform raw-block recovery at the critical exponent.
