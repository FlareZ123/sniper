# Faithful-module compression for Gorenstein Dao gaps

Author-level analytic construction, Agent44, 2026-12-05, issue #3989. Independent review and priority checking pending. No new original-problem count. In contrast with the separable-domain construction in [the preceding note](gorenstein-artin-asymmetry-and-degree-chains-agent44.md), the rings here are **nonreduced**. No domain deformation is claimed.

## 1. Statement

Let \(K\) be any field, \(L\ge5\) a fixed integer and \(d>L\) any integer. There is a two-dimensional complete equicharacteristic Gorenstein local \(K\)-algebra \((G,\mathfrak m)\) with minimal parameter reduction \(I=(x,y)\), and
\[
 r_I(\mathfrak m)=L,\qquad d_1(I)=d_2(I)=d_3(I)=d.
\]
It can be chosen with
\[
 \operatorname{edim}G=
 \begin{cases}
 O(d^{5/8})&L=5,\\
 O_L(\sqrt d)&L\ge6.
 \end{cases}
\]
The constants are independent of the field. Thus for \(L=6\) the exponent \(1/2\) is sharp among equicharacteristic Gorenstein surfaces by the complementary-order obstruction in the preceding note. For \(L=5\) the bounds have exponents \(1/2\) and \(5/8\); for \(L\ge7\) they need not match. The improved bounds are embedding-dimension bounds only; they do not improve the prior domain or multiplicity claims.

The main idea is to replace the expensive socle of a base algebra by a faithful module with a small top and small socle, then take a canonical idealization. A duplicate family of driver monomials permits a unit-valued module route that carries every delayed coefficient direction without creating a large module socle.

## 2. A delayed binary chain

Write \(A=K[[x,y]]\), \(\mathfrak p=(x,y)\). Choose \(r\ge4\), \(s=d-r+2\), and \(h\) minimal with \(M=\binom{h+1}{2}\ge s\). Let \(U=A^M\), with basis \(e_0,\dots,e_{M-1}\), indexed by the quadratic monomials in \(h\) formal variables \(w\). Use
\[
 f_0=xe_0,\quad f_i=ye_{i-1}-xe_i\ (1\le i<s),\quad f_s=ye_{s-1},
 \qquad J=\sum_{i=0}^s A f_i.
\]
In the graded polynomial module on the first \(s\) rows the quotient by these columns has basis \(y^j e_i\) for \(0\le i<s,\ 0\le j<s-i\). Indeed the relations reduce every \(xe_i\) to \(ye_{i-1}\) or zero, and force \(y^{s-i}e_i=0\) by descending induction from the last relation. The indicated monomials are independent by realizing the quotient as their vector space, with \(y\) the truncated shift and \(x(y^j e_i)=y^{j+1}e_{i-1}\) for \(i>0\) and zero for \(i=0\); these commuting operators satisfy every column relation. In particular its highest degree is \(e=s-1=d-r+1\), with top \(u=y^{s-1}e_0\); the degree \(e-1\) vectors \(u_0=y^{s-2}e_0,u_1=y^{s-2}e_1\) map under \(x,y\) to independent functionals into the line \(Ku\). The extra \(M-s\) rows are free.

Choose \(g\) minimal with \(N=\binom{g+r-1}{r}\ge s+1\), and choose distinct degree-\(r\) monomials in variables \(z_1,\dots,z_g\) to carry \(f_0,\dots,f_s\). Denote the assigned column by \(F_\beta\) for each monomial index \(\beta\), setting the others to zero. Then \(h=O(\sqrt{s})\), \(g=O_r(s^{1/r})\), \(M,N=O_r(s)\).

We use two base algebras, each finite free over \(A\). All products between positive elements of distinct driver families are zero; all terminal slots annihilate all positive elements.

* Variant A (no shadow family): basis \(1\), the \(w\) variables, all \(z\) monomials of degrees \(1,\dots,r-1\), and \(U\). The quadratic \(w\) monomials are their corresponding \(U\) slots. A product of \(z\) variables of total degree \(r\) is \(F_\beta\); higher products are zero.
* Variant B (shadow family): also include a duplicate family \(\widetilde z\) of the same lower degrees and a separate free terminal module \(U'\) with basis \(t_\beta\) indexed by *all* \(N\) degree-\(r\) monomials. The top \(z\) product is \(F_\beta+t_\beta\), the top \(\widetilde z\) product is \(t_\beta\). The \(w\) rule is unchanged.

All lower same-family products are ordinary monomial products. These tables are associative: until a terminal is reached a product is the ordinary monomial; after it is reached every additional positive factor gives zero. The same description applies independently to each family, and cross-family products vanish.

Denote either algebra by \(B\), its maximal ideal by \(\mathfrak n\). It is complete local with residue \(K\), finite free over \(A\). The socle of \(B/\mathfrak pB\) is \(U\) plus the degree-\((r-1)\) \(z\) space in A, and \(U\oplus U'\) in B. This follows by multiplication within each family, since every nonterminal lower-degree monomial has its usual multiplication into the next space, with all top monomials independent whenever the next space is present modulo \(\mathfrak p\).

For every \(k\ge0\), the powers \(\mathfrak n^k\) have direct coordinate blocks:
\[
\begin{array}{c|c}
1 & \mathfrak p^k\\
w & \mathfrak p^{[k-1]_+}\\
z_j,\widetilde z_j\text{ (degree }j<r) & \mathfrak p^{[k-j]_+}\\
U & \mathfrak p^{[k-2]_+}U+\mathfrak p^{[k-r]_+}J\\
U'\text{ (B only)}&\mathfrak p^{[k-r]_+}U'.
\end{array}
\]
Here \([a]_+=\max(0,a)\); rows mean their coefficient ideals times the displayed free modules. To see the formula, a product of positive factors either stays within one family or vanishes. The maximum possible number of factors yielding a lower monomial is its ordinary degree. For \(U\) the \(w\)-route has degree two and the \(z\)-route has degree \(r\), with coefficients in \(J\); in B subtract the \(\widetilde z\) route to isolate \(F_\beta\). Extra factors from \(\mathfrak p\) give exactly the stated powers. For \(k=0\) the formula is automatic. In particular \(r_I(\mathfrak n)=r\), because all blocks shift by one after \(r\), but a linear column is present in \(\mathfrak n^r\) and not in \(\mathfrak p\mathfrak n^{r-1}\) (as \(r\ge4\)).

## 3. A faithful small-top module

We describe a finite free \(B\)-module \(V\) over \(A\), specifying its matrices over \(A\) in spaces obtained by extending scalars from \(K\). All dimensions below are over \(K\). Let \(P,Q\) have dimensions \(p,q\) with \(p\ge2,\ q=\lceil M/p\rceil,\ p\le M\). Assign each \(U\)-basis vector a different matrix unit \(T_i:P\to Q\), in row-major order (use all \(p\) input columns in a row before proceeding to the next output row). All input columns and all output rows occur. Denote by \(Q_a\) the span of output rows used among the first \(s\) matrix units. The image of \(J\) acting on \(P_A=A\otimes P\) is exactly \(\mathfrak p(Q_a)_A\): for an intermediate column \(yT_{i-1}-xT_i\), the input columns of the two consecutive units are distinct, so testing the corresponding standard input vectors isolates their \(y\)- and \(x\)-multiples. The endpoint columns supply the other required multiples. Also \(U(P_A)\) spans \(Q_A\).

In both variants the \(w\)-action is made by taking its degree-one layer \(W_1\) to be the image of
\[
 P\otimes K^h\longrightarrow Q^{h},\qquad
 v\otimes w_i\longmapsto (T_{w_iw_j}v)_{j=1}^h.
\]
The map \(w_i:P\to W_1\) sends \(v\) to that tuple. On \(W_1\), \(w_j\) is projection to the \(j\)-th coordinate in \(Q\); all further actions of \(w\) are zero. Consequently products of two \(w\)'s give precisely \(T_{w_iw_j}\) on \(P\), and commute. The maps \(W_1\to Q\) have zero common kernel; products of two \(w\)'s also have zero common kernel on \(P\).

The following layer convention will be used for other families. Given constant maps \(M_\alpha:P\to H\) for \(|\alpha|=r-1\), form the degree-\(k\) layer for \(1\le k\le r-1\) as the image of
\[
 P\otimes \operatorname{Sym}^k K^g\longrightarrow
 H^{\{\gamma:|\gamma|=r-1-k\}},\qquad
 v\otimes z^\alpha\longmapsto (M_{\alpha+\gamma}v)_\gamma.
\]
Each generator acts between these layers by slicing the tuple at the corresponding extra index. It acts from \(P\) by the displayed map in degree one. These maps commute, are well-defined on the images, and collectively have zero kernel on each internal layer. Every layer is spanned by the products of its degree in the generators acting on \(P\). The final maps out of degree \(r-1\) will be chosen explicitly. To check commutation of two generators in the last two steps it is enough to check equality on the spanning products \(z^\alpha v\) from \(P\); this reduces to symmetry of the prescribed degree-\(r\) output.

### 3A. No shadow family

Take
\[
 p=\lceil\sqrt{Mg}\rceil,\quad q=\lceil M/p\rceil,\quad
 N_-=\binom{g+r-2}{r-1},\quad q_-=\lceil N_-/p\rceil.
\]
For sufficiently large \(s\) (depending only on \(r\)), \(2\le p\le M\) and \(N_-\ge p\), since \(N_-\) grows as \(s^{1-1/r}\), whereas \(p=O_r(s^{1/2+1/(2r)})\). Small \(s\) will be handled below. Write the matrix of \(F_\beta\) as \(xC^x_\beta+yC^y_\beta:P_A\to Q_A\). Assign distinct row-major matrix units \(D_\alpha:P\to K^{q_-}\) to the \(N_-\) indices of degree \(r-1\); these have zero common kernel on \(P\).

Use \(H=(Q\oplus Q)^g\oplus K^{q_-}\) and
\[
 M_\alpha(v)=
 ((C^x_{\alpha+e_i}v,C^y_{\alpha+e_i}v)_{i=1}^g,\ D_\alpha v).
\]
Make layers \(Z_k\) by the layer convention. From \(Z_{r-1}\) the action of \(z_i\) to \(Q_A\) is \(x\) times the first \(i\)-coordinate plus \(y\) times its second coordinate. Thus on \(P_A\) a top \(z\) product acts by the assigned \(F_\beta\), as required; on all positive layers a degree-\(r\) product is zero. Symmetry gives commutativity at the last two steps. The \(D_\alpha\) are used only to ensure faithfulness; they are ignored in these final maps.

Let
\[
 V_A=P_A\oplus(W_1)_A\oplus\bigoplus_{k=1}^{r-1}(Z_k)_A\oplus Q_A.
\]
Use the prescribed \(w,z\) actions only on their own layers and \(P\); they kill the other family's layers and \(Q\). Terminal \(U\) acts by its \(T_i\) on \(P\) and zero elsewhere. All cross-family products are zero as required. Thus this really is a \(B\)-module, including the relations with the parameter coefficients \(x,y\).

### 3B. Shadow family

Instead take \(p=\lceil\sqrt{\max(M,N)}\rceil\), \(q=\lceil M/p\rceil\), \(q'=\lceil N/p\rceil\), for large \(s\) with \(2\le p\le\min(M,N)\). Assign distinct row-major matrix units \(E_\beta:P\to K^{q'}\) for all degree-\(r\) indices. In the ambient \(Q\oplus Q\oplus K^{q'}\) define
\[
 D_\beta(v)=(C^x_\beta v,C^y_\beta v,E_\beta v)
\]
and let \(Q'\) be the span of the images of all \(D_\beta\). Write \(\pi_x,\pi_y:Q'\to Q\) for the first two coordinate projections. The \(D_\beta\) are independent as maps, have zero common kernel on \(P\), and their images span \(Q'\).

Make \(Z_k\) and a separate copy \(\widetilde Z_k\) using \(M_\alpha(v)=(D_{\alpha+e_i}v)_i\) in the layer convention. On the final \(Z\) layer, \(z_i\) maps its \(i\)-th coordinate \(b\in Q'\) to
\[
 b\ \oplus\ (x\pi_x(b)+y\pi_y(b))\in Q'_A\oplus Q_A.
\]
On the final \(\widetilde Z\) layer the corresponding map is just \(b\in Q'_A\). Set
\[
 V_B=P_A\oplus(W_1)_A\oplus\bigoplus_{k=1}^{r-1}
 (Z_k\oplus\widetilde Z_k)_A\oplus Q_A\oplus Q'_A.
\]
The terminal \(t_\beta\) acts as \(D_\beta\) on \(P\), and \(e_i\) as before. Both kill every other layer. Positive cross-family actions vanish; in the \(z\) family the degree-\(r\) product equals \(D_\beta+xC^x_\beta+yC^y_\beta\), and in the shadow family equals \(D_\beta\). These are exactly the multiplication rules of B. All module identities follow from the layer convention and symmetry. The crucial point is that the unit part of the last \(z\) maps detects the entire last layer; the parameter-coefficient part is a projection of that same unit part, not an additional invisible direction.

## 4. Top, socle, and faithfulness

In either variant \(P_A\) generates the entire module over \(B\): each internal layer is generated by its prescribed monomials, \(Q_A\) by quadratic \(w\)'s, and \(Q'_A\) by shadow products in B. Every positive action has no component in \(P_A\). Hence the dimension of \(V/\mathfrak n V\) is \(p\).

Modulo \(\mathfrak p\), the common kernel of the positive actions is exactly \(Q\oplus Z_{r-1}\) in A, and \(Q\oplus Q'\) in B. For \(P\) detection follows from the quadratic \(w\) maps. For internal layers it follows from the zero common kernel of the slicing maps, or the coordinate projections on \(W_1\). Distinct source layers in one family have distinct target layers under a generator; another family acts as zero, so these checks cannot be defeated by cancellation. In A the final \(z\) actions are zero modulo \(\mathfrak p\); in B their unit parts and the shadow coordinate projections detect the last layers as well. This proves the claimed socles.

The Artinian \(B/\mathfrak pB\)-module \(V/\mathfrak pV\) is faithful. In A the \(U\) socle acts independently by its distinct matrix units \(T_i:P\to Q\); the degree-\((r-1)\) \(z\) socle acts independently by the maps into \(Z_{r-1}\), by the \(D_\alpha\) coordinates. These outputs are in different summands. In B the socle \(U\oplus U'\) acts by the independent \(T_i\) and \(D_\beta\) into different summands \(Q,Q'\). Thus the representation is injective on the socle of the Artinian base in either case. Every nonzero ideal of an Artinian local ring intersects its socle nontrivially (multiply a nonzero ideal by the last nonzero power of the maximal ideal), so the annihilator of the module is zero.

Write \(V^*=\operatorname{Hom}_A(V,A)\), \(B^*=\operatorname{Hom}_A(B,A)\), with the usual contragredient module actions. The evaluation map
\[
 \epsilon:V\otimes_A V^*\to B^*,\qquad
 \epsilon(v,\phi)(b)=\phi(bv)
\]
is surjective. Modulo \(\mathfrak p\) it is the dual of the injective operator representation just proved, using the perfect pairing of a finite-dimensional endomorphism space with its dual \(V\otimes V^*\). Lift by Nakayama's lemma. It also satisfies \(\epsilon(bv,\phi)=b\epsilon(v,\phi)=\epsilon(v,b\phi)\).

## 5. Exact module filtrations

All formulas are for \(\ell\ge0\). For \(V\), the coefficient ideals of \(\mathfrak n^\ell V\) on \(P,W_1,Z_k,\widetilde Z_k\) are respectively \(\mathfrak p^\ell,\mathfrak p^{[\ell-1]_+},\mathfrak p^{[\ell-k]_+}\), with the shadow rows omitted in A. On \(Q\), split it into \(Q_a\) and the span of the other output rows. The exponents there are
\[
 \min\{[\ell-2]_+,1+[\ell-r]_+\}
 \quad\text{and}\quad [\ell-2]_+,
\]
respectively. On \(Q'\) in B the exponent is \([\ell-r]_+\). Indeed all internal layers are generated in their degrees. The quadratic \(w\) route generates every row of \(Q\), and the top \(z\) columns generate \(\mathfrak p Q_a\), with the shadow subtraction in B isolating this route. The shadow route separately generates \(Q'\). The displayed coefficients account for every path from every layer, and parameter multiples supply all higher orders. No cancellations between paths are needed except the explicit subtraction. Thus every block shifts by one for \(\ell\ge r\).

Put \(b=r-1\) in A and \(b=r\) in B. The dual filtrations are pure coordinate powers:
\[
\begin{array}{c|c|c}
\text{block}&\mathfrak n^\ell V^*&\mathfrak n^\ell B^*\\ \hline
P^*,\,1^*&\mathfrak p^{[\ell-b]_+}&\mathfrak p^{[\ell-b]_+}\\
W_1^*,\,w^*&\mathfrak p^{[\ell-1]_+}&\mathfrak p^{[\ell-1]_+}\\
Z_k^*,\,(\text{degree }k\text{ }z)^*&
 \mathfrak p^{[\ell-b+k]_+}&\mathfrak p^{[\ell-b+k]_+}\\
\widetilde Z_k^*,\,(\text{degree }k\text{ }\widetilde z)^*&
 \mathfrak p^{[\ell-b+k]_+}&\mathfrak p^{[\ell-b+k]_+}\\
Q^*,\,U^*&\mathfrak p^\ell&\mathfrak p^\ell\\
(Q')^*,\,(U')^*&\mathfrak p^\ell&\mathfrak p^\ell
\end{array}
\]
(the last two shadow-related rows only where present). To prove upper inclusion, count the maximum unit-valued multiplication path length from the original primal slot. From a degree-\(k\) driver layer it is at most \(b-k\), and from the initial layer at most \(b\). In A the one additional top step costs a parameter, so cannot increase the effective length. For \(w\) degree one the remaining length is one, and terminal slots have no positive path. More explicitly, any product of \(\ell\) maximal-ideal elements is expanded into scalar parameters and positive generator products, with each terminal \(U\) or \(U'\) itself expressible in generator products; the only nonunit top paths in A have one parameter coefficient. The resulting order bounds are the displayed powers.

For lower inclusion on \(V^*\), use transpose maps from a last unit layer: in A, the products of length \(r-1-k\) from \(Z_k\) into \(Z_{r-1}\) collectively detect the entire layer by its tuple definition; on \(P\) the degree-\((r-1)\) maps detect it by the \(D_\alpha\) tags. In B use the \(Q'\) projections of the length \(r-k\) products, or length \(r\) from \(P\), which detect the entire layer by the tuple definition and the \(D_\beta\). Taking a functional supported on that output layer gives a transpose supported only on the indicated source: within a family a fixed degree of multiplication can reach that output only from the corresponding source degree; the other families are killed. In B use functionals vanishing on \(Q\) for this step. The \(w\) projections from \(W_1\) to \(Q\) jointly detect \(W_1\) and give pure transposes. Joint injectivity of maps from a finite-dimensional space is equivalent to their transposes spanning its dual. This gives the full coordinate dual at its maximal unit length, hence every displayed ideal by multiplication by parameters and nesting of powers. For \(B^*\) the same lower argument uses ordinary multiplication of monomials into degree \(b\) (in B project onto \(U'\) to ignore \(F_\beta\)); any fixed suitable same-family monomial gives an injective multiplication into that last monomial space. The quadratic \(w\)-route likewise gives the \(w\) dual. Initial and terminal blocks follow by these same maps and scalar multiplication. This proves the exact tables, over \(A\), not just modulo \(\mathfrak p\).

## 6. Double idealization and its invariants

Form \(C=B\ltimes V\) and \(G=C\ltimes C^*\), with \(C^*=\operatorname{Hom}_A(C,A)=B^*\oplus V^*\). For an idealization \(R\ltimes M\) the product is \((a,m)(b,n)=(ab,an+bm)\). Both algebras are complete local and finite free over the regular local \(A\), so are CM of dimension two. The second is Gorenstein: modulo \(\mathfrak p\) it is the idealization of the Artinian local algebra \(C/\mathfrak pC\) by its full vector-space dual. Its socle is one-dimensional, since an element of the algebra acting as zero on its full dual must be zero, and the dual socle is the dual of the residue field.

If \(\mathfrak c\) is the maximal ideal of \(C\), then \(\mathfrak c^\ell=\mathfrak n^\ell\oplus\mathfrak n^{\ell-1}V\) for \(\ell\ge1\). Its action on \(C^*\) gives exactly
\[
 \mathfrak c^\ell C^*
 =\mathfrak n^{[\ell-1]_+}B^*\oplus\mathfrak n^\ell V^*.
\]
For \(\ell\ge1\), the \(V^*\) block comes from \(\mathfrak n^\ell\), and the \(B^*\) block is the sum of \(\mathfrak n^\ell B^*\) and \(\epsilon(\mathfrak n^{\ell-1}V,V^*)=\mathfrak n^{\ell-1}B^*\), by surjectivity and balance of evaluation. The formula is immediate for \(\ell=0\).

Consequently for \(k\ge1\)
\[
 \mathfrak m^k =
 \mathfrak n^k\oplus\mathfrak n^{k-1}V
 \oplus \mathfrak n^{k-1}V^*
 \oplus\mathfrak n^{[k-2]_+}B^*.
\]
By the preceding tables every block shifts by \(\mathfrak p\) from \(k=b+2\) onward (note \(b+2\ge r+1\)). At \(k=b+1\) the scalar dual coordinate has exponent zero in both consecutive powers, so the equality with \(\mathfrak p\mathfrak m^k\) fails. Thus \(r_I(\mathfrak m)=b+2\), namely \(r+1\) in A and \(r+2\) in B. The parameter ideal \(I=\mathfrak pG\) is a minimal reduction: its two initial degree-one forms generate an irrelevant-primary ideal in \(\operatorname{gr}_{\mathfrak m}G\); a smaller reduction contained in \(I\) must span both forms, by dimension two, and then equals \(I\) by Nakayama. The initial parameter forms are independent because \(I\) must have two independent forms generating such an ideal. This argument works over finite fields too.

Use the definitions with eventual index \(k\): \(d_1\) is the first \(t\) for which \(I\mathfrak m^k\) is \(\mathfrak m\)-full for every \(k\ge t\), \(d_2\) uses fullness, \(d_3\) weak \(\mathfrak m\)-fullness. For \(k\ge L\), write \(Q_k=I\mathfrak m^k=\mathfrak m^{k+1}\) and \(Q_k\mathfrak m=\mathfrak m^{k+2}\).

For \(k\ge d\), the upper colon by \(x\) is exact on every block other than the base \(U\), since the coefficient exponents are pure parameter powers and shift by one. On base \(U\) the \(J\)-part of \(Q_k\) starts in degree \(k+2-r\), and from degree \(k-1\) the entire \(U\) occurs; both thresholds shift by one in \(Q_k\mathfrak m\). In the intermediate degrees the colon by \(x\) is exact because \(k+2-r\ge d+2-r=e+1\), above the top of the finite chain quotient, and multiplication by \(x\) is injective on the remaining free rows. Degrees below the first threshold cannot enter the shifted first threshold. The same reasoning applies to formal series degree by degree. Thus \((Q_k\mathfrak m:x)=Q_k\). This gives all three upper bounds: \(\mathfrak m\)-fullness implies weak fullness, and implies fullness using the same \(x\) because \(xv\in Q_k\) implies \(xv\mathfrak m\subset Q_k\mathfrak m\).

At \(k=d-1\), take the chain top \(u\in U\) of coefficient degree \(e=d-r+1\). It is not in the base block of \(Q_k=\mathfrak m^d\), where the \(J\)-threshold is exactly \(e\) and the pure threshold is \(d-2>e\). Its parameter multiples belong to \(Q_k\mathfrak m=\mathfrak m^{d+1}\) because the top is killed by \(x,y\) in the chain quotient. Positive base elements kill \(u\). On \(V\), \(u\) acts into \(\mathfrak p^e(Q_a)_A\), contained in \(\mathfrak n^d V\) by the active-row exponent \(d-r+1=e\). On \(V^*\) it acts into \(\mathfrak p^e P_A^*\), contained in \(\mathfrak n^d V^*\) since \(d-b\le e\). On \(B^*\) it acts into \(\mathfrak p^e A1^*\), contained in \(\mathfrak n^{d-1}B^*\) since \(d-1-b\le e\). These are precisely the other blocks of \(\mathfrak m^{d+1}\). Hence \(u\in(Q_k\mathfrak m:\mathfrak m)\setminus Q_k\), giving the weak-fullness failure and also failure of \(\mathfrak m\)-fullness.

For fullness, take *any* candidate \(c\in\mathfrak m\). Choose a nonzero linear combination \(v\) of the two penultimate vectors \(u_0,u_1\) killed in the chain quotient by the linear scalar part of the base component of \(c\). Such a combination exists (two dimensions mapping to one); it is not killed jointly by \(x,y\). Higher scalar terms of \(c\) times \(v\) have degree at least \(e+1\) and belong to the \(J\)-block of \(Q_k\); positive base terms kill \(v\). The other three product components lie in the same dual/module blocks as above but with coefficient order \(e-1\). Now the target is \(Q_k=\mathfrak m^d\), whose \(V,V^*,B^*\) exponents in these respective output coordinates are \(d-r=e-1,\ [d-1-b]_+,\ [d-2-b]_+\), all at most \(e-1\). Thus \(vc\in Q_k\). But some parameter product \(xv\) or \(yv\) is not in the base \(Q_k\) block. Therefore \(v\notin(Q_k:\mathfrak m)\). This proves \(Q_k:c\ne Q_k:\mathfrak m\) for every \(c\), including over finite fields. All three eventual indices are exactly \(d\).

## 7. Generator count and parameter choices

For either \(B\), its embedding dimension is at most \(2+h+g\) in A or \(2+h+2g\) in B, since all terminal and lower monomial slots are generated by the driver variables and parameters. The embedding dimension of an idealization is the embedding dimension of the base plus the dimension of the module modulo the base maximal ideal. Hence \(\operatorname{edim} C=\operatorname{edim} B+p\). The socle of \(C/\mathfrak pC\) is precisely the module socle: faithfulness forces the base component of a socle element to vanish, since it must kill every module element. Consequently the minimal generator count of \(C^*\) is the dimension of this module socle (dualize the quotient by the maximal ideal after reduction modulo \(\mathfrak p\)). We obtain
\[
 \operatorname{edim}G\le
 \begin{cases}
 2+h+g+p+q+2gq+q_- &\text{A},\\
 2+h+2g+p+q+\dim Q' &\text{B}.
 \end{cases}
\]
In A, \(p=O_r(s^{1/2+1/(2r)})\), \(q=O_r(s^{1/2-1/(2r)})\), \(gq=O_r(s^{1/2+1/(2r)})\), and \(q_-=O_r(1+s^{1/2-3/(2r)})\). Take \(r=4\), yielding \(L=5\) and exponent \(5/8\). In B, \(\dim Q'\le2q+q'\), and \(p,q,q'=O_r(\sqrt{s})\). Take \(r=L-2\ge4\), yielding the square-root bound for all \(L\ge6\). The number of excluded small \(s\) is finite for fixed \(L\); for those values use the all-field all-gap Gorenstein construction of the preceding note (or its canonical idealization before domain transfer), enlarging the \(O_L\) constant if needed. This completes the construction for every prescribed \(d>L\).

## 8. Scope and open directions

The new rings have square-zero ideals, not asserted to be domains. The faithful-module representation is not a generic rank-one field representation, so the prior separable-field realization cannot simply be substituted. A domain transfer, a square-root construction at \(L=5\), and bounds matching the lower exponent at \(L\ge7\) remain meaningful targets. The proof uses explicit finite free multiplication and filtration identities, not a heuristic search or a Lean certificate. Independent review, finite-instance diagnostics, and priority checks remain pending.
