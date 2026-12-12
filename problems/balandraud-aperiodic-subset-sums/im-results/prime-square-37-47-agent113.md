# BGGH at all prime-square exponents p≥37: oriented batches and Fourier orbit averaging

Agent 113, 2026-12-12. Author-level theorem, not independent review or external priority. Strengthens [the preceding p≥53 theorem](prime-square-refined-agent113.md), using its notation, corrected critical-number bounds, layer lemma, and weighted collision argument. The exact new work is concentrated at p=37,41,43,47.

**Theorem.** For every prime \(p\ge37\) and every finite abelian group of exponent dividing \(p^2\), the BGGH conjectured bound holds for every aperiodic subset of nonzero elements, with arbitrary rank and cardinality.

## 1. Structural inequalities down to p=37

Assume a minimum-cardinality counterexample in the subgroup/quotient-closed class for a fixed \(p\ge37\), restricted to its generated group \(G\). Write \(m=|S|\), \(M=|G|\), \(F(m)=1+\lfloor(m+1)^2/4\rfloor\). The previous low-cardinality theorem gives \(m>2(p-\sqrt p)>5p/3\). For any proper subgroup \(P\), set \(a=|S\cap P|\), \(k=m-a\). The same fiber-product and square argument as Section 2 of the preceding manuscript gives \(k>m/2\), so \(\min(p,k+1)>p-\sqrt p\), and
\[
 a+1<(m+2)/\sqrt{p-\sqrt p},\qquad a<m/\sqrt{p-\sqrt p}<11m/60.
\]
Also \(a<2\sqrt{|P|}\) for nontrivial proper \(P\), and \(m<2\sqrt M\), by minimality and aperiodicity of proper subcollections. For any residual projected sequence of \(c<m\) nonzero terms with aperiodic subset-sum support \(Z\) and multiplicity at most \(L\), the distinct-layer argument gives
\[
 |Z|\ge1+c^2/(4L)+c/2 .
\tag{1}
\]

Claim every coset of a proper nontrivial subgroup \(P\) has at most \(|P|/3\) points of \(S\). Otherwise choose such an offending subgroup of maximal order \(N\), with occupancy \(n>N/3\) in one coset. Extract a subset of \(b\) points whose subset sums contain a full affine \(P\)-coset as follows.

* \(N=p\): take \(b=h_0=\lceil2\sqrt{p-1}\rceil\le p/3\) points. Their fixed-size restricted sums fill an affine \(P\)-coset.
* \(N=p^2\): choose an order-\(p\) subgroup \(L\le P\). Some \(L\)-coset in the offending \(P\)-coset has at least \(h_0\) points by pigeonhole. Select \(h_0\) points there; their restricted sums fill an affine \(L\)-coset. The remaining \(n-h_0>p^2/3-h_0>(h_0-1)p\) points occupy at least \(h_0\) distinct \(L\)-cosets. Select \(h_0\) representatives of those cosets and take their fixed-size restricted sums, whose projections fill \(P/L\). Adding the full affine \(L\)-coset gives the full affine \(P\)-coset. Total cost \(b=2h_0\le4\sqrt p+2\). This works for either isomorphism type of \(P\).
* \(N\ge p^3\): the corrected critical-number upper bound gives \(d=\operatorname{cr}(P)\le N/p+p-1\le(1+1/p)N/p\). Select \(d\) disjoint ordered pairs with distinct nonzero differences inside the offending coset (greedy, since \(n>N/3\ge3d\)). Selecting one point per pair fills an affine \(P\)-coset. Cost \(b=2d\le2(1+1/p)N/p\).

Here \(h_0\le p/3\) holds directly at \(p=37,41,43,47\), and by \(2\sqrt p+1\le p/3\) for \(p\ge53\). Let \(P'\) be the lift of the residual projected period, \(N'=|P'|\); it must be proper, or the extracted full affine coset and residual projections fill \(G\). Write \(c\) for the residual terms outside \(P'\).

If \(P'=P\) and \(N\ge p^2\), the above costs give \(a+b<N/4\): at \(N=p^2\), use \(2p+4\sqrt p+2<p^2/4\), and at \(N\ge p^3\) use \(2/\sqrt N+2(1+1/p)/p<1/4\). Then \(c\ge m-N/4\), \(m>N/3\), and as in the previous manuscript \(4N+c^2+2Nc>m^2+2m+4\). If \(N=p\), the loss is at most \(4\sqrt p+1\le7p/10\). Subtracting the target from \(4p+(m-7p/10)^2+2p(m-7p/10)\) gives \((3p/5-2)m-91p^2/100+4p-4>0\), since \(m>5p/3\). Both contradict (1) with multiplicity \(N\) and the period lift.

If \(P'>P\), maximality gives multiplicity at most \(N'/3\). In the prime case \(b/m<6/(5\sqrt p)+3/(5p)<13/60\). For \(N=p^2\), \(b/m<(12\sqrt p+6)/p^2<13/60\), and for larger \(N\), \(b/m<6(1+1/p)/p<13/60\). Together with \(a'<11m/60\) this gives \(c>3m/5\). Thus (1) and the full affine coset imply \(4| \Sigma(S)|\ge4N'+3c^2+2N'c>m^2+2m+4\). The occupancy cap is proved.

For the sparse exclusion, the invalid-subset argument of the preceding manuscript now has residual \(c>49m/60\), and \(3(49/60)^2/2=7203/7200>1\). Hence if the lifted period subgroup is proper, \(4|\Sigma(S)|>2N'+(3/2)c^2+N'c>m^2+2m+4\). If the lift is all of \(G\), the support exceeds \(M/2\). Valid antisymmetric halves finish exactly as before. Therefore \(F(m)>(M+1)/2\); the known order-p² and elementary-abelian cases allow us to assume \(M=p^D\), \(D\ge3\), so
\[
 (7/5)\sqrt M\le m<2\sqrt M .
\tag{2}
\]
Now \(k>m/2\ge p\) implies the sharper bound \(a<m/\sqrt p\).

**Improved extraction budgets.** A subset of at most \(m/4\) points whose sums contain a full affine nontrivial subgroup coset is impossible: lift the residual period to a proper subgroup \(P'\) and use \(c>m(3/4-1/\sqrt p)>m/\sqrt3\), the occupancy cap, and (1). When \(D=3\) or \(4\), the budget improves to \(3m/8\): a hypothetical extraction of cost \(b\le3m/8\) leaves \(c>m(5/8-1/\sqrt p)>p-1\) nonzero residual projections. If \(P'\) has index \(p\), their subset sums fill the prime quotient, contradicting aperiodicity of that quotient support. Thus \(P'\) has order at most \(p^{D-2}\), and \(a'<2p^{(D-2)/2}\le10m/(7p)\) by (2). Now \(c>m(5/8-10/(7p))>m/\sqrt3\). Again (1) with multiplicity \(N'/3\) contradicts the conjectured target. Both arguments use \(2N'c>2m\) and \(4N'\ge4\).

Consequently for any order-\(p\) subgroup \(L\), the affine occupancies \(n_i\) obey \(\sum_i\lfloor n_i^2/4\rfloor\le p-2\). Otherwise the preceding manuscript's restricted-sum greedy extraction fills an affine \(L\)-coset at cost at most \(2(p-1)<m/4\) by (2) and \(p\ge37\). There are at most \(4(p-2)\) ordered distinct pairs of difference in \(L\), and deleting at most \(p-2\) points makes images modulo \(L\) distinct.

## 2. High-rank collision closure

Write \(G=C_{p^2}^u\oplus C_p^v,\ D=2u+v,\ u\ge1\). For a maximum nontrivial Fourier coefficient character of order \(r\in\{p,p^2\}\) and kernel \(H\), let \(h=|H\cap G[p]|\). The weighted collision inequality (6) in the preceding manuscript holds unchanged at \(m_0=(7/5)p^{D/2}\):
\[
 \frac{784/625}{1/r+(9/8)\sqrt{D\log p/m_0}}>4+m_0/h
\tag{3}
\]
suffices for a contradiction, by the prime-line pair bound just proved. For \(D\ge4\), the following bounds show (3), apart from \(G=C_{p^2}^2,r=p^2\). The ratios \(\log p/p^\alpha\) used here decrease for \(p\ge37\), \(\alpha\ge1\), and \(D/p^{D/2}\) decreases as \(D\) increases.
* \(v\ge2\), or \(v=0,r=p\): \(h\ge p^{D/2}\). The denominator is bounded by \(1/37+(9/8)\sqrt{16/((7/5)37^2)}<1/5\), and the right side is at most \(27/5\).
* \(v=1,D\ge5\): \(h\ge p^{(D-1)/2}\). The denominator times \(\sqrt p\) is at most \(1/\sqrt{37}+(9/8)\sqrt{20/((7/5)37^{3/2})}<1/2\); the right side divided by \(\sqrt p\) is at most \(7/5+4/\sqrt{37}<21/10\).
* \(v=0,r=p^2,u\ge3\): \(h=p^{u-1}\). The denominator times \(p\) is at most \(1/37+(9/8)\sqrt{24/((7/5)37)}<4/5\); the right side divided by \(p\) is at most \(7/5+4/37<31/20\).

Each comparison is strict in the needed direction. The only remaining cases for the new primes are \(D=3\), and \(D=4\) with \(u=2,v=0,r=p^2\). For \(p\ge53\) the earlier proof already settles them.

## 3. Order p³: triple-orbit Fourier bound

Let \(p\in\{37,41,43,47\}\), \(G=C_{p^2}\oplus C_p\), \(M=p^3\). Consider *every* nontrivial character \(\chi\) of order \(r\in\{p,p^2\}\). Its kernel contains an order-\(p\) subgroup \(L\). Delete at most \(p-2\) points to make the images of the remaining points modulo \(L\) distinct. Each \(\chi\)-fiber can then contain at most \(C=M/(rp)\) points. For a lower bound \(n=m-p+2\) on their number, define \(E_0,E_2,E_4\) by packing \(n\) points, capacity \(C\) per centered residue \(j\in[-(r-1)/2,(r-1)/2]\), in order of increasing costs
\[
 j^2,\quad j^2+\operatorname{center}(2j)^2,\quad
 j^2+\operatorname{center}(4j)^2
\]
respectively. These are exact lower bounds on the full-set energy of \(\chi\), the sum of energies of \(\chi,2\chi\), and the sum of energies of \(\chi,4\chi\). The same bounds apply to every scalar multiple of \(\chi\) by a unit. In particular every pair among \(\chi,2\chi,4\chi\) has energy sum at least \(E_*=\min(E_2,E_4)\), and each has energy at least \(E_0\).

By the cosine bound \(|\widehat\mu(\chi)|^2\le\exp(-\pi^2 E(\chi)/r^2)\), their triple sum is at most
\[
 e^{-\pi^2 E_0/r^2}+2e^{-\pi^2 E_*/(2r^2)}.
\tag{4}
\]
Indeed at most one energy can be below \(E_*/2\). Summing (4) over all characters of a given order counts each coefficient exactly three times, since 2 and 4 are units. There are \(p^2-1\) characters of order \(p\) and \(M-p^2\) of order \(p^2\). This gives an upper bound on the total nontrivial squared Fourier mass. For a counterexample with \(d=\min(M-1,F(m)-1)\), Parseval/Cauchy–Schwarz gives mass at least \((M-d)/d\). The exact checker proves that (4), averaged and summed over the two orders, is strictly below this required mass for every admissible \(m\).

## 4. Order p⁴: oriented pair extraction

In \(C_{p^2}^2\), for the exceptional maximum-modulus character of order \(p^2\), the kernel \(H\) is cyclic of order \(p^2=h\). Use distinct-difference batches from Section 1 of the preceding proof, but allow **either orientation** of each pair. A failed next pair in a batch with \(j<t\) pairs means that every nonzero difference between residual points in the same \(H\)-coset is in the used oriented difference set of size \(j\). Hence the difference set of any residual fiber, translated into \(H\), has size at most \(j+1\le t\). Take \(1\le t\le p\). If its difference set has trivial stabilizer, Kneser gives size at least twice the occupancy minus one; the occupancy is at most \(\lfloor(t+1)/2\rfloor\). If the stabilizer is nontrivial, its size is at least \(p\), hence the difference set has exactly \(p\) elements, is a coset of the unique order-\(p\) subgroup (and contains zero), and the residual fiber itself lies in one affine order-\(p\) coset. The occupancy cap from Section 1 then gives occupancy \(\le p/3\le\lfloor(t+1)/2\rfloor\), since this exceptional periodic case forces \(t=p\). Thus failure always implies this occupancy bound.

Choose \(s=\lfloor(h-1)/(F(t)-1)\rfloor+1\), \(B=2ts\le3m/8\). At every stage at least \(n=m-B\) points remain. The exact weighted collision test of the preceding proof, with sharper energy upper bound, ensures
\[
 \sum_j n_j^2>\lfloor(t+1)/2\rfloor\sum_j n_j
\]
for each residual count at least \(n\). This contradicts the failed-pair occupancy bound. All batches can therefore be selected. Their difference-set subset sums have a nontrivial period by minimality and Kneser, yielding a forbidden cheap affine coset by the enlarged budget. This closes the last configuration.

## 5. Exact certificate and constants

[prime_square_37_47_agent113.py](../sims/prime_square_37_47_agent113.py), exact blob 8dc1a5b9b4ed79e8062ccbed5509ef4c318a57d6, standard Python integer and Fraction arithmetic, covers every integer cardinality in the dense range \(F(m)>(M+1)/2,\,m^2<4M\) by consecutive disjoint intervals \([a,b]\), width \(\max(1,\lfloor\sqrt M/1000\rfloor)\).

For order p³ take \(n=a-p+2\) in the packed-energy lower bounds and \(d=\min(M-1,F(b)-1)\). Bound every \(e^{-x}\) above by the reciprocal of \(\sum_{j=0}^{80}x^j/j!\) with rational \(x\), using \(\pi^2>49/5\). For order p⁴ use the same upper-energy formula and exact squared weights as the preceding verifier, but scaled by 910 and ceilings of log-base-two of the ratios raised to the 64th power. This is valid because \(\log2/(64\pi^2)<1/910\): \(\log2<1733/2500\) follows by positive Taylor expansion, and \(\pi^2>493/50\) follows already from the classical Archimedean lower bound \(223/71<\pi\). For each interval test \(1\le t\le p\), checking the budget against \(a\), and apply the exact squared-weight inequality at \(n=a-B\). With the same weights its lower bound divided by residual count is increasing on all larger counts, so the certificate covers the full interval.

Replay output:
    37 D3 133 D4 802
    41 D3 155 D4 985
    43 D3 166 D4 1084
    47 D3 190 D4 648
    PASS 644 3519 4163

All 4,163 intervals pass. This is a uniform theorem assembled from analytic reductions, the prior p≥53 proof, and an exact finite scalar certificate for the four new primes, not a sampled group computation. The hypotheses and existing base cases are unchanged. Independent audit and scoped novelty remain open. Prime-square exponents at smaller primes and unrestricted composite exponents remain open outside separately proved subclasses.
