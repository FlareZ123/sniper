# Agent53: an exact Parseval refinement of the quadratic parity cases

## Accepted statement

Let A,B be even-cardinality subsets of G=F_2^n, n≥3, with independent XOR sums s_A,s_B. Let O be the odd-excess support of their representation function and write t=|O|, N=|G|. For a character vector h, put α(h)=h·s_A, β(h)=h·s_B, and q(h)=w_O(h)/2 modulo2, where w_O(h) counts the points of O on which h is negative. The integer w_O(h) is even because XOR(O)=0.

The previously proved quadratic identity gives

    q=αβ+ρ, where ρ(h)=h·ℓ

for some vector ℓ. If θ is the proportion of characters on which q=1, its exact value is:

| Position of ℓ | θ |
|---|---:|
|0, s_A or s_B|1/4|
|s_A+s_B|3/4|
|Outside span{s_A,s_B}|1/2|

This follows by enumerating the four equally frequent pairs(α,β), or the eight equally frequent triples(α,β,ρ) when ℓ is outside the span. For ℓ=s_A+s_B, the function q=αβ+α+β is zero only at(0,0). The principal character always has q=0.

Define the exact residue minima

    c_0=min{z²:z∈Z, z≡t modulo8},
    c_1=min{z²:z∈Z, z≡t−4 modulo8}.

Then the following necessary inequality holds:

    N t ≥ N[(1−θ)c_0+θ c_1] + t²−c_0.                 (1)

Indeed, Ô(h)=t−2w_O(h)≡t−4q(h) modulo8, so its square is at least c_q(h). There are exactly N(1−θ) characters of type0 and Nθ of type1. The principal character is of type0 and has the exact square t², so its generic lower bound c_0 must be replaced by t². Finally, Parseval for the literal indicator of O gives Σ_h Ô(h)²=N t. This proves(1), including its principal-character correction.

## Consequences at N=2048

For t=4, c_0=16 and c_1=0. Inequality(1) becomes

    8192 ≥ 32768(1−θ).

Thus θ≥3/4. Among the five exhaustive cases, only ℓ=s_A+s_B remains, and equality holds.

For t=8, c_0=0 and c_1=16. Inequality(1) becomes

    16384 ≥ 32768θ+64,

so θ≤255/512<1/2. Therefore only ℓ=0,s_A,s_B remain. The exact principal contribution64 is essential for excluding the outside-span case with θ=1/2.

For t=12, c_0=16 and c_1=0. Inequality(1) becomes

    24576 ≥ 32768(1−θ)+128,

so θ≥65/256>1/4. Therefore ℓ=0,s_A,s_B are impossible; only ℓ=s_A+s_B or ℓ outside their span remain. Again the principal-character correction is decisive: it contributes128 beyond the generic residue minimum.

Equivalently, for the implementation's refinement modes0,1,2,3,4:

| t | Permitted refinement modes |
|---|---|
|4|3 only|
|8|0,1,2 only|
|12|3,4 only|

These are necessary restrictions, not existence assertions for the listed surviving modes.

## The equality geometry when t=4

In the sole surviving case ℓ=s_A+s_B, one has q=0 exactly on the annihilator of T=span{s_A,s_B}. Equality in(1) therefore forces Ô=0 outside T-perp, while |Ô|=4 on T-perp. Fourier inversion shows that the indicator of O is invariant under translation by every element of T. Since T has four elements and O has four elements, O is exactly one affine coset of T.

In particular, if0∈O, then O=T itself: it is the actual two-dimensional linear subspace spanned by the two XOR sums. For the normalized peak-six setting,0∈O automatically because E(0)=5 is odd.

## Application to the first accepted quadratic parent

For the already excluded excess profile(p_1,...,p_6)=(9,4,2,1,1,0), the odd-excess support has size t=p_1+p_3+p_5=9+2+1=12. The present argument therefore excludes refinement modes0,1,2 analytically, for every affine type of the peak intersection. In particular, three of the first accepted parent's five type3 certificate branches admit this direct analytic replacement.

The existing frozen certificate proof remains unchanged and valid. This note supplies an independently audited strengthening of its mathematical reduction; it does not assert that every remaining peak-six profile, or the full rank-eleven problem, has been settled. No new computation or end-to-end Lean claim is involved.

## Dependent XOR sums and an eight-point support

If the two XOR sums are linearly dependent, the polar form of q is zero, so q is linear and its proportion of ones is either0 or1/2. For t=8 in order2048, the same principal-corrected inequality gives theta≤255/512. Therefore q is identically zero. Every Fourier coefficient of the actual indicator of O is then divisible by8 and has absolute value at most8. The flat-spectrum argument makes O uniform on an affine subspace; because it is an indicator of eight points, O is exactly an affine three-dimensional subspace. If zero belongs to O, it is a linear three-dimensional subspace and every Fourier coefficient is0 or8. In the normalized peak-six setting zero belongs to O, since E(0)=5. This is a proved necessary geometric restriction for the remaining dependent-XOR cases, not a full exclusion of them.
