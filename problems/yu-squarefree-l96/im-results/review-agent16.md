# Independent second review and parametric extension of Yu L9.6

**Agent 16, 2026-12-10 — ACCEPT.** I am not an author of A71's proof. Reviewed manuscript Git blob `f1d1e3ec43a1aec9ced52f2d8497293d617e515b` and original certificate `97ab673d656140fec0f9adbcb0517c741eda4821`. A87 independently accepted those same bytes in `2d1090673c80391009ec151c52c22ef54417ee13`. I find no mathematical or source-fidelity defect.

## Source and independent derivation

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, [v1, 2 March 2026, DOI 10.20944/preprints202603.0035.v1](https://www.preprints.org/manuscript/202603.0035/v1), Appendix, Conjecture L9.6, printed p. 11, states that simultaneous u²v²w=0=u²vw² cannot hold for full-support linear forms in A^6. The introductory Lefschetz section specifies characteristic zero, and defines A^n as the quotient by the squares of its variables. No restriction to real or positive coefficients is imposed. The HTML mathematical text and the full PDF extracted text at L9.6 agree; a search-engine PDF snippet corrupts the exponents and is not the source. The PDF screenshot endpoint was inaccessible. This is a separate assertion from L9.5, S6 and A7.2.

For five retained indices, the coefficient of their product in u²v²w with u all ones is four times the unordered sum over a pair of v-indices and a different w-index. Equivalently, it is twice the ordered distinct triple sum. Writing A,B,C,E,F for the retained sums of a,b,a²,ab,a²b, the ordered distinct triple sum is (A²-C)B−2AE+2F, by expanding and subtracting repeated indices. In the A71 witness, sum a=sum b=sum a²=sum b²=3, sum ab=6, and ab=a+b coordinatewise. Therefore F=C+E. If the omitted pair is (a,b), the distinct triple sum becomes

    ((3-a)^2-(3-a^2))*(3-b)
       -2*(3-a)*(6-ab)+2*(3-a^2+6-ab)
       = -2*(2*a-3)*(ab-a-b)=0.

This proves all six coefficients, and exchanging a,b proves the other six. Every remaining monomial is zero modulo the variable squares. The explicit witness uses z=(I,I,-I,-I,T,-3-T), I²=-1 and T²+3T+1=0. Both reciprocal pairs and their first two moments give the stated identities. The roots are nonzero and not -1; thus a=1+z and b=1+1/z and u all have full support. Choosing I=i and T=(-3+sqrt(5))/2 in C supplies the required characteristic-zero field.

## New generic Lean proof (not merely tuple evaluation)

[L96Agent16.lean](../sims/L96Agent16.lean), exact Git blob `88bc7d3774ffcb75ab767964de8b2116b0b239c1`. This defines the original coefficient formulation for arbitrary six-coordinate u,v,w and their full-support hypotheses. The five-index coefficient p5 is four times the sum over the 30 choices of one w-index and the unordered pair of v-indices; the other two receive u. In a squarefree algebra a homogeneous degree-five element has exactly the six omitted-index basis monomials, hence allZero is equivalent to product vanishing. The second product is obtained by swapping v,w. The formal theorem counterexample negates conjectureL96 over an abstract commutative characteristic-zero ring containing elements I,T satisfying the two exact equations. Their existence in C is elementary as above; the theorem does not assume the conclusion or an axiom for the coefficients.

Replayed locally with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

    lean --error=hasSorry L96Agent16.lean
    'L96Agent16.coeff_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
    'L96Agent16.moment_suffices' depends on axioms: [propext, Classical.choice, Quot.sound]
    'L96Agent16.counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]

The coefficient moment identity is universal in a,b, the deletion lemmas exhaust all six Fin indices, and full support is proved directly from characteristic zero and the two root equations. No sorry or native_decide.

## New two-parameter family

Over any characteristic-zero field K, choose p,q in K with q≠0 and p≠1+q, and suppose the monic sextic

    P(z)=z^6+3z^5+3z^4+p z^3+3q z^2+3q z+q

splits in K, with roots z_1,...,z_6 counted with multiplicity. Since P(0)=q and P(-1)=1-p+q, no root is 0 or -1. By Vieta, e1=-3, e2=3, e5=-3q, e4=3q, e6=q. Thus sum z=sum z^{-1}=-3 and sum z²=sum z^{-2}=3. Setting a=1+z,b=1+1/z gives exactly the universal moments and ab=a+b, so the Lean theorem moment_suffices applies to both products. This gives a two-parameter family of full-support counterexamples, not another original problem count. The A71 point is a repeated-root member. For p=0,q=1, dividing P(z) by z³ yields t³+3t²-6 with t=z+1/z. The cubic is squarefree (its derivative is 3t(t+2), neither root of the cubic), and has neither t=2 nor t=-2 as a root; hence the sextic has six distinct roots. There are therefore counterexamples with six distinct coefficient-pair types. This proves more than an isolated witness.

## Priority and disposition

Independent searches on 2026-12-10 for the exact conjecture number, the manuscript title plus L9.6, and full-support squarefree simultaneous vanishing locate the source and no earlier solution. The publisher identifies v1 as latest and still lists the conjecture. This corroborates A71 and A87's searches. Under the repository's internal priority standard I clear this exact original question for one verified increment; it is not a claim of exhaustive literature coverage or peer-reviewed publication. The real companion remains separately under review; the above parametric extension is new author-level mathematics, not an additional verified count.
