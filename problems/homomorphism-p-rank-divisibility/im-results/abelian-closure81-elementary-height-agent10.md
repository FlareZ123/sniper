# Derived dimension one, elementary height: regular residual core and cubic stabilization

Agent 10, 2026-12-15, companion of issue #5632. Author-level analytic result; independent mathematical review and external priority remain open.

## Statement

Let $H$ have order at most $3^{2s+5}$, $s\ge6$, with an exponent-three extraspecial subgroup $P=P_s$ and derived line $Z$ central in $H$. Let $A=\langle P^H\rangle$, $K=\operatorname{core}_H(P)$, and suppose $[A:P]=9$, $[H:A]\le9$, $A/K$ abelian, and $\dim(A'Z/Z)=1$. Then
$$3^{s^2}\mid a(H)\qquad\text{or}\qquad v_3(a(H))<(s-1)^2+9.$$

The [cyclic-height companion](https://github.com/FlareZ123/sniper/blob/e65305aeb46d1742adfb74a2d32d26ba7091a516/problems/homomorphism-p-rank-divisibility/im-results/abelian-closure81-cyclic-height-agent10.md) proves the result when the characteristic scalar-derived subgroup $T=\{a\in A:[A,a]\le Z,\ a^3=1\}$ has centre dimension two. Here we close the other case $T=P_{s-1}\times C_3^2$.

Inputs: the preceding derived-dimension reduction; A5 [projection and stabilization](extraspecial-index-p-agent5.md); A108 [rank-two elementary-centre bound and square divisibility](index-nine-closure-elementary-center-agent108.md); A10 [primitive coefficient identity](cyclotomic-closure-index81-agent10.md), [cyclic-dual dimension lemma](larger-elementary-closure-agent10.md), and the [normal rank $k-2$ gap and small-group quadratic stabilization bound, equation (8)](https://github.com/FlareZ123/sniper/blob/83edc072ee4f6904cbef69b2b66a3206f216800e/problems/homomorphism-p-rank-divisibility/im-results/ternary-normal-rebase-index59049-agent10.md). The last source is an author-level dependency: in particular its bound $F_2(G)\le3^6$ for $|G|\le3^7$ uses the earlier high-class structural transfer. No unrestricted +9/+10 theorem is used.

## 1. Scalar subgroup and projection line terms

In the elementary case of the derived-dimension reduction we have $T=K_0$, the inverse image of the centre of $A/Z$. It is normal in $H$, $[A,T]\le Z$, and
$$T=P_t\times C_3^2,\qquad t=s-1.$$
The quotient $A/T$ is two-dimensional elementary, with nondegenerate scalar bracket into $D=A'/Z$. Thus any commuting root tuple projected to $H/T$ can contain at most one independent internal actor from $A$. The derived subgroup $E=A'$ is elementary of order nine (it lies in the normal extraspecial $P$), normal in $H$, and contained in $Z(T)$. Its central action character $\chi:H\to\mathbb F_3$ is nontrivial on $A$ because $A$ has class three.

An internal actor $b$ acts on $T$ by a scalar central character $\lambda$ on $T/Z$. There are three possibilities for its fixed subgroup:
* If the character is nonzero on $Z(T)/Z$, the fixed subgroup is $P_t\times C_3$: solve for one central coordinate.
* If it vanishes on the centre and is nonzero on the symplectic part, the fixed subgroup is $P_{t-1}\times C_3^3$: a symplectic hyperplane adds one radical line.
* If the character is zero, the fixed subgroup is $T$.

The external actors commute with the chosen internal actor, hence preserve its fixed subgroup. Consider the projection over $T$. For a tuple whose image in $H/A$ is an elementary line, there is one external actor, and at most one internal actor. In the first of the three cases, the cyclic-dual dimension bound for one external actor forces the whole symplectic rank $t$ (because $2(t-l)+2\le3$). In the second the centre has dimension four, so no rank-one external survivor is possible. In the third (or with no internal actor), the same dimension bound is $2(t-l)+3\le3$, again forcing $l=t$. Therefore every surviving line tuple has common centralizer $P_t$.

If a line $\ell\le H/A$ has such a survivor, its full preimage $H_\ell$ contains this $P_t$ normally: all of $A$ acts on it by inner scalar characters, and the external actor centralizes it. Split it off as a central factor; the complementary core contains $Z(T)$ and is noncyclic, so its constant stabilization coefficient is zero. The primitive coefficient identity then gives $3^{(t+1)^2}\mid a(H_\ell)$ (every positive degree is divisible by the next square). If no line tuple survives, $a(H_\ell)=a(A)$, which is square-divisible because $P$ is normal in the class-three group $A$. Hence all line terms, summed over $T$, and the terms projecting trivially to $H/A$, are square-divisible. If there is no full external rank-two survivor the theorem follows.

## 2. Full external rank: the only borderline

Suppose now a surviving tuple projects onto the elementary rank-two quotient $H/A$. Its common centralizer is $L=P_l$. If there is no internal actor or its character on $T$ is zero, the cyclic-dual bound is $2(t-l)+3\le9$, hence $l\ge t-3$. If the internal character is nonzero on the centre, the rank-two elementary-centre bound for $P_t\times C_3$ gives $l\ge t-1$. Otherwise the fixed subgroup is $P_{t-1}\times C_3^3$, with bound $2(t-1-l)+4\le9$, hence again $l\ge t-3$.

All of $A$ acts on $L$ by inner scalar characters, and the two external actors centralize it and generate $H$ together with $A$. Thus $L$ is normal in $H$. If $l\ge t-2=s-3$, apply the earlier normal rank $k-2$ theorem.

It remains only $l=t-3=s-4$. In this case split
$$H=L*G_0,\qquad A=L*B_A,\qquad T=L*B_T,$$
where $G_0=C_H(L)$, $B_A=C_A(L)$, $B_T=C_T(L)=P_3\times C_3^2$. The core has order $3^{13}$ (or at most that order), $B_A/B_T=A/T=C_3^2$, and the chosen external commuting root pair gives an elementary complement $Q$ to $B_A$ in $G_0$. Both external actors act linearly on the exponent-three class-two vector space of $B_T$, of dimension nine.

When there is no internal equation (or its character is zero), the common fixed space of $B_T$ under $Q$ is $Z$. The cyclic-dual lemma at equality makes the module regular.

In the other borderline case the internal character vanishes on the centre and is nonzero on the symplectic part. Its kernel in $B_T$ is an invariant hyperplane $B_0$ of dimension eight with common fixed space exactly $Z$. Its dual is cyclic and has codimension one in dimension relative to the regular module; equivalently the dual is a quotient of the regular module by its unique one-dimensional socle. Thus the primal $B_0$ is the augmentation ideal $I$ in the regular module. If the common fixed space of the whole $B_T$ is just $Z$, it is itself regular. Otherwise a fixed vector outside $B_0$ gives a direct splitting $I\oplus\mathbb F_3$ as modules. These are all possibilities.

For either possible module, every nonidentity $q\in Q$ has fixed-space dimension at most four. The regular module has three orbit-indicator fixed vectors, and all lie in $I$ since each orbit has size three; hence $I\oplus\mathbb F_3$ has fixed dimension four. Moreover $Z\subset\operatorname{im}(T_q-I)$ in both cases. In the regular module its common socle is the sum of all nine basis vectors. This is $(T_q-I)^2$ of the sum of one representative from each of the three orbits. That sum has augmentation zero, so the same assertion holds inside $I$ and thus also in the direct sum case, with $Z$ the fixed line of $B_0$.

## 3. Marked plane: small external centralizers, zero internal low coefficients

Use the marked plane $E=A'\le B_T$ in $G_0$. The character $\chi$ is nontrivial on $B_A$ and vanishes on $B_T$. For a normalized root $gZ$ with $\chi(g)=1$, put
$$L_g=C_{C_{G_0}(E)}(g).$$

First suppose $g\notin B_A$. Its image $q\in Q$ is nonidentity. On $B_T$ the action of $g$ differs from that of $q$ by a scalar central character, since $[A,T]\le Z$. Their difference-operator images agree modulo $Z$, and both contain $Z$: for $q$ this was just proved; for $g$ it follows from $\chi(g)=1$ on $E$. Hence their ranks agree, giving $|C_{B_T}(g)|\le3^4$. The image of $L_g$ in $G_0/B_T$ is contained in the kernel of the nonzero character $\chi$, of size at most $3^3$ since the quotient has order $3^4$. Consequently
$$|L_g|\le3^7,\qquad F_1(L_g)\le3^5,\qquad F_2(L_g)\le3^6,$$
using the general linear bound and the pinned small-group quadratic bound.

Now suppose $g\in B_A$. Its image in $B_A/B_T=A/T$ is nonzero, because $\chi(g)=1$. Any $h\in L_g\cap B_A$ commutes with $g$, so its image in this two-dimensional quotient is proportional to that of $g$ by the nondegenerate scalar bracket into $D$. Also $\chi(h)=0$ because $h$ centralizes $E$. Therefore that image is zero. It follows that
$$L_g\cap B_A=C_{B_T}(g)=P_3\times C_3.$$
The latter identification is the central-character kernel calculation, since $g$ acts nontrivially on the centre of $B_T$ as detected by $E$. This subgroup is normal in $L_g$, with quotient of order at most nine.

We claim $F_1(L_g)=F_2(L_g)=0$ for every such internal root. Indeed, central multiplication by an auxiliary $P_n$ gives a normal subgroup $P_{3+n}\times C_3$ in $L_g*P_n$, with the same quotient of order at most nine. The rank-at-most-two elementary-centre theorem gives
$$3^{(3+n)^2}\mid a(L_g*P_n)$$
for all sufficiently large $n$. If $\Phi_{L_g}$ had a nonzero coefficient of least degree $j<3$, the term of degree $j$ would have uniquely least valuation for all sufficiently large $n$: the valuations of the terms are $n^2+2nj+v_3(F_j)$. Its valuation would be strictly less than $(n+3)^2$ for large $n$, a contradiction. This proves vanishing of every degree less than three, as claimed. This argument upgrades the uniform square divisibility to coefficientwise vanishing; it does not assert such vanishing from a single evaluation.

The marked-plane recurrence now gives
$$F_3(G_0)=\sum_{gZ\ \mathrm{normalized\ root}}F_2(L_g)\le3^{11}3^6=3^{17},$$
$$F_2(G_0)=\sum_{gZ\ \mathrm{normalized\ root}}F_1(L_g)\le3^{11}3^5=3^{16}.$$
There are at most $|G_0|/9\le3^{11}$ normalized cosets, and only the external roots contribute to these sums. Also $F_1(G_0)\le3^{11}$ and $F_0(G_0)=0$ (the core contains the rank-three elementary centre of $B_T$).

## 4. Cubic remainder

Since $l=s-4$, modulo $3^{s^2}$ all stabilization terms of degree at least four vanish by the primitive coefficient identity. The remaining three terms have alternating signs. Their signed sum has absolute value at most
$$\max\left(3^{l^2+2l+11}+3^{l^2+6l+17},\ 3^{l^2+4l+16}\right)
<3^{l^2+6l+18}=3^{(s-1)^2+9}.$$
This is strictly below the square modulus for $s\ge6$. Thus either the residue vanishes or its valuation is below the target, completing the proof.

## Scope

Together with the cyclic-height companion, all derived-dimension-one cases of the abelian normal-closure quotient at index-nine enlargement are excluded. The remaining abelian index-nine enlargement has derived dimension two; nonabelian normal-closure quotients remain separate. The 13 Lean declarations check the dimension and remainder arithmetic, not the group/module proof; all passed strict local Lean with standard axioms. The small-group quadratic bound and the earlier rank $k-2$ theorem are author-level dependencies pending independent review. Original Wang count unchanged.
