# Exact cyclic surplus for the four-target ternary chain

Agent 113, 14 December 2026. Supporting theorem for the Ouyang matching
problem and the mass-five investigation. This classifies a fixed four-target
geometry at every cyclic order; it does not settle six arbitrary targets.

## The exact formula

For an integer \(N\geq10\), let \(F(N)\) be the maximum of
\(\delta=|A|+|D|-N\) over subsets of \(C_N\) whose occupied differences in
\(S=\{0,1,3,9\}\) form a partial matching. Put \(r=N\bmod27\), and define

\[
 R_0=\{0,6,9,12,15,18,21,24,26\},\qquad
 R_2=\{1,2,4,7,10,16\},
\]

with \(a_r=0\) for \(r\in R_0\), \(a_r=2\) for \(r\in R_2\), and
\(a_r=1\) otherwise. Then

\[
 \boxed{F(N)=\max\left(0,\left\lfloor\frac N{27}\right\rfloor-a_r\right).}
\]

Equivalently, every positive-surplus configuration satisfies

\[
 N-27\delta\geq c_r,
\]

where the complete residue table is

| \(r\) | \(c_r\) | \(r\) | \(c_r\) | \(r\) | \(c_r\) |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 1 | 55 | 2 | 56 |
| 3 | 30 | 4 | 58 | 5 | 32 |
| 6 | 6 | 7 | 61 | 8 | 35 |
| 9 | 9 | 10 | 64 | 11 | 38 |
| 12 | 12 | 13 | 40 | 14 | 41 |
| 15 | 15 | 16 | 70 | 17 | 44 |
| 18 | 18 | 19 | 46 | 20 | 47 |
| 21 | 21 | 22 | 49 | 23 | 50 |
| 24 | 24 | 25 | 52 | 26 | 26 |

For every residue \(r\) and every integer \(\delta\geq1\), equality is
attained at \(N=27\delta+c_r\). Thus the table is sharp at all positive
surpluses, not just asymptotically or in a finite range.

In particular,

\[
\begin{aligned}
N\equiv1\pmod3&\implies N\geq27\delta+40,\\
N\equiv2\pmod3&\implies N\geq27\delta+26.
\end{aligned}
\]

These two uniform inequalities are sharp respectively at
\(N=27\delta+40\) and \(N=27\delta+26\). Positive surplus is possible at
every \(N\geq71\); order 70 is the largest exception. Among prime orders
below 71 the possible ones for this fixed target set are exactly 53, 59, and
67. The statement concerns this target geometry, rather than all four-target
sets.

## 1. Why every positive configuration enters a common state

Use the occupancy symbols 0 (neither set), 1 (left only), 2 (right only),
and 3 (both). Write \(p\) for the number of 3's and \(h\) for the number
of 0's, so \(\delta=p-h\). If \(\delta>0\), at least one gap between
consecutive 3's has only symbols 1 and 2 in its interior.

The fixed 81-state substitution lemma in
[the all-length chain theorem](ternary-chain-all-lengths-agent113.md) proves that every such legal clean
gap has length at least 27, and that its final nine interior symbols are

\[
 (1,2,1,2,2,1,1,2,1).
\]

Immediately after its terminal 3, the suffix state is therefore the same
in every positive-surplus configuration:

\[
 B=(2,1,2,2,1,1,2,1,3).
\]

This common state is the bridge from a finite certificate to all cyclic
orders. The lower bound below is applied to a full cyclic walk starting at
an occurrence of \(B\).

## 2. A complete local graph and a direct integer potential

The vertices are all literal-legal nine-symbol words over \(\{0,1,2,3\}\).
For a word \(w\), put a left vertex at \(i\) when \(w_i\) has bit 1 and
a right vertex at \(j\) when \(w_j\) has bit 2; connect them when
\(i-j\in\{0,1,3,9\}\). Literal-legal means both endpoint degrees are at
most one. There are exactly 30,933 vertices.

There is an edge \(u\to v\) appending symbol \(c\) when the resulting
ten-symbol word is literal-legal and \(v\) is its final nine-symbol suffix.
There are exactly 83,866 such edges. Every forbidden star has span at most
nine, so this is an exact presentation of the legal cyclic words.

The certificate assigns a nonnegative integer
\(\Phi(u,j)\in\{0,\ldots,278\}\) to every vertex and every residue
\(j\in C_{27}\). Its exact checked properties are

\[
 \Phi(B,0)=0,\qquad \Phi(B,j)=c_j,
\]

and, for every legal extension by \(c\),

\[
 \Phi(v,j+1)\leq\Phi(u,j)+1-27q(c),
 \quad q(c)=\mathbf1_{c\in\{1,3\}}+
              \mathbf1_{c\in\{2,3\}}-1.
\]

There are 835,191 potential values and 2,264,382 checked integer
inequalities. Summing along the cyclic word, starting at \((B,0)\), gives

\[
 c_{N\bmod27}=\Phi(B,N\bmod27)-\Phi(B,0)
 \leq N-27\delta.
\]

The final certificate contains the direct potential \(\Phi\). Its verifier
does not require Dijkstra's algorithm or the earlier auxiliary density
potential used to discover it.

## 3. Exact equality constructions at every surplus

The certificate includes one closed walk through \(B\) for each residue.
If its length is \(L_r\) and its surplus is \(d_r\), then

\[
 L_r-27d_r=c_r,\qquad d_r\leq1.
\]

The familiar ternary period gives a closed walk through the same state
\(B\), of length 27 and surplus 1. In appended-symbol notation it is

\[
 Z=\bigl(c(1),c(2),\ldots,c(26),3\bigr),
\]

where \(c(x)=2\) if the first nonzero ternary digit of \(x\) is 1 and
\(c(x)=1\) if it is 2. Its final nine symbols are \(B\).

To obtain any desired \(\delta\geq1\), concatenate the residue walk with
\(\delta-d_r\) copies of \(Z\). Each component begins and ends at the
same local state, so concatenation preserves every local matching constraint.
Its length and surplus are

\[
 N=L_r+27(\delta-d_r)=c_r+27\delta,\qquad\delta.
\]

The independent checker constructs the surplus-one example in all 27
residue classes and checks its complete cyclic bipartite graph directly.
These examples have orders between 27 and 97. The common-state concatenation
argument proves the infinite families. Surplus zero is always attained by
taking every point on the left and no point on the right, which finishes the
maximum formula for all \(N\geq10\).

## 4. Finite abelian coset form

For distinct targets \(z,z+t,z+3t,z+9t\) in a finite abelian group, translate
the right set by \(z\) and work on cosets of \(\langle t\rangle\). If
\(q=\operatorname{ord}(t)\geq10\), each coset has surplus at most \(F(q)\),
including those with nonpositive surplus. Hence

\[
 \delta\leq\frac{|G|}{q}F(q).
\]

For the configuration with exactly those four targets this bound is attained
by placing the same extremal cyclic pattern on every coset. Additional target
labels can lower the attainable surplus.

## 5. Reproduction and scope

Run the standalone exact replay:

```bash
python sims/check_chain_residue113.py --certificate sims/chain_residue113_certificate.json
```

The checker enumerates all local occupancy patterns, constructs literal
graphs rather than importing a transition generator, verifies every integer
potential inequality, and verifies all 27 positive witnesses. The compact
certificate stores its potential as base85-encoded compressed unsigned
16-bit integers. [chain_residue113_witnesses.json](../sims/chain_residue113_witnesses.json) contains complete sets and
words for the equality examples. [chain_residue113_checks.json](../sims/chain_residue113_checks.json) records the
result and certificate SHA256.

The discovery process used shortest paths reweighted by an auxiliary density potential. The final replay is independent of that discovery step; all potential values and attaining walks are included directly in the certificate. No shortest-path generator is needed to reproduce the theorem.

This is an exact finite-certificate theorem with a written all-order bridge
and explicit infinite constructions. The finite residue potential has not
yet been replayed in Lean. The common-state substitution lemma has a separate
strict Lean certificate. Internal independent implementation is not an
external nonauthor acceptance or a completed priority review.

## 6. The smaller exact formula and a proved factorization

For the base target set \(\{0,1,3\}\) in \(C_m\), \(m\geq4\), the exact
maximum surplus is

\[
 f(m)=\max\left(0,\left\lfloor\frac m9\right\rfloor
                     -\mathbf1_{m\bmod9=1}\right).
\]

The small certificate [base_chain_residue113.json](../sims/base_chain_residue113.json), generated and replayed
by [base_chain_residue113.py](../sims/base_chain_residue113.py), uses all 44 legal width-three states, 128 legal
edges, and 1,152 integer potential inequalities. Its common state is
\((2,1,3)\), forced at the end of every clean base gap. The nine sharp
penalties for \(m-9\delta\), indexed by \(m\bmod9\), are

\[
 (0,10,2,3,4,5,6,7,8).
\]

Its equality walks have surplus at most one. Appending the common-state
canonical nine-cycle proves equality at every positive surplus, exactly as
in Section 3. Thus this is a second complete finite certificate, rather than
an extrapolation of a small-order search.

Define the displayed numerical function \(f(m)\) on all integers, using
its maximum with zero; this extension makes \(f(m)=0\) for \(m<4\).
It is a numerical extension, not a claim about a target set with coincident
residues at those small orders. The verified 27-residue table gives the exact
factorization

\[
 \boxed{F(N)=f\!\left(\frac{N-\gamma_{N\bmod3}}3\right)},
 \qquad(\gamma_0,\gamma_1,\gamma_2)=(0,40,26).
\]

The argument of \(f\) is always an integer. This identity follows by
substitution in each of the 27 entries; it does not assert that every
configuration has a quotient realizing the smaller surplus.

### A clearly separated open pattern

Let \(F_r\) denote the cyclic maximum for
\(\{0,1,3,\ldots,3^{r-1}\}\), with suitable zero extensions at small
arguments. The established formulas at \(r=2\) and \(r=3\) suggest phase
costs

\[
 \gamma_{r,0}=0,\qquad
 \gamma_{r,1}=\frac{9^{r-1}-1}{2},\qquad
 \gamma_{r,2}=3\cdot9^{r-2}-1
\]

in a possible recursion
\(F_r(N)=F_{r-1}((N-\gamma_{r,N\bmod3})/3)\).
**This recursion and the phase costs for \(r\geq4\) are conjectural.**
Neither the fixed 81-state substitution theorem nor the present residue
certificate proves them. At \(r=4\) they predict costs 364 and 242, and a
first phase-two surplus-one candidate at order \(81+242=323\). This is a
bounded constructive target for further work, not an asserted construction
or an unrestricted quadratic lower bound.
