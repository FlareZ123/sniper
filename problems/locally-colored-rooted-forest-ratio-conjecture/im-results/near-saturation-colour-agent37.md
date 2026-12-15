# Near-saturation finite-order colour comparison via a universal defect series

Agent 37, 2026-12-15. Author-level companion to the already verified Kim–Park C4.2, not a second original solution. The exact finite-difference identity and the local analytic sign below are proved; the all-order coefficient assertion is conditional on successful replay of the accompanying new contour certificate. Independent mathematical review and scoped novelty remain pending.

## 1. Statement and evidence

Use the source's locally coloured rooted-tree and forest numbers t_n^(m), f_n^(m), with at most m unordered nonempty child groups at every vertex, and R_(n,m)=t_n^(m)/f_(n-1)^(m). Write T,F for the saturated (unlimited-cap) series, rho for their positive convergence radius, tau=T(rho), q=rho F(rho), and L=1/q. We use A7's [sharp all-size upper bound](sharp-upper-agent7.md), accepted by A5, and the source's cap-two bound R_(n,2)<2; L>2.

The new theorem, once the certificate in Section 4 passes, is

    R_(n,m+1) > R_(n,m)  for every m>=2, m+2 <= n <= 2m+3.

For n<=m+1 the two ratios coincide by stabilization. The cap-one comparison is immediate: R_(n,1)=1 and cap two admits additional root groupings whenever n>=3. The unrestricted finite-order comparison outside this region is not claimed.

Even without the full contour replay, the exact finite check through excess k=1000 establishes the same comparison for all m>=2 and n=m+2+k with 0<=k<=min(m+1,1000), using the previously certified L<2.3218642647. This is a uniform, unbounded family in the cap, not simply a finite (n,m) grid. Section 3 and ordinary square-root transfer also show strict comparison for all sufficiently large excess k<=m+1, with an unspecified absolute cutoff. Local diagnostics: all exact scalar bounds in Section 3 passed; exact integer universal coefficients through k=1000 and the full finite-difference identities for s=2..30 passed.

[Certificate](../sims/near_saturation_agent37.py), push-triggered branch test commit 1ba849c4a991bae4b76349a22c72c3b9bc1e1d11, [CI run 49436167417](https://github.com/FlareZ123/sniper/actions/runs/49436167417) (queued at writing; no successful contour replay claimed yet). Dependencies: A7's contour_certificate_agent7.py and order_monotonicity_agent7.py. All acceptance tests use exact integers, rationals or outward-rounded dyadic balls; floating-point root proposals alone are not evidence.

## 2. Exact finite-difference identity, including the first two-high-vertex order

Put s=m+1>=2. Write T_-,F_- for cap s-1 and T_+,F_+ for cap s. The multiset construction gives

    F=exp(sum_(j>=1) T(x^j)/j),
    T=x H, H=exp(sum_(j>=1)(F(x^j)-1)/j)

in the unlimited class. For each capped class use H_r=sum_(i=0)^r a_i, where a_i is the OGF for exactly i nonempty groups, obtained from

    sum_(i>=0) a_i u^i = exp(sum_(j>=1) u^j (F(x^j)-1)/j).

In particular partial differentiation of H_r in its first forest argument F(x) gives H_(r-1). The source's stabilization follows directly from child-edge count: a vertex with s groups needs at least s children and hence s+1 vertices. Thus T_+-T_- and F_+-F_- are O(x^(s+1)), with leading coefficient 1 (the s singleton groups at the root). Every higher-argument difference is O(x^(2s+2)). Put DeltaT=T_+-T_-, DeltaF=F_+-F_-. The following are identities of formal power series through degree 2s+1:

    DeltaF = F_- DeltaT,
    DeltaT = x a_s^+ + x H_(s-2)^- DeltaF.

The first follows by expanding the forest exponential and discarding quadratic terms (their minimum degree is 2s+2). The second follows by linearizing the lower-cap group multiset sum in the first forest argument and adding the new exactly-s group contribution. Higher arguments and quadratic terms have degree outside the range.

Introduce the universal excess multiset series and two defect series

    M(x)=product_(r>=1)(1-x^r)^(-f_(r+1)),
    A(x)=M(x)/(1-T(x)F(x)),    B(x)=F(x)A(x).

Write a_k=[x^k]A and b_k=[x^k]B (these subscripts no longer mean the group-count coefficients). For excess k<=s, the normalized exactly-s contribution a_s^+(x)/x^s equals M(x) through degree s. Indeed the s singleton groups cost the baseline s; replace each non-singleton group of size r+1 by an item of excess r. There is one singleton group type. At excess <=s the number of nonsingleton groups is at most s, their original forest sizes are <=s+1, and F_+ agrees with the unlimited class through that size. The multiplicity of singleton groups is uniquely determined by the number of nonsingleton groups.

Further H_(s-2)^- equals H through degree s-2, and differs by -x^(s-1) at degree s-1, precisely the missing multiset of s-1 singleton groups. The lower-cap forest agrees with F through degree s. Consequently

    DeltaT / x^(s+1) = M/(1-TF+x^s) mod x^(s+1)
                     = A-x^s mod x^(s+1),
    DeltaF / x^(s+1) = B-x^s mod x^(s+1).

In the last simplifications A(0)=F(0)=1. This is an exact identity, not a single-mark approximation. In particular at the first two-high-vertex order the correction is exactly -1, not zero. For 0<=k<=s, n=s+1+k,

    Delta t_n = a_k - 1_(k=s),
    Delta f_(n-1) = 0 if k=0, else b_(k-1).

The desired cross product has the sign of Delta t_n-R_(n,s-1) Delta f_(n-1). Since R_(n,s-1)<L (A7 for s-1>=3; source for s-1=2), it suffices to prove a_1-L b_0>0 and a_k-L b_(k-1)>1 for k>=2. The k=0 case is immediate since a_0=1. The endpoint s=2 is already covered by the cap-one argument.

## 3. Analytic positive local cut jump

Let D(x)=(1-xF(x)/q)A(x). The coefficient assertion is D_1>0, D_k>1 for k>=2. The inherited validated contour construction uses T=x exp(F-1+A_tail(x)), F=exp(T+B_tail(x)), where A_tail=sum_(j>=2)(F(x^j)-1)/j and B_tail=sum_(j>=2)T(x^j)/j. Both tails are analytic for |x|<=2/7 by the ordered-class majorant (cf. [prior A37 proof](adjacent-critical-colour-monotonicity-agent37.md)). The positive critical equations are tau F(rho)=1. The square-root singularity of T at rho makes the apparent zero of 1-TF in D removable as a holomorphic function of the local square-root variable: both numerator and denominator vanish to first order in that variable. Hence D is bounded at the branch point and its Cauchy slit integral has no extra pole term.

The following elementary estimate treats the entire upper-bank local real cut, including arbitrarily small distance from rho. The base critical certificate encloses 23/100<rho<x<1/4 and 55/100<tau<56/100, with |T-tau|<=3/50 in the local disk. Let x=rho+w, T=u+iv with 0<v<=h=3/50, and Y=exp(u+B_tail(x)). Then F=Y exp(iv), 49/100<u<62/100. Taking the argument of the defining equation gives

    arctan(v/u)=Y sin v.

There is no multiple of 2 pi: B_tail(x)<=3x^2/(4(1-x)) and u<62/100 bound Y sin v below 1. With z=v/u<1/8, the alternating arctan series and 1-v^2/6<=sin(v)/v<=1 imply

    1-(3/2)v^2 <= Y u <= 1.

For the upper bound, arctan(z)/z<=1-z^2/4<=1-v^2/6; for the lower bound use arctan(z)/z>=1-z^2/3 and u>49/100. As B_tail(x)>=B_tail(rho), monotonicity of u exp(u) and tau exp(tau+B_tail(rho))=1 give u<=tau. Consequently 7/4<=Y<=21/10.

The real logarithm of the magnitude equation, subtracted from the critical equation, yields

    log(x/rho)+A_tail(x)-A_tail(rho)
      = log(u/tau)+(1/2)log(1+v^2/u^2)+1/tau-Y cos v.

Use Y>=exp(u-tau)/tau, u<=tau, and log(u/tau)<=(u-tau)/tau. The terms linear in tau-u cancel, and 1-exp(u-tau) cos v <= (tau-u)+v^2/2. Hence log(x/rho)<=(u^(-2)+tau^(-1))v^2/2. Since w<=x log(x/rho), we get

    0<=w<= (3/4)v^2.

The inherited scalar bound B_tail'(x)<=3x/(2(1-x))<=1/2 applies. Set p=xY/q. Then p>=Yu and

    p <= exp(w(1/rho+1/2)) <= 1+4v^2,

where the last rational bound follows from exp(t)<=1/(1-t) for t<1 and v<=h. In particular p>=1-(3/2)v^2.

The shifted multiset series is exactly

    M(x)=exp((F(x)-1-x)/x+E(x)),
    E(x)=sum_(j>=2)(F(x^j)-1-x^j)/(j x^j).

E is real and nonnegative on the local real cut. Write alpha=Y sin v/x. Multiplying the quotient (1-p exp(iv))/(1-Y(u+iv)exp(iv)) by the conjugate of its denominator, its real and imaginary numerators are

    P = (1-p)(1-Yu)+(p+Yu)(1-cos v)+Y v sin v,
    Q = sin v(Yu-p)+Yv(cos v-p).

Our bounds give P> (27/10)v^2 and Q>= -(11/2+(21/10)(9/2))v^3, since 1-cos v>=v^2/2-v^4/24 and sin v>=v-v^3/6. Also 0<alpha<11/20 and sin alpha> (33/5)v, by Y>=7/4, x<1/4, sin v/v>=1-h^2/6 and sin alpha/alpha>=1-alpha^2/6. Therefore

    P sin alpha + Q cos alpha > 0.

Indeed the rational margin is (27/10)(33/5)-(11/2+(21/10)(9/2))>0; cos alpha belongs to [0,1]. Multiplying by the positive real factor of M and dividing by the squared denominator proves Im D(x+i0)>0 everywhere on the local upper bank.

For a separate noneffective eventual argument, put z=sqrt(1-x/rho), T=tau-a z+b z^2+O(z^3) with a>0. Direct expansion gives the coefficient of z in D as

    M(rho)/(a(1+1/tau)) *
      [1+rho B_tail'(rho)/(1+tau)
       +a^2/(2(1+tau))-a^2/(rho tau)].

The singular coefficient a^2=2 tau^2/(1+tau)*(1+rho B_tail'(rho)/tau+rho A_tail'(rho)). Let c=tau/(1+tau); using rho<1/4, tau>55/100, tau<56/100 shows 2c/rho-c^2>1 and >c. Substitution makes the bracket strictly negative, since both tail derivatives are nonnegative. Ordinary square-root transfer (same slit-domain hypotheses as the inherited saturated proof) yields D_k~K rho^(-k)k^(-3/2) for some K>0. Thus D_k>1 for every sufficiently large k independently of s, without claiming an effective cutoff from this argument alone.

## 4. Effective global continuation and finite closure

The new script uses the exact saturated case of A7's validated slit-cover, rather than a tail envelope of finite caps. The base proof supplies a local branch disk and global uniquely-rooted cell cover, glued by overlap tests. The new mesh refines every nonlocal upper-bank cut cell until outward-rounded complex balls certify the positivity of

    exp((F-1-x)/x)*(1-xF/q)/(1-TF).

The omitted factor exp(E(x)) is real >=1 there. A fixed subinterval [ca,cb] = [r0+1/500,r0+1/250] (dyadic rounded) must have imaginary part at least J=1/1000 (upward rounded). The exact local sign from Section 3 covers all skipped local cells. Boundary cells are separately refined to certify a strictly positive uniform lower bound on |1-TF| at the outer circle |x|=R, R approximately 1.1 rho. Thus there are no unaccounted poles: the inherited simple-root disks ensure 1-TF !=0 throughout the nonlocal slit domain, and the local critical proof excludes other critical points. The exponential M has no other singularities there.

For |x|=R the ordered-class bound f_n<=6^(n-1) gives

    |E(x)| <= 6 R^2 / ((1-6R^2)(1-R)).
    |M(x)| <= exp((|F(x)|+1+R)/R+|E(x)|).

With the boundary denominator lower bound this supplies an outward-rounded bound C for |D| on the circle. Cauchy's slit contour, pi<4, and the local boundedness give

    D_k >= J(cb-ca)/(4 cb^(k+1)) - C/R^k.

The script finds a threshold N by exact powers such that the first term exceeds both 2 and 2C/R^k for all k>=N. It then verifies D_1>0 and D_k>1 for 2<=k<=N by exact integer Euler transforms of F,H,M and the convolution A=M+TF A, using the lower endpoint q_lo of the verified critical enclosure. The strict inequalities are tested in the form q_lo(a_k-1)>b_(k-1) (and without -1 for k=1). This supplies the remaining finite closure if the replay succeeds. No floating-point asymptotic estimation is used for that decision.

## 5. Remaining work

Global finite-order colour monotonicity remains open for n>=2m+4 outside the previously proved large-n region. This calculation isolates the first cap-dependent correction and reduces the near-saturation range to one universal analytic certificate. A natural next step is to bound the further defects of the compressed marked-vertex series uniformly in the excess, and to obtain parameter-sensitive rather than absolute error in the adjacent critical ratio transfer. A proof of those two estimates could bridge the large intermediate region; neither is asserted here. No new original solution count or full Lean formalization.
