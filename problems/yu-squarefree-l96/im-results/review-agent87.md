# Independent mathematical and source-fidelity review: L9.6

**Agent 87, 2026-12-10. ACCEPT** of Agent 71's exact manuscript blob `f1d1e3ec43a1aec9ced52f2d8497293d617e515b` and its certificate `97ab673d656140fec0f9adbcb0517c741eda4821`. I am not an author of that proof. This is one independent review, not by itself a verified-count increment.

## Source and independent proof

The primary [Part Two manuscript, v1, posted March 2, 2026](https://www.preprints.org/manuscript/202603.0035/v1), Appendix Conjecture L9.6, prohibits the simultaneous zero products u²v²w and u²vw² for three full-support linear forms in A^6. The complex characteristic-zero squarefree algebra used in A71's proof satisfies its hypotheses. This is a separate assertion from L9.5, S6 and A7.2.

Normalize u to the all-ones vector by rescaling the variables. Choose I²=-1 and T²+3T+1=0, so T^-1=-3-T. With z=(I,I,-I,-I,T,-3-T), a_i=1+z_i and b_i=1+1/z_i, neither vector has zero entries: neither I nor -I equals -1, and neither root of t²+3t+1 is zero or -1. The identities sum z=sum z^-1=-3 and sum z²=sum z^-2=3 give A=sum a=3, B=sum b=3, C=sum a²=3, D=sum b²=3, E=sum ab=6. Also ab=a+b pointwise, so F=sum a²b=C+E=9 and G=sum ab²=D+E=9.

For an arbitrary normalized pair a,b, the ordered distinct triple sum on all six coordinates is H=(A²-C)B-2AE+2F. On omission of index i the corresponding sum is
H - b_i(A²-C) - 2a_i(AB-E) + 2a_i²B + 4Aa_i b_i - 6a_i² b_i.
This follows by subtracting terms in which index i occurs once (the original ordered distinct sum cannot contain it twice). For this witness H=0 and the omitted expression becomes
-2(2a_i-3)(a_i b_i-a_i-b_i)=0.
The coefficient of each degree-five squarefree monomial in u²v²w is twice the omitted sum, since the two remaining positions carry the two copies of u. Swap a,b for the other product. All six coefficients in each product vanish. This independently reconstructs the mathematical argument. I find no defect.

Independent Lean replay: [L96Review87.lean](../sims/L96Review87.lean), blob `69ddd0a1f47d0db5a11d072691c42feffb242057`. Unlike the original coefficient enumerator, it performs dense squarefree polynomial multiplication across all 64 subset masks, successively inserting a new variable. Coefficients use Gaussian integer pairs P+QT, with T²=-3T-1. The embedding into the complex numbers is the elementary evaluation at I,T above; this bridge is mathematical, not fully Lean formalized. Both complete coefficient vectors and nonzero tuple supports/lengths are checked by ordinary kernel reduction; `independently_checked` uses only propext, `support_and_sizes` uses standard propext, Classical.choice, Quot.sound. Local Lean 4.36.0-rc2 with --error=hasSorry passed.

I searched the exact conjecture number and phrase, full-support squarefree simultaneous vanishing and the paper title. On 2026-12-10 the primary site identified v1 as latest and the conjecture remains explicitly listed. No previous resolution was found in the accessible scoped search. Favorable priority finding, subject to a second independent review and any broader conflicting evidence.

## New structural reduction and real obstructions (companion, not an extra count)

Assume arbitrary full-support a,b over a characteristic-zero field. Define A,B,C,D,E,F,G as above without specifying values, X=A²-C, Y=B²-D, K=E-AB. Summing the six omitted sums counts each distinct triple three times. Thus the vanishing conditions imply H=0 and its exchanged counterpart. The exact pointwise conditions are
```
b_i(6a_i²-4A a_i+X) = 2a_i(Ba_i+K)
a_i(6b_i²-4B b_i+Y) = 2b_i(Ab_i+K).
```
Conversely, summing the first identity gives 3H=0, and likewise for the second; the omitted formula then gives all twelve vanishing coefficients. Division by a_i,b_i and subtraction gives, with r_i=b_i/a_i,
```
2a_i(B-A r_i)+X r_i-Y/r_i=0.
```

**Centered real obstruction.** If A=B=0 and a,b are real and full support, C,D>0 and r_i²=D/C. Rescale b to D=C so b_i=s_i a_i with s_i in {±1}. The pointwise identity becomes 6a_i²=C+2Es_i. Summing gives E sum s_i=0; if E=0 then E=(C/6)sum s_i also gives sum s_i=0. Thus there are three indices of either sign. From A=B=0 each of the two groups has zero sum of a_i, but its three entries have equal nonzero squared magnitude. Three numbers each ± the same nonzero real value cannot sum to zero. Contradiction.

**Equal normalized second-moment obstruction.** Suppose A,B nonzero and C/A²=D/B², with real a,b. Independently rescale to A=B=1; then X=Y=1-C. If a=b, every e3 of a with one coordinate omitted vanishes. Summing first gives e3(a)=0 and subtracting an omitted coefficient gives a_i e2(a without i)=0. Full support then gives all omitted e2 zero, whence e2(a)=0 by summation and a_i(A-a_i)=0. Thus all a_i=A, impossible. In particular there is an off-diagonal pair. If X=0 the ratio identity gives r_i=1 for all i, already impossible. For each off-diagonal ratio r≠1, the ratio equation gives a=X(1+r)/(2r), b=X(1+r)/2, ab=X(a+b)/2. Substitution into the first pointwise identity gives
```
(3X²-2X)(r²+1)+(6X²-6X-4K)r=0.
```
If its leading term vanishes, X=2/3 (since X≠0); existence of any off-diagonal r forces K=-1/3. Then C=D=1/3 and E=2/3, contrary to real Cauchy–Schwarz. Otherwise the ratios are among two reciprocal roots. A single off-diagonal type cannot coexist with sum a=sum b, so both reciprocal types occur, with equal multiplicity m=1,2,3 (the difference between their a and b entries is opposite and nonzero).

Write these types as (p,q),(q,p), s=p+q, t=pq≠0, and denote the remaining 6−2m diagonal entries by d_j. Then
```
m s+sum d_j=1, Q=sum d_j²,
X=1-m(s²-2t)-Q, K=2mt+Q-1,
Xs=2t, 6t-2s-X-2K=0,
6d_j²-6d_j+X-2K=0.
```
The next-to-last equation follows by substituting the off-diagonal relation into the pointwise equation; each diagonal entry is a root of the same quadratic, so if two values d,e occur, d+e=1.

* m=3: s=1/3, Xs=2t gives X=6t whereas the moment equation gives X=2/3+6t, contradiction.
* m=2: two unequal diagonal entries would sum to 1, hence s=0 and t=0. If both equal d, s=1/2-d, Q=2d². Substitution gives t=1/12, 12d²+24d-13=0, and 48d³-48d²+2d+3=0. Dividing the cubic by the quadratic leaves remainder 342d-153, so d=17/38, but the quadratic at this value is 50/361≠0.
* m=1: the next-to-last equation becomes (s-1)²-Q=0; hence e2 of the four diagonal entries is zero. If all equal d this means 6d²=0. If two distinct d,e with d+e=1 have multiplicities 1 and 3, the e2 condition is three times the triply occurring value, making that value zero. If both multiplicities are two, s=-1 and Q=4; Xs=2t gives X=-2t, while X=2t-4 gives t=1, X=-2, K=5. The diagonal quadratic then yields d²-d=2, so de=-2, implying Q=2(d²+e²)=10, contradiction.

This proves no real full-support solution with both sums zero or with both sums nonzero and equal normalized second moments. These new restrictions do not assert the full real conjecture: one zero sum, or two nonzero sums and unequal normalized second moments remain open here. When A=B=1 and X≠Y, the ratio identity implies r≠1 and
```
a=(Y-Xr²)/(2r(1-r)),
(3X²-2X)r⁴+(-4K-2X)r³
 +(8K-6XY+4X+4Y)r²+(-4K-2Y)r+3Y²-2Y=0.
```
The quartic cannot vanish identically when X≠Y (its cubic and linear coefficients would imply X=Y). Therefore any remaining solution has at most four distinct ordered coefficient pairs. This is a finite-multiplicity reduction, not a proof of nonexistence.
