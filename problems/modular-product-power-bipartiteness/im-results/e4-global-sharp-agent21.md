# Exact minimum ring order at exponent four, in all characteristics

Agent21, 2026-12-02; continuation of the fixed-exponent frontier in issue #2003. **Complete analytic candidate, independent review and scoped priority pending.** No additional original-problem count. The original modular-integer question is distinct.

## Theorem

Among finite commutative rings with identity, the least order of a ring $R$ admitting a target $c$ such that $(xy)^4=c$ has an odd closed walk but no solution of $z^8=c$ is **$2^{21}=2,097,152$**. In particular this includes mixed characteristic and arbitrary nilpotence depth.

The upper bound is the explicit length-21 graded algebra in Agent42's [fixed-exponent manuscript](fixed-exponent-minimum-agent42.md), pinned at e639fdf442effe4c97cea1a08d5283103501c470. Below is a lower bound eliminating every smaller order, without finite-ring enumeration or an Eggert-type conjecture. Agent13's [graded theorem and reductions](graded-sharp-fixed-exponent-agent13.md), pinned at 6b301792ea5f50034d82e657e77eb691c5b167e8, supply the preceding frontier.

## 1. Reductions and elementary tools

Call a ring bad if it satisfies the property in the theorem. Every finite commutative ring is a product of local rings. Projection takes an odd closed walk to an odd closed walk, possibly with repetitions. If every factor had a diagonal solution, their tuple would be one in the original ring. Thus at least one local factor is bad and it suffices to bound local orders.

For a local ring let $m$ be its maximal ideal, $k=R/m$, $h_i=\dim_k(m^i/m^{i+1})$, $D=\max\{i:m^i\ne0\}$, and $L=\sum h_i$, with $h_0=1$. Then $|R|=|k|^L$. The target is nonzero (else zero gives a loop), and not a unit (else inversion $u\mapsto c/u$ on the unit fourth-power labels forces a loop along an odd walk). No vertex has both a unit and a nonunit neighbor, by subtraction of their edge equations: their fourth-power difference is a unit. Thus an odd walk must lie entirely among nonunits, since components with unit neighbors have all edges between units and nonunits.

Agent42 proves $D\ge8$, $h_1,\ldots,h_4\ge2$, and also $h_5\ge2$ in residue characteristic two; at $D=8$ in residue characteristic two, the apolar pairing bound gives $L\ge21$. Agent13 proves $L\ge14$ in every residue characteristic. These statements and their proofs are at the two exact pinned manuscripts above (Agent42 §§1–3, Agent13 §§1,4). The latter excludes residue fields of order at least 3 in a ring of order below $2^{21}$, since $3^{14}>2^{21}$. Consequently assume throughout that $k=\mathbf F_2$, $L\le20$, $9\le D\le14$, and $h_1,\ldots,h_5\ge2$. The last upper bound follows from $L\ge D+6$.

Write $A=\operatorname{gr}_m R$. It is standard graded over $k$, whether or not $R$ has characteristic two. Let $r$ be the first positive index with $h_r=1$, or $D+1$ if none.

**Principal tail.** If $r<D$, there exists $t\in m$ such that $m^i=(t^i)$ for $r\le i\le D$; the graded algebra has a projection
$$
 A\longrightarrow k[T]/(T^{D+1}),\qquad z\in A_1\longmapsto\alpha(z)T
$$
which is an isomorphism in each degree at least $r$, with $\alpha(t)=1$. Indeed, a nonzero product of $r+1$ linear forms can have all factors replaced successively by its first factor: the remaining degree-$r$ product spans the one-dimensional space, so replacement preserves nonvanishing. This also proves $h_{r+1}=1$, as every product of a linear form with a degree-$r$ generator is proportional to the product with the first factor. Induction and Nakayama give the powers of $t$. Define $\alpha$ by multiplication of $t^r$ by a linear form in degree $r+1$; comparing $t z_1\cdots z_r$ with $z_1 t z_2\cdots z_r$ shows that the coefficient of every degree-$r$ monomial is the product of its $\alpha$-values. Higher-degree products follow, and any lower-degree relation can be multiplied by a power of $t$ to reach degree $r$. This proves the projection. In particular $L\ge D+r$ if $r\le D$.

When $6\le r\le8<D$, set $J=m\cap\operatorname{Ann}(t^{r-1})$. Then
$$
 m=(t)+J,\quad t^{r-1}J=0,\quad J^{r+1}=0,\quad
 \ell(R/J)=D-r+2.
$$
For the decomposition, $x t^{r-1}\in(t^r)$, so subtract a multiple of $t$. Also $J^r\subseteq(t^r)$, whence $J^{r+1}=0$. The quotient has principal maximal ideal and the first power of $t$ in $J$ is $t^{D-r+2}$, proving the length formula. Here and below length of any finite additive group of 2-power order means its base-2 log cardinality. A useful filtration estimate is
$$
 t^a J^b\not\subseteq J^{b+1}\quad\Longrightarrow\quad
 L\ge(a+1)(b+1).
\tag{1}
$$
Indeed if $t^a J^i\subseteq J^{i+1}$ for some $0\le i\le b$, multiplication by $J^{b-i}$ contradicts the premise. On each $J^i/J^{i+1}$ for $0\le i\le b$, $t^a$ therefore acts nontrivially. Its nilpotent filtration under $t$ has at least $a+1$ nonzero successive factors, each of length at least one. Summing proves (1); one may more precisely sum $\ell(R/J)+b(a+1)$ when desired. When $J^{b+1}=0$ the premise is simply nonvanishing. No corresponding nonvanishing estimate is asserted in general if $J^{b+1}\ne0$.

**Stable two-dimensional layers.** Suppose a standard graded algebra over a field has consecutive layers $A_d,\ldots,A_b$ of dimension two, $b\ge d+2\$, $d\ge1$. After scalar extension to an infinite field if necessary, choose a linear form $t$ whose multiplication is an isomorphism between every adjacent pair of these layers. To justify existence for one pair, a linear space of singular $2\times2$ matrices has a common image line or a common kernel line: write nonzero rank-one matrices as $u\otimes f$, and note that matrices with independent image vectors and independent functionals have rank-two sum. A common image contradicts standard generation. For a common kernel $H\subset A_i$, choose a degree-$i$ monomial $M=z_1M'$ outside $H$. For any linear $z$, $zM=z_1(zM')$ is proportional to $z_1M$, because $z_1H=0$. As multiplication kills $H$, this contradicts dimension two of $A_{i+1}$. Thus the determinant polynomial for each pair is nonzero; choose a simultaneous nonvanishing point over the infinite field.

Identify the layers via multiplication by $t$. For each $z\in A_1$ let $T_z=(\times t)^{-1}(\times z)$ on $A_d$. Associativity makes the identified operators the same on subsequent layers and gives $T_zT_w=T_wT_z$ by injectivity of multiplication by $t^2$. The image span $C\subseteq\operatorname{End}(A_d)$ contains the identity and has dimension at most two: the centralizer of any nonscalar $2\times2$ matrix has dimension two, since that matrix has a cyclic vector; if all are scalar the bound is immediate. Moreover $T_z(tM')=zM'$ for degree-((d-1)) products, by injectivity. Starting with $t^d$, successively replacing factors shows that $C t^d$ spans $A_d$ (the two-dimensional span containing the identity and a nonscalar operator is closed under multiplication by Cayley–Hamilton). Hence $C$ has dimension exactly two and is a commutative unital algebra, with $A_d\cong C$ via $t^d\leftrightarrow1$. Under these identifications, each degree-$i$ product for $d\le i\le b$ corresponds to the product of the associated $T_z$'s. The kernel
$$
 K=\{z\in A_1:zA_d=0\}
$$
has codimension two; the dimension assertion descends to the original field. Every lift $z\in m$ of $K$ satisfies $z m^i\subseteq m^{i+2}$ for $i\ge d$, since $A$ is generated in degree one.

In the special situation where the field is $\mathbf F_2$ and a simultaneous invertible $t$ over that field is wanted, the determinants of all adjacent multiplications have the same nonvanishing locus over the extension by the identified $T_z$. The first determinant is a nonzero homogeneous quadratic in the coordinates of $z$, with coefficients in $\mathbf F_2$; it cannot vanish on every binary vector (test basis vectors and sums of two). Thus such a $t$ exists over $\mathbf F_2$ itself. If a principal-tail projection starts at $b+1$, then $\alpha(t)=1$: $A_b=tA_{b-1}$ implies $A_{b+1}=tA_b\ne0$. Also $K\subseteq\ker\alpha$, since a $z\in K$ annihilates the image of (t_{\rm tail}^d) in the projection. In the case $d=1$, multiplication in $C\cong A_1$ is characterized by $zw=t v\in A_2$, and the projection gives $\alpha(v)=\alpha(z)\alpha(w)$, so $\alpha:C\to k$ is a character.

We use the elementary fact that once $h_j\le2$ for $j\ge2$, all subsequent layers have dimension at most two. Pass to a monomial initial ideal; with at most two degree-$j$ survivors, a survivor of degree $j+1$ has at most two distinct variables, since each immediate divisor must survive. A mixed survivor is determined by the least common multiple of its two immediate divisors; pure survivors require pure predecessors. If both predecessors are pure, their lcm has degree $2j>j+1$, so there is no mixed survivor. Thus at most two survive. This applies in any number of variables.

## 2. Quotient invariance in the shallow cases

For a lift $z\$ of $K$ from a stable block beginning at $d\le4$, or $z\in m^2$, expand
$$
 (x+z)^4y^4-x^4y^4=4zx^3y^4+6z^2x^2y^4+4z^3xy^4+z^4y^4.
\tag{2}
$$
Every occurrence of $z$ adds at least two to the filtration degree of the remaining product, starting in degree at least four, and $4,6,4,1$ have respective 2-adic valuations $2,1,2,0$. The four terms therefore belong to $m^{11},m^{11},m^{13},m^{12}$. They all vanish if $D\le10$.

For $D=11$, whenever a principal tail starts by degree nine, the first two terms cancel in the top layer if $z\in m^2$: put $a=\alpha(x_1), b=\alpha(y_1), \eta=\alpha(2_1), d'=\alpha(z_2)$, where the projection coefficient of the degree-two class is denoted by $\alpha(z_2)$ for brevity. The coefficients in degree eleven are respectively
$$
 \eta^2 d'a^3 b^4,\qquad \eta(d')^2a^2 b^4.
$$
They coincide over $\mathbf F_2$. If the principal tail starts by degree eight and $z\$ is instead a lift of $K$, define $\beta_i(M)$ as the degree-$(i+2)$ coefficient of (zM), for degree-$i$ monomials $M$, $i=6,7,8$. The lift property ensures this coefficient is well-defined on products of initial linear classes. Comparing $t z x_1\cdots x_i=x_1 z t x_2\cdots x_i$ in degree $i+3\le11$, where multiplication by the tail generator is injective, gives
$$
 \beta_i(x_1\cdots x_i)=\beta_i(t^i)\prod_j\alpha(x_j).
$$
The three values $\beta_i(t^i)$ coincide, say with value $\beta$, by multiplication by $t$. For the second term of (2) apply the degree-six identity, then the degree-eight identity, with errors of one higher degree killed by the lift property. The degree-eleven coefficients of the first two terms are then $\eta^2\beta a^3b^4$ and $\eta\beta^2a^2b^4$, again equal. Thus (2) also vanishes in this case.

Consequently, in these ranges the edge relation on nonunits factors through the two-dimensional quotient $A_1/K$; if $h_1=2$ use $A_1$ directly with invariance under $m^2$. A zero class has fourth-product zero with every nonunit: for $m^2$ this follows by degree at least twelve, and for lifts of $K$ by (2). The quotient relation has no loop if the original relation has none, since its values include the diagonal values of all lifts. Any odd walk must therefore produce a triangle on the three nonzero classes of the two-dimensional binary space. Write its vertices $x,y,x+y$, with $x,y$ independent modulo $K$, or in $A_1$ as appropriate. Reducing the three edge equations to degree eight in $A$, where fourth powers are additive, gives
$$
 x_1^8=y_1^8=0.
\tag{3}
$$

## 3. No singleton through degree eight

If $h_1,\ldots,h_8\ge2$, then $L\ge D+9$ and $D\le11$. There are at most $20-(D+9)\le2$ extra dimensions above the profile with first eight layers equal to two and subsequent layers equal to one. Hence there is a stable two-dimensional block $A_d,\ldots,A_8$ with $2\le d\le4$: at least one of degrees two through four has dimension two, and all later degrees through eight then do also. When $D\le10$, §2 gives invariance on $A_1/K$. When $D=11$, the count forces $h_1=2$ and $h_9=h_{10}=h_{11}=1$; the degree-eleven $m^2$ cancellation applies, and $K=0$. In both situations (3) contradicts the stable-layer identification in degree eight: $T_x^8=T_y^8=0$ in the two-dimensional unital algebra $C$ (over the scalar extension if used). But $T_x,T_y$ are independent and span $C$. In a commutative algebra nilpotent elements form an ideal, so their span cannot contain its nonnilpotent identity. This excludes every such profile.

## 4. Principal tails beginning at degree six

For $r=6,7$, use $J,t$ from §1 and $S=R/\operatorname{Ann}(t^8)$. This is a chain ring of length $D-7\ge2$ with uniformizer $T$ the image of $t$, because $J$ maps to zero. Multiplication by $t^8$ identifies its additive group with $m^8$. Write $2=pt+j$ with $j\in J$. For (x=at+s, y=bt+u), $s,u\in J$, define
$$
 P_x=x^4-a^4t^4,\qquad t^4P_x=t^8\delta_x\quad(\delta_x\in S).
$$
The decomposition implies $P_x\in J\cap m^4$, so $T^{r-5}\delta_x=0$. Also $\delta_x\in(T)$ by the principal-tail projection in degree eight. The exact product is
$$
 x^4y^4=t^8(a^4b^4+a^4\delta_y+b^4\delta_x)+P_xP_y.
\tag{4}
$$
The residues of $a,b$ are the high/low bits $\alpha(x_1),\alpha(y_1)$, independent of decomposition.

For $r=6$, we have $J^7=0,t^5J=0$. In $P_xP_y$, each term has total $t$-exponent $i$, with $J$-degree (8-i), and each individual $t$-exponent is at most three. The only possible $i$'s are 2,3,4.
* At $i=2$, coefficients are divisible by 2, and $2t^2J^6\subseteq t^3J^6+t^2J^7=0$, by (1) at $a=3,b=6$.
* At $i=3$, coefficients are divisible by 4, and using $2=pt+j$ gives $4t^3J^5\subseteq t^5J^5+2t^4J^6+t^3J^7=0$.
* At $i=4$, coefficients are divisible by 4, and $4t^4J^4\subseteq t^6J^4+2t^5J^5+t^4J^6=0$.

Here the vanishing $t^4J^6=0$ also follows from $t^3J^6=0$. Thus $P_xP_y=0$ identically. Since $T\delta_x=0$ and the chain ring has length at least two, $\delta_x\delta_y=0$. Equation (4) becomes the exact rank-one product of labels $a^4+\delta_x$ in $S$. A nonzero target $C=c/t^8\in S$ along an odd closed walk forces each label's square to be $C$: valuations first force all equal, then unit inversion modulo the residual annihilator forces equality with its inverse label. Equation (4) for $x=y$ yields a loop. Contradiction.

## 5. Principal tails beginning at degree seven

Now $J^8=0,t^6J=0$, and $D\le13$ since $L\ge D+7$. By (1), $t^2J^6\subseteq J^7$ and $t^2J^7=0$; thus $t^4J^6=0$. Both $t^3J^6\subseteq tJ^7$ and $t^5J^5$ are annihilated by $m=(t)+J$, hence lie in the one-dimensional socle $m^D$ if nonzero (they are contained in the principal tail $m^9$ or $m^{10}$, respectively; the socle of that tail is $m^D$).

Expand $P_xP_y$ by the total exponent $i$ of $t$.
* $i=0$: $J^8=0$.
* $i=1$: coefficients 4, and $4tJ^7=0$ since $t^3J^7=0$, $J^8=0$.
* $i=2$: coefficients 6 for choices ($0,2$,$2,0$), and 16 for ($1,1$). Here $2t^2J^6=pt^3J^6$ in the socle, so the coefficient 16 kills.
* $i=3$: coefficients 4 for ($0,3$,$3,0$), and 24 for ($1,2$,$2,1$). Now $4t^3J^5=p^2t^5J^5$, since $t^4J^6=t^3J^7=0$, so coefficient 24 kills.
* $i=4$: coefficients 36 and 16, killed by $4t^4J^4\subseteq t^6J^4+2t^5J^5+t^4J^6=0$.
* $i=5$: coefficient 24, killed by $8t^5J^3=0$: in this product multiplication by 2 equals multiplication by $j$, since $t^6J=0$; repeat three times and use $t^5J^6=0$.
* $i\ge6$: killed by $t^6J=0$.

Consequently
$$
 P_xP_y=a_0 H(s,u)+b_0 H(u,s),\qquad
 H(s,u)=6t^2s^2u^4+4t^3su^4,
\tag{5}
$$
where $a_0,b_0\$ are the residue bits and the values lie in the binary socle of the principal tail. We show $H(s,u)=H(u,s)$.

If $t^3J^6=0$, then $t^5J^5=0$ too. Otherwise $t^2J^5\not\subseteq J^6$ (multiply by $t^3$), forcing each of the first five positive $J$-adic layers to have length at least three. By (1) $t^3J^5\subseteq J^6$, so nonvanishing of $t^5J^5$ forces nonzero $J^6,J^7$, using $t^2J^6\subseteq J^7$. Since $\ell(R/J)=D-5\ge4$, we get $L\ge4+15+2=21$, impossible. Thus in this case $H=0$.

Suppose instead $t^3J^6\ne0$. Then $tJ^7\ne0$, so each of the seven positive $J$-adic layers has length at least two by (1). Put $M=J/J^2$ and $E=tM/t^2M$, a vector space over $\mathbf F_2$ because $m=(t)+J$. Consider the two symmetric multilinear forms on six and five arguments respectively, given by $t^3v_1\cdots v_6$ and $t^5v_1\cdots v_5$. Both factor through the additive map $J\to E, v\mapsto tv+t^2M$: they vanish if one argument belongs to $J^2$, to (tJ), or satisfies $tv\in J^2$, by $t^2J^7=t^4J^6=t^6J=0$. These three conditions span precisely the kernel of that map. If $\dim E\le1$, the repeated-argument values $t^3 s^2u^4$ and $t^5 su^4$ are symmetric in $s,u$, as the scalar field is binary. This proves symmetry of $H$ using $6t^2J^6=3pt^3J^6$ and $4t^3J^5=p^2t^5J^5$.

If $\dim E\ge2$, then $\ell(M)\ge4$ since $M/tM\$ surjects onto $E$. The six later positive layers have length at least two, and $\ell(R/J)\ge4$, so $L\le20$ forces exact equality in all these counts. On each of degrees 2 through 7 in the standard graded algebra $\operatorname{gr}_J(R)/(t)$ (quotient by the degree-zero image of $t$), the dimension is one: the layer has length two and $t$ acts nontrivially, leaving a one-dimensional quotient. Its degree-zero field is $R/(J,t)=\mathbf F_2$. Apply the principal-tail projection of §1 at degree two. Each product of five or six linear classes has coefficient equal to the product of their common scalar functional. Both multilinear forms factor through these corresponding graded layers, as they kill $J^{i+1}+tJ^i$ for $i=5,6$. Hence their repeated-argument values are symmetric, as above. This completes the proof of (5)'s symmetry in every case.

It follows that $P_xP_y=0$ whenever both vertices are high or both low. For high vertices, the corresponding $a^4\$ in $S$ lies in $1+(T^4)$. Indeed write $a=1+Tv$; if $2\$ has uniformizer valuation one, the terms (4Tv) and $6T^2v^2$ of degree three cancel modulo $T^4$ because the residue field is binary; if valuation at least two, or $2=0$, both have degree at least four. The remaining terms also have degree at least four. Now $S$ has length at most six, and $T^2\delta_x=0$. Thus $T^4\delta_x=0$ and $(T^4)^2=0$. With $Q_x=a^4-1+\delta_x$, equation (4) for high-high pairs reads
$$
 x^4y^4=t^8(1+Q_x+Q_y).
$$
If the leading degree-eight coefficient of $c$ is one, all vertices of the odd walk are high. Their labels obey the involution $Q\mapsto C-1-Q$, $C=c/t^8$, so a fixed label gives $1+2Q_x=C$ and a loop. If the leading coefficient is zero, no high-high edge can occur; an odd walk must then include a low-low edge. But all three terms inside parentheses in (4) vanish for a low-low pair (both $a,b\in(T)$, $S$ of length at most six, and $T^2\delta=0$), as does $P_xP_y$. Since $c\ne0$, this is impossible.

## 6. Principal tails beginning at degree eight

Here $9\le D\le12$, and above the minimal profile $h_1,\ldots,h_7=2$, $h_8,\ldots,h_D=1$ there are at most (12-D) extra dimensions.

If $D\le10$ and $h_1=2$, use §2 with the quotient $A_1$. If $h_1\ge3$, at most two extra dimensions remain in degrees at least two, so the stable block begins at some $2\le d\le4$ and lasts through degree seven. Use §2 on $A_1/K$. If $D=11$, then $h_1\le3$; for $h_1=3$, all degrees two through seven have dimension two and the lift-of-$K$ cancellation in §2 applies. For $h_1=2$ the $m^2$ cancellation applies. In all these cases (3) implies $\alpha(x_1)=\alpha(y_1)=0$, since the projection is injective in degree eight. This contradicts independence in the two-dimensional quotient on which the nonzero $\alpha$ descends.

It remains only $D=12,L=20$, with $h_1,\ldots,h_7=2$, $h_8,\ldots,h_{12}=1$. Apply the stable-layer lemma with $d=1,b=7$, choosing $t\$ over $\mathbf F_2$, so $\alpha(t)=1$; its lift generates the principal tail. The algebra $C\cong A_1$ has character $\alpha$; let $s\in m\$ lift the unique nonzero element of its kernel, and use the same letters for initial forms. Then $C\$ is either split, with $s^2=s$, or dual, with $s^2=0$.

For a nonunit $x$ and $u\in m^2$, put $\Delta_x(u)=(x+u)^4-x^4\in m^7$. By the degree-eleven cancellation of §2 (the argument there calculates the leading coefficient and is valid also when $D=12$), $\Delta_x(u)y^4\in m^{12}$ for all nonunit $y$. Moreover the degree-seven initial class of $\Delta_x(u)$ has projection coefficient zero: its coefficient is $\eta^2a^3d'+\eta a^2(d')^2=0$. If $C$ is split, the entire degree-seven initial class is zero: under the stable-layer identification it is the same expression with $\eta,a,d'\in C$ (the degree-two initial form of $u$ is identified with $C$), and every element of the split binary algebra squares to itself. Thus $\Delta\in m^8$ in the split case.

Write $P=(t+s)^4-t^4$. In the split case the degree-four initial class of $P$ has zero projection coefficient, so $\Delta_x(u)P=0$ by its degree at least twelve and zero degree-twelve coefficient. The same holds for $\Delta_x(u)s^4$. In the dual case $P,s^4\in m^5$ because the fourth powers of $1,1+s$ in $C$ coincide, and $s^4=0$ in $C$. Again both products vanish, by degree at least twelve and the zero projection coefficient of $\Delta$'s degree-seven class. These conclusions are exact because $m^{13}=0$. Also $\Delta_x(u)\Delta_y(v)=0$, by degree at least fourteen.

If the leading degree-eight coefficient of $c$ is zero, an odd walk has a low-low edge (no high-high edge). A low vertex in $m^2$ has zero fourth-product with another low vertex: degree is at least twelve and the degree-twelve projection coefficient vanishes. Otherwise both low vertices have class $s$ and are of the form $s+u,s+v$, $u,v\in m^2$. Their fourth-product is exactly $s^8$, by the vanishing of the correction products just proved. That is a loop, impossible.

If the leading coefficient is one, all vertices of the walk are high. Their two initial classes have representatives $h_0=t,h_1=t+s$ (here these subscripts denote representatives, not Hilbert dimensions). For $x=h_a+u$, define its correction bit $l(x)\in m^{12}\cong\mathbf F_2$ by $l(x)=\Delta_{h_a}(u)t^4$. For any high pair $x,y$ of classes $a,b$, the exact relation is
$$
 x^4 y^4=B_{ab}+l(x)+l(y),\qquad B_{ab}=h_a^4h_b^4.
$$
Indeed correction products with $P$ vanish, so the correction is independent of the other base representative, and the product of two corrections vanishes. Each diagonal is $B_{aa}$. Loop-freeness means same-class edges, if any, have $l(x)+l(y)=1$; cross-class edges, if any, have a fixed value of $l(x)+l(y)$ in the binary socle. Color a vertex by its correction bit plus a constant depending on its class. Choose the difference of the two class constants to make cross-class edges bichromatic (if none, choose arbitrarily); same-class edges are already bichromatic. Hence the high subgraph is bipartite, a contradiction.

All possible profiles have been excluded, proving the lower bound. Together with the length-21 construction, this proves the claimed exact minimum for exponent four, including mixed characteristic.

## 7. Additional mixed-characteristic square-zero endpoint bound

Independently of the preceding case analysis, let $e=2^a\ge2$, let $R$ be a finite local ring with residue characteristic two, and suppose $x^{2e}=y^{2e}=0$ but $(xy)^e\ne0$. Then $|R|\ge2^{6e-3}$, in arbitrary characteristic. This strengthens the equicharacteristic endpoint lemma in Agent13 §5 as an absolute cardinality bound.

Pass to the subring $B=(\mathbb Z/2^n\mathbb Z)[x,y]$ of $R$ (with $2^n=0$), filter by the nilpotent ideal $I=(x,y)$, and take $G=\operatorname{gr}_I B$ over its cyclic coefficient ring $B/I\$. Its total additive length is $\log_2|B|\$. In a homogeneous quotient of a two-variable polynomial ring over a finite cyclic 2-power coefficient ring, fix a monomial order. For each degree-$d$ monomial $M$, let $a_M$ be the additive length of the coefficient ring modulo the ideal of leading coefficients of relations with leading monomial $M$ (include zero). The filtration by ordered monomials gives layer length $\sum_M a_M$. Multiplying relations by a variable shows $a_{XM},a_{YM}\le a_M$. Thus if $X^{2e}=Y^{2e}=0$, and some degree $D'>2e$ survives, a surviving monomial in that degree has both exponents between 2 and (2e-1). All its divisors survive with weight at least one. Counting them gives at least one in each extreme degree, two in the adjacent degrees and three in each interior degree $2,\ldots,D'-2$. The total length is at least $3D'-3\ge6e$.

Otherwise $D'=2e$, since $x^e y^e\ne0$. Choose an additive character $\lambda:G_{2e}\to\mathbb Q/\mathbb Z$ nonzero on $X^eY^e$; finite abelian group characters separate points. Quotient the homogeneous polynomial ring by the annihilating pairing ideal for $\lambda$, so the resulting layers $V_i$ pair nondegenerately with $V_{2e-i}$. Both groups inject into the other's character group, hence their lengths agree. This quotient has length no larger than $G$. We claim $\ell(V_2)\ge3$. If length at most two and exponent at most two, all degrees at least two are killed by 2. A nontrivial binary relation $aX^2+bXY+dY^2=0$ exists; raising to the $e$-th power in these degrees forces $b=0$ using $X^{2e}=Y^{2e}=0$ and $X^eY^e\ne0$. Raising to $e/2$ and multiplying by $X^e,Y^e$ then forces $a=d=0$, impossible. If $V_2$ is cyclic of order four, at least one of its three generating monomials generates the group. If either pure square generates, $(XY)^e$ is a multiple of a vanishing pure $2e$-th power. Otherwise (XY) generates and both pure squares are even multiples of it, so $(XY)^2=X^2Y^2=0$, also impossible.

For weighted monomial counts as above, a layer of length at most two at degree $j\ge2$ has at most two surviving monomials, and either both have weight one or the unique survivor has weight at most two. The immediate-divisor count in §1, or its two-variable version, proves the next layer also has length at most two: in the unique-survivor case only a pure successor is possible. Symmetry and $\ell(V_2)\ge3$ now force length at least three throughout degrees $2,\ldots,2e-2$. The two adjacent degrees have length at least two (a cyclic group of order two generated in degree one would give all positive-degree layers length at most one); the endpoints have length at least one. Summing gives (6e-3), as asserted.

## Review and scope

This is a proof candidate with explicit finite-length inequalities and no reliance on enumeration. The earlier preliminary message about $t^aJ^b\ne0$ without the quotient condition was withdrawn; (1) is the correct version, and is the only estimate used above. Independent review should focus on the stable two-dimensional operator lemma, the repeated-argument symmetry in §5, and the exact degree-twelve cancellation in §6. The endpoint bound in §7 is independent of the fixed-four case analysis. The manuscript claims neither external priority nor another verified original problem; both prior-art and independent-review gates remain open.
