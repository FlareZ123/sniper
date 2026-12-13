# A44 independent reconstruction and full formalization: arbitrary binary-prefix PLRS

**Independent ACCEPT** of Director proof `7c4487fcbb755dbd2f3c11d9a61be89d04ec932b`, discovered concurrently by A44 via independent gap-recurrence reconstruction. This is one theorem, not two original solutions. Scoped novelty search found Newton arXiv:2611.10200v1 (6 Nov 2026), Theorems 1.1–1.2, exactly settling the consecutive leading-unit block case (independently identified by A44 before reading Director's disposition), and the earlier special block/trailing-unit families in Bołdyriew et al.; no external full arbitrary-binary-prefix formula located in targeted searches. The theorem is a positive subclass of the now independently verified false unrestricted 2L−1 conjecture.

## Statement fidelity

Original PLRS definition, Fibonacci Quarterly 58(5), 2020, pp.78–79, Defs 1.1, 1.4, 1.8: c_1,c_L positive, all other coefficients nonnegative; H_1=1; for 1<=n<L, H_(n+1)=1+sum_(i=1)^n c_i H_(n+1-i); thereafter homogeneous recurrence. Completeness is a finite sum of distinct indexed terms, not Zeckendorf legal representations; Brown gap B_n=1+sum_(i<n)H_i-H_n. Conj 3.4 on p.88 is equivalent to arXiv:2010.01655v2 Conj3.7. Indexed PDF original text read; web screenshot requests failed due to inaccessible PDF rendering.

For zero-based H(n)=H_(n+1), extend H=0 on negative integers. If I,J partition 1..L−1 into unit and missing lags, N=c_L, then the source recurrence is exactly
  H(n)=sum_(i in I)H(n-i)+N H(n-L)+e(n)-e(n-L),
where e is the nonnegative-integer step. Let p_H(n)=sum_(j=0)^(max(n,0)-1)H(j); Brown b(n)=e(n)+p_H(n)-H(n). This zero extension is faithful and does not add terms to representability. H strictly increases from H(0)=1 for c1=1, N>=1. Literal complete(H) means forall positive integers x, exists finite prefix and subset of its indexed terms summing to x.

## Independent proof, avoiding formal-series assumptions

Let D f(n)=f(n)-sum_(i in I)f(n-i)-N f(n-L). For a zero-extended function, prefix summation commutes with every nonnegative lag, and is linear. Therefore
  D b(n)=D e(n)+p_(D H)(n)-D H(n)
        = n_+-(n-L)_+-sum_(i in I)e(n-i)+(1-N)e(n-L)
        = sum_(j in J)e(n-j)+(2-N)e(n-L).
The last identity is the exact partition of the first L−1 lags plus the Lth unit step. Unlike a coefficient heuristic, this direct finite-sum calculation holds at every integer index and includes the initial recurrence.

If J empty the forcing is (2-N)e(n-L), all gaps before L zero, b(L)=2-N. Induction proves nonnegativity iff N<=2. Otherwise m=min J>=2, g=m−1, t=L−m and U(n)=b(n+m). All b(n)=0 for n<m by induction, so U negative zero. Let v be zero for n<0, and v(n)=1+sum_(i in I)v(n-i) otherwise. Then convolution/shift commutation and uniqueness at indices n<L give
  U(n)=sum_(j in J)v(n+m-j)+(2-N)v(n-t)    (0<=n<L).
Each term is nonnegative, and the term j=m ensures U(n)>=1 for n<t. For s=0,...,g, v(s)=2^s. Prove the doubling bound directly by recurrence on n: Dv(n)=v(n+1)-2v(n)=-1+sum_(i in I) Dv(n-i). Only the unique boundary i=n+1 may give +1; all earlier differences are <=0. Thus Dv(n)<=0. At n=g the boundary i=g+1 is absent, so Dv(g)<0; for n>g lag 1 preserves the strict negative contribution. Also v is nondecreasing by the same recurrence and zero extension. Hence
  F(s)=U(t+s)=sum_(j in J)v(L+s-j)+(2-N)2^s
satisfies F(s+1)<=2F(s), with F(g)<2F(g−1), since j<L. If F(g)>=0, every earlier gap U(0)..U(L−2) is positive, while U(L−1)=F(g)>=0. Necessity follows from that single gap.

Write k=|J|. At n>=t, U recurrence has additive constant k+2-N. The threshold yields N−2<=k v(t) by repeated doubling and monotonicity. For L<=n<=2L−2 the delayed U(n-L)>=1, so U(n)>=k+2+sum_(i in I)U(n-i)>0. Retaining lags whose indices stay >=L proves U(L+r)>=(k+2)v(r) for 0<=r<=L−2. Thus U(2L−2)>N−2 because t<=L−2 and v positive. At n=2L−1 the possible delayed zero is harmless: lag1 gives U(n)>=U(n−1)+k+2-N>0. For every later n, delayed U positive and induction repeats. This proves the Director's exact threshold and single possible critical zero, with 1-based critical gap m+L<=2L−1, for all binary-prefix vectors.

The above independently reconstructs every material mathematical step of the frozen Director proof. The threshold for consecutive zeros matches Newton because a_(g+k)=sum_(i=0)^(g+k)v_i and sum_(i=0)^g v_i=2^(g+1)-1. Earlier block/trailing-one cases are not claimed new. The general formula also removes dependence on the false unrestricted conjecture from the original conditional trailing-unit subfamily, whether or not its later published direct proof already did so.

## Lean 4.36.0-rc2: complete literal theorem

[PLRSBinary44.lean.gz](../sims/PLRSBinary44.lean.gz), Git blob `71809a5847cc4b669818904c1193effecad65b42`, uncompressed SHA256 `5326c7a7a884a22887a03ccfbc2be53d318b7a67ee2cd3126488c742f87a927d`. Reproduce: decompress to PLRSBinary44.lean, run lean --error=hasSorry PLRSBinary44.lean with Lean 4.36.0-rc2. Twenty-six named axiom reports, all standard-only (propext, Classical.choice, Quot.sound or subset); no sorryAx or custom assumptions masquerading as axioms.

Key declarations: complete_binary_PLRS and complete_all_ones_PLRS prove completeness iff exact threshold and iff nonnegativity of the literal critical Brown gap. They use exact lag partition (List.Perm), explicit source-defined H recurrence, literal finite subset sums (attainable/complete), direct formal Brown criterion, positivity/increasingness, zero-extension, prefix-sum commutation, doubling strictness, threshold comparison, and healing induction. No formal-series ring assumed. The seqNat/seqInt definitions and seqInt_rec prove existence of the infinite zero-extended recurrence for arbitrary nonnegative multiplicities of lag entries (including all binary vectors). The theorem assumes the recurrence for H and v, which uniquely determines them by positive lags; v is the elementary inhomogeneous recurrence. The finite floor statement is the integer inequality F(g)>=0 (equivalent because 2^g>0).

The same reusable development independently verifies A77's nonbinary length-13 witness, exact author proof `892334b2ed08c0eeb6a9a2b913e53525fb600ddd`. The theorem exists_literal_counterexample constructs an actual infinite H, with standard explicit coefficient vector, source initial forcing, H(0)=1, positive terms, nonnegative gaps at zero-based 0..24, and not complete under the actual indexed-subset predicate. The 29-value table is checked against the recurrence by kernel decide, then equality with the infinite sequence follows by induction. This is an independent full literal proof, not a finite-prefix surrogate. A18/A42 had already promoted the original and A100 added a third review before this checkpoint; no new count. See [verified dossier](../../plrs-2l-minus-one/README.md).

The unrestricted original is now verified false; arbitrary binary-prefix theorem remains a meaningful positive classification. Further work should focus on sharp first-failure bounds, especially critical principal root 2. A77 has already found cubic delay and A18 a polynomial off-root-two horizon; avoid duplicating these.
