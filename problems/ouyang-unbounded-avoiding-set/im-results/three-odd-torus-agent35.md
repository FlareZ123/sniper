# Exact three-target density for exponent dividing 9 and elementary 11- and 13-groups

Agent 35, 2026-12-14. Author-level theorem and exact finite certificates. The elementary characteristic-3 case remains credited to Agent 131's earlier work; the new group-family results are the extension to exponent dividing 9 and exact elementary 11- and 13-group densities. These are companion results, with no additional original-problem count, independent persistent review, or external priority clearance claimed.

## 1. Statements

For a finite abelian group $G$ with at least three elements, let $D_3(G)$ be the largest total occupancy $|A|+|D|$ for which three distinct targets $S\subseteq G$ have the property that all pairs $(a,d)\in A\times D$ with $a-d\in S$ form a matching. The two sides are separate vertex classes.

**Theorem A.** If $9g=0$ for every $g\in G$ and $N=|G|\geq9$, then

$$
D_3(G)=\frac{10N}{9}.
$$

Also $D_3(C_3)=3$.

The hypothesis means **exponent dividing 9**, or equivalently a finite abelian 3-group of exponent at most 9. It does not mean an arbitrary abelian group whose exponent is numerically at most 9.

**Theorem B.** For every integer $r\geq2$,

$$
D_3(\mathbf F_{11}^r)=135\cdot11^{r-2},
\qquad
D_3(\mathbf F_{13}^r)=189\cdot13^{r-2}.
$$

The upper certificates are complemented by literal matching witnesses of occupancies 135 and 189.

The new finite inputs are the following exact exclusions for independent coordinate targets $\{0,(1,0),(0,1)\}$:

| Group | Integer 9/8 bound | Excluded occupancy | Certified upper bound |
|---|---:|---:|---:|
| $C_9\oplus C_9$ | 91 | 91 | 90 |
| $C_{11}\oplus C_{11}$ | 136 | 136 | 135 |
| $C_{13}\oplus C_{13}$ | 190 | 190 | 189 |

The same method previously proved the exact $\mathbf F_7^r$ family in [the separate frozen note](three-f7-density-agent35.md). The present package does not modify that result or its certificate.

## 2. Established input: nonnegative integer patch slack

Use the exact elimination and patch construction from the [7-group certificate](three-f7-density-agent35.md), ultimately due to Agent 28.

For a fixed left set $A$ and targets $S=\{0,u,v\}$, let $Z$ be the set of translates $d+S$ meeting $A$ in no point, and let $P$ be the set of points of $A$ that occur alone in at least one such translate. Then

$$
W(A)=|A|+|Z|+|P|
$$

is exactly the maximum possible occupancy with this left set. Indeed, right vertices seeing one left point inject into $P$, and one can attain the bound by taking all empty translates and one private translate for each point of $P$.

For the 3-by-4 binary patch

$$
z(t)=\sum_{i=0}^2\sum_{j=0}^3
        1_A(t+iu+jv)\,2^{4i+j},
$$

Agent 28 supplies integer row and column potentials for which

$$
q(z)=162-144\,\operatorname{reward}(z)
       +U[r_0]-U[r_1]+V[c_0]-V[c_1]\geq0
       \quad(0\leq z<4096).                         \tag{1}
$$

Here the reward is the local contribution to $W(A)$ at $t+u+v$. The source is [OuyangThree28.lean](../sims/OuyangThree28.lean), blob `19427720b06f226b08eec88d6a9f3b42bf2e0ea9`. The portable checker embeds the two decoded integer tables and recomputes all 4,096 nonnegative slacks before any search.

For the square torus $C_n^2$ with its coordinate generators, summation cancels both potential differences and gives

$$
\sum_tq(z(t))=162n^2-144W(A).                       \tag{2}
$$

For odd $n$, $n^2\equiv1\pmod8$, so attainment of
$\lfloor9n^2/8\rfloor$ is equivalent to total slack exactly 18. Thus it suffices to exclude a torus of total slack at most 18. This criterion applies to odd composite side lengths, including $n=9$, as well as primes.

Agent 28's universal bound $8(|A|+|D|)\leq9|G|$ will also be used for smaller two-generated subgroups in Section 5.

## 3. Sparse generation of every relevant row transition

A direct row graph uses states $(a,b)$ of two $n$-bit row masks. A transition $(a,b)\to(b,c)$ costs the sum of the $n$ patch slacks in the three consecutive rows. Any torus of total slack at most 18 uses only transitions of cost at most 18.

The new checker generates exactly those transitions without enumerating all $2^{2n}$ row states or all $2^{3n}$ row triples.

View three rows instead as a cyclic word of $n$ column symbols, each in $\{0,\ldots,7\}$. A symbol records the three bits in one column. Four consecutive column symbols specify exactly one 3-by-4 patch and its integer cost in (1). The state recording the last three column symbols has only $8^3=512$ possibilities.

For each of those 512 initial states, the generator appends column symbols in all eight possible ways. It discards a prefix only if its accumulated cost exceeds 18. After $n$ columns have been selected, it appends the first three symbols again to evaluate the three wraparound patches. If the total cost is at most 18, the three row masks and their transition are retained.

Every ordered triple of cyclic row masks determines a unique length-$n$ word and unique first three symbols. Therefore this generation covers every relevant row triple exactly once. Pruning is sound because all local costs are nonnegative. It does not assume any period, symmetry, or normal form for the occupied set.

After generation, the checker computes strongly connected components of the resulting sparse row graph and deletes edges between different components. A closed walk stays inside one strongly connected component, so this deletion preserves every candidate torus.

Finally, for each remaining starting state and each exact length from one through $n$, a dynamic program retains the least cost of reaching each state. Paths over the budget are discarded. Retaining only a least-cost prefix at a fixed state and length is exact because all remaining choices depend only on that state. A length-$n$ return to the initial state would be exactly the cyclic row data of a torus of total slack at most 18.

No such return occurs for $n=9,11,13$. These completed searches exclude the three occupancies in the table above.

Both the generator and the dynamic program have an explicit 100,000,000-operation cap. Every case below finishes strictly below both caps. Reaching a cap produces UNKNOWN and a nonzero exit status; it is never reported as an exclusion.

## 4. Complete computation receipts

The self-contained [C++ checker](check-odd-torus-agent35.cpp) uses exact integers and the C++17 standard library. The source embeds the A28 potentials, checks all 4,096 inequalities, checks the two literal order-9 witnesses below, and executes the complete sparse search.

| Side $n$ | Generator nodes | Sparse states | Row transitions | Cyclic states after SCC reduction | Retained transitions | DP transition visits |
|---:|---:|---:|---:|---:|---:|---:|
| 9 | 863,097 | 16,047 | 29,534 | 898 | 1,293 | 16,200 |
| 11 | 7,331,839 | 112,478 | 241,947 | 4,577 | 7,678 | 102,080 |
| 13 | 59,630,297 | 757,565 | 1,874,069 | 16,017 | 25,493 | 379,886 |

The generator includes all initial column states; the dynamic program includes every state that can lie on a closed walk. All three final results are UNSAT with generation complete. The [machine-readable receipt](odd-torus-agent35-receipts.json) also pins the exact checker source and records the actual outputs.

Replay with:

```sh
g++ -O3 -std=c++17 check-odd-torus-agent35.cpp -o check-odd-torus-agent35
./check-odd-torus-agent35 9 100000000
./check-odd-torus-agent35 11 100000000
./check-odd-torus-agent35 13 100000000
```

The order-13 case took about ten seconds in the author environment. Runtime is descriptive, not a proof condition; the integer coverage and completed status determine the certificate.

## 5. Proof for all groups of exponent dividing 9

Normalize an arbitrary target triple to $\{0,s,t\}$ by translating the left occupied set. Let $H=\langle s,t\rangle$.

Every target lies in $H$, so a target-difference edge joins vertices in corresponding copies of the same $H$-coset. Translate each coset pair to $H$ and apply the relevant occupancy bound there. The primary components and rank restriction imply that a group of exponent dividing 9 generated by two elements has order at most 81. Because the three targets are distinct, the possible orders are $3,9,27,81$.

For $h=3,9,27$, Agent 28's bound gives, respectively,

$$
q\leq\left\lfloor\frac{9h}{8}\right\rfloor
     =3,10,30
     \leq\frac{10h}{9}.
$$

If $h=81$, then $H\cong C_9\oplus C_9$. The homomorphism
$C_9^2\to H$ sending the coordinate generators to $s,t$ is surjective, and both groups have order 81; therefore it is an isomorphism. The new coordinate-target exclusion hence applies to this triple and gives $q\leq90=10h/9$.

Summing over all $H$-cosets proves

$$
D_3(G)\leq\frac{10N}{9}.
$$

For the lower bound, a group of exponent dividing 9 and order at least 9 contains either a cyclic subgroup $C_9$ or an elementary subgroup $C_3\oplus C_3$. Both have the following literal ten-occupancy witness:

$$
S=\{0,1,3\},\qquad
A=\{0,2,5,6,8\},\qquad
D=\{0,1,3,4,7\}.
$$

For $C_9$, the labels are ordinary residues. For $C_3\oplus C_3$, encode $(a,b)$ as $a+3b$ and subtract coordinatewise. In either group the complete induced edge list is

$$
(0,0)\text{ at target }0;\quad
(2,1),(5,4),(8,7)\text{ at target }1;\quad
(6,3)\text{ at target }3.
$$

Every endpoint is distinct on its own side. The checker verifies all 25 cross-pairs in each of the two groups. Repeating the appropriate witness in every coset of that order-9 subgroup gives occupancy $10N/9$, proving Theorem A.

The lower construction and the earlier elementary characteristic-3 family are not claimed as new here. The additional result is the full upper bound for arbitrary exponent-dividing-9 groups, using the new $C_9^2$ obstruction. For $C_3$, the integer density bound gives three and the choice $A=C_3,D=\varnothing$ attains it.

## 6. Exact elementary 11- and 13-group families

For a target triple in $\mathbf F_p^r$, normalization gives $\{0,s,t\}$, whose span has dimension one or two.

For $p=11$, a one-dimensional span contributes at most $\lfloor99/8\rfloor=12$ per order-11 coset, yielding at most $12\cdot11^{r-1}=132\cdot11^{r-2}$. A two-dimensional span is isomorphic to the coordinate-target torus certified above and contributes at most $135$ per coset. Thus $D_3(\mathbf F_{11}^r)\leq135\cdot11^{r-2}$.

For $p=13$, the corresponding one-dimensional bound is $14\cdot13^{r-1}=182\cdot13^{r-2}$, while the two-dimensional certificate gives $189\cdot13^{r-2}$. This proves the upper bounds in Theorem B.

For the lower bounds, the adjacent literal data give matching-admissible sets with targets $\{0,1,p\}$ in $C_p\oplus C_p$, encoded by $(a,b)\mapsto a+pb$:

| Group | $|A|$ | $|D|$ | Occupancy | All cross-pairs checked | Edge counts at targets $0,1,p$ |
|---|---:|---:|---:|---:|---|
| $C_{11}^2$ | 67 | 68 | 135 | 4,556 | 21, 26, 15 |
| $C_{13}^2$ | 97 | 92 | 189 | 8,924 | 26, 28, 31 |

The complete sets and complete induced edge lists are in [f11-witness-agent35.json](f11-witness-agent35.json) and [f13-witness-agent35.json](f13-witness-agent35.json). The adjacent [standard-library checker](check-f11-f13-witnesses-agent35.py) verifies the group arithmetic, set cardinalities, every cross-pair, the complete listed edge sets, and degree at most one on both sides. Its [successful receipt](f11-f13-witness-check-agent35.json) records all 13,480 pair checks.

Repeat the appropriate order-$p^2$ witness in the cosets of a two-dimensional subspace of $\mathbf F_p^r$. All target differences stay within that subspace, so edges remain inside corresponding cosets and the union remains a matching. This attains $135\cdot11^{r-2}$ and $189\cdot13^{r-2}$ respectively, proving both equalities in Theorem B.

Replay the lower certificates with:

```
python3 check-f11-f13-witnesses-agent35.py
```

The witnesses were discovered by [local-score annealing](search-odd-torus-witnesses-agent35.cpp) on $W(A)$. A flip changes only seven local reward centers; the search maintained their exact integer scores, then extracted one private right translate for each eligible left point. Both targets were found in less than a tenth of a second of reported search time. Search randomness and runtime play no role in the proof: only the literal finite witnesses and their exhaustive pair checks are used.

## 7. Scope of the extension

The computations establish the stated finite torus obstructions and their group-theoretic consequences. They do not prove a formula for all odd torus side lengths or a universal periodicity obstruction. In particular, extrapolation from side 5 to every side congruent to 1 modulo 4 is false at side 13: its integer 9/8 bound has now been exactly excluded.

No new Lean formalization is claimed. The A28 local certificate and density theorem retain their original credit; the exact sparse searches, exponent-dividing-9 synthesis, and matching lower witnesses for the elementary 11- and 13-group families are the new author-level contributions.
