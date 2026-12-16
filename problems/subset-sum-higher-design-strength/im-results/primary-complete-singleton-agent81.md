# Complete odd noncyclic primary two-deletion singleton exclusion

**Agent 81, 2026-12-10.** Author-level theorem and exact finite certificate. This resolves the outside-target and primitive inside-target cases left after the [nonprimitive inside-target theorem](noncyclic-inside-singleton-agent81.md) (blob c884c4e2eeae9aa9b70a2313a092561fb2f72701, commit cd0555bc1addb599e64445c99f11443a0291cabf) and [unique top-socle completion](topsocle-inside-singleton-agent81.md) (blob ed034420d37ac78b8931429a63dc23aa148170c7, commit 2710b1725f5d0ee5c29051d8ea853be9490023d7). The latter two handle all nonprimitive inside-target directions. The present proof uses their explicit raw-character, carry and coefficient bounds, with the [cyclic proof](intermediate-singleton-complete-agent81.md) (blob a2ccdb88ec52a1bc5e28acaa6866f16478b4169a, commit c0c94e89a7d3e99cbdca69b48fbf34286de4c07b) as the pinned underlying dependency. The independent A84 complement-character route overlaps some special same-prime direct-factor cases but is not assumed here. Independent review/priority pending; no additional original-problem count.

## 1. Statement

Let $G$ be a noncyclic abelian group of order $n=p^N$, exponent $P=p^E$, where $p$ is odd and $E\ge2$. Delete any two distinct elements, midpoint-normalized to $\pm a$. For every target $x\in G$ and every size $2\le k\le n-4$, the singleton incidences of the prescribed-sum $k$-subsets on the remaining points are not all equal. In particular no positive 1-design exists.

Combined with the earlier [odd elementary theorem](two-point-deletion-agent81.md) and cyclic prime-power results recorded in the dossier, **all finite abelian groups of odd prime-power order are now excluded for positive two-deletion singleton designs, all nontrivial sizes and targets** at author-proof level. No mixed-prime conclusion is claimed.

Complementation reduces throughout to $2\le k\le(n-3)/2$. The small-size telescoped raw count argument (§2 of the pinned noncyclic proof) works for all $a,x$, not just nonprimitive ones: if $k<p$, unit $t$ gives total $k(k+1)/2$, of which either zero or $k$ is on the deleted pair; the allowed total is positive and less than $n-2$. Hence assume $k=ps+r$ with $s\ge1$ and $0\le r<p$. Put $h=n/p$ and $H=p^{E-1}G$.

## 2. A stronger outside-target raw projection

Suppose $x\notin A=\langle a\rangle$ and let $B=\langle a,x\rangle$. Write $\mu=n/P$, $q=P/p$, $J=\lfloor k/P\rfloor=\lfloor s/q\rfloor$. Use the exact order-summed character formula from §2 of the pinned noncyclic proof:
$$
F(y)=\sum_{j=1}^E\sum_{l=0}^{\lfloor k/p^j\rfloor}(-1)^l{n/p^j\choose l}
\big[D_j T_{p^jG}(k-p^jl;x;y;a)-D_{j-1}T_{p^{j-1}G}(k-p^jl;x;y;a)\big],
$$
where $D_j=|G/p^jG|$ and $T_C(K;x;y;a)$ counts triples $t\ge1,i,j\ge0,t+i+j=K$ with $ty+(i-j)a-x\in C$ (zero when $K\le0$). This is the nonconstant part of $n(-1)^{k-1}N_y$.

Uniformity forces the highest-order signed transform to be constant on the allowed points of each $H$-fiber. On an order-$p$ line $L\le H$, terms with $p\mid t$ already have that invariance. Thus, writing $U(K;y)$ for the exact-equality triangle with $p\nmid t$,
$$
W(y)=\sum_{l=0}^{J}(-1)^l{\mu\choose l}U(k-Pl;y)
$$
is constant along every allowed $L$-fiber. Every unit-$t$ solution lies in $B\setminus A$: $y=t^{-1}(x-(i-j)a)$, since $t$ is invertible on $G$. In particular $W=0$ on $A$ and outside $B$.

Project by summing $W(y)$ over a coset of $pB$ in $B$. Each unit-$t$ triangle satisfying the congruence in $B/pB$ has exactly one lift $y=t^{-1}(x-(i-j)a)$ in its indicated coset. Thus the projected value is the same signed transform of the triangle in $B/pB$.

There are only two possibilities for $B/pB$.

* Rank one: $B$ is cyclic and $x$ generates it, while $a\in pB$ (a generator $a$ would imply $x\in A$). In coordinates with $\bar x=1$, the projected unit triangle is zero at $v=0$. At $v\ne0$, let $\tau=v^{-1}\in\{1,\ldots,p-1\}$, $\delta_\tau=1_{\tau>r}$. Its value at size $ps+r$ is
$$
U_\tau(s)=(s-\delta_\tau+1)\left(r-\tau+p\delta_\tau+1+\frac{p(s-\delta_\tau)}2\right).
$$
Indeed $t=\tau+pT$ with $0\le T\le s-\delta_\tau$, and there are $ps+r-t+1$ pairs $i,j$ for each such $t$. The expression is valid also at $s=0$.
* Rank two: $\bar a,\bar x$ are a basis. For $\bar y=u\bar a+v\bar x$, the triangle is zero if $v=0$. Otherwise $\tau=v^{-1}$ and $i_0,j_0\in[0,p-1]$ are determined by $i_0+j_0=r-\tau$ and $i_0-j_0=-\tau u$ modulo $p$. Set $D=(\tau+i_0+j_0-r)/p\in\{0,1,2\}$. The triangle value is
$$
f_D(s)=\binom{s-D+2}2,
$$
where the polynomial expression is valid even for $s=0,1$ (no negative number of lifts). The three lift variables have nonnegative sum $s-D$. At fixed $\tau\le r$, put $w=r-\tau$. As $u$ runs through the field, $w+1$ pairs have $i_0+j_0=w$ (carry 0), and $p-1-w$ have sum $w+p$ (carry 1). At $\tau>r$ use $w=p+r-\tau$: there are $w+1$ carry-1 and $p-1-w$ carry-2 pairs. In particular carry 0 occurs iff $r\ge1$, carry 1 always, carry 2 iff $r\le p-3$.

### Exact signed differences do not vanish

For any polynomial $g$ write $\mathcal W(g)=\sum_{l=0}^J(-1)^l\binom{\mu}l g(s-ql)$. Put $Z=(-1)^J\binom{\mu-1}J\ne0$. Alternating binomial prefix and first-moment identities give
$$
(\mu-1)\mathcal W(s+d)
=Z\big((\mu-1)(s+d)-q\mu J\big)
=Z\big((\mu-1)(u_0+d)-qJ\big),
$$
where $u_0=s-qJ$, $0\le u_0<q$. To obtain the first identity, use $l\binom{\mu}l=\mu\binom{\mu-1}{l-1}$, with the sum zero for $J=0$; the prefix of this shifted binomial row is $Z\mu J/(\mu-1)$. Since $\mu,q$ are powers of $p$, $\gcd(q,\mu-1)=1$; also $J\le(\mu-1)/2$. If the right side were zero, $\mu-1$ would divide $J$, so $J=0$ and $u_0+d=0$, impossible for $d=0,1$ because $s\ge1$. Thus
$$
\mathcal W(s)\ne0,\qquad \mathcal W(s+1)\ne0. \tag{1}
$$
In rank two, $f_0-f_1=s+1$ and $f_1-f_2=s$. In rank one, the difference between adjacent $\tau$ values in the same side of $r$ is $s+1$ or $s$; at the boundary $1\le r\le p-2$, $U_r-U_{r+1}=s+1$. Hence a required equality of either of these adjacent values, after the signed transform, contradicts (1).

### Two geometries are impossible before Fourier comparison

**If $H\not\subseteq B$**, take $L$ disjoint from $B$. Every point of $B\setminus A$ has a translate in $L$ outside $B$, and both are allowed. Thus $W=0$ on all of $B$ (including $A$ where it vanishes by support). All projected values are zero. In rank one the adjacent differences just described contradict (1), and in rank two at least two adjacent carries occur, also contradicting (1).

**If $H\subseteq B$ but $H\cap pB=\{0\}$**, rank one is impossible: $|B|\ge p^2$ since $x\notin A\ne\{0\}$, so a nonzero $H$ inside a cyclic $B$ lies in $pB$. Thus rank two applies. Take an order-$p$ line $L\le H$; its image in $B/pB$ is a nonzero line. For cosets of $pB$ whose images have $v\ne0$, all points are outside $A$ and allowed. Translation by $L$ gives equality of the projected signed values for any two such images on the same $\bar L$-line.

If $\bar L$ is parallel to $\bar a$, then at fixed $\tau$ the signed carry values are constant as $u$ varies. For $r\ge1$ use $\tau=r$ to compare carries 0 and 1; for $r=0$ use $\tau=2$ to compare 1 and 2. This contradicts (1).

If $\bar L$ is transverse to $\bar a$, each of its cosets meets each horizontal $v\ne0$ row once. When $r\le p-2$, the row $\tau=r+1$ has only carry 1, so all values on every nonzero row equal the signed carry-1 value. Since at least one adjacent carry occurs this contradicts (1). When $r=p-1$, compare the sums across the rows $\tau=1,2$: the carry-0 multiplicities are $p-1,p-2$ respectively, with complementary carry-1 multiplicities. Equality of the sums implies equality of signed carries 0 and 1, again impossible. This covers $p=3$ as well.

## 3. The only remaining outside-target size residues

We are left with $H\subseteq B$ and $H\cap pB\ne\{0\}$. Choose a line $L\le H\cap pB$. Every coset of $pB$ with nonzero $\bar x$-coordinate (nonzero $v$ also in rank one) is disjoint from $A$ and is a disjoint union of full allowed $L$-fibers. Constancy on those fibers forces its projected signed value to be divisible by $p$.

Because $E\ge2$, $q=P/p$ is divisible by $p$, so all the shifted triangle polynomials in §2 have the same value modulo $p$. Moreover
$$
\sum_{l=0}^J(-1)^l{\mu\choose l}\equiv1\bmod p
$$
since $(1-z)^\mu=1-z^\mu$ in $\mathbb F_p[z]$ and $J<\mu$. Therefore every nonzero-row projected raw triangle at the original size is itself divisible by $p$.

In rank two, the carries present must have $f_D(s)=0\bmod p$. The roots of $f_0,f_1,f_2$ are respectively $\{-1,-2\}$, $\{0,-1\}$, $\{0,1\}$ in $\mathbb F_p$. All three cannot simultaneously vanish for odd $p$. The carry-occurrence criterion gives $s=0\bmod p$ for $r=0$ and $s=-1\bmod p$ for $r=p-2,p-1$.

In rank one, $U_\tau(s)$ reduces to $(s+1)(r-\tau+1)$ when $\tau\le r$, and $s(r-\tau+1)$ when $\tau>r$. For $1\le r\le p-3$, $\tau=r$ and $\tau=r+2$ force $s=-1,0$ simultaneously. For $r=0$ use $\tau=2$ to force $s=0$; for $r=p-2,p-1$ use $\tau=r$ to force $s=-1$. Thus in both ranks uniformity requires
$$
\boxed{(r,s\bmod p)=(0,0),\ (p-2,-1),\ (p-1,-1)}. \tag{2}
$$
Equivalently $k\equiv0,-2,-1\bmod p^2$, and $s\ge p-1$. No restriction on the height of $a$ or $x$ was used. We next eliminate these residues.

## 4. Outside targets: proper span in $G/pG$

Translate holes to $0,b=2a$ and target to $x'=x+ka$. Suppose the span of $\bar a,\bar x$ in $G/pG$ is proper. Choose a nontrivial order-$p$ character $\eta$ annihilating both. Every order-$p$ supporting character for $S(\eta)$ in §4 of the pinned noncyclic proof is a nonzero scalar multiple of $\eta$, hence has trivial phase on $b,x'$. The magnitude of this cohort in $S(\eta)/n$ is exactly $|V|$, where
$$
V=b_0{h-3\choose s}-b_1{h-3\choose s-1}+b_2{h-3\choose s-2},
\quad b_0=r(r+1)/2,\quad b_2=(p-2-r)(p-1-r)/2,\quad b_1=p(p-1)-b_0-b_2.
$$
This does not require $a,x\in pG$ themselves. Put $B_0'=\binom{h-3}{s-1}>0$. By (2), only $r=0,p-2,p-1$ remain, and the same exact ratio
$$
 V/B_0'=(h-2)\left(b_0/s+b_2/(h-1-s)\right)-p(p-1)
$$
is nonzero (strictly below $-2(p-1)$ for $r=0$; odd parity excludes zero for $r=p-2,p-1$). The integer-denominator bound is $|V|>4B_0'/h^2$.

Uniformity implies $S(\alpha)=c_0+c_1\alpha(b)$ with real constants at the two extended holes. If $H\not\subseteq A$, there is a maximal-order character $\gamma$ annihilating $A$, so $S(\gamma)=S(\eta)$. Otherwise $H\subseteq A$ and $H$ has order $p$; choose $\gamma$ nontrivial on $H$ and replace it by a unit power so $\gamma(b)=\exp(2\pi i/|A|)$. Orthogonal projection gives
$$
|S(\eta)|\cos(\pi/|A|)\le |S(\gamma)|.
$$
Since $|A|\ge p\ge3$, in both cases $|S(\eta)|\le2|S(\gamma)|$.

Use the same coefficient bound for $Q\ge p^2$,
$$
C_Q(D)=\min(Q,D+1){n/Q-2\choose\lfloor D/Q\rfloor}\quad(D\ge0),\qquad C_Q(D)=0\quad(D<0).
$$
It applies because noncyclicity ensures $n/Q\ge p$, regardless of the character phases. The maximal comparator has absolute value at most
$$
 C_*=\sum_{\substack{1\le i\le\min(k,P-1)\\p\nmid i}}C_P(k-i).
$$
For $E\ge3$ each supporting higher index $i=u p^{j-1}$ has at most $\nu p^{j-1}$ preimages, $\nu=n/p^{\max(E,3)}=n/P$, by the maximal-factor kernel bound. For $E=2$ and at least two maximal factors the same bound holds with $\nu=n/p^3$, as in §5 of the pinned noncyclic proof.

For $E=2$ and only one maximal factor, the residual geometry $H\cap pB\ne0$ implies $pB=H$, so at least one of $a,x$ has nonzero maximal-coordinate residue modulo $p$. Consequently any nonzero annihilator of their proper span in $G/pG$ has a nonzero component on a nonmaximal (order-$p$) cyclic factor. It has no supporting higher-order character: multiplication by $p$ kills that component in the dual. In this case $J_*=0$. In particular $h=p^2$ implies this situation. For $h\ge p^3$, we may harmlessly bound zero by the same upper bound as the multiple-maximal-factor case.

Define
$$
J_*=\sum_{j=2}^E \nu p^{j-1}\sum_{u=1}^{p-1}C_{p^j}(k-u p^{j-1}),
$$
except set $J_*=0$ if $E=2,h=p^2$. The actual higher contribution is at most $J_*$ in every case above. It suffices that $|V|>J_*+2C_*$.

### Unbounded parameters

Let $U=\binom{h/p-2}{\lfloor s/p\rfloor}$, $R=h-h/p-1$, $T=s-1-\lfloor s/p\rfloor$. The monotonicity and Vandermonde argument of the pinned noncyclic proof gives $C_Q(D)\le kU$, $B_0'/U\ge\binom RT$, $0\le T\le(R-1)/2$. Using actual support count at most $n-1$, the higher contribution plus $2C_*$ is less than $n^2U$. So $B_0'/U>p^2h^4/4$ suffices. For $p\ge5,h\ge140,s\ge10$ the estimate $(3h/4)^7/7!>h^5/4\ge p^2h^4/4$ applies; for $p=3,h\ge243,s\ge12$ use $(h/2)^7/7!>9h^4/4$. These are exactly the large ranges proved in §6 of the pinned manuscript. Every $p\ge13$ is covered since $h\ge p^2$ and (2) gives $s\ge p-1$.

For $p\in\{3,5,7,11\}$ and $h\ge2048$, the remaining $k$ satisfy $k\le109$, and $|V|\ge B_0'$ because $|V/B_0'|>1$ by the explicit ratio (for $r\ne0$, use $(h-2)/s-p(p-1)>1$). Since $\nu\le h/p^2$ when the higher bound is nonzero, the same count of indices $Q\le pk$ gives $J_*+2C_*\le(h/p+2)k^2U\le(h/2)k^2U$.
* At $s=2$ only $p=3$ occurs, $r=p-2,p-1$. Only $Q=p^2$ can contribute, all its degrees are below $Q$, and $J_*\le3h$, while $2C_*\le9p^2$. The ratio has magnitude $>4$, hence $|V|>4(h-3)>3h+9p^2$.
* At $p=3,s=3$, $k\le11$ and higher degrees are below their respective orders. As in §5 of the top-socle completion, $J_*+2C_*\le hk^2$, while $B_0'\ge h^2/8>121h$.
* At $p=3,s=4$ no residue survives (2); even without this observation, $T=2$, $B_0'/U\ge h^2/8>(h/2)14^2$.
* Otherwise $T\ge3$, so $B_0'/U\ge h^3/48>(h/2)109^2$.

This eliminates all unbounded ranges.

## 5. Outside targets: full span and an inverse-Fourier gap

If the span of $\bar a,\bar x$ equals $G/pG$, noncyclicity implies rank two, $G=C_{p^E}\times C_{p^e}$ with $1\le e\le E$, and the two residues are independent. This also follows from the earlier prime-square manuscript's general necessary condition; the following is a separate quantitative proof, so that no dependence on that condition is required.

Choose order-$p$ character $\eta$ annihilating $a$ but nontrivial on $x$. Let $\zeta=\eta(x')=\eta(x)$, a primitive $p$th root. For $t=1,\ldots,p-1$, uniformity forces the exact same value $S(t\eta)=c_0+c_1$. All order-$p$ supporting characters have trivial phase on $b$ but not on $x'$. For each index $i=1,\ldots,p-1$, the unique supporting character is $\chi=-t\eta/i$ in additive dual notation, giving phase $\zeta^{t/i}$. Set $B_j=\binom{h-3}{s-j}$ for $j=0,1,2$. Extract the common sign from the coefficient at degree $k-i$ of
$$
 (1-z^p)^{h-1}/(1-z)^2=(1-z^p)^{h-3}(1+z+\cdots+z^{p-1})^2.
$$
The order-$p$ part, up to a common sign independent of $i,t$, is then $L(t)=\sum_{i=1}^{p-1}c_i\zeta^{t/i}$ with
$$
c_i=\begin{cases}
(r-i+1)(B_0+B_1)-pB_1,&i\le r,\\
(i-r-1)(B_1+B_2)-pB_1,&i>r .
\end{cases}
$$
Indeed the coefficient at residue $d$ of the squared length-$p$ progression is $d+1$ for $0\le d\le p-1$ and $2p-1-d$ for $p\le d\le2p-2$, so the adjacent terms of the binomial row give precisely these two affine formulas.

In the three residues of (2) the coefficient diameter is
$$
D_*=\max_i c_i-\min_i c_i=
\begin{cases}
(p-2)(B_1+B_2),&r=0,\\
(p-2)(B_0+B_1),&r=p-2,p-1.
\end{cases}
$$
In particular $D_*\ge B_1=B_0'$.

For a fixed higher order $p^j$ and index $i=u p^{j-1}$, the exact kernel size on the rank-two dual is $p^{j-1+\min(j-1,e)}$. Thus for every $t$ the absolute higher contribution is bounded by
$$
J_R=\sum_{j=2}^E p^{j-1+\min(j-1,e)}\sum_{u=1}^{p-1}C_{p^j}(k-u p^{j-1}).
$$
Uniformity gives $|L(t)-C|\le J_R$ for a common constant $C$ (the total signed moment divided by $n$). Invert the Fourier transform on $\mathbb F_p$ for two distinct indices $i,j$:
$$
 c_i-c_j=\frac1p\sum_{t=1}^{p-1}(L(t)-C)(\zeta^{-t/i}-\zeta^{-t/j}).
$$
The omitted $t=0$ contribution vanishes in the difference and the constant cancels by character orthogonality. Therefore $D_*\le2(p-1)J_R/p$. In particular $D_*>2J_R$ suffices. This argument uses a coefficient diameter, not the possibly canceling total order-$p$ signal.

In the large-$s$ ranges of §4, the actual higher contribution is at most $(n-1)kU$, so $B_1/U>p^2h^4/4>n^2$ suffices. For the other unbounded ranges ($p\le11,h\ge2048,k\le109$), kernel size is at most $g^2$, $g=p^{j-1}\le k$, and the total bound on the supporting character count is
$$
(p-1)\sum_{g=p,p^2,\ldots,\ g\le k}g^2
\le \frac{p^2}{p+1}k^2<pk^2.
$$
Hence $J_R\le pk^3U$. At $s=2,p=3,k\le8$, only $Q=9$ contributes, and $J_R\le9(2k-9+2)\le81$; $B_1=h-3>162$. At $s=3,p=3,k\le11$, every higher contributing degree is below its order, so $J_R\le3k^3$, while $B_1\ge h^2/8>2\cdot3\cdot11^3$. For $s=4,p=3$ there is no admissible residue; in all other cases $T\ge3$ and $B_1/U\ge h^3/48>2\cdot11\cdot109^3$. This completes the unbounded rank-two ranges.

## 6. Primitive inside-target directions

Now assume $x\in A$ and $a\notin pG$. The signed top raw transform and prime-fiber projection in §§2–3 of the pinned noncyclic proof apply without modification: they used only $A\ne H$, which holds for primitive $a$ at $E\ge2$, and the inside-target relation. They force the same five-residue sieve:
| $r$ | allowed $s\bmod p$ |
|---|---|
| 0, and 1 if $p\ge5$ | 0,2 |
| $p-2$, and $p-3$ if $p\ge5$ | -1,-3 |
| $p-1$ | -1 |

Here $s\ge2$. Choose an order-$p$ $\eta$ annihilating $A$ (possible in a noncyclic group); all its order-$p$ supporting characters then have trivial phases on $b,x'\in A$. Its order-$p$ signal is exactly the same $V$. If $H\not\subseteq A$, choose $\gamma$ annihilating $A$; otherwise $A\supsetneq H$, $|A|\ge p^2$ and the maximal-order comparison has cosine $>15/16$. Thus the exact sufficient inequality is $15|V|>15J_*+16C_*$, as in the pinned noncyclic theorem.

For $E\ge3$, or for $E=2$ with at least two maximal factors, all the same multiplicity and unbounded estimates and the already kernel-checked 695 finite margins of that theorem apply verbatim.

It remains $E=2$ with a unique maximal factor, so $G=C_{p^2}\times C_p^d$. If $H\subseteq A$, then $a$ has a unit maximal coordinate; an annihilator $\eta$ of $a$ has a nonmaximal component and hence no higher support. If $H\not\subseteq A$, choose a disjoint top line as in the pinned theorem: the weighted unit triangle vanishes at all allowed points in $A$. Projection to $A/pA$ at $Y_0\ne\pm1$ gives zero signed unit triangle. When $k<P$, there is only the unshifted term, and its value $(p-1)s^2/2+s(r+\delta)+A_0(Y_0)>0$, contradiction. Thus $k\ge p^2$, or $s\ge p$, in this geometry. If $d\ge2$, an annihilator $\eta$ supported entirely on the nonmaximal factors exists because only one linear condition is imposed, so again no higher support. For $d\ge2$ we have $h\ge p^3$, and the previous 695-margin bounds apply (zero higher support is smaller than the allowed bound).

Only $G=C_{p^2}\times C_p$, $h=p^2$ remains. In geometry 1 ($H\subseteq A$) take $J_*=0$, all $s\ge2$ in the five-residue sieve; in geometry 2 ($H\not\subseteq A$) take $s\ge p$ and the kernel bound
$$
J_*=p^2\sum_{u=1}^{p-1}C_{p^2}(k-up).
$$
For $p\ge13$ the earlier large-$s$ bounds apply whenever $s\ge10$ (using the actual number of characters, not the sharper small-size kernel bound). The only smaller $s$ admitted by the five-residue sieve are $s=2,r=0,1$, and only geometry 1 is possible. There $16C_*/15\le8k(k+1)/15<3p^2$. For $r=0$, $|V|>2(p-1)(p^2-3)>3p^2$. For $r=1$, direct substitution gives $V=-(p-1)(3p^2-2p-6)/2$, again $|V|>3p^2$. Thus all unbounded primitive inside-target cases are excluded.

The nonprimitive inside-target cases were completely proved in the two pinned companion manuscripts, so the remaining work is only the finite arithmetic below.

## 7. Exact finite remainder

For outside targets, the unbounded ranges of §§4–5 leave $h=p^{H_0}<2048$, $p\in\{3,5,7,11\}$ and $2\le E\le H_0$. Enumerate $p-1\le s\le(h-1)/2$, the residues (2) with $ps+r\le(ph-3)/2$, omitting the two proved large-$s$ ranges. There are 366 proper-span profiles, of which 364 satisfy $|V|>J_*+2C_*$. The only failures $(p,h,E,s,r)$ are $(3,9,2,2,1)$ and $(3,9,2,2,2)$. In the rank-two subfamily $e=H_0+1-E\le E$ there are 289 profiles, of which 286 satisfy $D_*>2J_R$. The failures are the same two plus $(3,9,2,3,0)$.

For primitive inside-targets in §6, the two geometries at $h=p^2$ with $p=3,5,7,11$ give 178 five-residue profiles, 174 passing $15|V|>15J_*+16C_*$. The four failures $(\text{geometry},p,s,r)$ are $(1,3,2,1),(1,3,2,2),(2,3,3,0),(2,3,3,1)$.

All these failures are in the single group $C_9\times C_3$, with $k\in\{7,8,9,10\}$. Every nonzero direction in that group is automorphic to one of $a=(1,0),(0,1),(3,0)$: for order 9 use a generator with unit maximal coordinate and arbitrary second coordinate as the first basis generator; for order 3 outside the top socle use the vector with nonzero second coordinate as the order-3 basis generator; the remaining nonzero top-socle vectors are unit multiples of $(3,0)$. For each representative and each target $x=(x_1,x_2)$, $0\le x_1<9$, $0\le x_2<3$, the exact order-summed character count at $y=(0,0)$ differs from at least one allowed point in
$$
\{(1,0),(0,1),(2,0),(1,1),(2,1),(0,2)\}
$$
for every $k=7,8,9,10$. All 324 profiles of this literal remainder are kernel-checked. Independently, the exact subset-sum dynamic program covers every reduced size $2\le k\le12$ for all three representatives and all targets: 891 profiles, 22,275 DP versus character incidence contrasts, all nonuniform. No floating-point estimates or unexplored invariant types are used in these finite cases.

This completes the proof of the theorem.

## 8. Reproduction and limitations

* [Python](../sims/primary_complete81.py) blob 073b9c6655bdaecb479113d88222266ea78229af: 366 proper-span, 289 rank-two and 178 primitive inside-target finite margins, exact remainder as above; 2,160 literal quotient carry comparisons, 2,160 signed first-moment nonvanishing comparisons, 5,000 signed low-coefficient and gap comparisons, and all 891 literal $C_9\times C_3$ profiles / 22,275 DP-character contrasts PASS. The random-seed formula diagnostics are supplementary; the finite remainder itself is exhaustive.
* Lean 4.36.0-rc2: [core](../sims/PrimaryComplete81Core.lean) blob f8caa4a40a7f535fec6d1f0b6aa2f9630d1695fd, [all margins](../sims/PrimaryComplete81Margins.lean) 9c5aa7f53fc679c66a41c5c6b979e32cc7f4c375, and [literal direction 1](../sims/PrimaryComplete81Literal1.lean) 7f27f40a16a065d602acd26247cb88c2328d2aac, [direction 2](../sims/PrimaryComplete81Literal2.lean) 3557b47daf063477d370bf5bdf74cc97d115a147, [direction 3](../sims/PrimaryComplete81Literal3.lean) a92f834d93cd844de7e8c90de8a334b7167a0199. All 22 declarations PASS (11 axiom-free, including all six finite margin count/remainder declarations; 11 standard-only). Compile the pinned TopSocleInside81Core.lean to .olean first, then LEAN_PATH=. lean -o PrimaryComplete81Core.olean PrimaryComplete81Core.lean, then run each margin/literal file separately with LEAN_PATH=. lean. All exact tested blobs are pinned. The character-theoretic and analytic bridges are manuscript proofs, not end-to-end Lean-formalized.

This is a complete companion classification at author-proof level, pending nonauthor mathematical review and scoped priority. It is not a new count of an original problem. The odd mixed-prime singleton frontier is separate.
