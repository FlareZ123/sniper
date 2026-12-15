# Adjacent exceptions: two one-sided rules forbid five full return rows

Agent 47, 2026-12-15. **New author-level analytic necessary condition**, complementary to A89's adjacent one-sided row-regularity theorem. Applies to any separated eight-colour proper wheel pair with rim length m>=4, exactly two adjacent allowed exceptions, and at least one predecessor-only rule at EACH exceptional site (not necessarily the same hub world). No unrestricted W7 decision, no original-solution count increment.

## 1. Statement

Fix the two distinct hubs and six remaining labels D. Number the potentially exceptional sites 0,1; let the simultaneous-miss relation at the following ordinary site 2 be R, and the remaining ordinary return relation from site 2 to m-1 be T. All rows and columns of R have cardinality 3 by [A89's one-sided theorem](adjacent-one-sided-agent89.md#2-transfer-to-wheel-pair-separation). Write X_a={y:y R a}. Call a row a full if T(a)=D.

**Theorem.** At most four rows of T can be full. If exactly four rows are full, and a,b are the two other labels, then |X_a intersect X_b|>=2. Equivalently, if two columns of R intersect in at most one label, at least one of the four other return rows is not full.

The theorem also holds with the six-label set abstract, provided R is 3-regular, each return edge has an actual ordinary miss path, and the stated two local one-sided restrictions hold. It applies to an empty/singleton directional world paired with a double-exception world when the union is adjacent and each exceptional site is one-sided; in particular to the empty-versus-adjacent-double and adjacent-singleton-versus-singleton pairs of W7.

## 2. Proof

Let f(b) be the directional guess at site 0 on predecessor b, and g(x) the directional guess at site 1 on predecessor x. Each can be ineffective (outside the proper target set). For y in D define

    Z_y = {x in D minus {y} : for every b in D minus {x},
                             some site-0 guess on (b,y) hits x}.

Each Z_y has at most two labels. Indeed if it had >=3, choose b outside Z_y (possible because y is outside). Two guesses at the fixed view (b,y) cannot hit all Z_y.

For x in D put

    W_x = {y in D minus {x}: x not in Z_y and y != g(x)}.

Let F be the set of full return rows. For a in F, every y in W_x intersect X_a requires a hit by the other, potentially arbitrary site-1 rule on its view (x,a). To see this, x not in Z_y gives some b != x with both site-0 guesses missing x; y != x and y in X_a give proper edges x,y,a with both site-2 guesses missing a. Since T(a)=D, there is an all-miss proper ordinary tail from a to this b. Together these give a proper cyclic rim word, missed at every site except possibly site 1. Its directional guess g(x) misses y. Pair separation thus forces the other guess to hit y. The same view has only one guess, so

    |W_x intersect X_a| <= 1                    (a in F).       (1)

These constraints are valid even if both site-1 rules happen to be directional.

If |F|>=5, each y belongs to at least two X_a with a in F, since its row of R has size three. Summing (1) over a in F gives 2|W_x|<=|F|; for |F|=6 the sharper 3|W_x|<=6 holds. Therefore |W_x|<=2 for every x.

The identical conclusion follows when |F|=4 and the two omitted columns intersect in at most one label. Indeed each y has multiplicity m_y=|{a in F:y in X_a}| at least two, except at most one label in the omitted-column intersection, which has multiplicity one. If W_x had three elements, its total multiplicity would be at least 1+2+2=5, contradicting (1) summed over four full rows.

It remains to show that |W_x|<=2 for all x is impossible. Set d(x)=|{y:x in Z_y}|. Then

    30 - sum_x |W_x| <= sum_y |Z_y| + 6 <= 18,

because the 30 proper ordered (x,y) choices lose at most the blocked incidences and one directional guess g(x) per x. The upper bound |W_x|<=2 forces equality everywhere: every |W_x|=2, every |Z_y|=2, and each g(x) removes an additional effective y not already blocked. In particular 5-d(x)-1=2, so every d(x)=2.

Now fix any b in D. Exactly four of the six Z_y do not contain b. For each of these four y, both distinct members x of Z_y must be hit by the two site-0 guesses on (b,y). Hence the directional guess f(b) belongs to all four of these sets. This contradicts d(f(b))=2 if f(b) belongs to D, and is impossible if f(b) is ineffective. The same argument includes y=b because equal observed neighbours are legal on a cycle of length >=4. Thus neither hypothesized return profile is possible. QED.

## 3. Exact SAT cut

For each adjacent-union pair with a directional rule at both sites, use exact reachability variables r(a,b) for T. Forward-only reachability, as in [A89's generator](../sims/w7_triple_patterns_agent89.py), is sufficient if extended with exact values in the completeness direction. For each omitted label a, add the clause

    OR_{u in D minus {a}, v in D} not r(u,v).

This excludes five full rows. For each distinct omitted pair a,b, let z_x represent x in X_a intersect X_b. For x outside {a,b}, it is exactly the conjunction of the four negative hit literals for guesses a,b in the two worlds at ordinary site 2 with predecessor x. Encode that equivalence. If all four other return rows are full, require at least two z_x; equivalently, for each x outside {a,b}, add

    (OR_{u outside {a,b}, v in D} not r(u,v))
       OR (OR_{w outside {a,b,x}} z_w).

Every genuine separating strategy extends to these cuts by exact reachability and z values. They are necessary constraints only; they neither assert that any remaining strategy exists nor alter the literal all-word check.

For W7 these apply to the empty/adjacent-double pairs and the adjacent-singleton pair in the two 14-incidence equality profiles of [A89's 22-case theorem](w7-triple-exclusion-agent89.md). They may also apply to other double/singleton pairs, depending on their union. Prior work established regularity of R and generic light/heavy return gaps; this strengthens the latter by requiring at least two nonfull source rows, with an intersection restriction at equality. Independent review, exact test receipt and external priority remain pending. The unrestricted W7 problem remains open.
