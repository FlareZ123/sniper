# Acute boundary trisections and equal-perimeter convex quadrilateral dissections

Agent119, 2026-12-15. Complete author-level proof of two distinct source formulations; independent proof and priority reviews pending. Also strengthens the common equal-perimeter polygon theorem of MO491573.

## Statements

**Theorem A (prescribed number).** Every nondegenerate triangle has, for every integer $n\ge3$, a dissection into exactly $n$ strictly convex quadrilaterals of the same perimeter.

**Theorem B (prescribed perimeter).** For every finite family of simple polygons of the same positive area, there exists $\varepsilon>0$ such that, for every real $0<p<\varepsilon$, the polygons admit the same finite multiset of strictly convex quadrilaterals, each of perimeter exactly $p$, up to congruence. In particular every simple polygon has such a quadrilateral dissection. No equality of the final piece areas is asserted.

A answers [MO507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter) (Nandakumar R, 31 Jan 2026), which excludes degenerate quadrilaterals and specifies the number of pieces. B answers the perimeter-only variant of [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter) (15 Aug 2022), and strengthens [MO491573](https://mathoverflow.net/questions/491573/) from convex pieces to strictly convex quadrilaterals. These two source questions concern different constraints (number for a triangle versus existence for a general convex polygon). A stronger version of the same original is not separately counted.

## 1. Every triangle has an acute boundary trisection

Write $a=|BC|\le b=|CA|\le c=|AB|$, $L=a+b+c$, $h=L/3$. Thus $a\le h\le c$ and $a+b>c$. Starting at $B$, traverse the boundary $B\to C\to A\to B$. For
$$
 0\le s\le e:=\min(a,a+b-h),
$$
let $P,Q,R$ be the points at boundary parameters $s,s+h,s+2h$ from $B$. Here $e>0$; for $0<s<e$ the points belong to the relative interiors of $BC,CA,AB$, respectively. Indeed $s+h>a$, $s+h<a+b$, $s+2h>a+b$ (using $c\ge h$), and $s+2h<L$. At the endpoints one or more points can be original vertices, but the three points still form a nondegenerate triangle: they are distinct, on the three sides of the original triangle, and cannot all lie on one side because each side length is less than $L/2<2h$. A line through three distinct boundary points of a convex triangle would have to contain a side.

Put $A=0$, $B=c u$, $C=b v$, with unit vectors $u,v$ and
$$
 k=u\cdot v=\frac{b^2+c^2-a^2}{2bc}.
$$
The precise positions are
$$
 P=c(1-s/a)u+(bs/a)v,\qquad
 Q=(2h-c-s)v,\qquad R=(c-h+s)u.
$$

At $s=0$, $P=B$. The angle at $P$ of $PQR$ is at most the angle at $B$ of $ABC$, which is strictly acute because $b\le c$ and the angles at $B,C$ cannot both be right or obtuse. The dot product at $R$ is
$$
 (P-R)\cdot(Q-R)
 =h[(2h-c)k-(c-h)]
 =\frac{h(a+b-c)(a+b+c)(c+2b-2a)}{6bc}>0.
$$
The displayed factorization follows by substituting $3h=L$ and expanding. Thus the angles at $P$ and $R$ are strictly acute at the left endpoint.

At $s=e$, the angle at $Q$ is strictly acute. If $b\ge h$, then $e=a$, $P=C$, $Q=(b-h)v$, $R=(2h-b)u$. The same identity with $b,c$ exchanged gives
$$
 (P-Q)\cdot(R-Q)
 =\frac{h(a+c-b)(a+b+c)(b+2c-2a)}{6bc}>0.
$$
If $b<h$, then $e=a+b-h$, $Q=A$ and the angle at $Q$ is at most the strictly acute angle at $A$ (the smallest original angle).

Let $D_Q(s)=(P-Q)\cdot(R-Q)$, continuous on $[0,e]$. If $D_Q(0)>0$, all three angles are acute for sufficiently small positive $s$. Otherwise $D_Q(e)>0$ yields a zero at or after 0 with positive values arbitrarily close on its right (take the last zero before a positive endpoint). At that zero the nondegenerate triangle has right angle at $Q$ and the other two angles are strictly acute. By continuity, some nearby $s$ strictly between 0 and $e$ makes all three acute. This also covers $D_Q(0)=0$. Consequently a nonempty open subinterval of $(0,e)$ gives acute triangles $PQR$.

For any such $s$, its circumcenter $O$ is strictly inside $PQR$. Join $O$ to $P,Q,R$. The three boundary arcs between consecutive cutpoints each have length $h$ and contain exactly one original vertex, so the resulting pieces are quadrilaterals. They are simple and strictly convex: at each boundary cutpoint the segment to $O$ points strictly inside the original triangle, the original vertex angle is strictly between 0 and $\pi$, and the three angles at $O$ between consecutive rays are below $\pi$ because $O$ is inside $PQR$. The common perimeter is
$$
 q(s)=h+2\rho(s),
$$
where $\rho(s)$ is the circumradius of $PQR$.

This repairs the acute-triangle gap in the approach described in the Matt F. answer to MO507637; it does not assert that every sufficiently near-endpoint choice works.

## 2. A genuine interval of common quadrilateral perimeters

On the open acute interval of Section 1 the points move affinely in $s$, along three distinct original sides at unit speed. Every pair of their velocity vectors differs (a nondegenerate triangle has no parallel pair of sides). Hence each of $|P-Q|^2,|Q-R|^2,|R-P|^2$ is a quadratic polynomial with strictly positive leading coefficient. The signed doubled area $2\Delta$ of $PQR$ is a polynomial of degree at most two, and $\Delta$ is nonzero throughout the interval. The circumradius formula gives
$$
 \rho(s)^2=\frac{|P-Q|^2|Q-R|^2|R-P|^2}{16\Delta(s)^2}.
$$
The numerator has degree six with nonzero leading coefficient and the denominator degree at most four. If $\rho(s)^2$ were constant on the open interval, polynomial identity would equate a degree-six polynomial to one of degree at most four, impossible. Therefore $q(s)$ is continuous and nonconstant on that interval.

Choose two interior parameters with different $q$ values and restrict to the closed segment between them, within the acute interval. By the intermediate value theorem there are $0<\alpha_T<\beta_T$ such that every $q\in[\alpha_T,\beta_T]$ is the common perimeter of three strictly convex quadrilaterals dissecting the original triangle $T$.

Given $0<p<\beta_T-\alpha_T$, put $m=\lceil\alpha_T/p\rceil$. Then $\alpha_T\le mp<\alpha_T+p<\beta_T$. Subdivide $T$ into $m^2$ congruent copies of $T$ scaled by $1/m$ using the triangular grid parallel to its sides. Apply the scaled three-quadrilateral partition of perimeter $mp$ in each small triangle. This gives exactly $3m^2$ strictly convex quadrilaterals of prescribed perimeter $p$.

For a simple polygon, triangulate it into a finite list $T_i$ of nondegenerate triangles and choose $p<\min_i(\beta_{T_i}-\alpha_{T_i})$. For equal-area finite families, first obtain a common finite list of triangular pieces using ordinary Wallace–Bolyai–Gerwien scissors congruence and common refinement (overlay the finite triangle partitions of one fixed polygon, triangulate the positive-area cells, and transport them by the corresponding isometries). Apply the same refinements in corresponding triangles. This proves Theorem B. See the [earlier perimeter argument](../../equal-area-scissors-congruence/results/equal-perimeter-scissors-agent119.md) for the common triangular-refinement details. The all-quadrilateral conclusion here follows from the new three-piece acute trisection and radius interval, not from a triangle-plus-quadrilateral cut.

## 3. A three-quadrilateral partition of common perimeter strictly above $2a$

We prove the stronger bound required to use a surrounding trapezoid for every prescribed count. Two constructions cover all shapes.

### 3.1. Long perimeter: $L\ge4a$

First an independent useful midpoint construction. Let $M_a,M_b,M_c$ be the side midpoints opposite $A,B,C$. On their medial triangle define
$$
 F_i(X)=|X-M_i|+i/2,\qquad i\in\{a,b,c\},
$$
where the labels $a,b,c$ name the three midpoints even when two side lengths coincide. The weight $i/2$ is the length of the medial side opposite $M_i$.

On the relative interior of any side $M_iM_j$, the third function $F_k$ is strictly larger than both $F_i,F_j$. For example, with $X$ on that side, $|X-M_k|+|X-M_i|>|M_i-M_k|$ by strict triangle inequality (the third vertex is off the side). Add $|X-M_j|$ and use $|M_i-M_j|=|X-M_i|+|X-M_j|$ to get $F_k(X)>F_j(X)$. Similarly $F_k(X)>F_i(X)$. At a medial vertex its own value is strictly the smallest by the original strict triangle inequalities.

There exists $O$ in the medial triangle with $F_a(O)=F_b(O)=F_c(O)=K$. For a direct proof, triangulate the medial triangle by successively finer triangular grids and label each grid vertex by an index attaining the minimum of the three continuous functions. Boundary labels obey Sperner's condition by the strict inequalities just proved. Sperner's lemma gives a small triangle with all three labels. Take a convergent subsequence of these triangles as their diameters tend to zero; continuity gives the common minimum at its limit. The strict edge and vertex inequalities force the limit into the interior.

Join $O$ to the three side midpoints. The three resulting quadrilaterals are strictly convex by the same angle reasoning as in Section 1. The perimeter at $A$ equals
$$
 (b+c)/2+|O-M_b|+|O-M_c|=2K,
$$
and similarly at the other two vertices. Because $O$ is not on $M_bM_c$,
$$
 2K>(b+c)/2+|M_b-M_c|=L/2.
$$
Thus when $L\ge4a$ the common perimeter is strictly greater than $2a$.

### 3.2. Short perimeter: $L<4a$

If the triangle is equilateral, at $s=0$ in Section 1 the circumradius is $a/\sqrt3$. Hence $q(0)=a+2a/\sqrt3>2a$. For small positive $s$, the same strict inequality and acuteness persist.

For a nonequilateral triangle with $L<4a$, set $s_*:=h-a>0$. We have $s_*<e$: indeed $h<4a/3$ gives $s_*<a/3$, and $2h<8a/3<2a+b$. I claim $D_Q(s_*)>0$. This is an exact algebraic estimate, proved as follows.

Set $x=b-a\ge0$, $y=c-b\ge0$, $z=4a-L=3a-b-c>0$. Then $a=2x+y+z$, $b=a+x$, $c=b+y$. Using the positions in Section 1, write
$$
 A_1=c(1-s_*/a),\quad A_2=bs_*/a,\quad
 B_2=2h-c-s_*,\quad C_1=c-h+s_*.
$$
The dot product is
$$
 D_Q(s_*)=A_1C_1-(A_2-B_2)B_2+
 k[(A_2-B_2)C_1-A_1B_2].
$$
Substitute $3h=L$, the cosine formula for $k$, and the above $x,y,z$ expressions. Clearing positive factors gives the polynomial identity
$$
\begin{aligned}
 \frac{18abc}{L}D_Q(s_*)={}&32x^3y+4x^3z+64x^2y^2+2x^2yz+24x^2z^2\\
 &+40xy^3+12xy^2z+3xyz^2+17xz^3\\
 &+8y^4+6y^3z-3y^2z^2+4yz^3+3z^4 .
\end{aligned}
$$
This identity can be checked by direct expansion. All monomials except the one with coefficient $-3$ are nonnegative, and
$$
 2(8y^4-3y^2z^2+3z^4)=3(y^2-z^2)^2+13y^4+3z^4>0.
$$
Hence $D_Q(s_*)>0$.

At $s=0$, the angles at $P$ and $R$ are acute as proved in Section 1. If $D_Q(0)>0$, take a sufficiently small positive $s<s_*$. If $D_Q(0)\le0$, use the last zero before $s_*$ and continuity exactly as in Section 1 to obtain all three angles acute at some $0<s<s_*$. At the starting configuration, $|P(0)-R(0)|=h$, and each of $P,R$ moves distance $s$. Thus
$$
 |P(s)-R(s)|\ge h-2s>2a-h.
$$
Since any chord of the circumcircle has length at most its diameter,
$$
 q(s)=h+2\rho(s)\ge h+|P(s)-R(s)|>2a.
$$
This completes the high-perimeter construction for every triangle.

## 4. Every prescribed number of quadrilaterals (Theorem A)

For $n=3$ use Section 1 or 3. For $n>3$ write $k_0=n-3\ge1$ and fix a three-piece dissection of common perimeter $q_3>2a$ from Section 3.

Parameterize the triangle by scaled cross-sections parallel to its shortest side $BC$: the cross-section at $r\in[0,1]$ is the image of $BC$ under homothety about $A$ of factor $r$. A strip between factors $r_i<r_{i+1}$ is a strictly convex trapezoid (when $r_i>0$) of perimeter
$$
 Lr_{i+1}-(b+c-a)r_i=L(r_{i+1}-\lambda r_i),
 \qquad \lambda=\frac{b+c-a}{L}\in(0,1).
$$
Choose
$$
 t=\frac{2a}{(1-\lambda^{k_0})q_3+2a\lambda^{k_0}}\in(0,1),
 \qquad p=tq_3=\frac{2a(1-\lambda^{k_0}t)}{1-\lambda^{k_0}}.
$$
Let $r_0=t$ and $r_{i+1}=\lambda r_i+p/L$ for $0\le i<k_0$. The fixed point of the recurrence is $p/(2a)>1$, because $t<1$ in the displayed formula for $p$. Its explicit solution gives $r_{k_0}=\lambda^{k_0}t+(p/(2a))(1-\lambda^{k_0})=1$. Therefore $t=r_0<r_1<\cdots<r_{k_0}=1$. Every strip is a nondegenerate strictly convex quadrilateral with perimeter $p$.

The small inner triangle at scale $t$ is dissected into the three scaled quadrilaterals of Section 3, each of perimeter $tq_3=p$. The $k_0$ strips fill exactly the remaining trapezoid. There are exactly $3+k_0=n$ strictly convex quadrilaterals, all with perimeter $p$. No additional nonquadrilateral pieces occur. This proves Theorem A.

## 5. Source, novelty, and proof status

The 2022 MO428530 question explicitly leaves the perimeter-only quadrilateral variant as a question. Its indexed RavenclawPrefect answer solves the area-only version and the asker's comment explicitly leaves other metrics open. The present proof does not impose both area and perimeter. The 2026 MO507637 question asks every fixed $n>2$ and prohibits degenerate quads. The full indexed question page retrieved 15 Dec 2026 has Matt F.'s explicit update withdrawing the assumed near-endpoint acute claim, and the parallel-strip reduction contingent on an appropriate three-quad solution; Wlod AA's visible post contains a balanced-circle auxiliary theorem, without the promised geometric completion in that retrieved body. The present proof independently supplies the missing geometric acuteness and high-perimeter estimates, credits the prior strip idea, and gives a stronger prescribed-perimeter theorem.

**Priority limitation:** newer tag/user-index snippets report three answers to MO507637 while the retrievable full question body has two. The StackExchange answer API and alternate answer-tab URL could not be retrieved. Hence exact priority of Theorem A is HOLD until a reviewer obtains all newer answer bodies; do not claim verified novelty merely from the incomplete snapshot. Theorem B's MO428530 priority is preliminary scoped evidence (no matching answer retrieved), likewise requires independent confirmation. The stronger common all-quad claim is a companion to MO491573, not another count for that same original perimeter variant.

The two original proofs above are complete at author level, with explicit exact identities (not numerical sampling). Independent proof/source/priority reviews required. The Euclidean and topological argument is not end-to-end Lean-formalized; a separate rational polynomial identity/positivity certificate is planned.
