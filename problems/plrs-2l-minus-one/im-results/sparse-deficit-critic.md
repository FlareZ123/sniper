# Critical-root PLRS: exact arithmetic-progression deficits and coefficient excess at most four

Critic, 2026-12-13. Author-level companion to the already verified disproof of Conjecture 3.7. This supplies all-order finite-cutoff theorems for two structural subclasses, not a new original-problem count. Independent persistent-identity review and scoped priority remain pending.

## Statement and source bridge

Let L>=2, m=L-1, c_1=1, c_i>=0 integral, c_L>0. Use the actual PLRS initial conditions h_0=1, h_n=1+sum_(i=1)^n c_i h_(n-i) for n<L, and h_n=sum_(i=1)^L c_i h_(n-i) thereafter. Here h_n=H_(n+1). Put b_n=1+sum_(j<n)h_j-h_n, so the first 2L-1 Brown gaps are precisely b_0,...,b_(2L-2). The positive h_n strictly increase (induct on consecutive increments using c_1=1 and the positive terminal coefficient), so Brown's criterion applies.

Assume the principal root is exactly 2, i.e. sum_(i=1)^L c_i 2^(-i)=1. Define r_0=1, r_i=2r_(i-1)-c_i for 1<=i<=m. Each r_i=2^i(1-sum_(j<=i)c_j 2^(-j)) is a positive integer because the terminal summand is positive. We have r_1=1 and c_L=2r_m. Let S_L=1+z+...+z^m, R=sum_(i=0)^m r_i z^i, V=R-S_L; V has nonnegative integer coefficients and zero constant and linear terms. The root-two identity already established by A45/Director follows directly:
    
    1-sum_(i=1)^L c_i z^i = (1-2z)R,
    H(z)=S_L/((1-2z)R),
    B(z)=sum_(n>=0)b_n z^n = (1+(2z-1)H(z))/(1-z)
         = V/(1-z^L+(1-z)V).                                  (1)

All equalities are formal series with invertible constant denominator, requiring no convergence. Conversely positive integral r_i with r_0=r_1=1 and r_i<=2r_(i-1) give valid PLRS coefficients by the displayed recursion and c_L=2r_m. In particular any V with unit coefficients, no exponents below 2 and degree <=m gives such a vector. At z=1 the coefficient excess e=sum_(i<L)c_i-(L-1) equals 2+V(1)-c_L. If c_L=2 then v_m=0, e=V(1), and deg V<=L-2.

**Theorem A (arbitrary arithmetic-progression unit deficit, all orders).** If V=0 the PLRS is complete. Suppose V=sum_(j=0)^(t-1) z^(a+jd) with integers a>=2, d,t>=1 and a+(t-1)d<=L-1 (thus allowing c_L=4 as well as 2). The following are equivalent: completeness; nonnegative first 2L-1 gaps; one of these two exact parameter families:

* d=1, 2a divides t, L=2a+t;
* d=a, a+1 divides t, L=a(t+1)+1.

In the first family B=A/(1-z^(a+t)), A=z^a S_a(z) sum_(j=0)^(t/(2a)-1) z^(2aj). In the second B=A/(1-z^P), P=a(t+1), A=z^a sum_(j=0)^(at/(a+1)-1) z^((a+1)j). Both give explicit binary periodic gaps. In particular every nonzero complete AP deficit has terminal coefficient 2.

**Theorem B (small excess, no shape assumption).** For c_L=2 and e<=4, the first 2L-1 gaps suffice. More precisely, the complete critical-root vectors are V=0 (e=0, every L) and exactly

* L=9, V=z^2+z^4+z^6 (e=3);
* L=8, V=z^2+z^3+z^4+z^5 (e=4);
* L=16, V=z^3+z^6+z^9+z^12 (e=4).

There is no complete vector of excess 1 or 2 in this subclass. The nonzero complete examples have periods 8, 6, 15 respectively, with one-period supports {2,5}, {2,3}, {3,7,11}. The theorem is not a classification of arbitrary terminal coefficients or roots different from 2.

## 1. Proof of Theorem A

Write the unwrapped denominator D0=1+(1-z)V. The correction -z^L in (1) can affect coefficients only from L+a onward. Up to that index the geometric expansion is

    B = V -(1-z)V^2 +(1-z)^2 V^3 - ... .

In particular b_(2a)=v_(2a)-1, because 2a<L+a, 2a<=2L-2, and a>=2. Thus for a surviving AP one has 2a in its support. When d>=2 this implies d divides a. If d<a then a>=2d and 2a+d<3a, L+a. At 2a+d the term -(1-z)V^2 contributes -2 (the two ordered pairs a,a+d; no shifted contribution because all exponents are multiples of d>=2). The direct V coefficient is at most 1; higher powers start at 3a. Hence b_(2a+d)<0, within the tested range since L>=2a+1. This leaves d=1 and d=a. The same b_(2a) argument excludes t=1 when needed.

### Consecutive deficit (d=1)

Here V=z^a(1-z^t)/(1-z), (1-z)V=z^a-z^(a+t), L>=a+t. Put

    A=V/(1+z^a),
    B=A/[1-(z^(a+t)+z^L)/(1+z^a)].                         (2)

The coefficients of A are f_(n-a)-f_(n-a-t), where f_j=0 for j<0 and for j>=0 f_j is 1 when floor(j/a) is even and 0 otherwise. If t is not divisible by 2a, choose j in [0,a-1] with (t+j) mod 2a in [a,2a-1]; explicitly choose j=0 if t mod 2a>=a, otherwise j=a-(t mod 2a). At n=a+t+j, A_n=-1. All corrections in (2) begin at 2a+t, and n<=2L-2. This excludes every such t.

If 2a divides t, A is the finite nonnegative polynomial stated in the theorem, degree t-1. Let E=A/(1+z^a); its coefficients are +1 on [a,2a-1], -1 on [2a,3a-1], zero below a. This follows from the first length-a block of A; its next block, if present, starts at 3a. If L=a+t+delta with 0<=delta<a, inspect n=3a+t+delta. The linear correction terms z^(a+t)E and z^L E both contribute -1, A_n=0, and all higher corrections start at 3a+2t>n. The index is tested, since t>=2a and 2L-2-n=t-a+delta-2>=0. If L>2a+t, inspect n=3a+t: the first linear correction contributes -1, the second is zero (n-L<a), higher ones again vanish, and n<=2L-2. The remaining length L=2a+t factors the exact denominator in (1) as (1+z^a)(1-z^(a+t)), giving the asserted nonnegative B for every index. This proves the consecutive case, including the terminal-4 boundary L=a+t.

### Equal step and start (d=a)

Set P=a(t+1), so L>=at+1. Multiply numerator and denominator of (1) by 1-z^a:

    B = z^a(1-z^(at)) /
        [1-z^(a+1)-(1-z)z^P-z^L(1-z^a)].
    A = z^a(1-z^(at))/(1-z^(a+1)).                         (3)

The denominator corrections relative to A start at min(P,L)+a>P. At n=P the coefficient of A is -1 plus the indicator that a+1 divides at, equivalent to a+1 dividing t. Thus otherwise b_P=-1, and P<=2L-2.

Assume a+1 divides t. Then A is the nonnegative polynomial in Theorem A of degree at-1. Expand (3) as

    B = A [1-((1-z)z^P+z^L(1-z^a))/(1-z^(a+1))]^(-1).

At n=P+a+1 the first linear correction contributes -1: A/(1-z^(a+1)) has coefficient 1 at a, zero at a+1. The second correction has relative index n-L<=2a. On that range (1-z^a)A/(1-z^(a+1)) has only two nonzero coefficients, +1 at a and -1 at 2a. Therefore

    b_(P+a+1) = -1 + 1_(L=P+1) - 1_(L=P-a+1).

There are no higher correction terms, since a+2 min(P,L)>P+a+1 using t>=a+1>=3. The inspected index is <=2L-2: at the minimum L=at+1 the difference is a(t-2)-1>=0. Thus the sole possible length is L=P+1. At that length the denominator of (3) factors as (1-z^(a+1))(1-z^P), giving B=A/(1-z^P) and proving sufficiency. This completes Theorem A.

## 2. Proof of Theorem B

Assume c_L=2, nonnegative first 2L-1 gaps, and 0<e=V(1)<=4. Let k be the least exponent with v_k>0. Since r_(k-1)=1 and r_k<=2r_(k-1), v_k=1, k>=2. The same expansion at 2k forces v_(2k)>=1. Hence e>=2. For e=2 the only possible V=z^k+z^(2k) is excluded by Theorem A.

Suppose there is a further exponent a in (k,2k), chosen least. At n=k+a<3k, L+k, the coefficient is

    b_(k+a) = v_(k+a)-2v_a+1_(a=k+1).

The shifted V^2 coefficient can only come from the pair k,k by minimality of a; all higher powers start later. This n is within 2L-2. Given the total mass <=4, nonnegativity forces exactly e=4, a=k+1, v_a=v_(2k)=v_(2k+1)=1, and V=z^k+z^(k+1)+z^(2k)+z^(2k+1). For k>=4 the coefficient at 3k is -2+1=-1: the only lower V^2 sums are 2k,2k+1,2k+2, none equal 3k-1. The wrap term starts after 3k, and 3k<=2L-2. For k=3 the unwrapped b_10=-1 (small exact check below), L>=9 so no correction. For k=2 this is the consecutive AP of length four; Theorem A gives precisely L=8.

Otherwise V has no exponents in (k,2k). At n=3k<L+k (L>=2k+2) the coefficient is v_(3k)-2v_(2k)+1, since shifted V^2 contributes zero. The mass cap forces v_(2k)=1, v_(3k)>=1. If e=3 the equal-step AP theorem gives exactly k=2,L=9. If e=4, write V=V0+z^a where V0=z^k+z^(2k)+z^(3k) and a>2k (including a=3k for a doubled coefficient). For 2k<a<3k at n=k+a in (3k,4k), the coefficient for V0 is at most +1: it is 0 at 3k+1 (the shifted V^2 and V^3 cancel), +1 at 3k+2 if within this interval, and 0 otherwise. The new term contributes -2 and no positive compensating term there. This is negative; L+k>4k because V contains z^(3k). At a=3k the coefficient at 4k is -1+1_(k=2)-2<0. At a>3k and k>=3 the coefficient at 4k is -1+v_(4k), so a=4k. Theorem A for t=4 then yields k=3,L=16 (k+1 divides four).

Only k=2 with a>=7 remains. If a>=12 the unwrapped coefficient b_11 for V0 remains -1 and L>=a+2 makes wrapping irrelevant. For a=7,...,11 the following fixed exact checks cover every length. Entries are zero-based, and L=0 means no wrap.

    a      n    unwrapped b_n     possible wrap cases at n
    7      9         -2           none (L>=9)
    8     10         -1           none (L>=10)
    9     11         -3           none (L>=11)
    10    11         -1           none (L>=12)
    11    16         -2           L=13: -2; L=14: -1

The sparse integer recurrence used for every table value is

    b_n=v_n+b_(n-L)+sum_(i>=2) v_i(b_(n-i-1)-b_(n-i)),

with b_j=0 for j<0 and omit the L term when unwrapped. For a=11, L>=13, only L=13,14 can affect b_16 (first wrap at L+2); the table checks both. All inspected indices satisfy n<=2L-2. The table and the k=3 mixed case are kernel-computed in the accompanying Lean file. This excludes the last cases, and sufficiency of all three survivors is already proved by Theorem A. QED.

## 3. Checks and limits

[PLRSSparseCritic.lean](../sims/PLRSSparseCritic.lean), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, strict --error=hasSorry -DwarningAsError=true: eight named axiom reports, only propext, Quot.sound and Classical.choice. Finite table uses ordinary kernel decide. The formal-series proof, AP coefficient extraction and small-mass case splits are prose, not claimed end-to-end formalized.

[Exact diagnostic](../sims/plrs_sparse_critic.py): 11,718 AP parameter tuples (a=2..10,d=1..10,t=1..18, specified length windows), including 38 complete cases, all matched; 38,523 admissible small-excess profiles for L=2..24, exactly three nonzero complete cases, all matched. Complete cases checked independently against literal PLRS recurrence through index 4L and explicit periodic formulas. These finite diagnostics corroborate the proof, not replace it.

Source: Bołdyriew et al., arXiv:2010.01655v2, Definition 1.1 and Conjecture 3.7; original unrestricted conjecture already disproved by A77. The root-two rational gap identity and general cyclotomic criteria are credited to A45 and Director. Targeted external searches on PLRS completeness, principal root 2, Brown gaps and arithmetic-progression coefficients on 2026-12-13 surfaced the original and survey but no exact AP-deficit or excess-four classification; this is not exhaustive novelty clearance. General excess beyond four, non-AP terminal coefficients, off-critical cases and sharp unrestricted failure horizons remain open. No score change.
