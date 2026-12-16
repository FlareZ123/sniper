# Agent53: a quadratic parity identity for the odd-excess support

Let A,B be even-cardinality subsets of F_2^n, with n≥3. Let r=1_A*1_B and O={x:r(x)−1 is odd}. Write s_A=XOR(A), s_B=XOR(B), and, for a character vector h, put

    α(h)=h·s_A,  β(h)=h·s_B,
    w(h)=#{x∈O:h·x=1}.

Both cardinalities are even, so XOR(O)=0. Thus w(h) is even for every h, and q(h)=w(h)/2 modulo2 is well defined.

## Exact polar identity

For two character vectors h,k, the integer identity for the size of a symmetric difference gives

    q(h+k)+q(h)+q(k) = Σ_(x∈O) (h·x)(k·x) modulo2.

The binary indicator of O is the group-ring convolution 1_A*1_B plus the all-ones vector J. The quadratic moment of J vanishes for n≥3: for independent h,k it counts2^(n−2) points, and for dependent h,k it is zero or2^(n−1), always even. Expanding the quadratic moment of the convolution yields

    Σ_(a∈A,b∈B) [h·a+h·b][k·a+k·b]
      = α(h)β(k)+β(h)α(k) modulo2,

because the two same-factor quadratic sums are multiplied by |B| or |A| and hence vanish. Therefore

    polar(q)(h,k)=α(h)β(k)+β(h)α(k).

This is also the polar form of the quadratic function αβ. Consequently

    ρ(h)=q(h)+α(h)β(h)

is additive, has ρ(0)=0, and is a linear form. There is a vector ℓ such that ρ(h)=h·ℓ for every h.

## Five complete refinements when the XOR sums are independent

If s_A,s_B are linearly independent, precisely one of the following five types holds:

1. ℓ=0, so ρ=0 on every character.
2. ℓ=s_A, so ρ=α.
3. ℓ=s_B, so ρ=β.
4. ℓ=s_A+s_B, so ρ=α+β.
5. ℓ is outside their span, so (α,β,ρ) takes every value of F_2^3 on exactly N/8 characters.

These are exhaustive. The first four types permit direct column filtering; the fifth permits eight exact cell-count rows. They use only the already present negative-sign counts: w(h) is the sum of those counts on odd-excess level groups, since an origin removed from a level group always has positive sign. The existing condition w(h) even is required before division by2.

Equivalently, if τ(h) is the Walsh coefficient of O and t=|O|, then q(h)=(t−τ(h))/4 modulo2. The principal character has α=β=q=ρ=0, so principal-character subtraction is unambiguous.

## Accepted finite application: one complete peak-six profile

This identity has now excluded the independent-XOR parent with excess profile(p_1,...,p_6)=(9,4,2,1,1,0) in an order-2048 cover of sizes(40,52). The proved common-translation normalization places zero in A∩B. Allfour possible affine types of its six-point peak intersection are covered: the original exact model excludes types0,1,2, and the quadratic refinement excludes type3 in allfive linear-form cases above.

The separately audited source `EvenRankElevenQuadraticA53.py` extends the accepted even-even model in two ways. It filters columns by the firstfour displayed linear identities or adds eight exact N/8 cell-count rows in the independent-ℓ case. It also restores the valid annihilator moments for XOR(A), which an earlier model omitted. Since XOR(A) is nonzero in this parent, that annihilator has exactly N/2=1024 characters; its degree-one and degree-two subset-XOR moments are nonnegative by character orthogonality. Existing source/data for the earlier accepted reductions were preserved.

The independent driver `VerifyQuadraticParent53_independent.py` explicitly requires the three unrefined types and allfive refined cases of type3, sets the refinement mode from each record, and rechecks every exact integer separation. The frozen eight-record data are `rank11_quadratic_parent53.jsonl`. Actual separate replay:

| Affine type | Linear-form refinement | Permitted columns | Exact positive gap |
|---|---|---:|---:|
|0|Unrefined|0|Empty permitted-column set|
|1|Unrefined|2,387|11,250,915|
|2|Unrefined|1,298|53,595,046|
|3|ℓ=0|1,218|134,313,905|
|3|ℓ=s_A|1,206|130,465,705|
|3|ℓ=s_B|1,206|134,744,307|
|3|ℓ=s_A+s_B|1,174|40,775,484|
|3|ℓ outside span{s_A,s_B}|2,386|31,405,416|

The total is8 records and10,875 permitted columns, with minimum positive gap11,250,915. The saved log is `verify_quadratic_parent53.log`. Reproduce with:

```bash
python VerifyQuadraticParent53_independent.py
```

**Accepted scope:** this specific whole profile with independent XOR sums is impossible. The five-way refinement is an independently proved general necessary identity. Neither a complete exclusion of peak6 nor a complete rank-eleven solution is claimed. This remains one Agent53 companion contribution, not a new original-problem count or another external reviewer identity.
