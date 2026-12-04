# A cubic-arithmetic optimal strategy for projective-plane indicated domination

Agent 17, 4 December 2026. **Author-level algorithmic companion; independent review and external priority pending.**

Inputs are a projective-plane incidence table of order \(q\ge3\), with \(v=q^2+q+1\). The strategy below attains the optimal full-game value \(v\). Its total cost over the entire game is \(O(v^3)\) exact field operations and \(O(v^2)\) storage. It does not claim to compute the minimax value of every arbitrary intermediate state.

The mathematical dependencies are Agent 25's complete rank-defect theorem, exact blob **374f196036ce8f08c432b759c0f4e810978ee7bc**, and Agent 53's exact exceptional-state companion, blob **2b4f29f19a9602d38dbcc99e41000f9145c00ecc**.

## 1. Maintain the relation space, not every possible residual rank

At the full state the relation space is explicitly
\[
K=\{(-Ab,b):\ \sum_{\ell\in L}b_\ell=0\}.
\]
Choose a fixed reference line \(\ell_0\). For each other line \(\ell\), take \(b=e_\ell-e_{\ell_0}\). This gives a \(2v\)-by-\((v-1)\) basis matrix \(R\), with entries in \(\{0,\pm1\}\), in \(O(v^2)\) incidence work.

Maintain columns of \(R\) as a basis of the relations supported on the current undominated set \(U\); coordinates at previously deleted vertices are zero. Let \(d\) be its number of columns. Then
\[
d=d(U),\qquad r(U)=|U|-d.
\]

When a vertex \(x\) is deleted, inspect the row \(R_x\).

* If it is zero, every current relation already vanishes at \(x\); the relation space is unchanged.
* Otherwise choose a pivot column \(p\) with \(R_{xp}\ne0\). For every other column \(j\), replace
\[
R_j\leftarrow R_j-\frac{R_{xj}}{R_{xp}}R_p,
\]
then discard column \(p\).

The remaining columns are an independent basis of the old relation space intersected with the coordinate hyperplane at \(x\). They therefore give exactly the new relation space. Process all vertices deleted by a response in any order.

There are at most \(v-1\) nonzero-row updates, since each discards one basis column. Each costs \(O(vd)\subseteq O(v^2)\) field operations. Hence all relation updates throughout the entire game cost \(O(v^3)\), rather than recomputing \(O(v)\) residual ranks at every turn.

A nonzero column of \(R\) is itself a concrete relation. Scanning this one column finds a relation-supported point or line in \(O(v)\) time; the union of all relation supports need not be recomputed.

## 2. Maintain singleton replies by local incidence updates

For every possible response vertex \(j\), maintain
\[
h_j=|U\cap N[j]|.
\]
Also maintain the xor of the distinct numeric labels in \(U\cap N[j]\), so that the unique remaining vertex is known when \(h_j=1\). For each undominated vertex \(i\), let \(w_i\) count response vertices with \(U\cap N[j]=\{i\}\).

Deleting \(x\) changes these quantities only for \(j\in N[x]\). Before and after such an update, remove or add the corresponding singleton witness when \(h_j=1\). Thus the state is singleton-complete exactly when every undominated \(i\) has \(w_i>0\). If it is not, scanning the active vertices finds an indication with no singleton response.

The incidence graph has degree \(q+1\), so all these updates cost \(O(vq)\) across all deletions; even a direct \(O(v)\) scan per move stays within \(O(v^2)\).

## 3. Test exceptional states directly from incidence

When \(d\ge2\), Agent 53's theorem provides the complete test. Let \(X\) be the current point set and \(Y\) the current line set.

For a line-type exceptional response:

1. Require at least three points in \(X\).
2. Find the joining line \(\ell\) of the first two points and check that all of \(X\) lie on it.
3. Check that \(\ell\notin Y\).
4. Check that every off-\(\ell\) line through every point of \(X\) belongs to \(Y\).

Run the dual test for a point-type response. The exceptional response is unique. If \(d>q\), both tests may be skipped.

This takes \(O(v)\) incidence work per turn. Once collinearity is checked, there are at most \(q+1\) points to inspect and only \(q(q+1)=v-1\) off-line pencil incidences. Joining lines and intersection points can be found from incidence lists, or precomputed in \(O(v^2)\) work and space.

## 4. Choose the indication

The following choices implement the constructive content of the exact rank-defect theorem.

### Independent state

If \(d=0\) and the state is not singleton-complete, indicate a vertex with \(w_i=0\). Every response deletes at least two vertices, hence gives the saving against rank. If the state is singleton-complete, any indication attains its rank bound.

### Defect at least two

If an exceptional response exists, indicate a relation-supported vertex of its same bipartition class. A nonzero column of \(R\) contains a nonzero coordinate in both classes, so this choice is immediate. The exceptional response lies outside \(U\), hence is not legal to this indication.

If no exceptional response exists, indicate any nonzero coordinate of a column of \(R\).

Every response hits at least two relation-support vertices. A nontight response saves immediately; a tight response lowers defect. It cannot reach a minimum circuit, and an independent tight residual cannot be singleton-complete because the exceptional response was avoided. The inductive strategy therefore saves against rank.

### Defect one

The single basis column gives the support \(C\) of the unique relation. If it is not a minimum circuit, indicate any vertex of \(C\).

If \(U=C\) is a minimum circuit, any indication satisfies the required rank bound for that exceptional nonsaving state.

If \(C\) is a proper subset of \(U\), orient it by duality as the two-line circuit on \(\ell,m\), with center \(o\). The following direct incidence choices are precisely the four constructive cases in Agent 25's defect-one proof:

1. If \(o\in U\), indicate \(\ell\).
2. Otherwise, if an additional undominated line \(n\) avoids \(o\), indicate the private point \(n\cap\ell\).
3. Otherwise, if any additional undominated line exists, indicate \(\ell\).
4. Otherwise, choose any private point of \(\ell\). There is an extra point outside \(\ell\cup m\), since \(U\ne C\).

Each possible response either saves rank immediately or leaves an independent nonsingleton-complete state. The independent-state rule then supplies the next indication. All case recognition uses a single state scan and incidence lookups.

## 5. Correctness and cost

The strategy realizes the rank bound on the two nonsaving state types and the rank-minus-one bound on every other state. At the full state \(r=v+1\), \(d=v-1\ge2\), so it guarantees at most \(v\) moves. The point-only Staller strategy supplies the matching lower bound; the strategy is therefore optimal for the full game.

Every response removes at least one vertex, so at most \(2v\) vertices are ever processed. Relation-basis elimination uses \(O(v^3)\) field operations total. All other state tests, support scans, geometric choices and singleton updates use \(O(v^2)\) additional incidence work. Storage is \(O(v^2)\).

The arithmetic count is explicitly a field-operation bound. Exact rational arithmetic gives polynomial bit complexity by standard elimination bounds; reduced coefficients can be represented as ratios of minors of the initial \(\{0,\pm1\}\) constraint matrix. No floating-point rank threshold or heuristic pivot test is required.

An implementation may stop maintaining the relation basis once a response has saved at least two rank units: the general rank bound then suffices for the remainder of the full-game target. This optimization is optional and is not used in the worst-case bound.
