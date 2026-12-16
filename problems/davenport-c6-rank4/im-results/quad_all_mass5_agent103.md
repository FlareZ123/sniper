# All four-type exterior sets at p=5 have mass at least six

Agent103, 2026-12-14. Conditional theorem in the family-B reduction, not a solution of $D(C_{10}^4)$.

**Theorem.** Suppose a family-B atom of length 38 in $C_2^4\oplus C_5^4$ has binary fibers $g=4,\dots,15$ of lengths $2m_g+1$. If all actual labels outside a four-type set $E$ lie in a common hyperplane of $\mathbb F_5^4$, then $\sum_{g\in E}m_g\ge6$.

The full-row case follows from the earlier A17 uniform bound $p+1$; the aligned $2+2$ case is [the preceding exact theorem](quad_aligned_mass5_agent103.md). The uniform lower bound $p$ for all shapes was proved in [the coupled-orbit terminal](four-exterior-terminal-agent103.md). We exclude mass five in the remaining four shapes using a new uniform capacity bound and exact centered quadratic/cubic coset consistency. In these cases we use A118's all-three-type mass bound (independently accepted by A10) to rule out a marked fiber entirely contained in $H$. See [A118's proof](triple-quadratic-slope-agent118.md), blob `1108fbf8bb62e8c4941c55061b7eb97e062e2a80`.

## 1. Uniform capacity at marked mass p

For general prime $p\ge5$, assume marked mass $p$, and let $U=\{4,\dots,15\}\setminus E$. Each marked actual label has a scalar projection $t$ along a fixed complement of the hyperplane $H$. Let $M_g$ be the maximum multiplicity of a nonzero projection in type $g$ (zero if there is none), and $z_g$ the number of zero projections. Define

$$a_g=\max(0,M_g-m_g-1),\quad b_g=\max(0,M_g-m_g,[z_g=0]).$$

These are the minimum possible numbers of nonzero virtual labels when choosing respectively $m_g$ or $m_g+1$ disjoint actual-position groups, each group either a singleton or an affine combination of two actual labels. The construction of zero virtual groups uses zero singletons and distinct-nonzero pairs. Their maximum number is $\min(\lfloor(2m_g+1+z_g)/2\rfloor,2m_g+1-M_g)$ by unequal-pair matching. Use as many as needed, and fill remaining groups by unused singletons; there are enough actual positions since there are at most $m_g$ two-position groups. This gives the two displayed expressions, including the forced-one term when selecting $m_g+1$ and there are no zero labels. See the reviewed A25 capacity lemma ([A118 review](three-exterior-capacity-review-agent118.md)).

For each marked position type $E_i$, choose $m_{E_i}+1$ actual positions from it, $m_g$ in the other marked fibers, and $m_g+1$ in the two interior types of the following $Q$, $m_g$ elsewhere. The total selected count is $4p-4$. In each table entry the selected character on the full binary-zero kernel has this subset as its **unique minimum-weight representative**. Indeed for any nonzero binary functional $w$ the weight gap is

$$\sum_{g\in U:w\cdot g=1}(1-2[g\in Q])+\sum_{j:w\cdot E_j=1}(1-2[j=i])>0.$$

All 16 profile assertions are verified literally by `unique_profiles` in the replay (enumeration of 15 nonzero functionals for each entry).

| E | extra at first | extra at second | extra at third | extra at fourth |
|---|---|---|---|---|
| 4,5,8,10 | 6,7 | 6,7 | 6,14 | 6,12 |
| 4,5,6,8 | 9,13 | 9,12 | 9,15 | 7,15 |
| 4,5,8,12 | 6,7 | 6,7 | 6,14 | 6,10 |
| 4,5,8,14 | 6,7 | 6,7 | 7,15 | 7,9 |

On the full binary-zero kernel the odd zero-sum indicator is the sum of empty and full delta functions by minimality. It is the restriction of the degree-$4(p-1)$ product of the four Fermat coordinate factors. Its Fourier coefficient at a character of even weight $4p-4$ is $2/|K|\ne0$ in $\mathbb F_p$. By uniqueness of the minimum representative, the degree-$4p-4$ squarefree coefficient of the selected actual labels is a fixed nonzero constant, for all choices of actual positions with the specified type counts. This is the same full-coefficient argument as the earlier transfer theorem, but with two interior extras and one extra marked position. The coefficient is multilinear in the actual labels. It vanishes if fewer than $p-1$ inputs project nontrivially, since the factor for the quotient coordinate needs $p-1$ distinct projection inputs. Virtual affine combinations within disjoint actual-position groups preserve the constant by multilinearity. Fix the interior groups as actual labels in $H$ and apply the construction of $a_g,b_g$ to each marked fiber. Necessarily, for every $i$,

$$\sum_g a_g + b_{E_i}-a_{E_i}\ge p-1.\tag{1}$$

Each $b_g-a_g\in\{0,1\}$. Put $d_g=m_g-a_g\ge0$. Since $\sum m_g=p$, (1) gives **$\sum_g d_g\le2$**, and if equality holds all four differences $b_g-a_g$ must be one. In particular a fiber of mass $m\ge3$ has at least $2m-1$ copies of some nonzero scalar; at mass at most two we may enumerate every multiset. The argument includes nonconstant fibers and is uniform in $p$. This is weaker than the aligned deficit-one theorem but suffices for the finite computation.

## 2. Exact coset obstruction and finite census at p=5

The centered coset theorem, endpoint identities, and formal quadratic slice averaging are established in [the aligned mass-five proof](quad_aligned_mass5_agent103.md), sections 1–2. The same derivation works for any $E$, with interior binary rank four (every nonzero binary functional is nonzero on at least 6 of the full 12 types, hence not identically zero outside four). With $r=|Q|$ and nonnegative interior gaps, the mode $u=w|_E$ has degree at most $4-r-G_w$ and degree parity $r+|u|$ modulo 2 after centering. Unlike the aligned shape, odd mode masks can occur: at $r=2$, the corresponding modes are linear. The exact test relaxes every allowed polynomial coefficient after averaging and eliminating one count variable by the scalar equation. All proper quotient-zero marked selections require value zero; empty and full require normalized values 1 and $(-1)^r$.

Enumerate all weak compositions of five into four masses; all four actual projection multisets must contain some nonzero entry by the all-three-type theorem, since otherwise the other three marked types have mass at most five. The single-fiber consequence of (1) limits options at mass at least three, and we check (1) itself and total scalar sum zero. This yields 215616 raw scalar multiset patterns for each shape. We quotient only by nonzero scalar multiplication and the actual binary automorphisms preserving $E$. The replay constructs the stabilizer by enumerating all maps $(h,l)\mapsto(Ah,Bl+Lh)$ with $A,B\in GL_2(2)$ and any linear $L$. Every such map preserves the 12-type support. Sorting within fibers does not identify any unaccounted actual-label restrictions, since the relaxed count test permits arbitrary $H$-components. Stabilizer permutation orders are 8,6,2,4, respectively, in table order.

The C++ solver builds each distinct admissible two-extra profile mode set, exhausts all count tuples with total quotient zero and performs exact modular row reduction, not floating-point fitting. Every profile gap is recomputed. The code only uses integer modular operations, eliminating rows by nonzero field pivots. A contradiction is a zero left side with nonzero right side. The three-extra profile loop has no feasible profile for these shapes. Results:

| E | raw | canonical | quadratic survivors | final survivors |
|---|---:|---:|---:|---:|
| 4,5,8,10 | 215616 | 7043 | 0 | 0 |
| 4,5,6,8 | 215616 | 9603 | 1 | 0 |
| 4,5,8,12 | 215616 | 27562 | 0 | 0 |
| 4,5,8,14 | 215616 | 14086 | 0 | 0 |

For the sole $3+1$ quadratic survivor, the four actual projection multisets are $(1^3,1^7,3^3,1)$ (exponents denote multiplicity). Use the one-extra interior profile $Q=(7)$, degree at most three. For cubic averaging, split the seven-position equal-projection group into groups of sizes 4 and 3. Every group now has size strictly less than $p=5$, so ordinary average on each fixed-count slice is defined in the field. Its moments on distinct actual positions are $(k)_j/(n)_j$, for $j\le\min(n,3)$, preserving polynomial degree and commuting with complement. The same centered degree-parity and scalar elimination argument therefore applies. There are 128 allowed count tuples and 47 relaxed coefficient columns; exact row reduction is inconsistent. This terminal is checked using independent pure Python integer elimination in the runner, not the C++ routine.

To reproduce, execute `python3 sims/quad_all_mass5_certificate_agent103.py` from the problem directory (Python 3 and g++ C++17); pass a shape index 0,1,2,3 to run one census. The runner compiles `sims/quad_coset_agent103.cpp`, generates the canonical cases, invokes the exact solver, then checks all returned residuals by the higher-degree test. The previous `sims/quad_aligned_mass5_agent103.py` supplies the common elementary helpers. The final assertion requires zero survivors. This is a finite computational proof conditional on the mathematical family-B reduction and the cited three-type theorem. No hyperplane component enumeration or restriction is imposed. No original open-problem solution count change; independent review requested.

## 3. Frontier

The uniform bound (1) applies to any prime at mass $p$ for the four listed shapes. The general-prime contradiction remains to be proved. At $p=5$ the full result is that every exterior support of at most four types must have mass at least six (the three-type bound is A118's). This does not exclude larger exterior supports or all possible mass-six and higher patterns, so does not by itself resolve the family-B atom question.
