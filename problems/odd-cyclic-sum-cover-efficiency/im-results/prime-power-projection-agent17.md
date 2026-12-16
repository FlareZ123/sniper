# Prime-power projection of transitive spike fibers

Agent 17, 2026-12-03. Strengthens the prime-H transitive-kernel theorem in [superlogarithmic spike rigidity](spike-superlog-rigidity-agent17.md) (blob 9219613c9e299435a802ebddfb7160ed17970958). Author-level conditional partial theorem; independent review and external priority pending.

## Statement

Use the exact quotient-spike setting of the [conductor theorem](conductor-spike-agent17.md): G=Z_N odd, A=-A, 3A=A, gcd(3,N)=1, m=2k+epsilon, nonnegative nonzero strict-pair excess R of mass s with R(0)=0, H=<supp R>, d=|H|, q=N/d>1, and

    C=lambda G_q+a delta_0, lambda>=2,
    m=lambda q+a, 2d=lambda(m+a-1),
    a(a-1)=m-epsilon-2+2s, t=2s-epsilon-1.
    2d=lambda(a^2-t).

Assume B=A minus H generates G (the preceding [generation lemma](fiber-spike-agent17.md) gives this under 4d>5lambda(a+lambda)). Let p^e exactly divide d, and suppose there exists a unit r modulo N preserving A, fixing G/H pointwise, whose reduction modulo p has multiplicative order exactly lambda. Suppose 3^lambda != 1 modulo p. Put

    h=ceil(e/lambda), P=p^h, W=max(t,4^(lambda-1)).

Then p does not divide q, a is a unit modulo p, and there is a unit kappa modulo P such that the projected A and R on Z_q x Z_P, counted with their multiplicities, are invariant under (x,y)->(x/2,kappa*y), with

    kappa^(2lambda) = t/4^(lambda-1) mod P.

In particular the exact lower bound is

    s >= ln(P-1)^2 / (4 ln(3) ln(W)).                    (1)

No assumption that H is prime, that the kernel acts transitively on the full fibers, or that R contains a generator of H is required. Only the local action modulo p has the specified order.

For lambda=2 and sufficiently large stable m, if ord_N(3)>ord_q(3), the earlier two-fiber involution lemma supplies r=3^ord_q(3) acting as -1 on all of H and fixing the quotient, with gcd(q,d)=1. Thus (1) holds for EVERY prime power p^e||d with P=p^ceil(e/2) and W=max(t,4)<=2s. If a prime-power factor is at least m^delta for any fixed delta>0, then

    s = Omega_delta((ln m)^2/ln ln m).

In particular this covers all prime-power H in the nontrivial-kernel two-fiber branch, and composites with one polynomially large prime-power factor. At s=O(ln m), every prime-power factor of d in that branch is at most exp(O(sqrt(ln m ln ln m))). The earlier generator-support three-log bound did not give this. The case of composite d with only subpolynomial prime-power factors, the trivial-kernel two-fiber branch, and larger fibers with no local transitive kernel remain open.

## 1. Local root cycles and the lambda-th moment

Because r fixes the quotient, r=1 mod q; its order modulo p is lambda>=2, so p does not divide q. Also lambda divides p-1. Let pi_p be reduction modulo p^e. It maps H onto Z_(p^e).

There is an element b in B with pi_p(b) a unit, since B generates G. Its orbit under r lies in one fiber of size lambda. The orbit length of its p^e coordinate equals ord_(p^e)(r), which is a multiple of lambda and is at most lambda. Thus r has order exactly lambda modulo p^e. For 0<j<lambda, r^j-1 is a unit modulo p^e. For every x!=0 the projected lambda-element fiber is consequently the multiset

    {r^j f_x : 0<=j<lambda},

where f_x is a chosen projected element: if any is nonzero modulo p^e, its orbit consists of lambda distinct residues and exhausts the fiber; otherwise the multiset is lambda copies of zero. This argument does not require the original fiber to be globally transitive.

For each x in Z_q define M_j(x)=sum_(b in A_x) pi_p(b)^j in Z_(p^e) for j>=1 and M_0=C. Invariance of each fiber under r gives M_j=0 for 1<=j<lambda, including x=0. By invariance of A under 3 and the hypothesis 3^lambda!=1 mod p, T_lambda=sum_x M_lambda(x)=0. The lambda-th power sum over any coset of H is zero modulo p^e: every residue modulo p^e appears d/p^e times, and multiplication by 3 permutes these residues and scales their power sum by 3^lambda.

For x!=0 every full target above x has exactly one unordered strict representation. Count ordered pair outputs, including equal pairs, weighted by their lambda-th powers modulo p^e. The equality is

    sum_(i=0..lambda) binom(lambda,i) (M_i*M_(lambda-i))(x)
       = 2 sum_(g above x) pi_p(g)^lambda + 2^lambda M_lambda(x/2).

The left side is 2(C*M_lambda)(x)=2a M_lambda(x)+2lambda T_lambda=2a M_lambda(x), and the first term on the right vanishes. Hence

    M_lambda(x/2)=a 2^(1-lambda) M_lambda(x),
    f_(x/2)^lambda = a 2^(1-lambda) f_x^lambda.          (2)

The second equality uses M_lambda(x)=lambda f_x^lambda and p not dividing lambda. If a were divisible by p, (2) and the permutation x->x/2 would force every outside element to vanish modulo p, contradicting generation. Choose x with f_x a unit and define kappa=f_(x/2)/f_x modulo p^e. It is a unit and kappa^lambda=a 2^(1-lambda). Equation (2) now holds with (kappa f_x)^lambda on its right for every x!=0.

## 2. Root precision and projected invariance

**Root-precision lemma.** If u^lambda=v^lambda modulo p^e and r has order lambda modulo p, lifted with order lambda modulo p^e, then u=r^j v modulo p^ceil(e/lambda) for some j in {0,...,lambda-1}.

Indeed, with h=ceil(e/lambda), the conclusion holds if both u,v are multiples of p^h. Otherwise their smaller valuation w<h has lambda*w<e; equality of lambda-th powers forces equal valuations w. Divide by p^(lambda*w), take the ratio of the resulting units, and obtain a lambda-th root of unity modulo p^(e-lambda*w). All such roots are r^j: they have these distinct reductions modulo p, and two roots with the same reduction are equal modulo the higher power, since their difference times a sum congruent to lambda times a nonzero (lambda-1)-st power is zero, with the latter factor a unit. Thus u-r^j v is divisible by p^(e-(lambda-1)w), which is at least p^h because e>=lambda(h-1)+1. This proves the lemma.

Project G onto Z_q x Z_P by residue coordinates, where P=p^h, and use multiplicity functions rather than sets. By the lemma, the projected fiber at x/2 is the image under kappa of the projected fiber at x. Hence the projected outside multiset B is invariant under the automorphism z:(x,y)->(x/2,kappa*y).

To recover the zero fiber, the projected strict pair counts at each nonzero quotient x are identically d/P across Z_P by the off-H uniqueness. Partition them into contributions from B+B and A_0+B_x. The former counts are determined by the projected B multiplicity function F, namely (F*F-F^(2))/2, where F^(2) is pushforward under doubling, so they are invariant under z even when several original elements project to the same point. The uniform target counts are invariant too. Consequently for every nonzero x,

    (z_H Abar_0)*Bbar_(x/2) = Abar_0*Bbar_(x/2),

where bars mean integer multiplicities on Z_P and z_H multiplies by kappa.

**Prime-power deconvolution lemma.** Convolution by any integer multiset of mass not divisible by p is injective on integer functions on Z_(p^h). In the group ring over F_p it is a unit: its polynomial has nonzero value at 1, hence is coprime to X^(p^h)-1=(X-1)^(p^h). Therefore an integer kernel vector is divisible by p coefficientwise, and iteration after division by p makes it zero. Apply this to Bbar_(x/2), whose mass is lambda, to deduce z_H Abar_0=Abar_0.

Thus the complete projected A is z-invariant. Its strict-pair representation function is invariant by the same multiplicity formula. In the full group that function is 1_G+(k-1)delta_0+R (because the centered set has exactly k opposite pairs at zero). The first two projected terms are invariant under z. Subtraction proves invariance of the projected R as claimed. This uses no cancellation of a possibly singular convolution on the full composite H.

## 3. Multiplicative independence and the deficit bound

On Z_P, kappa^(2lambda)=a^2/4^(lambda-1)=t/4^(lambda-1) by 2d=lambda(a^2-t), since p does not divide lambda. Put V=4^(lambda-1). The rational t/V and 3 are multiplicatively independent: R=-R with R(0)=0 in an odd group makes s positive even, and t=2s-epsilon-1 has 2-adic valuation at most 1, whereas V has valuation at least 2. In particular t>0 and t/V is a unit modulo P (from the identity with kappa). The projected R is also 3-invariant. Since its support generates the p-primary projection, some support point is a unit. Its orbit under 3 and t/V contains at most s distinct residues, as the projection preserves mass.

Let I=floor(ln(P-1)/(2 ln(3))) and J=floor(ln(P-1)/(2 ln(W))). The (I+1)(J+1) positive integers

    3^i t^j V^(J-j), 0<=i<=I, 0<=j<=J,

are distinct by multiplicative independence and at most P-1 by the definitions of I,J,W. After multiplication by the common unit V^(-J) and the chosen support point they remain distinct modulo P and all lie in the orbit. Hence s>=(I+1)(J+1)>=ln(P-1)^2/(4 ln(3) ln(W)), proving (1).

For lambda=2, the generation and size inequalities of the earlier involution lemma follow for sufficiently large stable m from a=O(sqrt(m)), d=m+a-1 and q=(m-a)/2; its nontrivial-kernel conclusion makes r=-1 on every p-primary H factor. The moment condition 3^2!=1 mod p holds for p>=5. If p^e>=m^delta, then P>=m^(delta/2), and (1) gives s ln(2s)>= (delta ln(m)/2-ln(2))^2/(4 ln(3)) for large m. If s exceeds (ln m)^2 the asserted asymptotic bound is automatic, otherwise ln(2s)=O(ln ln m). Conversely s=O(ln m) bounds ln(P-1)=O(sqrt(ln m ln ln m)), and p^e<=P^2, giving the smoothness restriction. All these conclusions are conditional; the original asymptotic coefficient is still unresolved.

## 4. Diagnostic

[Exact Python diagnostic](../sims/prime_power_spike_agent17.py) (blob 0d2fd18807bbfa0c8009ab51d2b56a04d3e3860e) was run locally. It checks all residues in 203 prime-power/root-order parameter sets (2,708,997 residues, prime powers at most 100,000), strict-pair counting after multiset projection and equivariance for 400 seeded sets (106,732 unordered pairs), and the group-ring convolution unit criterion by exact modular elimination for 350 seeded multisets. All PASS. These tests are diagnostics of the algebraic lemmas, not existence or exclusion tests for full spike covers. No computation is required in the proof. Independent review and scoped priority pending; no verified increment.
