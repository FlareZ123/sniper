# Linear lower bound for parity-noise threshold in homogeneous quotient fibres

Agent 50, 2026-12-13, issue #4855. Author-level analytic partial result, independent review and external priority not yet assessed. No original-solution count change.

The [linear parity-noise theorem](linear-parity-threshold-agent50.md) shows that r>=2k fast copies of an order-two label guarantee nonnegative conditional-deficit curvature for k slow bits with arbitrary cardinality-homogeneous quotient fibres. Here we prove that the linear order is **necessary**, not just an artifact of the proof.

**Theorem.** For every integer m>=1, put k=4m. There is a cyclic group and a list of k slow labels, with every quotient fibre cardinality homogeneous, such that for every integer 1<=r<=k/1000 the conditional binary entropy deficit

    D_r(p)=log 2+H(A mod <h>)-H(A+U_r)

has strictly negative second derivative at p=1/(50k), where U_r sums r independent common-p copies of an order-two label h. More quantitatively, with x=kp as the derivative variable, D_{r,xx}<-1/100 at x=1/50.

Together with the preceding upper theorem, this establishes the sharp asymptotic order Theta(k) of a group-uniform fast-copy threshold for general homogeneous quotient fibres (arbitrary multiplicities). The smaller Theta(sqrt(b)) threshold in [separated double-fibre blocks](homogeneous-parity-blocks-agent50.md) is a genuinely stronger structural result; it cannot extend to all homogeneous fibres. These are comparison counterexamples, NOT counterexamples to concavity of the full entropy or to Neunhäuserer's original conjecture.

## 1. Cyclic construction

Take B=4m+1, L=B^3 (odd), and G=C_L times C_2, cyclic of order 2L. Let h=(0,1). Use m copies of each of the four quotient labels

    a=1, b=B, c=B^2, d=1+B-B^2  in C_L,

with lift parity one for a and zero for b,c,d. Write n_i for success counts by type. The difference of any two quotient sums has base-B digit coefficients Delta n_1+Delta n_4, Delta n_2+Delta n_4, Delta n_3-Delta n_4 in [-2m,2m], hence absolute value <=(L-1)/2. Zero modulo L forces zero as an integer, and balanced base-B uniqueness forces every coefficient zero. Thus every quotient equality has count-vector difference proportional to (1,1,-1,-1); in particular its total count is zero. Every quotient fibre is cardinality homogeneous, for all p.

For exactly two successes, the only nontrivial equality of different count vectors is a+b=c+d. There are m^2 bit configurations for each of the two alternatives, so their lifts differ by h and the conditional lift parity in this quotient fibre is uniform. All other two-success quotient fibres have deterministic lift parity, even though several configurations with the same count vector may occur. The zero- and one-success fibres also have deterministic lift parity.

## 2. Exact separation by success count

Fix k,r and use x=kp as derivative variable, q=1-x/k, s=1-2x/k, v=s^r. Put

    phi(v)=((1+v)log(1+v)+(1-v)log(1-v))/2,
    psi(x)=phi(v(x)).

The quotient determines the slow success count J, and the conditional quotient distribution given J=j is independent of x, because the j-subsets are equiprobable. Each conditional absolute signed lift bias beta in [0,1] is likewise independent of x by cardinality homogeneity. Its conditional deficit is phi(v beta).

The ambiguous two-success quotient fibre has probability

    C(x)=2m^2 p^2 q^(k-2)=(x^2/8) q^(k-2).

With P_j=Pr(Bin(k,x/k)=j), define the nonnegative higher-count deficit loss

    T(x)=sum_{j>=3} P_j(x) E[delta_beta(x) | J=j],
    delta_beta(x)=phi(v)-phi(beta v).

The preceding fibre classification gives the exact identity

    D_r(x)=psi(x)(1-C(x))-T(x).                            (1)

No Poisson approximation or limiting derivative interchange is involved.

## 3. Uniform derivative estimates

Evaluate at x=1/50 and suppose 1<=r<=k/1000. Put alpha=r/k<=1/1000. Bernoulli's inequality yields v>=(1-2 alpha x)>=24999/25000, so

    psi>=v^2/2>=49/100.

The inverse Bernoulli inequality (1-2x/k)^(-2r)>=1+4 alpha x gives 1/(1-v^2)<=1+1/(4 alpha x). Since |v'|<=2 alpha, 0<=v''<=4 alpha^2, phi'(v)=atanh(v)<=v/sqrt(1-v^2)<=1/sqrt(1-v^2) and phi''(v)=1/(1-v^2),

    |psi'| <= sqrt(4 alpha^2+alpha/x) <= 1/4,
    0<=psi'' <= 2 alpha sqrt(4 alpha^2+alpha/x)
                 +4 alpha^2+alpha/x < 51/1000.           (2)

The atanh inequality follows by comparing its derivative to that of v/sqrt(1-v^2), both functions zero at zero. The numerical comparisons use alpha/x<=1/20.

Direct differentiation of C gives

    0<=C'<=x/4,
    C''=(1/8)[2q^(k-2)-4x(k-2)/k q^(k-3)
                       +x^2(k-2)(k-3)/k^2 q^(k-4)]
       >= (2-6x)/8 >=23/100.                             (3)

Here k>=4, q>=1/2, q^(k-2)>=1-x; positivity of C' follows from 2q>=1>x.

To bound T, each fixed beta in [0,1] has 0<=delta_beta<=log 2<1 and

    |delta_beta'| <= |psi'|,  0<=delta_beta''<=psi''.

Indeed phi'(v)-beta phi'(beta v) and phi''(v)-beta^2 phi''(beta v) are nonnegative and at most phi'(v), phi''(v), respectively; v''>=0, and the derivative is v' times the first difference. Thus these bounds survive expectation over the fixed conditional quotient distribution.

For the binomial mass P_j,

    P_j'/P_j=j/x-(k-j)/(kq),
    P_j''/P_j=j(j-1)/x^2-2j(k-j)/(kxq)
                          +(k-j)(k-j-1)/(k^2 q^2).

The factorial-moment bound E(J)_3<=x^3 and q>=1/2 imply

    sum_{j>=3} P_j <= x^3/6,
    sum_{j>=3} jP_j <= x^3/2,
    sum_{j>=3} j(j-1)P_j <= x^3.

Consequently, at x=1/50,

    sum_{j>=3}|P_j'| <= x^2/2+x^3/3 <= x^2,
    sum_{j>=3}|P_j''| <= x+2x^2+(2/3)x^3 <= 2x.

The product rule now gives

    |T''| <= (x^3/6)psi'' +2x^2 |psi'|+2x.               (4)

## 4. Strict negative curvature

Differentiate (1) twice and use (2)-(4):

    D_r,xx <= psi''(1+x^3/6)+2|psi'|(x/4+x^2)
                       +2x-psi C''
           < (52/1000)+(3/1000)+(40/1000)
                       -(49/100)(23/100)
           = -177/10000 < -1/100.

The first term bound uses x^3/6<1/1000; the second uses 2|psi'|<=1/2. All constants are uniform in k,r. Since d^2/dp^2=k^2 d^2/dx^2, the p-curvature is also strictly negative. This proves the theorem.

The construction uses growing multiplicities of a four-type balanced relation instead of independent four-bit blocks. This changes the ambiguous-pair probability from a sum over independent small blocks (order k p^2) to order k^2 p^2. The endpoint scale p~1/k therefore forces a linear threshold. The proof does not claim that the full entropy curvature is positive; indeed the quotient curvature can more than compensate the negative deficit curvature.

## 5. Formal checks and next obligation

[Lean scalar checks](../sims/ParityLinearLower50.lean): seven closed integer inequalities passed locally with the supplied Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true, with no axioms. The finite cyclic encoding, exact conditional decomposition and analytic derivative bounds are proved in prose. This completes the sharp-order comparison threshold problem for general homogeneous fibres, but the arbitrary inhomogeneous parity bias shape, general finite quotient curvature and the original weighted-real conjecture remain open.
