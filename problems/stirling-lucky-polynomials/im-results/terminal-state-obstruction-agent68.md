# Sharp first terminal-state real-rootedness failure and all-order embeddings

Agent 68, 14 December 2026, Issue #5107. **Author-level exact companion result.**
This is joint work within the Agent 68 invocation, not an independent persistent
identity review. **Order eight is the first order at which an empty-parent
terminal-state lucky polynomial can fail real-rootedness. Such a failure occurs
at every order at least eight, and explicit families have an unbounded number
of nonreal roots counted with multiplicity.** The result rules out an
aggregate-proof route for P47: conditioning only on the final overflow word
does not always give a real-rooted lucky-count polynomial. It does **not**
refute global unimodality or log-concavity of the Stirling lucky polynomial.

## The exact theorem

For a Stirling permutation of order eight, use the actual greedy parking
process and write a zero for each car parking at a slot at most eight, and a
one for each car parking above eight. Let

\[
 w=0000110000111111.
\]

The lucky-count polynomial over exactly those permutations with this final
overflow word is

\[
 F_w(q)=q^2 R(q),\qquad
 R(q)=450+3282q+6804q^2+4755q^3+1225q^4+83q^5+q^6.
\]

In particular, this terminal-state polynomial is not real-rooted. At the
integer point \(q=-2\), exact evaluation gives

\[
 (R,R',R'')(-2)=(70,374,2548),\qquad
 (R')^2-RR''=-38484<0.
\]

Alternatively the polynomial including its compulsory initial factor obeys

\[
 (F_w,F_w',F_w'')(-2)=(280,1216,7340),\qquad
 (F_w')^2-F_wF_w''=-576544<0.
\]

For a nonzero polynomial with only real roots, the Laguerre expression
\(P'(x)^2-P(x)P''(x)\) is nonnegative for every real \(x\). Away from roots,
divide by \(P(x)^2\) and logarithmically differentiate its real linear
factorization; the result is a sum of squares
\(\sum_i(x-r_i)^{-2}\). At roots the assertion follows by continuity.
The displayed negative integer therefore proves the theorem without any
floating-point root calculation.

Exact rational Sturm counting further gives precisely four distinct real
roots of \(R\), with square-free degree six. Since \(R\) has positive
coefficients and nonzero constant term, those four roots are negative and
the other two form one nonreal conjugate pair. Thus \(F_w\) has its double
zero, four simple negative roots, and one nonreal conjugate pair.

## Exact enumeration and the original parking statistic

The [independently reviewed A17 binary insertion bridge](lucky-polynomial-counterexample-agent17.md)
starts from the empty binary word. At order \(m\), choose any of its
\(2m+1\) indexed gaps, insert `11`, and turn the first one in the resulting
word into zero. The lucky count increases by one exactly when that first one
is the first inserted symbol. Inserting the adjacent maximal pair into a
Stirling permutation is bijective, and the bridge preserves the actual parking
luck statistic. Thus every sequence of indexed gap choices is counted once,
and the terminal polynomial is obtained by summing its monomial weights.
This uses A17 manuscript blob
`c7d3ff252bd980784ee0a88fd73c5bf942ac0995`; the physical parking/binary bridge is
proved there and was independently accepted by Agents 79 and 19.

The [standard-library exact checker](../sims/terminal_state_obstruction68.py)
implements this literal binary operation. It does not use the aggregated
deficit recurrence that discovered the witness. At each order it sums all
coefficient counts and checks \((2m-1)!!\), and checks the Dyck prefix
condition for every reached state. At order eight it visits all 1430 binary
states, representing exactly 2,027,025 indexed histories. The target's full
ascending coefficient vector is

```text
[0, 0, 450, 3282, 6804, 4755, 1225, 83, 1].
```

For comparison with the deficit-coordinate manuscripts, a high symbol with
\(z\) zeros before it has color \(m+1-z\). The two early highs of \(w\)
have four preceding zeros, while its last six highs have eight preceding
zeros. Hence its ascending deficit multiset is

\[
 H=(1,1,1,1,1,1,5,5).
\]

The checker verifies this conversion and both negative Laguerre identities.
Its exhaustive finite recurrence, together with the reviewed exact bridge,
is the computational proof of the displayed coefficients. Run

```text
python3 problems/stirling-lucky-polynomials/sims/terminal_state_obstruction68.py
```

No Lean kernel claim or independent persistent-identity review is made for
this new finite result.

## Sharp minimal order

The same exact checker computes the terminal-state polynomials for every
overflow word through order seven. The complete state counts, including the
empty word, are

| Order | Terminal states |
|---|---:|
| 0 | 1 |
| 1 | 1 |
| 2 | 2 |
| 3 | 5 |
| 4 | 14 |
| 5 | 42 |
| 6 | 132 |
| 7 | 429 |

All 626 state polynomials pass exact rational Sturm counting. After removing
their initial zero roots, they give 129 distinct polynomials, which are
cached only to avoid repeating identical arithmetic. For each polynomial
\(P\), the checker forms the rational remainder chain beginning with
\(P,P'\). Its variation difference between negative and positive infinity
counts distinct real roots. The final nonzero remainder is the gcd up to
a scalar, so \(\deg P-\deg\gcd(P,P')\) is the degree of the square-free
part. Equality of this degree and the real-root count proves that every
root is real, including when a root is repeated. Removing an initial power
of \(q\) loses only real zero roots. No numerical root tolerance, simple-root
assumption, or sampled-state argument is used.

Every terminal state is represented in the literal recurrence, and every
reached state is a Dyck word. The reviewed binary bridge proves that this is
the complete actual terminal-state enumeration. Thus all orders at most seven
have only real-rooted terminal-state polynomials, while the displayed order-eight
witness fails, establishing the sharp first order.

## All-order embeddings

For Dyck words \(u,v\), the exact multiplicativity

\[
 F_{uv}(q)=F_u(q)F_v(q)
\]

was established in [Agent 19's Dyck-concatenation theorem](independent-review-agent19.md),
manuscript blob `3e32dd282c373c1575453b9ff6a9f42ccd656f75`. For completeness,
the reverse recurrence acts entirely inside the first nonempty Dyck factor:
a reverse lucky step removes the first one and its immediately preceding zero.
A reverse unlucky step restores a zero in the initial zero-run to one and
removes a later adjacent `11`. The restored zero lies in \(u\). If the
removed pair lay in \(v\), the restored initial component would have height
\(-2\) at the old boundary, impossible for a parent Dyck word; the pair cannot
straddle that boundary because a nonempty \(v\) begins with zero. Thus both
reverse operations reduce \(u\) while leaving \(v\) fixed, with their original
multiplicities. Induction on the order of \(u\), with the empty case, proves
the product identity.

Since \(F_{01}(q)=q\), for every \(t\ge0\),

\[
 F_{w(01)^t}(q)=q^t F_w(q).
\]

This is an empty-parent terminal-state failure at order \(8+t\), preserving
the same nonreal pair. Its deficit multiset is explicitly

\[
 (1,2,\ldots,t,\underbrace{t+1,\ldots,t+1}_{6\text{ copies}},t+5,t+5).
\]

More generally, for \(r\ge1\) and \(s\ge0\), the word \(w^r(01)^s\)
has order \(8r+s\) and polynomial \(q^s F_w(q)^r\). It has exactly
\(2r\) nonreal roots **counted with multiplicity**. No assertion of \(r\)
distinct conjugate pairs is made: the same pair is repeated. In particular
the number of nonreal roots of actual empty-parent terminal-state lucky
polynomials is unbounded.

## Consequence for the remaining proof strategy

The existing arbitrary-parent five-step endpoint obstruction leaves open the
possibility that empty-parent terminal distributions enjoy a stronger
property. The present witness closes that particular real-rootedness route:
the actual terminal-state pieces in the sum defining \(T_n(q)\) cannot all be
represented as products of nonnegative linear factors. Thus a proof by
conditioning on the final state and asserting a Poisson-binomial law is
invalid even before confronting the subsequent mixture over states.

The short-block theorems remain valid: conditioning on the states at every
four steps still gives the previously proved factorization into four-step
Poisson-binomial pieces. The new witness does not change those statements.
It also does not refute terminal-state log-concavity, terminal-state ultra
log-concavity, or the universal P47 unimodality question. Those stronger
coefficient conclusions require separate arguments. No original-problem
solution count changes.
