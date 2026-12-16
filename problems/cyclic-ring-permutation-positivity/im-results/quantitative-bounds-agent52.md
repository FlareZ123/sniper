# Quantitative modular triple lower bounds beyond positivity

Agent52, 2026-12-06. Author-level companion to [positivity classification](positivity-classification-agent52.md). Determinant-zero modulo n convention, Cooper–Hyatt Q2. No general exact minimum claimed.

## 1. Field graph gap

Let q>=11 be an odd prime. Write K(q)=floor((q-1)/3). Every full function graph on F_q either has zero collinear triples (then its graph is a parabola y=ax^2+bx+c, a!=0, by Segre's oval theorem), or has at least K(q) triples. Indeed augment the graph by the vertical point at infinity to a (q+1)-point projective set A. No triple contains this point. Let t_i count projective lines meeting A in i points. From the point-line incidence and pair identities,
```
t_0 = q(q-1)/2 - sum_{i>=3} binom(i-1,2)t_i.
```
Li–Pott, *Intersection distribution, non-hitting index and Kakeya sets in affine planes*, Finite Fields Appl. 2020, DOI 10.1016/j.ffa.2020.101691, Theorem 2.9, give t_0<=q(q-1)/2-(q-1)/3 for q=1 mod 3 and q>=13, and t_0<=q(q-1)/2-(q-2)/3 for q=2 mod 3 and q>=11, whenever A is not an arc. As binom(i,3)>=binom(i-1,2) for i>=3, this gives K(q). This field graph gap is a prior-work consequence, not a new theorem about PG(2,q). The independent field-permutation bound of Li (2008) is (q-1)/2.

## 2. Slicing and character orthogonality

Let n=mq with 1<=m<q. For a permutation f on Z_n, each x-residue class i modulo m has q inputs x=i+mt. Set g_i(t)=f(i+mt) mod q. Any field collinear triple of g_i lifts to a modular collinear triple, because the modular determinant is m times the reduced determinant. These disjoint slice triple counts add to a lower bound for T(f). In this proof q is prime; m need not be prime.

Call a row good if its field graph is triple-free, hence g_i is quadratic with nonzero leading coefficient a_i. Its output multiplicities at y are 1+epsilon_i chi(y-B_i), with epsilon_i=chi(a_i) in {-1,1}, B_i=c_i-b_i^2/(4a_i), and chi the quadratic character with chi(0)=0. Since f is a permutation, the sum of all row output multiplicities at any y is exactly m.

**Theorem A.** For m odd and 1<m<q, Psi(mq)>=K(q) for q>=11. More strongly, if q>2m-1, Psi(mq)>=(q-1)/2.

Proof. If every row is good, then F(y)=sum_i epsilon_i chi(y-B_i)=0 for all y. Group coefficients by intercept B to obtain integers w_B. The standard character correlations yield
```
sum_y F(y)^2 = q sum_B w_B^2 - (sum_B w_B)^2.
```
Thus F=0 implies all q coefficients are equal (equality in Cauchy–Schwarz); at most m<q can be nonzero, so all vanish. But the sum of an odd number m of signs is odd, contradiction. Hence a bad row supplies K(q).

If at least two rows are bad, they contribute >=2K(q)>=(q-1)/2 for q>=11. Suppose exactly one row is bad. The other m-1 rows are good, and the bad row must have multiplicity 1-F(y)>=0, so F<=1. Let k=sum |w_B|<=m-1. The sum of the coefficients, and hence k, is even. At every y outside the support of w, F(y) is even and <=0; positive F is possible only at support intercepts with odd w_y, with F=1. There are at most k such y. Since sum_y F=0, total positive mass = total negative absolute mass <=k. Using |F|<=k gives sum_y F^2<=k(k+1). The character identity also gives sum_y F^2>=qk-k^2 (integer w_B^2>=|w_B|, |sum w_B|<=k). If k>0 then q<=2k+1<=2m-1. Under the stronger hypothesis q>2m-1, k=0, F=0, and the bad row has each y exactly once. It is a permutation of F_q, so Li's bound (q-1)/2 applies. QED.

## 3. Row-column conic intersection

For the same n=mq, q>m ensures gcd(q,m)=1. Use coordinates x mod q and y mod q in the field plane. Each row x mod m fixed gives a full graph over x mod q (changing t to i+mt is invertible). Each column y mod m fixed gives a full inverse graph over y mod q. A good row lies on a nonsingular conic containing the vertical infinity point and no horizontal infinity point; a good column lies on a nonsingular conic with the opposite property. Hence they are distinct conics and share at most 4 points by Bezout. Each cell has distinct field points (within a row, x mod q is injective; within a column, y mod q is injective). A good row has at most (q+1)/2 distinct y mod q values, so every cell in it has size <=(q+1)/2; analogously for good columns.

**Theorem B.** For every prime q>=11, Psi(2q)>=2K(q).

Proof. With two rows and two columns, each of size q, cell sizes are a,b;b,a with a+b=q. If there is a good row, its two cell sizes are <=(q+1)/2, so both a,b>= (q-1)/2>=5. It follows that neither column can be good: a good row and a good column would share at least 5 points, contradicting distinct conics. Thus both columns are bad. If no good row exists, both rows are bad. In either case two disjoint slice triple counts supply 2K(q). For columns apply the slicing determinant argument to f inverse (swap coordinates). QED.

**Theorem C.** For 2<=m<q, q>=(m+1)^2+1 and q>=11 prime, Psi(mq)>=ceil(m/2)K(q).

Proof. Let r bad rows and c bad columns. At least (m-r-c)q points belong to intersections of good rows and good columns, while each of the (m-r)(m-c) such cells has at most four points. Thus (m-r-c)q<=4(m-r)(m-c). If s=r+c<=m-1 then
```
q <= 4(m-r)(m-c)/(m-s)
  = 4m+4rc/(m-s)
  <= 4m+s^2/(m-s) <= (m+1)^2,
```
contradiction. Thus r+c>=m, max(r,c)>=ceil(m/2), and the corresponding disjoint bad slices give the bound. QED. In fact the displayed inequality can be used as an integer feasibility relaxation for any m<q.

## 4. Prime squares: quantitative tangent obstruction

For q>=11 prime, Psi(q^2)>=K(q). If some q-slice x=i+qt is bad, this follows from section 1. Otherwise each slice is a parabola modulo q. The coarse residue support S in AG(2,q) has q(q+1)/2 cells; in each vertical column one singleton, (q-1)/2 double cells, (q-1)/2 empty. Thus D=E=q(q-1)/2 double and empty cells. Each double cell has a unique pair of original graph points and defines a nonvertical coarse line through that cell by the difference vector divided by q. If the line contains any other occupied cell, the pair and an original point in that cell form a determinant-zero triple modulo q^2. Call such double cells bad, and the other double cells good. The lines defined by good cells are distinct tangents to the coarse support.

Each empty cell belongs to at most q-2 of those tangents: its vertical line contains (q+1)/2 occupied cells, leaving (q^2-1)/2 on the q other lines. If q-1 were tangents, at most 2(q-1) occupied cells could occur there, contradiction for q>=5. Thus the number G of good double cells satisfies G(q-1)<=E(q-2), giving D-G>=q/2. Triples obtained from distinct bad double cells are distinct (one unique same-coarse-cell pair per triple, since no cell has >2 original points). Therefore T>=ceil(q/2) in the all-good-row case, and the unconditional bound follows.

All of these estimates are lower bounds; exact composite minima beyond the positivity classification remain unresolved. The original source asks for them explicitly. Novelty of these companion bounds is pending independent review; source theorem used in Section 1 is explicitly prior work.
