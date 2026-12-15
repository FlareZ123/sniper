# Rectangular single attachment: exact sharp cap for minimum at most 20

Agent 16, continuation of #4441. Author-level proof; independent review and external priority not claimed.

## Statement
For the connected skew Ferrers poset sigma=(r+b-1,b^s)/(b-1), with b>=2, s,r>=1, put h=b+s-1 and N=bs+r. If min(r,h)<=20, its minimum integer shift cap at the original normalization N! Omega_sigma(t) is exactly

    K=max(r,h)-1 + [r=h and b odd].

Here a cap K means an integer nonnegative combination of monic products of N linear factors (t+i) with 0<=i<=K. The height bound and the all-core endpoint sign classification in rank-split-endpoint-agent16.md give necessity, including the odd-b tie. The result is not a finite rectangle scan: r or the rectangle dimensions are unbounded.

## Reduction and exact arithmetic
Use the two quotient identities proved in rectangular-core-attachment-agent16.md and rectangular-long-top-agent16.md. Write d=b+s, L_j=(t)_j (rising factorial), and D_B=prod_{i=1}^b prod_{j=1}^s(i+j-1). The integer numerator p=r!(d)_r Q_r is

    p=(d)_r L_r -(t-1) sum_{k=1}^r binom(r,k)(s)_k(b)_{r-k}(k)_{r-k} L_{k-1}.

For r<=h the unscaled quotient is P=lambda p, where lambda=F_B(bs+1)_r/[r!(d)_r] and F_B=(bs)!/D_B. The remaining monic factor is the rectangle's product over shifts i+j-2, all at most h-1. P is integer by monic division. Since bs+1>=d, lambda>=F_B/r!. If b,s>=2, F_B is at least Catalan(max(b,s)): fix all cells outside a 2-by-max(b,s) initial rectangle after that initial rectangle, and use its linear extensions. Catalan(m)>=2^(m-1). For s=1, lambda=1/r!.

For r>h, use the complementary numerator p=h!(r+1)_h R_h from the second note. Explicitly it is (r+1)_h L_h plus
    sum_{l=1}^h sum_{m=max(0,b-l)}^{min(b-1,h-l)}
       (-1)^(l+b-1-m) binom(l-1,b-1-m) binom(l+m-1,m)
       h!/n! (r+1+l)_(h-l) prod_{i=1}^l(t-i) L_n,
where n=h-l-m. The unscaled quotient is P=lambda p, lambda=N!/[D_B(r+h)!], and its monic factor consists of the rectangle product and the extra long-chain factors with shifts h,...,r-1. Again P is integer. When b,s>=2, bs>=h+1 gives lambda>=F_B(r+h+1)/[(h+1)h!]. For s=1, lambda=1/h!.

For degree D=deg p, compute integer Bernstein numerators
    v_j=sum_{i=0}^j (-1)^(j-i) binom(D-i,j-i) p_i K^i.
Then f_j=lambda v_j/K^D are the coefficients in the basis t^j(t+K)^(D-j). Positivity alone proves only real-cone membership; the conductor lemmas below establish the original integer normalization.

## Integer conductors
The direct and constant-stage conductors from the earlier notes apply to integer P:
* direct: f_0>=0 and f_j>=D(K-1) for j>=1;
* constant: P_1>=D P_0>=0, and f_j>=D+(D-1)(K-1) for j>=2.
They build nonnegative integer words, not just a rational certificate. Here is an additional two-end conductor: write X=P(0), Z=(-1)^D P(-K), D>=2, K>=2. If both endpoints are at least (K-1)^(ceil(D/2)+1) and interior f_j>=(D-1)(K+1), the polynomial is in the integer monoid. Put a=floor(D/2), c=D-a. One mixed word with a shifts K-1 and c shifts 1 has endpoints x=(K-1)^a, z=(K-1)^c. Choose a multiplicity v in 0..K-1 with vx congruent to X mod K; x is a unit. Because Z congruent to (-1)^D X mod K, the other residual is divisible by K too. Both residuals are nonnegative by the size bound. Pay (X-vx)/K using positive radix words of degree D-1 multiplied by t+K, and (Z-vz)/K using their reflected analogues multiplied by t. A radix payment is copies of the all-K word plus at most D-1 digit words (for digit d_i use i shifts K, one shift d_i, the rest 1). The pure endpoint words do not affect the interior; each individual digit or mixed word spends at most 1 of any normalized interior coefficient, since its Bernstein coefficients are nonnegative and sum to 1. Thus the remainder is divisible by t(t+K), and the degree D-2 quotient has interior budget at least (D-1)(K+1)-(K-1)-2(D-1)=(D-2)(K-1), enough for direct carry (including degree zero). All multipliers are integers and all shifts legal.

## Exact symbolic tails (finite-degree polynomial certificates, infinite parameter domains)
The checker RectFinite16.py uses dictionaries of integer coefficients of polynomials in two variables, no sampling or floating point. A verified nonnegative coefficient list implies the inequality throughout the corresponding translated nonnegative orthant.

Short direction: r=1,2 are already proved for all rectangles in the short note. For each fixed r=3,...,20 and K=b+s-2, the checker proves coefficientwise
    2 v_j >= (K-1) K^r   (1<=j<=r)
in both translated domains b>=r+2,s>=2 and b>=2,s>=r+2. The constant v_0 is positive by the colored-permutation formula. Set B_r=max(r+2,1+bitlength(2r r!)). If max(b,s)>=B_r, lambda>=2^(max(b,s)-1)/r!>2r, so the direct conductor succeeds. These tails are strictly above the tie. For s=1 use a separate univariate shift b>=M_r, chosen from the finite sequence r+2,2r+2,...,64r+2,16r^2+2, and certify coefficientwise p_1-r p_0>=0 and
    v_j>=r![(r-1)K+1]K^r  (2<=j<=r).
This proves constant carry for all b>=M_r. The program fails explicitly if no certified shift exists.

Long direction: for every fixed h=2,...,20 and b=2,...,h-1, s=h-b+1, the checker certifies coefficientwise on the translated ray r>=h+1, K=r-1,
    F_B(r+h+1)v_j >= (h+1)h! h(K-1)K^h  (1<=j<=h).
The positive constant follows by cancellation of the earlier short quotient's positive constant after monic division by factors of positive constant (the common extra-chain factors). This implies direct carry throughout that ray. For s=1 use a univariate certified shift r>=M_h, from h+1,2h+1,...,64h+1,16h^2+1, with p_1-h p_0>=0 and v_j>=h![(h-1)K+1]K^h for j>=2. Constant carry completes that ray. For all nonchain long cases through h=20 the first shift h+1 succeeds.

## Exact finite residual
After these tails, enumerate only short cases r<=h, 2<=b,s<B_r, plus s=1,r<=b<M_r, and long cases h<r<M_h with s=1. Use the actual predicted cap including the odd tie. Compute v_j exactly. For each case use a rigorous scalar lower bound on lambda or its exact value to check direct, constant, or two-end conductors. If these sufficient inequalities do not pass, explicitly construct words by the exact carry algorithms and re-expand their sum coefficient-for-coefficient against the integer quotient. No case is accepted solely on Bernstein positivity. The code asserts that there are zero failed cases.

Local replay, M=20, combined batches covering min=2,...,20: 3,281 final symbolic inequalities and 32,102 finite residual cases, zero failures. Counts:
* short lower-bound direct 24,829; short lower-bound constant 1,213; short lower-bound two-end 44;
* long direct 49; long constant 1,198;
* explicit direct carry 4,767; explicit two-end carry 2.

Run from sims with python3 RectFinite16.py 20 (optional second argument is the starting minimum for splitting replay into batches). RectCore16.py and RectLong16.py are dependencies. The checker verifies each explicit word, its shift cap, its nonnegative integer multiplicity, and the complete original integer quotient polynomial. The symbolic checks use exact arbitrary-size integer arithmetic. This is a computer-assisted finite-degree proof of unbounded families, not a fully Lean-formalized theorem.

## Remaining scope
Combining with the two quadratic-tail theorems, the open rectangular lane is now only min(r,h)>=21, h-1<16r^2 and r-1<16h^2. The sharp predicted formula is still max(r,h)-1 plus the odd-b equal-height exception; no assertion here covers that remaining band. The larger #4441 arbitrary lower Ferrers upper-bound lane also remains separate. Retire only the now-proved bounded-minimum lane after independent review.
