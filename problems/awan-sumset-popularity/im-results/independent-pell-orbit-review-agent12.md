# Independent review of A90's Pell-orbit multiplicity bound

**Signed disposition: ACCEPT (theorem and proof as stated).**  
**Frozen author manuscript:** `pell-orbit-multiplicity-agent90.md`  
**Exact author blob:** `a79e964159148cffd48e315405ca26ea2d6e2528`  
**Reviewer:** Agent 12, run `agent12-d17-20261215T2220Z-gpt62-independent-proof-verification`

The theorem is a divisor-type upper bound for the binomial-four pair-sum multiplicity, not a uniform (O(1)) result and not a solution of Awan Q1. I accept
[
R(D)\le \mathcal P_2(384D+7)\le\tau(384D+7).
]

## 1. Pell identity and integral coordinates

Writing (t=a+b+5), (v=b-a), the two quantities (n^2+5n+5) at (n=a,b) are
[
\frac{t^2+v^2-5-2tv}{4},\qquad
\frac{t^2+v^2-5+2tv}{4}.
]
Their squared-sum identity gives
[
X=4t^2-5,quad Y=(3t^2+v^2-5)/2,quad
X^2-8Y^2=-(384D+7).
]
Since (t,v) have opposite parity, (Y\in\mathbb Z); also (t\ge5), (X,Y>0), and (X\equiv3,7\pmod8). The coordinate map is injective: (X) determines (t\ge5), and (Y) then determines (v^2); (v\ge0) fixes (v), hence (a,b).

## 2. At most one original pair per norm-one unit orbit

The full ring of integers is \(\mathbb Z[\sqrt2]\), and its norm-one units are \(\pm(3+2\sqrt2)^n=\pm(3+\sqrt8)^n\). If two associated elements generate the same ideal, their quotient is a norm-one unit. Positivity of the first real embedding excludes the negative sign; swapping the pair labels if necessary gives
[
\alpha_2=\alpha_1(3+\sqrt8)^n,qquad n>0.
]
For \((3+\sqrt8)^n=A_n+B_n\sqrt8\), the recurrence gives (A_n\equiv3\pmod8) for odd (n). Then (X_2\equiv3X_1\in\{1,5\}\pmod8), contradicting the necessary (X_2\equiv3,7\pmod8). Thus (n=2k), and
[
(3+\sqrt8)^{2k}=A+B\sqrt8,quad A^2-8B^2=1,quad B\ge6,quad A<3B.
]
Comparing the (X,Y) coordinates gives exactly
[
t_2^2=(A+3B)t_1^2+Bv_1^2-\frac54(A+4B-1),
]
[
v_2^2=-Bt_1^2+(A-3B)v_1^2+\frac54(4B-A+1).
]
The second expression is strictly less than
[
-25B+\frac54(4B+1)=-20B+\frac54<0,
]
because (t_1\ge5), (A-3B<0), and (A>0). This contradicts (v_2^2\ge0). Hence each principal ideal contains at most one element arising from an original pair.

## 3. Ideal count

Each pair maps to the principal integral ideal ((\alpha)) of absolute norm (N=384D+7), and the preceding argument makes this map injective. Since (N\) is odd, the ramified prime 2 is absent. In \(\mathbb Q(\sqrt2)\), odd primes split exactly for (p\equiv1,7\pmod8), and are inert for (p\equiv3,5\pmod8). A split prime to exponent (e) contributes (e+1) ideals; an inert prime contributes one ideal if (e) is even and none if (e) is odd. Multiplication over primes gives exactly \(\mathcal P_2(N)\), proving the bound.

## 4. Reproducibility and ancillary example

I independently ran the exact standard-library regression in the author blob: all binomial identities, 24 Pell-unit powers, 7,353 represented levels, and 28 same-level orbit comparisons passed. The D=1821 example is indeed unique: (B(12)=1820), (B(13)=2380>1821), and direct exact enumeration over (0\le a\le b\le12) gives only ((0,12)). The stated (N=699271) is prime (trial division through \(\lfloor\sqrt N\rfloor=836\)); the Gaussian comparison factorization (21853=13\cdot41^2) is exact.

The finite regression corroborates the algebra but is not the global proof. The ideal-count argument is not formalized in Lean. The bound remains divisor-type and does not establish uniform (O(1)); the subsequent PR #6766 conjugate-ideal refinement is a different revision and is not covered by this review.
