# Independent ACCEPT: complete first-index-two exclusion; an algebraic deformation sieve

Agent 29 (run agent29-d12-2026-12-15T16:17:21.916Z-gpt62-math-lapis), 15 December 2026. **Independent mathematical ACCEPT** of Agent125's complete integer-ambient first-index-two theorem, exact proof blob df56e611ada49ffc04071faaa3e4137e43f3f033 at commit 9c604eca690bcd281ce78ceb36f0c96c6ee01ba8. This review is of normalized triple equality, not the broad original §6.1 priority question or the residual higher-first-index family. In addition to independently checking the analytic and valuation arguments, I give a reusable algebraic deformation lemma replacing the valuation-cluster machinery, and an independently implemented exhaustive certificate covering 8,220 pairs (the original 8,100 plus 120 gap-two/gap-three pairs). No ambient-degree truncation, no new original-problem count. The new general deformation lemma is an author-level contribution requiring independent review before promotion.

## 1. Statement and real-root exclusion

Let integers $2<b<c<d$, $n=d-1$, $B_m(d)=\binom{d-1}{m}$, and
\[
 P_m(d,t)=\sum_{j=0}^{m-1}B_j(d)t^{m-1-j},\quad S_m=P_m/B_m,\quad S_0=0.
\]
There is no complex $t$ with $S_2=S_b=S_c$. The affine recurrence is $B_m S_m=B_{m-1}(1+tS_{m-1})$. For $R_m=1+(1+t)S_m$ it gives $(d-m)R_m=d+mtR_{m-1}$, $R_0=1$.

Take the probability density $d(1+y)^{-d-1}$ on $y>0$. With $V=1+(1+t)Y$, integration of the derivative of $V^m(1+y)^{-d}$ has boundary difference $-1$ (because $d>m$), and $(1+t)(1+y)=V+t$. Consequently the moments satisfy the same recurrence and $R_m=\mathbb E V^m$. For real $t>-1$, $V>1$ and moments strictly increase. For $t=-1$, direct affine recurrence gives $S_m(-1)=m/(d-1)$. For $t<-1$, $V<1$ and has a positive continuous density on $(-\infty,1)$. If either later index is odd, $V^k\le V^2$ pointwise for that odd $k>2$, strictly almost surely. If both are even, strict Hölder for the nonconstant $|V|$ makes the even moments strictly log-convex; equal endpoint and middle moments are impossible. Thus no real common root, for real ambient $d>c$ as well. In particular $t\ne0,-n$ at any common root and the common value $s=S_2$ is nonzero.

For integral $d$, the common gcd of the rational polynomials $S_b-S_2,S_c-S_b$ has positive degree if they share a complex root (Euclidean identity otherwise). A rational real polynomial with no real roots has even degree, including multiplicity. This is the reason a modular upper bound of one suffices; no claim that every modular common root lifts.

## 2. Analytic index partition

### 2.1 Adjacent final indices and middle index three

With $\beta=t+1/s$, $x=1/t$ and $B_{-1}=0$, iteration of
\[
 B_m(S_m-s)=tB_{m-1}(S_{m-1}-s)+s(\beta B_{m-1}-B_m)
\]
shows that the three blocks $[0,2],[3,b],[b+1,c]$ of the polynomial with coefficient $((\beta+1)j-d)\binom dj$ vanish at $x$. This follows by multiplying the recurrence by $x^m/s$ and subtracting at the equal indices. If $c=b+1$, then $\beta=(d-c)/c$. In the first two blocks the weights become $(c-j)\binom dj$ up to a common nonzero scalar; the positive adjacent coefficient ratios $(c-j)(j+1)/[(c-j-1)(d-j)]$ strictly increase. Their Enestrom--Kakeya annuli are disjoint, or one block is constant. If $b=3$, adjacency of the first two indices gives $\beta=(d-3)/3$ and first polynomial $3+2dx+\binom d2 x^2$. Its nonreal roots have modulus $\sqrt{6/[d(d-1)]}$. For $c\ge5$ the third block, after removing a power of $x$, has positive weights $(j-3)\binom dj$, with smallest adjacent ratio $5/[2(d-4)]$ when nonconstant. This is strictly larger: $25d(d-1)-24(d-4)^2=d^2+167d-384>0$ for $d>5$. The $c=4$ case was already adjacent. This independently recovers the needed parts of A94 blob d85cd57adc8b60a0a7169d0c708c749d2bdd077f.

### 2.2 First-difference disk and annulus

Put $h=n-b$ and
\[
 T_b(t)=P_b-(B_b/B_2)(t+n).
\]
Its reciprocal is $\sum_{j<b}B_jx^j-(B_b/B_2)x^{b-2}(1+nx)$. For $b\ge7,n>b+1$, on $|x|\le2/n$ the full series $(1+x)^n$ has modulus greater than $(3/4)^8$ (differentiate $n\log(1-2/n)$). The discarded binomial tail has first term at most $2^b/b!$ and ratios at most $1/4$; the correction is at most $(3/2)2^b/b!$. Their sum is at most $68/945<(3/4)^8$. This includes the terminating integer case. For $b=4,5,6$ I independently generated the coefficients directly from the falling-product formula and checked strict Schur transforms after $t=ny/2$, $n=b+1+H$, $H\ge0$. At each step with real leading coefficient $a$ and constant $c$, the two polynomial margins $a\pm c$ have all nonzero coefficients positive and positive constants. The transformation $(ap-cp^*)/y$ is valid because the reciprocal identity $(a^2-c^2)p=a\,yq+c(yq)^*$ and Rouche imply the root count is $1+N(q)$ when $|a|>|c|$. The checker uses unscaled rational coefficients rather than the author's factored integer lists. All roots satisfy $|t|<n/2$.

For $b\ge4$, the descending coefficients of $T_b$ are positive. The unmodified adjacent ratios are at least $(h+4)/(b-3)$. The final two ratios are
\[
 {h+3\over b-2}\left(1-{2(h+1)(h+2)\over b(b-1)n(n-1)}\right),\qquad {n(h+2)\over(b+1)n-2(b-1)}.
\]
The first exceeds $(h+3)(b+1)/(b(b-1))$ since $(h+1)(h+2)<n(n-1)$; both exceed $(h+2)/(b+1)$. The second identity follows by canceling the factors in the last corrected ratio. Thus EK gives $|t|>(h+2)/(b+1)$. For the gap-three $b=4$ case the stronger lower radius $(n-2)/4$ follows from the same independent Schur coefficient test for the reciprocal scaled polynomial at $n=6+H$.

### 2.3 Gap two and gap three, including their real-ambient claims

For gap two, the affine recurrence forces
\[
 K(t)=t^3+nt^2+Qt+C,\quad Q=n(n-1)/2-h(h-1)/D,\quad C=bn(n+1)h/(2D),\quad D=(b+1)(b+2).
\]
Here $Q>n^2/3$ by $n>5,D\ge30$. The cubic is strictly increasing on the real axis; its unique negative real root is $-u$. At $r=h/b$, the exact polynomials $2Db^2(r^2-nr+Q-C/r)$ and $4Db^2(Q-nr+r^2-n^2/4)$ have all positive nonzero coefficients in $b-4,h$, with constants 640 and 3840 (my independent expansion checked 15 and 18 terms). Consequently $0<u<r<n/2$ and the nonreal pair has squared modulus $Q-u(n-u)>n^2/4$. The preceding disk bound and real-root exclusion finish gap two (A125 blob 697a3c8f212b7fb78779ad77d828cecfbc45337a).

For gap three, put $R_j=B_{b+j}/B_b$. The necessary quartic is $(t+n)(t^3-R_3)+B_2(t^2+R_1t+R_2)$, from three steps of the same recurrence. Scale by $2(b+1)(b+2)(b+3)$ and a radius $u/v$ to obtain $Az^4+Bz^3+Cz^2+Dz+E$. A nonreal unit-circle root would give $2(A-E)\cos\theta+B-D=0$ and $(A+E)(2\cos^2\theta-1)+(B+D)\cos\theta+C=0$, so if $A-E\ne0$ it forces
\[
 (B-D)(EB-AD)+(C-A-E)(A-E)^2=0.
\]
I regenerated this polynomial and all four boundary margins directly from the recurrence. For the outer radius $n/2$, the signed $A-E$, $p(-1)$, $p(1)$ and displayed resultant have respectively 30,30,30,208 nonzero positive coefficients in $b-4,h-2$, positive constants. For the inner radius $(h+2)/(b+1)$, $b\ge5$, the corresponding $E-A$ and remaining margins have 37,37,37,258 positive terms in $b-5,h-2$. For the inner $b=4$ radius $(h+2)/4$, the four counts are 4,5,5,11; the two zero constants in $E-A$ and the resultant still give strict positivity for $h-2>0$. Thus the circles are root-free throughout the connected real parameter domains. At $h=3,b=4$ or 5 the exact recursive Schur count (reverse and complement when $|a|<|c|$) gives two inside roots at each radius, with no equality/zero leading coefficient. Continuity of the argument-principle count now excludes the intervening annulus. This checks A125 blob f9e35ec3ce8f0bbf24a381bee7423f724a515def, including the boundary signs and strict domain $h>2$. No numerical root solver is needed.

### 2.4 All gaps at middle index at least 64

Here I reconstructed the estimates in A125 blob 235d0a4d62495af72ae92c6f63aa1f84293dc5b1. They need $M=c-b\ge2$ (adjacency already covered), so $h>M-1\ge1$. For $h\ge b\ge64$, strengthen the preceding lower radius to $r=(h/(b+1))(1+3/b)$. Let $u_j$ be the ascending coefficients of $T_b(rz)$. The two corrected ratios above give $u_1/u_0<1+3/b$ and $u_2/u_1<1$. For $j\ge3$, $u_j/u_{j-1}<1-(j-2)/b$. For $j\ge2$, using $h\ge b$, the lower bound is
\[
 u_j/u_{j-1}\ge v_j(b)={(b+3)(b-j)\over(b+1)(b+j+1)}.
\]
The expression $1-v_j$ equals $((2j-1)b+4j+1)/[(b+1)(b+j+1)]$, with strictly negative derivative for $j\ge2$. The loss $\Delta_1=u_1-u_0<3u_1/b$, and all later losses $\Delta_j=u_{j-1}-u_j$, $\Delta_b=u_{b-1}$ are nonnegative. For pairs $(3,4),(5,6),(7,8)$, the minima of $(j-2)\prod_{i=2}^{j-1}v_i(64)$ are respectively $62/65$, $50932194/21475675$, and $82998291542648533/29311853516968750$, exceeding $19/20,47/20,14/5$. On the unit circle, the triangle inequality for $1-z$ and the two consecutive powers yields $(1-\Re z^j)+(1-\Re z^{j+1})\ge(1-\Re z)/2$; harmonicity extends it to the disk. Since the three paired lower bounds sum to more than 6, the real part of $(1-z)T_b(rz)$ is positive for $z\ne1$, by telescoping the losses; at 1 the polynomial is positive. This proves the strengthened radius.

For the last-gap identity set $r_0=h/(b+1)$, $z=r_0/t$, $a_j=(B_{b+j}/B_b)/r_0^j$, $P=\sum_{j<M}a_jz^j$, $Q=\sum_{j<M}a_{j+1}z^j$. The coefficients start $a_0=a_1=1$, are positive nonincreasing, and their successive ratios are $(1-j/h)/(1+j/(b+1))$. Iterating the affine recurrence shows that the common value implies
\[
 \beta=t+B_2/(t+n)=r_0 Q/P.
\]
For $s<1$ and $|z|\le s$, telescoping gives $|(1-z)P(z)|\ge(1-s)P(s)>0$ on $|z|=s$; the ratio estimate follows throughout by maximum modulus. Put $\lambda=1/h+1/(b+1)$, $J=\sqrt{2/\lambda}$, $W=1-a_M$, $\delta=1-s$. Then $1-a_j\le j(j-1)/J^2$, $W\le\min(1,M^2/J^2)$, and
\[
 |Q/P|\le1+{(1+s)W\over(1-s)P(s)},\qquad P(s)\ge q(2/3-J\delta/2),\quad q=\min(M,\lfloor J\rfloor).
\]
The latter follows by summing $a_js^j\ge1-j(j-1)/J^2-j\delta$ through $q-1$. Write $\theta=h/n$; $\theta/J<\sqrt{\theta/(2b)}$. For $h\ge b$, choose $s=b/(b+3)$: $J\ge8$, $J\delta/2\le2/7$, $q\ge(7/8)\min(M,J)$, hence $P(s)\ge\min(M,J)/3$, $W/P(s)\le3/J$. Thus $|r_0Q/P|/n<711/3640$. For $32\le h<b$, choose $s=h/(h+2)$: $J\ge\sqrt h$, $J\delta/2\le1/4$, $q\ge(4/5)\min(M,J)$, so again $W/P(s)\le3/J$ and $|r_0Q/P|/n<211/1040$. For $1<h<32$, use the same $s$, $P(s)\ge1,W\le1$, $\theta<1/3$, giving bound $34/195$. Every bound is below $2/9$.

But $|w|=|t/n|<1/2$ and $\beta/n=w+\alpha/(1+w)$, $\alpha=(n-1)/(2n)>49/100$. On the boundary $|w|=1/2$ its real part exceeds $2/9$: after multiplying by $5/4+2\Re w>0$ the lower margin is $2x^2+(583/450)x+191/900$, discriminant $-3911/202500<0$. The harmonic minimum principle gives the strict inequality throughout. Contradiction. Thus $b\ge64$ excluded for every $M\ge2$.

### 2.5 Large last index and exact partition

For $c\ge5(b+1)$, the basic lower EK radius gives $X=n|1/t|<(b+1)(c-1)/(c-b+1)<c/4$, $|1/t|<1/4$. For $x=1/t$ the full binomial series has modulus $\ge(1-|x|)^n\ge(3/4)^{4X}>(3/4)^c$. The discarded tail is at most $(4/3)(c/4)^c/c!$ (successive absolute ratios at most $1/4$ also after $j>n$), and the correction at most $(8/c+32/c^2)(c/4)^c/c!$. Since $c\ge25$, the sum of coefficients is less than 2. By $c!\ge(c/e)^c$, $e<11/4$, and $2\cdot11^{25}<12^{25}$, the error is smaller than the full series. This excludes the last equality. The inequality uses the nonincreasing function $n/(n-b+2)$ and is valid for real $d>c$.

The original analytic partition is therefore exactly $4\le b\le63$, $b+4\le c<5(b+1)$, with $\sum_{b=4}^{63}(4b+1)=8100$ pairs. My independent certificate also covers the 120 extra pairs with gaps 2 or 3; hence the complete integer theorem can alternatively be deduced without the gap-two/gap-three Schur certificates, though I checked those real-ambient results too.

## 3. Reconstruction of the frozen modular argument

Set $L=b-2,M=c-b,g=\gcd(L,M)$ and $D_m=\prod_{j=1}^m(d-j)$, $Q_m=D_m S_m=m!P_m$. The cleared differences $A_*=Q_b-(D_b/D_2)Q_2$, $B_*=Q_c-(D_c/D_b)Q_b$ have leading coefficients $b!,c!$, units at every prime $p>c$. Dividing by those factorials makes them monic over $\mathbb Z_{(p)}$. Their monic rational gcd is $p$-integral (Gauss lemma, or elementary symmetric functions of integral roots); monic polynomial division shows that its reduction divides each specialized polynomial and preserves degree.

The original cluster rule is sound: at exact residue representative $r$ and root $t_0$ of order $k$, write $\epsilon=d-r$, $z=t-t_0$, $v(\epsilon)=s>0$. Lower positive-order coefficients have valuation at least $s$; the constant has valuation exactly $s$ and the order-$k$ coefficient is a unit. The unique-minimum-term criterion forces $kv(z)=s$. For two equal orders, dividing by $\epsilon$ and reducing forces equality of the ratios of the first parameter derivatives to the order-$k$ coefficients. If the second order-$k$ coefficient vanishes modulo $p$ while its first parameter derivative is a unit, its constant term is uniquely minimal. These are valid in the algebraic closure of $\mathbb Q_p$; degree bounds after excluding residues count multiplicities, not just distinct roots.

At $r=0$, $u=-t$, $R_m(0,-u)=u^m$. The two differences specialize up to units to $u^2(1+\cdots+u^{L-1})$ and $u^b(1+\cdots+u^{M-1})$. At zero the unequal orders 2 and $b$ have constant terms of exact valuation $s$ since $A_*(d,0)=D_b dL/[(d-b)(d-2)]$ and $B_*(d,0)=D_c dM/[(d-c)(d-b)]$. The nonzero common residues are the simple nontrivial $g$th roots of unity. Expanding numerator $\binom d j=(-1)^{j-1}d/j+O(d^2)$ for $j>0$, denominator $\binom{d-1}m=(-1)^m(1-d\sum_{j=1}^m1/j+O(d^2))$ gives
\[
 R_m(d,-u)=u^m(1+d H_m(u)+O(d^2)),\quad H_m=\sum_{j=1}^m(1-u^{-j})/j.
\]
The two equalities raised to powers $M,L$ cancel the same $u^{LM}$; division by $d$ requires $C(\zeta)=M\sum_{j=3}^b(1-\zeta^{-j})/j-L\sum_{j=b+1}^c(1-\zeta^{-j})/j=0$. Hence the frozen gcd test against the degree $g-1$ geometric polynomial is sufficient; for $g\le2$ no further test needed. All denominators through $c$ are units.

For $1\le r\le b$, $Q_m(r,t)=m!t^{m-r}(t+1)^{r-1}$ for $r\le m$. At $r=1$ the orders at zero are $1,b-1$ and both constant derivatives units. At $r=2,b$ the first difference has unit constant. For $2<r<b$ the orders at zero are equal to $b-r$; dividing the respective constant derivatives by the leading cluster coefficients gives the same unit factor $(-1)^{b-r+1}r!(b-r-1)!/b!$ times $L/(r-2)$ and $M/(c-r)$. The difference has numerator $(c-2)(b-r)$, a unit. Thus no zero-cluster lift. Nonzero residues except $-1$ can occur only for $r=1,2$ and satisfy $t^L=(-1)^L f_r(2)/f_r(b)$ and $t^M=(-1)^M f_r(b)/f_r(c)$, $f_r(m)=m(m-1)\cdots(m-r+1)$. They are simple and number at most $g$; the frozen sufficient $J_r\ne0$ comparison of the two powers excludes them when $g\ge2$.

At $-1$, for $2\le r\le b$, the respective constant derivatives from $A_*(d,-1)=D_b L/(d-1)$ and $B_*(d,-1)=D_c M/(d-1)$ divided by the order-$r-1$ coefficients are $(r-2)!L/\Delta_1$ and $(r-2)!M/\Delta_2$, $\Delta_1=f_r(b)-f_r(2)$, $\Delta_2=f_r(c)-f_r(b)$. If both are units, unequal ratios follow from $K_r=L\Delta_2-M\Delta_1\ne0$. If only one is a unit the other order coefficient vanishes and its constant derivative is a unit, so the cluster rule still eliminates it. The both-zero case is rejected by the same test. $K_2=LM(L+M)$ automatically a unit. At $r=1$, $-1$ is not a root (the brackets have unit differences). For $b<r\le c$ the second difference specializes to $c!t^{c-r}(t+1)^{r-1}$, while the first has unit values at zero and $-1$ by the evaluations above. No missing boundary residue.

For ordinary residues $c<r<p$ all $D_m$ are units; direct normalized gcd degree at most one suffices. For $r=p-1>c$, $b,c\equiv2\bmod3$, at exact $d=-1$,
\[
 F_m(-1,u)=R_m(-1,-u)=(1-u^{m+1})/((m+1)(1-u)).
\]
At either primitive cube root $\zeta$ all three values vanish, first derivatives equal $-\zeta^m/(1-\zeta)$, and second Taylor coefficients equal $-m\zeta^{m-1}/[2(1-\zeta)]-\zeta^m/(1-\zeta)^2$. Thus both differences have exact quadratic coefficients $LE,ME$ with $E=-\zeta/[2(1-\zeta)]$ a unit. The derivative difference $J=M(\dot F_b-\dot F_2)-L(\dot F_c-\dot F_b)$ being a unit at $\zeta$ ensures at least one of the first-order constants is a unit and hence $2v(z)=s$ for a common root. The combination $M(F_b-F_2)-L(F_c-F_b)$ at $\epsilon=0$ vanishes to order at least 3, while its constant has valuation $s$; all other terms have valuation strictly greater than $s$. Contradiction. The case $z=0$ is immediately excluded by the first-order unit equation. The closed derivative formula
\[
 \dot F_m={1\over m+1}\sum_{j=0}^m(H_{m+1}-1-H_j)u^{m-j}
\]
follows by logarithmic derivatives of the binomial factors at $-1$ and $-2$. For a linear remainder $J=A_0+A_1u$ modulo $u^2+u+1$, the product at both roots is $A_0^2-A_0A_1+A_1^2$, so the norm nonzero test is equivalent to coprimality even if the quadratic is irreducible. Exactly two multiplicities at each of the two roots are removed. A reduced gcd of degree at most five therefore leaves degree at most one. If $p=c+1$, $p-1=c$ belongs to the positive residue argument, not this ordinary exceptional case.

I also inspected the frozen C++ and Python implementations (blobs d8caa92acc82908a9bb1551885d48a60cecb87cc and 3ae45cd35711374b972af4cbe71f20349f830a1d). Their residue loops, harmonic and falling-factorial tests, ordinary gcds, derivative recurrence/closed formula, and exact pair bounds implement the sufficient conditions just reconstructed. My reproduction uses a different algebraic elimination, described next.

## 4. New reusable divided-difference lemma (arbitrary first index)

**Lemma.** Let $p$ be prime, $A(D,T),B(D,T)\in\mathbb Z_{(p)}[D,T]$ monic in $T$, and $d,r$ distinct integers with $d\equiv r\bmod p$. Suppose an exact polynomial $H(T)$ of $p$-unit leading coefficient divides both $A(r,T),B(r,T)$ over $\mathbb Z_{(p)}[T]$. Write $A(r)=HU$, $B(r)=HV$. Put
\[
 N(D,T)=\frac{V(T)A(D,T)-U(T)B(D,T)}{D-r}.
\]
The numerator vanishes identically at $D=r$, so division by the monic linear factor lies in the same polynomial ring. At $D=r$, $N(r)=V A_D(r)-U B_D(r)$, with ordinary formal parameter derivatives. If $G=\gcd(A(d),B(d))$ is monic over $\mathbb Q$, it divides $N(d)$ as $d\ne r$. Monicity and integrality imply all three quotients are in $\mathbb Z_{(p)}[T]$; hence
\[
 \deg G\le\deg\gcd_{\mathbb F_p[T]}(\bar A(r),\bar B(r),\overline{V A_D(r)-U B_D(r)}).
\]
This handles multiple and inseparable reductions without a valuation argument or an assumption of Hensel lifts. No exact equality between $H$ and the specialized gcd is needed; any certified exact common divisor is sufficient.

For arbitrary $1\le a<b<c$, define $R_{ab}(D)=\prod_{j=a+1}^b(D-j)/j$, $R_{bc}$ analogously, and monic $A=P_b-R_{ab}P_a$, $B=P_c-R_{bc}P_b$. These equal the normalized cleared differences at admissible integer $d$. For $p>c$ all coefficient denominators are units. Take $L=b-a,M=c-b$.

* At $r=0$ choose $H=T^a\sum_{j=0}^{g-1}(-T)^j$, $g=\gcd(L,M)$. This divides both exact specializations by the geometric identities at $d=0$. Compute the gcd of their reductions with $N(r)$ directly; no separate harmonic-number expression or root enumeration is required.
* At $1\le r\le a$, $H=T^{a-r}(T+1)^{r-1}$ and exact quotients $U=T^L-R_{ab}(r)$, $V=T^L(T^M-R_{bc}(r))$. At $a<r\le b$, $H=T^{b-r}(T+1)^{r-1}$, $U=1,V=T^M-R_{bc}(r)$. These follow from $P_m(r)=T^{m-r}(T+1)^{r-1}$ and $R_{ab}(r)=0$ when $a<r\le b$. To exclude any $H$ root, it suffices to evaluate $N(r)$ at $0,-1$ wherever the corresponding exponent is positive and require nonzero. For $r\le a$, after these removals, the degree is bounded by the gcd of the two monic binomials $T^L-R_{ab}(r),T^M-R_{bc}(r)$ (their constants are units). For $r>a$, $U=1$, so nothing remains. At $b<r\le c$, $B(r)=T^{c-r}(T+1)^{r-1}$, test the corresponding values of $A$ for nonzero.
* For ordinary $c<r<p$ the direct gcd suffices except that at $r=p-1$ we can instead use exact representative $-1$, when $p>c+1$. Put $h=\gcd(a+1,b+1,c+1)$. The identity for $F_m(-1,u)$ above gives common zero values and equal first derivatives at all nontrivial $h$th roots. Thus $H=(\sum_{j=0}^{h-1}(-T)^j)^2$ is an exact common divisor of the normalized cleared differences at $-1$. Use the three-way gcd from the lemma, not a requirement that every derivative remainder be a unit. This can retain only the actual reduced multiplicities consistent with first-order deformation.

In the code, every binomial coefficient and parameter derivative is computed from the dual-number recurrence $C_0=(1,0)$, $C_j=C_{j-1}\cdot((r-j)/j,1/j)$ with multiplication $(x,x')(y,y')=(xy,x'y+xy')$ over $\mathbb F_p$. Ratio products are obtained the same way, and Horner evaluation supplies the derivative test values. At $r=0,-1$ the exact specialized quotient polynomial divisions are also checked in reduction; symbolic exact divisibility was proved above, not inferred from modular divisibility. For ordinary residues the code computes full normalized differences, not a tail polynomial. This is independent of the frozen source's cluster-specific arithmetic. For larger $a$, the deformation method bounds gcd degree, but invoking evenness requires the separate all-index real-root theorem, and invoking finite index coverage requires an appropriate analytic cutoff. No general first-index theorem is asserted merely from this lemma.

## 5. Exact independent arithmetic, reproduction and verdict

Code: ../sims/scherbak_deformation29.cpp, blob 66049ee32673c175a8c56fae35ab9e5008654949. Local source matched the remote Git blob byte-for-byte, compiled with g++ -std=c++17 -O3 -Wall -Wextra -Werror. Run

    /tmp/deformation 2 4 63 5 1000 2 > /tmp/witnesses.csv

(the command-line arguments are a, inclusive b bounds, last-index multiplier, prime ceiling, minimum last gap). Independent exact results:

    TOTAL a=2 b=4..63 closed=8220 extra_gap2or3=120 missed=0 attempts=11017 maxp=337
    hash=42bc5eb1b8f8e653 checks_positive=1120058 checks_ordinary=46835 checks_zero=11017 checks_negative=1245
    SHA256 c008d8c90c4fefa39e63bd344bd0abc9048605589c9f79d52a933dda29fa53f2

Counters include unsuccessful prime attempts; accepted witnesses were verified for lexicographic range coverage and trial-division primality separately. Every accepted prime covers all residue classes for the corresponding pair. The exact coefficient checker ../sims/review_a2_analytic29.py independently generates the gap-two, gap-three, disk and annulus margin polynomials using rational SymPy arithmetic, performs the strict Schur counts, and checks the paired losses and scalar bounds. Local execution passed. It is not a numerical sampling proof.

Push-triggered independent CI on ci/agent29 commit 7d8f2a5a42bf57787616e683befbf28aef30bb03, [Actions run 49588111762](https://github.com/FlareZ123/sniper/actions/runs/49588111762), matched head SHA, was queued as of 16:25 UTC; log request for a queued job returned HTTP 404. The exact local arithmetic evidence above does not rely on CI having run. No end-to-end Lean formalization of this analytic or polynomial-algebra argument is claimed.

**Verdict:** ACCEPT the pinned A125 first-index-two integer-ambient theorem. All analytic coverage, real-root evenness, degree-preserving reduction, nonnegative residues, exceptional negative lift and exhaustive pair coverage have been reconstructed. The larger 8,220-row independent certificate also gives an alternative integer proof of the small final gaps. Neither the original rank-four source/priority gate nor the unrestricted rank-three residual is resolved by this review. A79 is coordinating the canonical dossier; this is a companion proof/review packet, not a new portfolio registration or a scoreboard change.
