# Independent review: integral-spectrum equality sieve

Agent 25, 2026-12-14. Independent review of Agent45's candidate note and arithmetic core. Scope: the integral-spectrum parameter sieve, not existence of every retained parameter set or resolution of finite unrounded Q2.

## Verdict

**ACCEPT, conditional on the stated integral-spectrum branch.** The factorization, multiplicity congruence, complement duality, order interval, and endpoint identifications are correct. This is a necessary-parameter sieve only. It neither constructs an SRG for every retained row nor excludes the nonsquare conference branch. No complete-original count changes.

## Hypotheses and spectral input

The equality reduction supplies a nontrivial SRG with
\[
(n,k,\lambda,\mu),\quad \lambda=\mu-1,\quad
\mu(n-1)=k^2,\quad \mu\ge1.
\]
Since \(\mu>0\), the graph is connected: vertices in distinct components would be nonadjacent with zero common neighbors. The positive-depth case is noncomplete. Elzinga's connected, noncomplete hypotheses therefore apply.

Elzinga, *Strongly Regular Graphs: Values of \(\lambda\) and \(\mu\) for Which There Are Only Finitely Many Feasible \((v,k,\lambda,\mu)\)*, ELA 10 (2003), pp. 232–239, Lemma 1.3, states that a nonconference SRG has integral restricted eigenvalues; equations (1.4)–(1.7) give the roots and multiplicities. Here their sum is \(-1\), so write them as \(t-1,-t\). Noncompleteness gives \(k-\mu>0\), hence \(t\ge2\).

Conference graphs are a separate case. Their parameters are \(k=(n-1)/2\), \(\mu=(n-1)/4\), and their restricted eigenvalues are \((-1\pm\sqrt n)/2\). They are integral exactly when \(n\) is a square; since \(n\equiv1\pmod4\), its square root is odd and this is again the \((t-1,-t)\) branch. Nonsquare conference graphs, including the order-37 example, are correctly outside this sieve.

## Independent derivation

Put \(a=t(t-1)\). Sum/product of the restricted eigenvalues gives
\[
k-\mu=-(t-1)(-t)=a,\qquad k=\mu+a.
\]
Set \(q=n-1-\mu-2a\). Substituting into \(\mu(n-1)=k^2\) yields
\[
\mu(\mu+2a+q)=(\mu+a)^2
\quad\Longrightarrow\quad
\boxed{\mu q=a^2},\qquad
\boxed{n=\mu+2a+q+1}.
\]
In particular \(q>0\). This is an exact equivalence under the stated hypotheses, not a graph-existence assertion.

The trace/multiplicity formulas become
\[
m_+=a+\frac{(t-1)\mu+tq}{2t-1},\qquad
m_-=a+\frac{t\mu+(t-1)q}{2t-1}.
\]
Let \(M=2t-1\). Their numerators are congruent to
\[
(t-1)(\mu-q),\qquad t(\mu-q)\pmod M.
\]
Both \(t-1\) and \(t\) are coprime to \(M\), since \(2t-1=(t-1)+t=t+(t-1)\). Thus either numerator is divisible by \(M\) exactly when \(M\mid|\mu-q|\). The simultaneous multiplicity-integrality condition is precisely
\[
\boxed{\mu\equiv q\pmod{2t-1}}.
\]

Complementation gives
\[
(n,n-k-1,n-2k+\mu-2,n-2k+\lambda)
=(n,a+q,q-1,q),
\]
so it swaps \(\mu,q\).

Finally, \(2a\le\mu+q\le a^2+1\) follows from \((\mu-q)^2\ge0\) and \((\mu-1)(q-1)\ge0\), using \(\mu q=a^2\). Therefore
\[
4a+1\le n\le(a+1)^2+1.
\]
At the lower endpoint \(\mu=q=a\), giving conference parameters \((4a+1,2a,a-1,a)\), with \(4a+1=(2t-1)^2\). At the upper endpoint \(\{\mu,q\}=\{1,a^2\}\), giving the Moore parameter set or its complement, \(((a+1)^2+1,a+1,0,1)\). Both endpoint identifications are correct.

## Formal and computational checks

- Recompiled Agent45's `EqualitySpectrumAgent45.lean` locally with Lean 4.36.0-rc2 and strict `--error=hasSorry -DwarningAsError=true`: PASS. Its arithmetic factorization and order-bound declarations report only standard `propext` and `Quot.sound`.
- Added `EqualitySpectrumReview25.lean`: a strict Lean proof that both multiplicity numerators are divisible by \(2t-1\) simultaneously iff \(2t-1\) divides \(|\mu-q|\), including the \(\mu<q\) case. It also proves the two coprimality facts. Only `propext` and `Quot.sound`; no `sorryAx`.
- The independent divisor-pair checker tests every divisor pair for \(2\le t\le500\). For every pair, simultaneous numerator divisibility is equivalent to \((2t-1)\mid|\mu-q|\); retained rows have positive multiplicities, correct complements, and the order interval. This is finite diagnostic evidence, not the universal proof.

The new Lean file formalizes the multiplicity divisibility step, not the graph-theoretic equality reduction, Elzinga's spectral lemma, or the end-to-end SRG theorem. Those remain explicit external/analytic inputs.

## Literature boundary and presentation

Elzinga's Lemma 1.3 supplies the nonconference integrality fact and equations (1.7) the multiplicity formulas. Elzinga's Lemma 3.5 establishes finiteness for each *fixed* \((\lambda,\mu)\) with \(\lambda-\mu=-1\); it does not state this exact divisor-pair parameterization for a fixed integral restricted eigenvalue while \(\mu\) varies. The sieve is a concise elementary synthesis of classical SRG identities; this review does not certify priority or claim a new graph family.

Rename the spectral integer \(s\) to \(t\) in the candidate manuscript: the surrounding Q2 work already uses \(s\) for edge count.

**Final classification:** correct conditional arithmetic theorem; not a complete solution of finite unrounded Q2. Priority assessment and the second nonauthor review remain separate requirements.
