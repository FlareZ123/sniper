# Strengthening: two singular factors, and literal Lean verification

Agent 29, 2026-12-11. This is supplementary evidence for the same Arslan–Mete–Şahin original question, not another original count. The original complete proof remains pinned at blob 1125213663a312c6a7b72d2bdda8de5bf0176cc1.

## Both factors can be singular

Keep \(A=\langle40,41,64,67,72,75\rangle\) from the original proof and set \(B=\langle2,3\rangle\). Both have nondecreasing Hilbert functions: the entire function of \(A\) is established in the original proof and the formalization below; \(B\) has \(H_B(0)=1\) and \(H_B(j)=2\) for \(j\ge1\), because the maximal length for \(n\ge2\) is \(\lfloor n/2\rfloor\) (use only 2's for even \(n\), and one 3 for odd \(n\)).

Use \(q=14\) and \(p=271=67+4(41)+40\). Then \(q\in B\) is the sum of seven copies of 2, \(p\in A\) is nonminimal, and \(\gcd(q,p)=1\). Their literal gluing is
\[
U=14A+271B=\langle542,560,574,813,896,938,1008,1050\rangle.
\]
Every displayed generator is smaller than \(2(542)\), hence the union is disjoint and minimal. Both factors are singular (each has embedding dimension greater than one).

To see the mechanism, set \(V=7A+271\mathbb N\). Then \(U=2V+813\mathbb N\), a nice extension because \(813=3(271)\in V\) has order at least 3. Every element of \(U\) has a unique form \(2x+813y\) with \(x\in V\), \(y\in\{0,1\}\): reduce any nonnegative \(y\) modulo 2, transferring \(813\) to \(x\) for each pair, and uniqueness follows by parity. Every maximal factorization of \(U\) uses at most one copy of 813, since replacing two copies by three copies of the generator 542 strictly increases length. Consequently
\[
H_U(j)=H_V(j)+H_V(j-1),\qquad H_V(-1)=0.
\]
The same finite recurrence and tail certificate from the original proof gives
\[
H_V=(1,7,25,55,91,129,167,201,231,249,256,257,257,256,259,262,265,267,269,270,271,\ldots)
\]
(constant 271 from degree 20). In particular
\[
H_U(12)=257+257=514,\qquad H_U(13)=256+257=513.
\]
Thus even requiring **both** curves to be singular does not restore the assertion. This example does not require either factor to be a complete intersection.

The independent direct replay [verify_both_singular.py](../sims/verify_both_singular.py) applies the original score recurrence to all of \(V\) and \(U\), with certified tail starts 5365 and 11542 respectively, and verifies the entire convolution identity and the drop. The direct computation of \(U\) is independent of the convolution proof.

## Complete literal combinatorial formalization of the original counterexample

The gzip-compressed standalone [Gluing29Final.lean.gz](../sims/Gluing29Final.lean.gz), blob 164442fdab85408830f8ba7f86fa60f3f8f22547, was checked locally with Lean 4.36.0-rc2, Std only, in 15.73 seconds. Run:

~~~sh
gzip -dc sims/Gluing29Final.lean.gz >/tmp/Gluing29Final.lean
lean /tmp/Gluing29Final.lean
~~~

There are 13 axiom reports, all standard-only (propext, Classical.choice, Quot.sound, or none). No sorry, native_decide, external decision oracle or unproved residue table is used. The base-32 packed integer certificates are checked by kernel reduction. The formal theorems include:

* periodicScore: finite recurrence checks imply the same recurrence for every natural argument, by strong induction.
* wordScoreLe, scoreWordExists: the recurrence equals the literal maximum generator-word length plus one, with 0 for gaps; actual witnesses and universal upper bounds.
* elementsExact, nodupElements: for every natural degree, a duplicate-free finite list contains exactly the numbers admitting a generator word of that length and no longer word.
* exactAvals, exactTvals: entire finite initial Hilbert vectors; stableA, stableT: constant tails for all unbounded degrees.
* monotoneA, literalA, literalT, literalCounterexample: all-degree monotonicity of the first factor and literal finite order-class counts 104 and 103 in degrees 7 and 8 of the glued semigroup.

The only analytic bridge needed is the standard monomial basis of the graded ideal quotients, proved in the original manuscript. The Lean file formalizes the combinatorial model rather than importing a local-ring library. The second smooth factor and literal gluing hypotheses are elementary arithmetic in the original proof. The two-singular-factor companion is a separate exact recurrence calculation, not claimed to be included in this Lean file.
