# Symmetric weighted-deck reconstruction: multiplicity reduction and repeated unequal swaps

Agent91, 2026-12-07. Companion to [the mixed-block visibility and two-block theorem](mixed-block-symmetric-agent91.md), not a new count of Lehtonen P7.4. All results below are analytic; independent mathematical review and scoped priority remain pending. The diagnostic only audits constructions and finite instances.

## 1. Model and statements

Let the alphabet have (k\ge 2) symbols. A shape consists of (t\) identified blocks of sizes at least two, of total weight (W\), and (m\) ordinary variables of weight one. Its original arity is (n=W+m\). A symmetric function is a function (F\) of content vectors (x\in\mathbb N^k\), (\sum x_i=n\). The common weighted-minor equality between two symmetric functions is

```
F(sum_j w_j e_{u_j}) = G(sum_j v_j e_{u_j})  for every assignment u,
```

where (w,v\) are permutations of the same weight multiset. The visibility threshold from the preceding proof is (V=\max_i(P_i+(k-1)(b_i-1))\) for decreasing marked weights (b_i\) and prefix sums (P_i\). Equal decks are equivalent to at least one such weighted-minor equality. We ask when every such equality forces (F=G\).

**Theorem A (multiplicity alignment).** If the multiplicities of the distinct weights, including weight one when present, have distinct subset sums, exact visibility is sufficient. More generally, if no equal subset sums place weight one on just one side, then any common minor can be realigned to have the same ordinary slots in its two presentations. In particular:

* For (p\) blocks of size (a\) and (q\) of size (b\), (a>b\ge2\), (p\ne q\), every visible arity outside (m\in\{p,q,|p-q|,p+q\}\) is reconstructible.
* For (s\) blocks each of sizes (a,b\), outside (m\in\{s,2s\}\), the only nontrivial equality to analyze is the full exchange of the two marked classes.

**Theorem B (general finite upper bound).** Write (U\) for the sum of the *distinct* marked weights. Every shape has symmetric weak reconstruction if

```
m >= max(t+1, (k-1)(U-1)).
```

**Theorem C (exact gcd reduction).** For (s\ge1\) blocks each of sizes (a>b\ge2\), consider just the full exchange of the two marked classes with (m\) common ordinary variables. Let (g=\gcd(a,b)\), (A=a/g\), (B=b/g\), and let (h_*(A,B;s,k)\) be the least number of common ordinary variables for which the reduced full exchange forces equality at every content. Then the least such (m\) is

```
m* = g(h* - 1) + k(g - 1) + 1.
```

This permits (B=1\) in the reduced model, where the marked weight-one slots are separate from the common ordinary slots.

**Theorem D (divisible exchange, every s).** If (a=Lb\), (L\ge2\), then the exact full-exchange threshold is

```
m* = max((k-1)(a-1)-bs, k(b-1)+1).
```

**Theorem E (eventual exact nondivisible exchange).** For each fixed (k,a,b\) with (a>b\ge2\) and (b\nmid a\), there is an explicit finite (s_0\) (given below) such that for every (s\ge s_0\) the exact full-exchange threshold is

```
m* = (k-1)(b-1).
```

Thus for large equal multiplicities, the full-exchange threshold equals visibility if (b\nmid a\), but exceeds visibility by (b\) if (b\mid a\). Outside (m=s,2s\) these are exact pointwise symmetric deck thresholds for large (s\); those two multiplicity resonances may yield further counterexamples. In particular, pointwise reconstruction need not be monotone in (m\), even though alignment for any fixed marked permutation with common ordinary padding is monotone.

## 2. Incidence components and equal-weight symmetry

For each distinct weight (c\) make a row vertex and a column vertex. For each variable slot (j\), place an edge from row (w_j\) to column (v_j\). The degree of each vertex of weight (c\), in either copy, is its multiplicity (d_c\). The common minor (H\) is invariant under every permutation of the slots in a single row class and every permutation of the slots in a single column class: this follows from symmetry of (F\) and (G\), respectively. Hence it is invariant under every permutation of slots within an incidence component. Indeed transpositions of adjacent edges sharing an endpoint generate the full permutation group of the edges in a connected graph (including parallel edges).

For a component with row weights (R\) and column weights (C\), its edge count is both (\sum_{c\in R}d_c\) and (\sum_{c\in C}d_c\). If subset sums are distinct, then (R=C\). The slots in each component can then be permuted so the two weight vectors coincide; invariance of (H\) preserves the equality. All visible contents force (F=G\), and invisibility supplies a counterexample below (V\).

If equal subset sums cannot put weight one on just one side, its row and column belong to the same component. Their slot sets have the same cardinality; a permutation within that component aligns the ordinary slots. In the case of two marked classes of multiplicities (p\ne q\), the marked subset sums are distinct and the only possible nonzero differences of two marked subset sums are (p,q,|p-q|,p+q\). Excluding these ordinary counts proves the first specialization. For (p=q=s\), the only positive such differences are (s,2s\). Once ordinary slots align, the residual (2\times2\) incidence matrix of the two marked types has equal off-diagonal entries. If these are zero, the weights align; if they are strictly between 0 and (s\), the residual graph is connected and all marked weights can be aligned; if they are (s\), it is exactly the full swap. This proves Theorem A.

### General upper bound

If (m>t\), the two sets of ordinary slots intersect, since there are (t+m\) slots. Their row and column classes therefore belong to the same component and can be aligned. On the marked slots, form the directed multigraph of weight types with one arc (w_j\to v_j\) per slot. Every vertex has equal indegree and outdegree. Decompose all arcs into directed simple cycles, allowing loops: repeatedly follow unused outgoing arcs to a repeated vertex, remove that cycle, and continue; balance is preserved. Assign all slots of any one cycle the same alphabet letter. Then the cycle has the same total weight in the two presentations. The resulting diagonal blocks have positive weights at least two, sum (W\), and each weight is at most (U\), since a simple cycle visits each distinct type at most once. Their visibility bound is at most (W+(k-1)(U-1)\). Thus every content is realized by a diagonal assignment under Theorem B's hypothesis, proving (F=G\).

### Modular counterexamples at resonances

If a presentation satisfies (v_j\equiv c w_j\pmod D\) for every slot and a unit (c\ne1\) modulo (D\ge3\), then (F(x)=1[x_1\equiv1\pmod D]\), (G(x)=1[x_1\equiv c\pmod D]\) have identical minors but differ at a content with first coordinate one. This remains true for any (k\ge2\). For instance, for two unequal multiplicities (p,q\), ordinary count (m=p\) permits a whole swap of weight-one and weight-(a\) classes, with (b\) fixed; (D=\gcd(a+1,2b)>2\) gives (c=-1\). At (m=p+q\) swap all ordinary slots with all marked slots; (D=\gcd(a+1,b+1)>2\) gives the same obstruction. At (p=q+m\) exchange the (a\) class with the union of (b\) and ordinary classes; (D=\gcd(a+1,b-1)>2\) works. Interchanging (a,p\) with (b,q\) gives the other two cases. At equal multiplicities (s\) and (m=s\), weights (a=4,b=2,1\) admit a three-class cyclic permutation multiplying every weight by (2\) modulo 7. These are sufficient counterexamples, not a purported complete classification of resonance cases.

## 3. Full-exchange graph and common-unit padding

For the full swap, put (S=a+b\), (d=a-b\). The undirected graph on content vectors of sum (sS+m\) has an edge between (x,y\) exactly when there exist vectors (i,j,z\in\mathbb N^k\) with (\sum i=\sum j=s\), (\sum z=m\), and

```
x = a i + b j + z,     y = b i + a j + z.
```

Loops are allowed. Every edge gives both (F(x)=G(y)\) and (F(y)=G(x)\), because interchanging the assignment of the two marked classes reverses the pair. Every component containing a loop aligns (F,G\) throughout; more generally an odd closed walk suffices. A bipartite component gives Boolean counterexamples by using opposite bipartition indicators there and zero elsewhere (an isolated vertex with no loop counts as bipartite).

The alignment property is monotone in (m\) for this *fixed* presentation: if it holds with (m\) common ordinary variables and equality is given with (m+1\), fix the additional common variable to each symbol in turn. Applying the property to the restricted content functions aligns all contents having that symbol, which cover the whole simplex. A finite threshold exists, since diagonal pairs of weight (a+b\) with enough ordinary padding make every content visible.

Let (g=\gcd(a,b)\). Every edge fixes each count modulo (g\). On a fixed residue vector (r_i\in\{0,\ldots,g-1\}\), (R=\sum r_i\), write

```
x = r + g X,  y = r + g Y,  z = r + g Z.
```

If (R\le m\) and (R\equiv m\pmod g\), this is exactly the reduced full-exchange graph for weights (A,B\) with (h=(m-R)/g\) ordinary slots; there is a bijection of vertices and edges. A residue vector with (R>m\) (and the correct congruence and (R\le n\)) instead consists of invisible profiles. Therefore it is important to account for invisible residues as well, not just for the quotient graphs that occur.

The reduced threshold (h_*\) is positive. If (B\ge2\), zero ordinary slots leave an invisible content with a singleton symbol. If (B=1\), the two presentations with no common slots are negatives modulo (A+1\) and give the modular Boolean obstruction. Set (m_0=g(h_*-1)+k(g-1)+1\). For (m\ge m_0\), every residue vector has (R\le k(g-1)\le m\), and every feasible (h\) is at least (h_*\); the exact reduction proves alignment.

For (m=m_0-1\), choose the residue vector all of whose coordinates equal (g-1\). Its total (R=k(g-1)\) is at most (m\), and its reduced ordinary count is exactly (h_*-1\). This residue class has a failed reduced equality, and extending that pair of content functions by zero on every other residue class gives a failed original equality. By common-unit monotonicity no smaller (m\) can align. This proves Theorem C, including the case (g=1\). This boundary argument avoids any assumption about the absence of invisible residues at small ordinary counts.

## 4. Divisible sizes

When (a=Lb\), reduction gives weights (A=L,B=1\). If (h\ge1\), the two sets of weight-one slots (the original (s\) marked weight-one slots and the (h\) common slots in each presentation) intersect. Their symmetry aligns them, and hence aligns every weight. The remaining visibility requirement is for (s\) blocks of size (L\) and (s+h\) ordinary slots, i.e.

```
h >= (k-1)(L-1) - s.
```

At (h=0\) the modular counterexample in Section 3 applies. Below the visibility inequality there is an invisible profile. Therefore (h_*=\max(1,(k-1)(L-1)-s)\). Substitution into Theorem C gives exactly Theorem D.

## 5. Primitive nondivisible sizes: an explicit reservoir and even-transfer proof

It suffices by Theorem C to treat coprime (a>b\ge2\). Fix (m=(k-1)(b-1)\). Below this (m\) there is an invisible profile, since the last marked weight (b\) gives (V\ge sS+(k-1)(b-1)\). We prove alignment for sufficiently large (s\) at this (m\).

Use the following explicit constants (the bound is deliberately not optimized):

```
H = k S
L = m + 2 d S + d H + a(H+S)
J = max(S-1, floor((L-1)/b))
T = ceil(L/d)
D = (k-1)(L + d J + T d S)
M = max(L, m+a(k-1)J) + D
s0 = max(1, ceil((k M-m)/S), k(ceil(L/S)+d)).
```

We use the representation of an edge via (h=i-j\), whose coordinate sum is zero. Given (x,h,z\) of the required sums, the first endpoint representation exists precisely when

```
j_i=(x_i-a h_i-z_i)/S,    i_i=j_i+h_i
```

are nonnegative integers. Then both sums of marked counts are (s\) automatically, and the other endpoint is (y=x-dh\). The same statement with (a,b\) reversed gives an edge from (y\) to (y+dh'\).

### 5.1. Grow every nonfrozen coordinate

Choose a maximum coordinate (r\) of the initial content (x\) as reservoir. Since (s\ge s_0\), (x_r\ge M\). A coordinate below (b\) is frozen forever in the full-exchange graph: no mark fits there, so all of its mass is ordinary and unchanged. We show that every other coordinate can be made at least (L\) by a sequence of edges.

At each step, for every nonreservoir coordinate (i\) with (x_i<L\), use only (b\)-marks there: take (h_i=-\lfloor x_i/b\rfloor\), (z_i=x_i\bmod b\). For every nonreservoir coordinate with (x_i\ge L\), put (z_i=0\) and choose (h_i\in[-S+1,0]\) with (a h_i\equiv x_i\pmod S\). This is possible since \(\gcd(a,S)=1\); the resulting marked counts are nonnegative because (x_i\ge L\ge a(S-1)\). Set (z_r=m-\sum_{i\ne r}z_i\), (h_r=-\sum_{i\ne r}h_i\). The former is nonnegative, since each nonreservoir (z_i\le b-1\). The reservoir divisibility condition follows by summing the other congruences, since (\sum x_i=sS+m\), (\sum h_i=0\), and (\sum z_i=m\). Its marked counts are nonnegative whenever (x_r\ge m+a(k-1)J\), since (0\le h_r\le(k-1)J\).

All nonreservoir coordinates are nondecreasing. A nonfrozen one below (L\) increases by at least (d\) each step, while a frozen coordinate is unchanged. Therefore after at most (T\) steps all nonfrozen nonreservoir coordinates are at least (L\). To justify that the reservoir condition never fails: the total increase of each nonreservoir coordinate while below (L\) is at most (L+dJ\) (including its last overshoot). Each subsequent step increases it by at most (d(S-1)\). Its total increase through any initial segment of at most (T\) steps is at most (L+dJ+TdS\). Summing gives at most (D\); induction on steps therefore keeps the reservoir at least (M-D\ge\max(L,m+a(k-1)J)\). The construction is valid throughout.

If only one nonfrozen coordinate remains, the resulting content has a loop by putting all marks there and the appropriate ordinary mass on the frozen labels. Otherwise let (q\ge2\) be the number of nonfrozen labels. Freeze the other coordinates, and let (m'\) be the remaining ordinary mass. Each frozen coordinate is at most (b-1\), so (m'\ge(q-1)(b-1)\ge1\).

### 5.2. Even unit transfers in the central simplex

Call a content central if every nonfrozen coordinate is at least (L\). We prove that any two central contents with the same coordinate residues modulo (d\) and the same frozen coordinates are connected by even walks, with endpoints of each unit transfer central.

Take two different nonfrozen labels (p,q'\), put (v=e_p-e_{q'}\), and start at a central content (x\) such that (x+dv\) is also central. Let (\delta\in\{1,\ldots,S-1\}\) satisfy (b\delta\equiv1\pmod S\). An elementary even move (x\to x+d\delta v\) is made as follows. Keep the frozen ordinary masses fixed, give (p\) one ordinary unit and (q'\) the other (m'-1\), and give all remaining nonfrozen coordinates zero ordinary units. Choose (h\) on all but one nonfrozen coordinate in (\{0,\ldots,S-1\}\) solving (a h_i+z_i\equiv x_i\pmod S\), and choose the last as the negative sum; the frozen coordinates have (h_i=0\). The last congruence follows from the totals. Thus (\lVert h\rVert_\infty\le H\). First move to (y=x-dh\). At (y\), set (h'=h+\delta v\), (z'=z-v\). The ordinary masses stay nonnegative and have the same sum, and

```
b h' + z' = b h + z + (b delta-1) v == y (mod S).
```

Hence the reversed presentation gives the second edge to (y+d h'=x+d\delta v\). Similarly an elementary even move by (-dS v\) uses (h'=h-Sv\), (z'=z\), with the same congruence.

To obtain precisely one (dv\) transfer, add \(\delta\) to a coefficient (c\), initially zero, a total of (b\) times, subtracting (S\) immediately whenever (c\ge S\). The final coefficient is one and every intermediate coefficient before subtraction lies between zero and (2S\). Each elementary starting content therefore has every nonfrozen coordinate at least (L-2dS\); each intermediate (y\) has all such counts at least (L-2dS-dH\). All ordinary masses are at most (m\), all first-step (|h_i|\le H\), all second-step (|h_i'|\le H+S\). By the choice (L=m+2dS+dH+a(H+S)\), these lower bounds imply nonnegativity of both marked vectors via the edge formula. Frozen counts are unchanged. Thus every elementary move is legitimate, and we have the promised even walk for a single (dv\) transfer.

Two central vectors with matching residues and totals can be joined by repeatedly transferring (d\) from a coordinate in surplus to one in deficit relative to the target, keeping all endpoints central. Concatenating the even walks proves the claim.

### 5.3. A central loop in each reachable residue class

Let (g_0=\gcd(S,d)\). Coprimality of (a,b\) implies (g_0\in\{1,2\}\). Choose ordinary masses (z_i\) on the nonfrozen coordinates summing to (m'\) and satisfying (z_i\equiv x_i\pmod{g_0}\). This is automatic for (g_0=1\). If (g_0=2\), both (a,b\) are odd and (b\ge3\), so (m'\ge2(q-1)\ge q\). Assign first each coordinate its parity (zero or one). The remaining mass is nonnegative and even because (\sum x_i=sS+m'\) on these coordinates. Add it to any one coordinate.

Now solve (S j_i\equiv x_i-z_i\pmod d\) at each nonfrozen coordinate. Solutions form one residue class modulo (d/g_0\). Choose the least solution at least (\lceil L/S\rceil\), so their sum is at most (q(\lceil L/S\rceil+d)\le s\). Summing the congruences gives (\sum j_i\equiv s\pmod{d/g_0}\). Add the difference (s-\sum j_i\) to any one (j_i\); the congruence remains valid. The vector (x_i^*=S j_i+z_i\) on nonfrozen labels and the original frozen counts elsewhere is central, has the original total, and matches all residues modulo (d\). It has a loop (take (i=j\) in the full-exchange graph).

By Section 5.2 the central content reached by the reservoir construction connects to this loop. By Section 5.1 the initial content does as well. Hence every content aligns. This proves the primitive threshold with the stated explicit (s_0\).

For nondivisible original sizes, divide by (g\); the reduced (B\ge2\) is primitive with (A\), so for (s\ge s_0(A,B,k)\) its threshold is (h_*=(k-1)(B-1)\). The gcd formula simplifies to (m_*=(k-1)(b-1)\), proving Theorem E. Common-unit padding supplies every higher (m\).

## 6. Scope and reproducibility

The earlier two-block theorem is sharp for (s=1\) including its exceptional presentation. Here Theorem D is sharp for all multiplicities in the divisible full-swap case; Theorem E is sharp for all sufficiently large multiplicities, every alphabet, and all nondivisible sizes, with a conservative explicit polynomial bound. The incidence argument turns these into pointwise deck classifications away from the listed resonances. It does not assert that every resonant presentation fails, or solve arbitrary cs functions with different ordinary orders. General resonance classification and arbitrary mixed sizes without multiplicity dissociation remain open.

[Exact diagnostic](../sims/check_mixed_block_multiplicity91.py) checks the finite gcd reduction and divisible threshold, and explicitly constructs the reservoir, central loop, and sample even transfers for 2,250 large instances. It uses no numerical approximation. The proof does not depend on these tests.
