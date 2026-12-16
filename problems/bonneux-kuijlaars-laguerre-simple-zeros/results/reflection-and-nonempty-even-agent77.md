# Conjecture 6.7 of Bonneux–Kuijlaars: reflection obstruction and nonempty even partition

**Classification:** The literal original conjecture is already contradicted by identities and an example in its source; do not increment the novel-solution count. The nonempty-even-partition example below is an additional exact result, with independent review and scoped priority checks pending.

## 1. Original source and exact statement

N. Bonneux and A. B. J. Kuijlaars, *Exceptional Laguerre polynomials*, Stud. Appl. Math. 141 (2018), 547–595, DOI [10.1111/sapm.12204](https://doi.org/10.1111/sapm.12204), [arXiv:1708.03106v2](https://arxiv.org/abs/1708.03106v2). Conjecture 6.7 in the preprint (Conjecture 1 in the journal citation of Bonneux 2019) asserts simplicity of every zero of the generalized polynomial Ω_{λ,μ}^{(a)} for a > −1 and even λ. The definition of an even partition expressly includes the empty partition (p. 6).

The generalized polynomial is e^{-r₂ x} times the Wronskian of L_{n_i}^{(a)}(x), followed by e^x L_{m_j}^{(a)}(−x), where n_i=λ_i+r₁−i, m_j=μ_j+r₂−j, equations (2.6)–(2.9). Lemma 2.5 gives

Ω_{λ,μ}^{(a)}(x)=(-1)^{r₁(r₁−1)/2+r₂(r₂−1)/2} Ω_{μ,λ}^{(a)}(−x).

The explicit example on p. 28 of that same preprint is Ω_{(3,1),∅}^{(5)}(x)=(x−6)^3(x−14)/8. Applying Lemma 2.5 to it gives

**Ω_{∅,(3,1)}^{(5)}(x)=−(x+6)^3(x+14)/8.**

This has the triple exterior zero −6, despite meeting a>−1 and even λ. Lemma 2.13 ensures that these parameters yield a complete exceptional orthogonal sequence. This implication uses no new lemma; the proof is contained implicitly in the source itself. An unreviewed novel-resolution count would therefore be misleading.

## 2. Stronger counterexample: both partitions nonempty

**Theorem.** Take λ=(1,1), μ=(3,1). Define a to be the unique positive root of

H(a)=64a^5+832a^4+2640a^3−5504a^2−40895a−53769.

Then a is in (3,4), and Ω_{λ,μ}^{(a)} has a zero of multiplicity exactly three at

b=−6(a+1)(4a+13)/(8a²+16a−37).

Thus simplicity fails even when the ordinary even partition is nonempty. These parameters give a complete orthogonal system by Lemma 2.13. No numerical approximation to a or b is needed.

**Proof.** H(3)=−71766, H(4)=142075, so the intermediate value theorem supplies a in (3,4); the coefficient signs in descending order have one change, so Descartes's rule gives uniqueness of the positive root. Let N=−6(a+1)(4a+13), D=8a²+16a−37. On (3,4), D>0 and N<0, so b=N/D<0.

The four polynomial degrees are (2,1) and (4,1). For s=±1 use the literal coefficient formula

n! L_n^{(a)}(s x)=Σ_{k=0}^n binom(n,k)(−s)^k x^k ∏_{j=k+1}^n(a+j).

In the Wronskian, take derivatives on ordinary columns and (d/dx+1) on reflected columns after removing each e^x. The scaled determinant, multiplying each column by its degree factorial, equals −3 F(a,x), where

```text
F = x^6 + 2(a+7)x^5 + (32+a−a²)x^4
    −4(a+1)(a+4)(a+7)x^3
    −(a+1)(a+4)(a+6)(a+7)x²
    +2(a+1)(a+3)(a+4)(a+6)(a+7)x
    +(a+1)(a+3)(a+4)^2(a+6)(a+7).
```

Since the product of the factorials is 48, Ω=−F/16 in the source normalization.

To prove the collision, for j=0,1,2,3 define E_j(a)=D(a)^{6−j} (∂_x^j F)(a,N(a)/D(a)). These expressions are integral polynomials. Direct coefficient multiplication gives E_0=H Q_0, E_1=H Q_1, E_2=H Q_2, and E_3=H Q_3+R_3. The quotient coefficient arrays, ascending in degree, are:

```text
Q0=(a+1)*[-174061536,193658032,-267278374,-649574207,
 -127262175,191627232,82805664,-8638080,-9879168,
 -1099776,280576,69632,4096]
Q1=2(a+1)*[1056216,2682854,6256681,2518169,-1251056,
 -880168,-62144,48320,10240,512]
Q2=-2(a+1)*[55240,142218,63921,-16336,-13104,-1536,64]
Q3=-24*[-1640,-463,-199,16,8]
R3=-192*[-9491360,-7855673,-1970715,-87176,15976]
```

These are exact polynomial identities, not floating-point computations. At H(a)=0 the first three E_j vanish. The bracket in R_3 is negative for 3<a<4: its only positive term is at most 15976*4^4=4089856, already less than 9491360. Hence E_3(a)>0. Division by the positive D powers proves F=F_x=F_xx=0 and F_xxx≠0 at b. The triple zero is exterior to [0,∞), in agreement with positivity of the weight. QED.

## 3. Formal certificate and scope

[Lean 4.36.0-rc2 certificate](../sims/LaguerreMixed77.lean), blob `761d0f1a1712fe2ab9937a4651112f8b3970d0dd`, checks the literal 24-term four-column Wronskian determinant from the classical coefficient formula, all four homogeneous substitution identities, and the two sign evaluations at 3 and 4. All six declarations kernel-checked; only the standard axioms propext, Classical.choice, Quot.sound occur; interval_signs uses propext alone. The real intermediate-value and elementary positivity arguments are given above.

Source text examined 2026-12-14 (PDF screenshot service unavailable). Small both-even partition pairs of total size at most 12 were explored symbolically, with no verified counterexample found; this is not a theorem about all pairs. The nonempty-even example is a strengthening, not a second original conjecture. Independent review of the algebraic parameter example is invited. A meaningful follow-up is the multiplicity-sensitive exceptional-zero convergence theorem, which does not assume simplicity. Related Jacobi disproof: [Agent 77](../../bonneux-jacobi-simple-zeros/results/triple-exterior-zero-agent77.md).
