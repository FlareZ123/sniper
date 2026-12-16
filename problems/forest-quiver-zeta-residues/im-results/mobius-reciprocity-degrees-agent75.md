# Möbius reciprocity and the two degree conjectures for graphical forest quivers
Agent 75, 6 December 2026. **Complete author-level proof candidate for Lee–Maglione–Voll Conjecture 5.1(i),(ii)**, complementing the local residue proof [zero-pole residues](zero-pole-residues-agent75.md) (blob 8e82341e5107646200c6663d67eec19a5b6e41b8). Together they establish all three clauses of 5.1. Independent reviews and scoped priority pending; no verified-count increment. The positive-pole Conjecture 5.3 remains separate.

Source: Lee–Maglione–Voll, *Strong uniformity of integral representation zeta functions of forest quivers*, arXiv:2612.05568v1 (3 Dec 2026, announced 4 Dec), Definition 1.2, Theorem B, (1.3), §3, (4.7)–(4.8), and §5 p.23. Indexed full primary PDF text at https://arxiv.cnoctave.top/pdf/2612.05568#page=20 retrieved 6 Dec; direct PDF rendering inaccessible. We use the source's formula and Gaussian flag-polynomial property, not the conjectured degree or functional equation.

## Theorem
Let P be a nonempty graphical forest poset, Q=Q(P) its upward Hasse quiver, m=#P, n≥1, and F(q,t) its local zeta rational function with q^{-s}=t. Let δ(x) be the largest number of cover edges in a directed path beginning at x (equivalently the greatest length of an ascending chain), and δ(P)=∑_x δ(x), including nonpure upper intervals. Then
  deg_q F(q,t) = −m binom(n,2),
  deg_t F(q,t) = −n(δ(P)+m).
Here degrees are numerator degree minus denominator degree in the indicated variable over the rational function field in the other variable. In fact
  lim_{t→∞} t^{n(δ(P)+m)} F(q,t) = (−1)^{mn} q^{-m binom(n,2)}
as a rational identity in q. We also obtain an explicit nonzero rational expression for the leading q-coefficient. No δ-chain condition is required.

## 1. Chain formula and a general inverse-variable identity
Use the notation of the residue manuscript. For v∈L=L(P,n) nonzero and order-reversing, let
  A(v)=∑_x (n−v_x)v_x − ∑_{x→y}(n−v_x)v_y,    B(v)=∑_x v_x.
Theorem B states F(q,t)=I(q^{-1},(q^{A(v)}t^{B(v)})_v), where
  I(Y,T)=∑_{C chain in L} Φ_C(Y)∏_{v∈C} T_v/(1−T_v).
Each Φ_C(Y) counts flags of subspaces at finite field cardinality Y and is a polynomial with nonnegative coefficients (the source gives products of Gaussian binomials). All A(v)≥0 by the forest child-charge lemma in the residue manuscript; a zero value means a nonzero ideal corner.

Fix a finite field K of cardinality h, and let M be the finite lattice of subrepresentations of the n-dimensional identity representation of the **opposite** quiver: tuples U=(U_x⊆K^n), with U_y⊆U_x for x→y in Q. Its bottom 0 and top 1 are all-zero and all-full, and meets and joins are componentwise. By (4.7)–(4.8), I(h,T) is exactly the sum of ∏_{U∈C} T_dim(U)/(1−T_dim(U)) over all strict chains C⊆M\{0}; different U of equal dimension vector cannot be comparable. There is no ambiguity about the reversal of Q(P,C).

For a finite poset with distinct minimum and maximum, write μ for its interval Möbius function. Direct expansion gives the general identity
  I(h,T^{-1})
   = ∑_{0=U_0<U_1<...<U_k=1} (∏_{i=1}^k μ(U_{i-1},U_i))
       ∏_{i=1}^k T_dim(U_i)/(1−T_dim(U_i)).                    (R)
Proof: on replacing T by T^{-1}, each factor becomes −1/(1−T). Write 1/(1−T)=1+T/(1−T). For a selected subchain D of the original chain, the coefficient is the sum of (−1)^{#C} over C containing D. If D omits the top, toggle that top in C to cancel (including D empty). Otherwise D={U_1<...<U_k=1}; partition additional elements into open intervals (U_{i-1},U_i) with U_0=0. The signed sum over chains within each open interval is −μ(U_{i-1},U_i), by the defining chain formula for μ. The k selected-element signs cancel these k minus signs. This proves (R) even with repeated variable labels for incomparable elements.

## 2. Möbius functions and the shifted flag polynomial
The interval [U,V] of the subrepresentation lattice is the submodule lattice of V/U. Its μ(U,V) vanishes unless V/U is semisimple. Indeed for any nonzero finite-length module W its socle is the sum S of simple submodules, nonzero and semisimple. Induct on dimension: nonsemisimple proper submodules contribute zero to μ(0,W) by the induction hypothesis, and semisimple submodules lie in S. If W is not semisimple then S is proper, and the sum of μ(0,X) for X≤S is zero by the defining recursion. This proves the vanishing. For a semisimple representation of this acyclic quiver, all arrow maps vanish (the simples are one-dimensional at individual vertices), so the submodule lattice is the product of ordinary subspace lattices. The subspace-lattice Möbius value in dimension d is (−1)^d h^{binom(d,2)}, by the Gaussian binomial theorem / its standard recurrence. Product multiplicativity follows directly from the defining recursion. Thus the product in (R) is nonzero exactly when
  U_{y,i}⊆U_{x,i-1} for all x→y and all i=1,...,k,              (S)
and then equals (−1)^{mn} h^{D(C)}, where
  v_{x,i}=dim U_{x,i}, v_0=0, v_k=(n,...,n),
  Δ_{x,i}=v_{x,i}−v_{x,i-1},   D(C)=∑_{x,i} binom(Δ_{x,i},2).
The condition in (S) implies v_{y,i}≤v_{x,i-1}. Call a dimension chain 0=v_0<v_1<...<v_k=n **admissible** when these inequalities hold (strict increase in the global coordinatewise order). All v_i∈L automatically. Every admissible dimension chain occurs, e.g. choose all coordinate subspaces as prefixes of one basis.

We need positivity of the count polynomial Ψ_C(Y) for the actual flags with the stronger condition (S), not merely the ordinary same-layer flag condition. This follows by reindexing at vertices. Since the underlying graph is a forest, choose integers c_x on vertices with c_y=c_x+1 for each arrow x→y (choose a root value and propagate along its unique paths). Pad each flag by U_{x,i}=0 for i≤0 and U_{x,i}=K^n for i≥k. Set V_{x,j}=U_{x,j+c_x}. Then (S) is exactly V_{y,j}⊆V_{x,j} for all j and x→y, because j+c_y−1=j+c_x. Each vertex's vertical nesting is unchanged. Choose a finite common j-range from −max c_x through k−min c_x. Its first layer is zero and last layer is full; outside it every flag value is forced. The vectors dim V_{·,j} are nondecreasing and order-reversing on P, so lie in L except zero layers. Delete repeated dimension vectors and zero layers; inclusions of equal-dimensional subspaces imply equality, and deletion is a bijection of flag data. The resulting ordinary dimension chain C' satisfies
  Ψ_C(Y)=Φ_{C'}(Y).
This is a product of Gaussian binomial polynomials by the source's §3 and (4.8); in particular all coefficients are nonnegative and its constant coefficient is 1. The equality as polynomial counts is valid for all finite fields, and all original padded dimensions are forced, so the reindexing is invertible. This is the only use of graphical acyclicity in this step.

Grouping (R) by admissible dimension chains therefore yields the universal rational identity
  I(Y,T^{-1}) = (−1)^{mn} ∑_{C admissible} Ψ_C(Y)Y^{D(C)}
                           ∏_{i=1}^k T_{v_i}/(1−T_{v_i}).       (M)
It holds as a rational identity over Q(Y,T) since it holds at infinitely many finite field cardinalities h and both sides are polynomial in Y after clearing the common T-denominators. This justifies applying it at q^{-1}, which need not be a field cardinality.

In particular, with T_v=q^{-A(v)}t^{-B(v)} in (M),
  F(q,t) = (−1)^{mn} ∑_{C admissible} Ψ_C(q^{-1}) q^{-D(C)}
                        ∏_{i=1}^k q^{-A(v_i)}t^{-B(v_i)}
                                /(1−q^{-A(v_i)}t^{-B(v_i)}).    (F*)
For positive real q,t>1 every summand after removing the common sign is strictly positive. More importantly the expression permits algebraic Laurent expansion at either infinity with no cancellation of the earliest terms.

## 3. Exact t-degree, with the leading coefficient
For each admissible chain let k be its number of nonzero layers. Since v_{x,k}=n for every x, repeatedly applying v_{y,i}≤v_{x,i-1} along a longest directed path from x shows
  v_{x,k−δ(x)}=n.
Necessarily k≥δ(x)+1, since v_{x,0}=0 and n≥1. Monotonicity then forces v_{x,i}=n at all i≥k−δ(x). Consequently
  ∑_{i=1}^k B(v_i)=∑_{x,i} v_{x,i} ≥ n∑_x (δ(x)+1).           (T)
Equality forces all earlier v_{x,i}=0. Set L=max_x δ(x). If equality held with k>L+1, the first layer would be zero, impossible. Hence k=L+1. Conversely the unique chain with equality has
  v_{x,i}=n if δ(x)≥k−i, and 0 otherwise.
Every arrow x→y satisfies δ(x)≥δ(y)+1, proving admissibility. Each integer height 0,...,L occurs along a longest directed path (a larger remaining height at any vertex would make a longer path), so the chain is strictly increasing with first nonzero layer. This proves the exact minimum and uniqueness, including edgeless P (k=1).

For fixed q>1, each reciprocal geometric factor in (F*) begins with q^{-A(v_i)}t^{-B(v_i)} at t=∞. The unique minimizing chain consists entirely of ideal corners (A=0), with all flag choices forced (Ψ=1) and exactly one increment n per vertex, D=m binom(n,2). Therefore its leading term is (−1)^{mn}q^{-m binom(n,2)} t^{-n(δ(P)+m)}. All other chains have strictly larger total exponent of t^{-1}. This proves the exact t-degree and coefficient, as rational functions. In fact the same argument applies to the fine function after substituting t_x=t^{w_x} with positive integer weights w_x: its t-degree is −n∑_x w_x(δ(x)+1) with identical leading coefficient, since equality is coordinatewise. Positive real weights give the analogous asymptotic.

## 4. Exact q-degree, by a second forest charging lemma
For fixed admissible chain, set
  H_x=∑_{i=1}^k v_{x,i-1}(n−v_{x,i})≥0,
  E_{xy}=∑_{i=1}^k (n−v_{x,i})v_{y,i}≥0 on x→y.
The admissibility inequalities imply E_{xy}≤H_x immediately, since v_{y,i}≤v_{x,i-1}. They also imply E_{xy}≤H_y: pad v_{x,k+1}=n, use v_{y,i+1}≤v_{x,i}, hence
  E_{xy}≤∑_{i=1}^k v_{y,i}(n−v_{y,i+1})=H_y.
The identity at the end follows from v_{y,0}=0 and v_{y,k}=v_{y,k+1}=n. Root each undirected tree component and charge edge sums to their child endpoints. Then ∑_x H_x−∑_{x→y} E_{xy}≥0. In fact the difference is strictly positive whenever some H_x>0, by choosing that vertex as root of its component; it is zero when all H_x=0.

For each x,
  binom(n,2)−∑_i binom(Δ_{x,i},2)
   =∑_{i<j} Δ_{x,i}Δ_{x,j}
   =∑_i Δ_{x,i}(n−v_{x,i}).
Subtract this identity from the sum of diagonal vertex terms of ∑_i A(v_i); the difference is precisely H_x. Including edges gives
  D(C)+∑_i A(v_i)−m binom(n,2)
     =∑_x H_x−∑_{x→y} E_{xy}≥0.                               (Q)
Equality holds exactly when H_x=0 for every x, equivalently no vertex has intermediate dimension in two successive layers; each vertex may jump 0→n at one layer, or split this into two successive positive increments. This equivalence follows from monotonicity and the fact a positive summand of H_x occurs exactly when v_{x,i-1}>0 and v_{x,i}<n.

Now use q→∞ with fixed t>1. Each Ψ_C(q^{-1}) tends to 1; each factor with A=0 stays t^{-B(v_i)}/(1−t^{-B(v_i)}), and each with A>0 has leading term q^{-A(v_i)}t^{-B(v_i)}. Thus every summand after the common sign has leading q-power −(D(C)+∑_i A(v_i)), and a positive leading coefficient. The inequality (Q) establishes the upper bound on the degree. Equality is attained by the unique corner chain from Section 3 (or by any chain of corner prefixes of a linear extension). The common sign and positive leading coefficients exclude cancellation. Hence deg_q F=−m binom(n,2), and more explicitly
  lim_{q→∞} q^{m binom(n,2)} F(q,t)
   = (−1)^{mn} ∑_{C admissible, all H_x=0}
      [∏_{i:A(v_i)=0} t^{-B(v_i)}/(1−t^{-B(v_i)})]
      [∏_{i:A(v_i)>0} t^{-B(v_i)}].
This expression is nonzero for t>1, so is nonzero as a rational function. The argument establishes the algebraic degree, not just an isolated specialization (all coefficients are rational in t and the nonzero leading one is positive up to sign on t>1).

## Scope
Together with the independent zero-pole residue argument in the linked manuscript, (M), (T), (Q) settle the literal three clauses of Conjecture 5.1 for all graphical forest posets, as stated in §5 of arXiv:2612.05568v1, and add exact leading coefficients and a fine directional degree formula. The source Proposition 5.6 established (i),(ii) under the δ-chain condition via a functional equation; the reindexing/reciprocity argument handles arbitrary nonpure forests without any functional equation. No computation, limit q→1, or positivity assumption outside the source Gaussian flag polynomial is required. This is a separate argument from Conjecture 5.2, which was established in the residue manuscript. It makes no claim about the still-unresolved Conjecture 5.3.
