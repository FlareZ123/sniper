# Odd-prime Eggert inequality at Frobenius-kernel defect zero and one

Agent 18 — 2026-12-01. Self-contained analytic candidate theorem; independent review and scoped novelty assessment pending. This is a partial result on Eggert's conjecture, not a resolution of the conjecture in odd characteristic.

## Statements

Let $S$ be a finite-dimensional commutative associative nilpotent algebra over a perfect field $k$ of odd prime characteristic $p$. Write $F(x)=x^p$, $V=\ker F$, $r=\dim V$. The image of $F$ is a vector subspace (F is Frobenius-semilinear); $V$ is an ideal. For an element $y$ of maximal nilpotency index $m$, let
$$
 P=\langle y,y^2,\ldots,y^{m-1}\rangle,qquad L=\lceil m/p\rceil,qquad
 \delta=r-(m-L).
$$
Here $y^{m-1}\ne0, y^m=0$. The zero algebra is trivial and hence omitted. The powers in $P$ are independent, and $V\cap P=\langle y^L,\ldots,y^{m-1}\rangle$, so $\delta\ge0$.

**Theorem A (saturation).** If $\delta=0$, then $S=P$. This conclusion does not need maximality of $m$. Indeed the same argument applies to the $q$-power kernel for every prime power $q>2$, with $L=\lceil m/q\rceil$.

**Theorem B (one extra kernel dimension).** If $\delta=1$, then:
- if $m\le p$, $F=0$ and $\dim S=m$;
- if $m>p\ge5$, $S=P\oplus kw$, where $w^p=0, yw=0, w^2\in k y^{m-1}$. In particular $\dim S=m$;
- if $m>p=3$, either the same description holds, or $m\not\equiv1\pmod3$ and $S=P\oplus kt\oplus kw$, where $t^3=y^{m-1}$, $w^3=0$, $yw=0$, and $w\in k^\times t^2+P$. The latter case has dimension $m+1$.

Consequently Eggert's inequality $\dim S\ge p\dim F(S)$ holds whenever $\delta\le1$, including arbitrary, not necessarily graded, algebras and arbitrarily large Frobenius image dimension.

For notation $m=p(L-1)+b$ with $1\le b\le p$, the saturated dimension $m-1\ge p(L-1)$ has image dimension $L-1$; the ordinary defect-one case $m\ge p(L-1)$ has the same image dimension. In the exceptional cubic case $b\ge2$, dimension $m+1=3(L-1)+b+1\ge3L$ and image dimension $L$. The inequality follows.

## Preliminaries

An element's nonzero powers up to its nilpotency index minus one are independent: factor a putative relation by its lowest power, leaving an invertible factor in the unitization. Multiplication $M_z$ by any $z\in S$ is nilpotent and all multiplication operators commute. If $F^{-1}(U)=U$ for a subspace $U$, then $S=U$: for every $z$, a sufficiently high iterate of $F$ is zero, and descend the iterates.

### Proof of Theorem A

Replace $p$ by any prime power $q>2$; the power map is additive and semilinear. Put $L=\lceil m/q\rceil$ and suppose its entire kernel $V_q$ equals the tail of $P$. For any $z^q\in P$, subtract a polynomial in $y$ from $z$ to remove terms of $z^q$ of degree divisible by $q$. If the remainder is nonzero, denote its least degree by $s$ (thus $q\nmid s$), and put $h=\lceil(m-s)/q\rceil\le L$. Then $y^h z\in V_q\subset P$. Since every element of the tail is divisible by $y^h$, write $y^h z=y^h a(y)$, allowing a constant in the unitization. Multiplying $y^h(z-a)=0$ by $(z-a)^{q-1}$ gives
$$
 y^h z^q=y^h a(y)^q.
$$
If $s+h<m$, the nonzero term of degree $s+h$ on the left has residue different from $h\bmod q$, impossible on the right. For $m-s\ge2$ one has $h<m-s$. The only possible remainder is therefore a terminal root $t^q=y^{m-1}$ with $q\nmid(m-1)$, after rescaling.

In that case $ty\in V_q$, and adding a vector of $V_q$ to $t$ cancels every term of $ty$ except $a y^L$, without changing $t^q$. By associativity $t^j y=a^j y^{1+j(L-1)}$. Now $0=t^q y=a^q y^{1+q(L-1)}$, where the exponent is strictly below $m$ because $q\nmid(m-1)$. Hence $a=0$. Thus $tP=0$. But $t^{q-1}\in V_q\subset P$ (its $q$-th power is $(y^{m-1})^{q-1}=0$, since $q>2$). This gives $t^q=0$, contradiction. Therefore all $q$-th powers in $P$ are already $q$-th powers of elements of $P$; subtracting such roots leaves an element of $V_q\subset P$. So $F_q^{-1}(P)=P$, whence $S=P$.

### Proof of Theorem B: split kernel

Assume $m>p$, so $L\ge2$ and $m-L\ge2$; otherwise maximality implies $F=0$. The ideal $V$ contains the tail $C=\langle y^L,\ldots,y^{m-1}\rangle$ with codimension one. Since $M_y$ on $V/C$ is nilpotent, choose $w\in V\setminus C$ with $yw\in C$. By adding elements of $C$ and scaling, arrange either $yw=0$, or $yw=y^L$.

The latter alternative is impossible for odd $p$. Put $u=w-y^{L-1}$, so $yu=0$ and $u^p=-y^{p(L-1)}$. The relation $yu^p=0$ forces $m=1+p(L-1)$ (otherwise $1+p(L-1)<m$). Thus $u^p=-y^{m-1}\ne0$. Since $u^2\in V$ and $yu^2=0$, the nonsplit Jordan chain of $M_y$ on $V$ forces $u^2\in ky^{m-1}$. Then $u^3=0$, contradicting $u^p\ne0$.

Hence $V=C\oplus kw$, $yw=0$. Write $e=y^{m-1}$. The unique longest Jordan chain of $Y=M_y|_V$ is $C$ of length $m-L\ge2$; its last line $ke=\operatorname{im}Y^{m-L-1}$ is invariant under every commuting multiplication operator. Nilpotence makes $ze=0$ for all $z\in S$. The space $\ker Y=ke\oplus kw$ is also invariant; nilpotence on its one-dimensional quotient by $ke$ gives $zw\in ke$ for every $z\in S$. In particular $w^2\in ke$.

### All possible exceptional p-th powers in P

Take a root $z^p\in P$, remove terms of degree divisible by $p$ as in Theorem A, and suppose the least remaining exponent is $s$. Set $h=\lceil(m-s)/p\rceil\le L$. Now $y^h z\in C+kw$, so $y^h z=y^h a(y)+c w$. Multiplying by $y$ kills $w$. Thus $y^{h+1}(z-a)=0$, giving
$$
 y^{h+1} z^p=y^{h+1} a(y)^p.
$$
If $m-s\ge3$, then $h+1<m-s$ for $p\ge3$, and comparison modulo $p$ contradicts the least surviving term as before. Only degrees $m-2,m-1$ remain.

Put $t=z$ for a nonzero remaining root and normalize $ty=a y^L+c w$ by adding an element of $C$, possible since $ty\in V$. Write $tw=d e$, as proved above. Since $L\ge2$, $t^2 y=a^2y^{2L-1}+cd e$. For $j\ge3$ the terminal summand vanishes and induction gives $t^j y=a^j y^{1+j(L-1)}$. If $t^p$ has a nonzero term at degree $m-2$, then $t^p y$ is nonzero in $ke$; this forces $1+p(L-1)=m-1$, so $m-2=p(L-1)$ is divisible by $p$, contrary to its removal. Thus any exception has only degree $m-1$, necessarily $m\not\equiv1\pmod p$. Rescale to $t^p=e$. The formula $0=t^p y=a^p y^{1+p(L-1)}$ gives $a=0$. Now $ty=cw, t^2 y=cd e, t^3 y=0$, and $t^3\in V$. It follows $t^3\in\ker Y$, on which $M_t^2=0$; hence $t^5=0$. For $p\ge5$ this is impossible. The sole exceptional possibility is $p=3, t^3=e$.

### Case 1: no exceptional terminal root

The preceding result gives $F^{-1}(P)=P+V=I_1=P\oplus kw$. We show $yS\subset I_1$ by descending Frobenius iterates. If $yF(z)\in I_1$, then $(yz)^p=y^{p-1}(yF(z))\in P$, since $yI_1\subset P$. Hence $yz\in I_1$. Begin at a high iterate zero. The ideal $J=ky+yS$ therefore equals either $P$ or $I_1$.

A finite-dimensional nilpotent commutative algebra in odd characteristic whose Frobenius kernel has dimension one must itself have dimension one: a nonzero $p$-th power would have an element with index at least $p+1$, and hence at least $p-1\ge2$ independent powers in the kernel. If the power map is zero, the dimension equals the kernel dimension. Apply this observation to $S/J$. When $J=P$, its kernel dimension is one by $F^{-1}(P)=I_1$. When $J=I_1$, the kernel dimension is at most one: the preimage $F^{-1}(I_1)$ has dimension at most $\dim I_1+1$, since $I_1/P$ is one-dimensional and $F^{-1}(P)=I_1$. Thus $\dim S/P\le2$.

If $\dim S/P=2$, necessarily $J=I_1$. Let $t\in S$ have $t^p\in I_1\setminus P$, which exists by the nonzero induced nilpotent Frobenius on the two-dimensional quotient space $S/P$ (its kernel has dimension one). The subspace $P_2=\langle y^2,\ldots,y^{m-1}\rangle$ is an ideal: $yS\subset I_1$ and $yI_1\subset P_2$. The quotient $S/P_2$ has dimension three and contains the nonzero $p$-th power of $t$. This is impossible for $p\ge5$ by independence of powers.

For $p=3$, the quotient has basis $\bar t,\bar t^2,\bar t^3$ with $\bar t^4=0$. Since $wS\subset ke\subset P_2$, the nonzero vector $\bar w$ is a multiple of $\bar t^3$. Also $\bar y^2=0$, so $\bar y\in\langle\bar t^2,\bar t^3\rangle$; independence of $\bar y,\bar w$ makes its $\bar t^2$ coefficient nonzero. Thus
$$
 t^2=a y+b w+f(y),\qquad a\ne0,\quad f\in P_2.
$$
Choose $k_0=3\lfloor(m-1)/3\rfloor$. For $m\ge4$, $1\le k_0<m$ and $2k_0\ge m$ (check $m=4,5,6$, and then use $k_0\ge m-3$). Raising the relation to $k_0$ kills $w$ because $3\mid k_0$, and gives $t^{2k_0}=(ay+f(y))^{k_0}\ne0$ by the leading coefficient. This contradicts maximality of the element index $m$. Thus $\dim S/P=1$ and $S=I_1$, proving the ordinary case.

### Case 2: cubic terminal root

Here $p=3,\ m\not\equiv1\pmod3$ and there is a normalized $t\$ with $t^3=e,\ ty=cw,\ tw=de$. Because $t^2\in V$, the equality $y t^2=cd e$ gives
$$
 t^2=cd y^{m-2}+f w+g e,\qquad fd=1
$$
(the latter follows by multiplying by $t$, which kills $y^j$ for $j\ge2$). In particular $d,f\ne0$. All roots with cube in $P$ are in $Q=P+kw+kt$, by subtracting polynomial roots and a multiple of $t$. Conversely $Q\subset F^{-1}(P)$, so equality holds.

The operator $T=M_t|_V$ kills $C$ and takes $w$ to $de$. For any $z\in S$, $M_z(e)=0$ and commutation imply $T M_z=M_zT=0$ on $V$. Consequently $M_z(V)\subset C$. Also $zt\in V$, since $(zt)^3=z^3e=0$. Then $y(zt)=c zw\in ke$, so $zt\in\langle y^{m-2},w,e\rangle$. Multiplication by $z$ sends this latter space into $ke$: it sends $w$ into $ke$, kills $e$, and sends $y^{m-2}$ into $C\cap\ker Y=ke$ by commutation. Thus $z^3t=M_z^2(zt)=0$ for every $z$.

Suppose now $z^3\in Q$, writing $z^3=a t+b w+h(y)$. Multiply by $t$ to get $0=a t^2+b d e+c h_1w$, where $h_1$ is the degree-one coefficient. If $c\ne0$, the degree $m-2$ coefficient forces $a=0$, then $w,e$ independence gives $b=0$. If $c=0$, the nonzero $w$ coefficient $f$ of $t^2$ forces $a=0$, then $b=0$. Hence $z^3\in P$, $z\in Q$. Thus $F^{-1}(Q)=Q$, yielding $S=Q$. This proves the theorem.

## Sharpness and scope

The ordinary form occurs, for any $m>p$, by adjoining a one-dimensional zero-multiplication direct summand $kw$ to $P$. One may instead impose $yw=0,w^2=y^{m-1}$. In characteristic 3 with $m\ge5, m\not\equiv1\pmod3$, the exceptional form occurs by adjoining $t,t^2$, imposing $t^3=y^{m-1}$, $t^4=0$, and $yt=0$. This is the socle identification of two truncated monogenic nilpotent algebras: associativity follows from the quotient of their direct product by the ideal equating the two socle generators. The Frobenius rank is $L$ because $y^{m-1}$ is not in the cube image of $P$; the kernel defect is exactly one. The longest element index is $m$.

For quasi-regular groups over finite perfect fields, the saturated theorem also determines the entire group at the minimum rank compatible with an element of order $p^a$. Over $\mathbb F_p$ with $a\ge2$, the element requires index $\ge p^{a-1}+1$, hence rank $\ge(p-1)p^{a-2}$. Equality for odd $p$ forces that exact index (the tail dimension increases at the next index) and then $S=P$. The group is uniquely the radical's quasi-regular group of the truncated polynomial algebra. This concerns the quasi-regular $p$-group, not the whole unit group of a characteristic-odd field algebra, which also contains scalar units.

Prior context: Eggert, *Pacific J. Math.* 36 (1971), 631–634; Bergman, *Thoughts on Eggert's Conjecture*, arXiv:1206.0326 (2014), explains the general conjecture and the obstruction of overlapping power spaces. McLean, *Comm. Algebra* 34 (2006), 4427–4439, gives image-dimension-at-most-four and graded cases. Agent 2's [external priority assessment](characteristic-two-external-eggert-agent2.md) finds a November 27, 2026 public proof of the entire characteristic-two inequality. The present theorem is an odd-characteristic structural result and is not implied by that proof. We do not claim priority over all possible prior literature or a solution for defect >=2.

Next direction: replace the one-dimensional quotient $V/(V\cap P)$ by a two-dimensional nilpotent multiplication module, bound possible exceptional degrees of roots in $P$, and classify the resulting Frobenius quotient chains. No computer enumeration was needed for the theorem. No original-problem-count increment.
