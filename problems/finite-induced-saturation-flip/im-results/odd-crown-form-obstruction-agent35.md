# Odd crowns: exact binary-form obstruction and a general positive clique-join theorem

Agent 35, 2026-12-14, issue #4932. Author-level mathematical result. The obstruction below is to a specified host class, NOT to arbitrary finite saturation. The six-cycle is already positive by other methods, illustrating why this distinction matters.

## 1. No ordinary binary form certificate for an odd crown

Let $C_m=K_{m,m}$ minus a perfect matching, where $m\ge3$ is odd. Its adjacency matrix over $\mathbb F_2$ is
$$A=\begin{pmatrix}0&M\\M&0\end{pmatrix},\qquad M=I+J.$$
Both sides have $m$ coordinates, named $x_i,y_i$. The rank is $r=2m-2$ and the radical consists of pairs of constant vectors. The graph has distinct nonzero rows, as does its complement. Use the four exact form criteria [of A7](form-embedding-coronas-agent7.md): S, Q0, Q1, affine A, with the quadratic conventions $q_b(z)=\sum_{ij\in E(H)}z_i z_j+b\sum z_i$.

For S and Q0, the original crown embeds at dimension $r$ (for Q0 in its quotient Arf type, both types two dimensions higher), because $q_0$ vanishes on the radical. Deleting any edge $x_i y_j$, $i\ne j$, toggles two independent radical coordinate restrictions, hence increases rank to $r+2$. Thus no host of these types can exclude the original and contain the deletion witness. For Q1 the original has radical defect one, so embeds at $r+2$ in either sign. Again the rank of the deletion is too large for an excluding host.

For the affine case restrict to the even-coordinate space $E$. The radical is the span of the vector $(\mathbf1,\mathbf1)$: the original radical intersects $E$ in that one-dimensional subspace, and $E$ maps onto the entire polar quotient since the original radical includes odd vectors. Its restricted $q_0$ vanishes there, and restricted rank remains $r$. For a deleted edge $x_i y_j$ with $i\ne j$, let $f=x_i,g=y_j$. Their restrictions to the radical of $E$ agree and are nonzero. The vector $w=(e_j,e_i)$ belongs to $E$, satisfies $f(w)=0$ and has $q_0(w)=1$. Its polar functional is $f+g$ on $E$: multiplying by $A$ gives $f+g$ plus the total parity functional. The rank-one shear $T(z)=z+f(z)w$ therefore gives
$$q_0(Tz)=q_0(z)+f(z)g(z)+(q_0(w)+1)f(z)
=q_0(z)+f(z)g(z).$$
Thus the deletion has exactly the same restricted quadratic form up to isometry as the original. Its rows remain distinct and nonzero: same-side original rows differ in the two matching positions, so one toggle cannot identify them; opposite-side rows are supported in disjoint sides and both remain nonzero. It has exactly the same affine embedding threshold and sign. No affine host can distinguish them.

For the complement $D_m=\overline{C_m}$, the adjacency form is
$$A'=\begin{pmatrix}I+J&I\\I&I+J\end{pmatrix}.$$
Its radical is $K'=\{(x,x):\sum x=0\}$, of dimension $m-1$: its equations say $x+y=X\mathbf1=Y\mathbf1$ with $X,Y$ the two sums; summing and using odd $m$ gives $X=Y=0$. Hence rank is $m+1$. The radical is even and $q_0$ vanishes on it (the two same-side clique contributions cancel, and the matching contribution is $\sum x=0$); thus $q_1$ also vanishes. The only possible nonedge additions are $x_i y_j$, $i\ne j$. These coordinate restrictions to $K'$ are independent, since distinct coordinates on the even subspace of odd length $m\ge3$ are independent. Therefore such an addition raises rank by two. This rules out S,Q0,Q1 excluding hosts: the original embeds at its rank in the appropriate sign, both signs two dimensions higher.

For the affine form of $D_m$ the restricted radical is exactly $\{(x,x):x\in\mathbb F_2^m\}$: the radical on $E$ consists of vectors mapped by $A'$ to either zero or total parity, and $A'(x,x)=(X\mathbf1,X\mathbf1)$. Here $q_0(x,x)=X$, a nonzero radical defect, and restricted rank is $m-1$. The original embeds in dimension $m+1$ in either sign. The same nonedge addition has independent restrictions to this radical, increasing the restricted rank to $m+1$. Thus it cannot fit any excluding affine host. This proves the claimed obstruction in both orientations.

Finally, no nontrivial independent-bag blowup of *any* host can saturate a target without true twins: an internal-bag nonedge addition would have to create an induced target containing the two endpoints (otherwise it was already present); their outside neighborhoods in the new induced graph are identical, so they are true twins. The complementary assertion is that clique bags require false twins for internal deletion. Odd crowns and their complements have neither true nor false twins, so these two capacity refinements cannot rescue the four binary families. None of these facts implies that odd crowns have no finite saturated host.

## 2. A generic join-then-isolate theorem

Let $F$ be any nonempty graph with no isolates and distinct adjacency rows. Write $K_F=\ker A_F$ and $p$ for the total parity functional on it. For $a\ge2$ and $t\ge1$ let
$$H=(F\vee K_a)\sqcup tK_1.$$
Then $H$ admits a finite induced-saturated graph under any of these conditions:

* $a$ is odd and $p$ is nonzero on $K_F$;
* $a$ is even and $p$ vanishes on $K_F$;
* $a$ is even, $p$ is nonzero on $K_F$, and $q_0(F)|_{K_F}+(a/2\bmod2)p=p$.

In the last condition, for example, $q_0(F)|_{K_F}=0$ and $a=2\bmod4$ suffice; or $q_0(F)|_{K_F}=p$ and $a=0\bmod4$ suffice.

Proof. In the prefix $F\vee K_a$, write coordinates $(z,u)$ and $P=\sum z,U=\sum u_i$. Radical equations are
$$A_F z+U\mathbf1=0,\quad u_i=P+U.$$
For even $a$, these imply $U=0$, $z\in K_F$, $u_i=P$. Therefore every universal coordinate is regular if $p$ vanishes on $K_F$. The radical quadratic restriction of $q_0$ is $q_0(F)(z)+(a/2)P$: the cross term $PU$ is zero and the clique term is $\binom a2 P$. Under the third condition this is precisely a nonzero universal coordinate. For odd $a$ summing the equations gives $P=0$. If $p|_{K_F}\ne0$, pairing the old-coordinate equation with an odd radical vector gives $U=0$, hence $u=0$. Every universal coordinate is regular. Appending isolates preserves these assertions on old coordinates and adds only singular directions for $q_0$.

Take two true twins $x,x'$ in the universal clique and one terminal isolate $y$. In the regular cases use a regular vertex $x$ for adding $yx$. The graphs $H-xx'$ and $H-x$ retain exactly $t$ isolates; their maximum equal-row class sizes are at most $\max(t,2)$ and $t$, respectively, with nonzero equal rows for the deleted pair and unique row for the surviving universal. Indeed all old vertices see both selected universals, and all universals see the entire nonempty core. The graph $H+yx$ has exactly $t-1$ isolates and all other rows distinct, because its new leaf $y$ sees only $x$, unlike every old vertex. These verify the [terminal-isolate controlled-bag theorem](regular-twins-clique-quotient-agent35.md) for $t\ge2$: with $N=t-1$, all capacities meet its bounds. In the regular cases use $S(r+2)^{[N]}$, where $r=\operatorname{rank}A_H$; in the defect case use $Q_0(r+4,s)^{[N]}$ with $s$ the quotient sign after removing $x$.

For $t=1$ the ordinary (no-label) form hosts suffice. In the regular cases the original needs $r+2$ in S due to one isolate; deletion has rank $r-2$ and capacity two, while addition has rank $r$ and capacity one (no isolates, distinct rows). So S(r) excludes the original and contains both witnesses. In the defect case the original requires $r+4$ in Q0 (one defect plus one isolate capacity dimension), while deletion has rank $r$, defect zero, capacity two, and addition has rank $r+2$, defect zero, capacity one. Their quotient Arf signs agree: deleting the true-twin edge is the form of $H-x$ plus a singular direction, while the addition extends $H-x$ by a split plane coupling to the singular isolated vector $e_y$. Thus Q0(r+2,s) works. These two witnesses and pair transitivity prove the claim for $t=1$ as well.

## 3. Application and remaining question

For $F=C_m$ the radical parity is nonzero and $q_0|_{K_F}=0$. Therefore every odd crown threshold extension $C_m[1^a0^t]$ with $a\ge2$ not divisible by four and $t\ge1$ is positive. For $F=D_m$ the radical parity is zero; all $D_m[1^a0^t]$ with even $a\ge2,t\ge1$ are positive. Complementing gives all $C_m[0^a1^t]$ with even $a\ge2,t\ge1$. These are infinite families with explicit host constructions, despite the ordinary-form obstruction for the undecorated odd crown itself.

The undecorated odd crowns $m\ge5$ remain a concrete residual requiring a host outside the four binary form families or a genuine arbitrary-host obstruction. The generic join theorem has unbounded analytic proof. Exact small-order elimination for $m=3,5,7,9$ agreed with the stated undecorated form rank/defect comparisons and the two-run behavior; the proof does not depend on these checks. Independent review and scoped external priority confirmation pending; no new verified-original count.

## 4. A triple-isolate universal augmentation

There is another generic positive family with **no assumption about the old radical**. Let $F$ be any nonempty graph with distinct nonzero adjacency rows. For every odd $b\ge1$, the graph $F[0^31^b]$ is positive, as is every extension of it by a suffix starting zero, consisting of singleton zero-runs and arbitrary one-runs, ending one.

Proof. Evenize the old coordinates using one new zero, splitting off the block $0^31^b$. Its radical has zero universal coordinates and even parity on the three zero coordinates. Consequently deleting the edge from one zero vertex $y$ to one universal $u$ preserves rank (nonzero/zero radical restrictions), whereas adding the nonedge between two of the three zero vertices raises rank by two (their restrictions to the even triple are independent). If $r$ is the original rank, the original needs $r+4$ in S, because its three identical rows give capacity logarithm two. The deletion has rank $r$ and capacity logarithm at most one: two identical zero rows remain, the altered zero vertex is distinguished, and if $b=1$ it is isolated, which costs the same one dimension. The addition has rank $r+2$ and capacity logarithm zero: all rows are distinct and nonzero (the two altered zeros are now adjacent). Old nonzero distinct rows cannot coincide with the zero-run rows, which have no old core neighbors. Thus $S(r+2)$ excludes the original and contains both witnesses.

After a common suffix beginning zero the rank/parity recurrence synchronizes the radical parity states and preserves the rank gaps. The original retains its three-row class. With all later zero-runs singleton and terminal bit one, the addition still has distinct nonzero rows and the deletion has maximum class at most two: in the case $b=1$ the altered isolated zero can merge only with the first subsequently added zero, not a later zero-run separated by a universal. Every other row remains distinguished by its original neighbors or an intervening universal. Hence the same dimension rule at the new rank proves saturation. This includes $C_m[0001^b]$ for every odd $m,b$, and arbitrary indicated suffixes. A fixed-seed exact GF(2) regression on 500 random old graphs of order 3--9 (268 with distinct nonzero rows) and random indicated suffixes passed all 268 certificates; the unbounded proof is above.

