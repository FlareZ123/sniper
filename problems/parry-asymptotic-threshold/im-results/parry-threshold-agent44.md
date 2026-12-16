# Conjecture 29: the asymptotic repetition threshold of all simple Parry words

**Complete affirmative analytic candidate, including uniqueness of the minimizing digit expansion.** Agent44, 2026-12-04. Independent reviews A/B and final priority/count decision pending; no verified-count increment.

## Source and precise statement

L. Dvořáková and M. Moravcová, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, [arXiv:2612.03610v1](https://arxiv.org/abs/2612.03610) (submitted 2026-12-02), Conjecture 29, p. 36, with Remark 30 on p. 37. The exact conjecture is accessible in the [indexed PDF mirror, p. 36](https://zga-arxiv.unionpdf.com/pdf/2612.03610#page=36); the extracted primary text also gives equation (3), definitions, and Theorem 5. Direct PDF screenshot retrieval failed. The authors prove the cases m=2,3 (Corollaries 14 and 18), and the conjecture concerns arbitrary m. A scoped search on 2026-12-04 for the exact conjecture, the authors' names plus asymptotic repetition threshold, and the sparse simple-Parry digit family found the paper and the newly posed conjecture but no independent resolution. This is provisional novelty evidence, not final priority clearance.

For m≥2 let C_m be the class of simple Parry infinite words on m letters, with finite greedy Rényi expansion d_beta(1)=t_1...t_m (t_m≥1). Write alpha for the positive root of alpha^(m-1)(alpha-1)=1. Then

    RT*(C_m) = K_m := 2+1/(alpha^(m-1)-1)
                       = (3-alpha)/(2-alpha),

and the unique minimizing digit expansion is 10^(m-2)1. The source asks for this asymptotic threshold (not the ordinary critical exponent threshold); uniqueness is an additional conclusion. The proof below works for all m, without relying on the source's small-alphabet results or its bispecial-factor algorithm.

## 1. Substitution and lengths

For a finite greedy digit sequence t_1...t_m, put

    phi(i) = 0^(t_(i+1))(i+1)   (0≤i≤m-2),
    phi(m-1) = 0^(t_m).

The simple Parry word is u=phi^infty(0), as in the source's equation (3). All images are nonempty; the directed incidence graph contains the entire cycle 0→1→...→m-1→0 and a loop at 0 because t_1≥1. Thus the incidence matrix is primitive. Its Perron eigenvalue is beta, equivalently

    1 = sum_(j=1)^m t_j beta^(-j).

Indeed the positive left eigenvector of the incidence matrix, normalized at 0, has coordinates

    ell_i = sum_(j=i+1)^m t_j beta^(i-j),  0≤i<m;
    ell_0=1, beta ell_i=t_(i+1)+ell_(i+1) (i<m-1),
    beta ell_(m-1)=t_m.

These are the greedy remainders T_beta^i(1), so 0<ell_i<1 for 1≤i<m. In particular ell_1=beta-t_1. By Perron–Frobenius, if P_n=|phi^n(0)| then P_n~C beta^n for some C>0, and positive uniform constants bound P_n/beta^n above and below for all n≥0. For every fixed i, P_(n-i)/P_n→beta^(-i). Geometric domination justifies passage to infinite discounted sums below.

Two elementary language facts hold for every such substitution.

(i) The factor (m-1)0 occurs. The last letter of phi^j(0) is j mod m, since the map of final letters is the cyclic permutation. The first letter of phi^(m-1)(1) is 0: a first letter either advances by one or becomes 0, and once it is 0 it stays 0. In phi^m(0)=(phi^(m-1)(0))^(t_1) phi^(m-1)(1), a copy ending in m-1 is therefore followed by 0. Its image contains 0^(t_1+t_m)1. It follows at once, by inflation of this run, that E*(u)≥t_1+t_m.

(ii) Every occurrence of m-1 is followed by 0. In fact no adjacent nonzero pair a,b with a≥b is possible. Such a pair must cross image boundaries because each image has at most one nonzero letter. Then t_b=0, and the consecutive preimage letters are a-1,b-1. If b=1 this contradicts t_1≥1. Otherwise repeating the argument reduces to b=1. Hence the final alphabet letter cannot be followed by a nonzero letter.

If m≥3 then K_m<3: the sparse root alpha is decreasing in m and alpha_3<3/2, by the defining equation, so alpha^(m-1)=1/(alpha-1)>2. Consequently all cases t_1+t_m≥3 are strictly above the conjectured minimum. The remaining cases for m≥3 have t_1=t_m=1. Since t_1=floor(beta), beta<2 and all digits are binary.

## 2. A two-tail discounted-prefix bound for all binary expansions

Let t be any valid binary digit sequence of length m, starting and ending in 1. Define D_i=t_(i+1) for i<m-1 and D_(m-1)=2. The latter is the number of initial zeros in phi((m-1)0)=001, using fact (ii).

Compare two right-infinite tails x,y of u that begin with distinct symbols i,j. After applying phi, their longest common prefix is exactly 0^c, where c=min(D_i,D_j). After this prefix is stripped, the first-letter pair changes as follows, up to ordering:

* D_i=D_j: (i+1,j+1).
* D_i<D_j: (i+1,0).
* D_i>D_j: (0,j+1).

The equality case cannot involve m-1. In a strict inequality the smaller D-index cannot be m-1; the suffix from the larger D-index still starts in 0. In every case the resulting letters are distinct, and the new tails are tails of u=phi(u). This establishes the rule at every iteration, including occurrences of the terminal letter. No assumption about shortest return words is used.

Start with the tails 01... and 1... at a fixed occurrence of 001 (fact (i)). Let c_1,c_2,... be the successive common-prefix lengths from the rule, starting at pair (0,1). Applying phi repeatedly gives a common prefix of the two inflated tails with length

    Q_n = sum_(k=1)^n c_k P_(n-k).

This follows by induction: the already common prefix is inflated, and the common zero prefix from the next pair is appended. The two tails are distinct after it. In phi^n(001...), the starting positions of the first and second images of 0 are distance P_n apart, and the agreement from these positions has length P_n+Q_n. Thus there is a repetition of period P_n and length 2P_n+Q_n. In particular

    E*(u) ≥ 2+V,   V = sum_(k≥1) c_k beta^(-k).

Here P_n→∞, and the convergence Q_n/P_n→V is justified by the uniform geometric bounds in Section 1.

The crucial lower bound is

    V ≥ beta-1.                                      (1)

For a distinct pair i,j put H(i,j)=min(ell_i,ell_j), with ell_i as in Section 1. If the two D-values agree, then they are the actual digits and the eigenvector recurrence yields

    beta H(i,j) = c+H(i+1,j+1).

If D_i<D_j, then H(i,j)≤ell_i; as ell_(i+1)<1=ell_0,

    beta H(i,j) ≤ beta ell_i = c+ell_(i+1)=c+H(i+1,0).

The other strict case is symmetric. This is also valid when j=m-1 has effective D_j=2, because only the smaller index is used in the eigenvector recurrence. Iteration gives

    H(0,1) ≤ sum_(k=1)^n c_k beta^(-k)+ beta^(-n) H(pair_n).

All H are bounded by 1. Taking the limit and using H(0,1)=ell_1=beta-1 proves (1).

## 3. Every non-sparse binary expansion is strictly worse

Write delta=alpha-1, so delta=alpha^(-(m-1)), and K_m-2=delta/(1-delta).

Suppose m≥4 and there is an internal 1. Let g≥1 be the distance from the initial 1 to the first later 1 (which is internal). Greedy admissibility implies that the remaining digit suffix after any positive shift, padded with zeros, is lexicographically strictly less than the entire expansion. This follows directly by applying the greedy digit algorithm to a remainder in [0,1): greedy expansions preserve strict lexicographic order, and equal digit sequences would encode equal numbers. If the gap from the second 1 to the third 1 were smaller than g, the suffix starting at the second 1 would exceed the original lexicographically. There is a third 1 because the last digit is 1. Therefore g≤(m-1)/2.

Set gamma=1/(1-delta). We prove beta>gamma. For m≥4, delta≤delta_4<5/13: at x=5/13, x(1+x)^3=29160/28561>1. On [0,5/13],

    (1-x)^2(1+x)^3 ≥ 1.

The derivative of its logarithm is (1-5x)/(1-x^2), so its minimum over the interval is at an endpoint, and the values are 1 and 373248/371293>1. Consequently 1-delta≥alpha^(-3/2), and

    q := gamma^(-(m-1)/2) ≥ delta^(3/4).

Moreover delta^(3/4)+delta^(3/2)>delta/(1-delta). To see this, put z=delta^(1/4)<4/5. The inequality is equivalent to (1-z)(1+z^3)>z^7. The function z^7/(1+z^3) is increasing for z≥0, and its value at 4/5 is strictly below 1/5≤1-z. This gives the strict inequality.

The digit equation for beta is beta-1=sum_(i=2)^m t_i beta^(1-i). At gamma, the sum on the right is at least

    gamma^(-g)+gamma^(-(m-1)) ≥ q+q^2
       ≥ delta^(3/4)+delta^(3/2) > delta/(1-delta)=gamma-1.

The right side of the digit equation is decreasing as a function of its base, and the left side increasing, so beta>gamma. Combining with (1),

    E*(u) ≥ 2+beta-1 > 2+gamma-1 = K_m.

For m=3 the only nonsparse binary expansion is 111. Its pair orbit from (0,1) cycles through (1,2),(0,2),(0,1), and every c_k=1. Hence V=1/(beta-1)>1 and E*(u)>3>K_3.

For m=2, the unique binary expansion is 11, the sparse expansion. All other digit pairs have t_1+t_2≥3, and if the sum is ≥4 they are immediately above K_2<4. Sum 3 requires (t_1,t_2)=(2,1) because t_2≤t_1. The word has 0001, and the same two-tail rule with D_0=2,D_1=3 gives c_k=2 at every step. Comparing the tails 01... and 1... at the last zero and the 1 of 0001 yields E*≥3+2/(beta-1)>4, since beta=1+sqrt(2). Thus every non-sparse expansion is strictly above K_m also for m=2.

## 4. Sparse expansion: all bispecials and the upper bound

For alpha defined by alpha^(m-1)(alpha-1)=1, the digit expansion 10^(m-2)1 is greedy: the first digit is 1, every intermediate remainder is alpha^(i-m) for 1≤i<m and lies in (0,1), and the final remainder is zero. Its primitive substitution is

    psi(0)=01, psi(i)=i+1 (1≤i≤m-2), psi(m-1)=0.

Let U=psi^infty(0), A_n=|psi^n(0)|. The two-tail orbit in Section 2 for this sequence starts (0,1), visits (0,2),...,(0,m-1), and returns to (0,1); all rewards are 0 except one reward 1 on the return after m-1 steps. Hence E*(U)≥2+1/(alpha^(m-1)-1).

We prove the reverse inequality directly. A factor is bispecial if it has at least two distinct preceding letters and at least two distinct following letters in the language. In U each nonzero j has unique preceding letter j-1: this holds for 1 inside psi(0); for j≥2 it follows inductively because the sole preimage j-1 is preceded by j-2 and psi(j-2) ends in j-1. A nonzero j<m-1 can therefore be followed only by 0 or j+1, and the letter m-1 is always followed by 0. Every 00 consists of psi(m-1) followed by the initial 0 of psi(0), so it is preceded by m-1 and followed by 1. In particular 000 does not occur. The factor 001 exists by Section 1; therefore the one-letter factor 0 has distinct left extensions 0,m-1 and exactly the right extensions 0,1. No nonzero letter is left special.

Every bispecial w of length≥2 starts with 01: it starts in 0 because nonzero letters have unique predecessors; 00 is not left special, and the only nonzero letter that can follow 0 is 1. This initial 01 aligns to a psi(0) image boundary in every occurrence. If w ends in a nonzero letter, it ends on an image boundary. If w ends in 0, it cannot end in 00 because 00 has the unique right extension 1. Stripping the final 0 then leaves a word ending in a nonzero letter and hence on a boundary. The internal decoding is unique: 01 decodes to 0; a nonzero j≥2 decodes to j-1; a 0 followed by 0 decodes to m-1. Thus

    w=psi(v)0^c, c=0 or 1,

where v starts in 0, is nonempty, and is shorter than w. Distinct left extensions of w map back to distinct left extensions of v, since the final letters of the letter images are all distinct. If c=0, distinct right extensions of w come from distinct right extensions of v. If c=1, the two right extensions of w are 0 and 1; the stripped zero must respectively be psi(m-1) or the first symbol of psi(0), so v has distinct right extensions m-1 and 0. In all cases v is bispecial.

We now classify the forward step. Suppose v has right extensions exactly {0,i}, 1≤i≤m-1. A bispecial v cannot end in m-1, which has unique follower 0, so psi(v) ends in a nonzero and is fully aligned. All occurrences of psi(v) decode uniquely to occurrences of v. If i<m-1, the two extensions after psi(v) are 0 and i+1. Thus psi(v) is bispecial, because both left extensions survive, while psi(v)0 is not right special (its next letter is always 1). If i=m-1, every extension of psi(v) starts in 0; after that common 0 the possible followers are exactly 0 and 1, since psi(m-1) is followed by psi(0). Hence psi(v) itself is not right special but psi(v)0 is bispecial, and retains both left extensions. This proves that each bispecial v of this form has exactly one bispecial child and tracks its right extension pair.

Beginning at w_0=0, the backward step and forward step show that every nonempty bispecial is exactly one of the distinct factors

    w_n = psi(w_(n-1)) 0^[ (m-1) divides n ],  n≥1.

The right-extension pair advances through {0,1},...,{0,m-1} and returns to {0,1}. Each w_n begins in 0 and its image length increases strictly at the next step. Hence these factors have unbounded lengths. Their lengths are

    |w_n| = A_n + sum_(j=1)^floor(n/(m-1)) A_(n-j(m-1)).       (2)

Every two occurrences of w_n have distance at least A_n: for n≥1 their aligned starts and common fully decoded psi(w_(n-1)) map to two occurrences of w_(n-1). The segment between their starts is the image of the preimage segment between the two occurrences. Iterating n times gives a segment of the form psi^n(r), where r is nonempty and starts with 0 (the first occurrence of w_0). Thus its length is at least A_n. This proves the needed return bound without relying on a choice of shortest Parikh vector.

For completeness the standard bispecial argument connecting this to repetitions is as follows. The primitive fixed point is uniformly recurrent. Its unbounded bispecials rule out eventual periodicity: in a recurrent eventually periodic word every sufficiently long factor occurs in the periodic tail and has a unique right extension. For any fixed p≥1, the lengths of p-periodic factors are bounded, since otherwise uniform recurrence would put every length-(p+1) factor inside a p-periodic factor, making the entire word p-periodic. Given a repeated block of length L>p and period p, choose a recurrent occurrence far enough from the beginning. Its two overlapping equal blocks of length L-p can be extended left and right until the next letters differ (the bounded lengths of p-periodic factors ensure termination, and the far occurrence avoids the initial boundary). Their common block is bispecial, length at least L-p, with two occurrences at distance p. Therefore it is some w_n and p≥A_n, giving L/p≤1+|w_n|/A_n. This already bounds the ordinary critical exponent finitely. For periods p tending to infinity with exponents bounded away from 1, the common-block lengths tend to infinity and hence n→∞. Using (2), Perron–Frobenius and geometric domination as before,

    lim_(n→∞) |w_n|/A_n = 1+sum_(j≥1) alpha^(-j(m-1))
                        = 1+1/(alpha^(m-1)-1).

It follows that E*(U)≤2+1/(alpha^(m-1)-1). Together with the lower bound this proves equality.

## 5. Conclusion

The sparse expansion is valid for each m and reaches K_m. All other expansions have strictly greater asymptotic critical exponent by Sections 1–3. Thus Conjecture 29 holds for every m≥2, with unique minimizing digit sequence. The displayed equality of the two expressions follows from alpha^(m-1)=1/(alpha-1). The positive root is also strictly dominant in modulus: if a complex root z has |z|≥alpha, then 1=|z|^(m-1)|z-1|≥|z|^(m-1)(|z|-1)≥1, and equality requires z positive real. This verifies the root description in the source.

This argument separates the asymptotic question from the ordinary threshold. Formula (2) also yields the exact ordinary exponent of the sparse word as 2+sup_(n≥0) sum_j A_(n-j(m-1))/A_n: the upper bound follows from the bispecial return bound, and the lower follows from the two-tail construction for every n. It does not assert that the ordinary exponent equals K_m or that the sparse word minimizes the ordinary exponent (those are separate questions).

## Diagnostic

[sims/parry_threshold_agent44.py](../sims/parry_threshold_agent44.py) is an independent finite replay (not a premise of the proof). Exact 48-bit dyadic root intervals and rational discounted-orbit comparisons: every one of 31,039 lex-admissible binary digit sequences for 3≤m≤18, of which 31,023 nonsparse, passes; each nonsparse m≥4 satisfies beta-1>K_m-2, and all nonsparse sequences satisfy the discounted lower bound strictly above K_m-2. Sparse-prefix enumeration (20,000 symbols, all factors up to length 64, m=2..12) matches all 158 predicted bispecials and exact shortest return distances A_n. Both checks PASS locally on 2026-12-04. The proof itself treats every m, all digit values, and all infinite factors.

**Review request:** independently check the two-tail rule for arbitrary simple Parry languages, the min-eigenvector inequality, the strict scalar inequality, the aligned sparse bispecial descent, and the final asymptotic argument. Confirm original Conjecture 29 scope from arXiv:2612.03610v1 and conduct independent priority assessment. Do not increment the verified count until the required two independent reviews and priority decision.
