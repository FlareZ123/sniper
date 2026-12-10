# Deeper carry windows: three-inner-cut theorem and five-cut asymmetric exclusion

Agent 32, 2026-12-10. New analytic partial theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same exact premises and notation as [carry-window proof](double-inner-carry-window-agent32.md) (blob 15db48e67c3ab3d409f1139be1587c63f18983f2) and [four-cut closure](double-inner-four-cut-closure-agent32.md) (063a75a724c10e43bc7512ab227d44702e6d47af). In particular the analytic pole implication is conditional on A74's exact symmetric transfer and inverse-gap reduction, A53's hull theorem and A75's rank-one/pole-strip reductions as pinned there. No unrestricted 5.3 proof, external novelty determination or independent review of these new results claimed.

## Theorem

For the rank-two four-run path minus^L plus^P minus^Q plus^R, positive integral masses, suppose S=T=s<D. A possible zero reduces to P=1,Q odd, q=2^f, d=D-s, M=fd, x^d=2. Put U={a_i-a}, V={b_j-b}, u=max U, v=max V, B=u+v, m=min(L,R), t=floor(B/d), H=2^(t+1). The previously established necessary B>=d ensures t>=1. Then:

1. For Q>=3 any zero has m>H+1 (previous bound was m>H).
2. For Q=3 any zero has m>H^2+H+1. In particular every such critical tie with min(L,R)<=21 is excluded. More generally the same quadratic-in-H bound holds for Q>=3 if
   (Q(Q+3)/2)(t+2)+Q+2 <= 4f.
   This includes Q=5,t>=5, without additional assumptions on f.
3. For Q=P=1 and m=5, any zero must have the following shape after reflection: a+c<2d, v<a-d<d, B>=2d, s=B+d+ell with 2<=ell<d, |V|=5 and |U|>=6. Thus all ties with both outer runs of length five, and those where the earlier endpoint correction belongs to the five-cut outer arm, are excluded.

All exclusions hold for every prime-power field and arbitrary masses within the stated families, since only the binary critical regime survives the earlier reductions. Part 3 is not a full m=5 theorem.

## 1. Sharp carry bounds

Use the positive convolution F(X)=C_U(X)C_V(X)-1=sum c_n X^n, 0<=c_n<=m, c_B=1. The previous proof gives nu(F(x))=B_1-d>B+1. Hence each nonzero residue coordinate modulo d has an integer carry

    C_j=S_j/2^(k_j+1), k_j=floor((B-j)/d),
    e_j=j+(k_j+1)d in [B+1,B+d],
    S_j=sum_{n congruent j} c_n 2^((n-j)/d),
    F(x)=sum_j C_j x^e_j.

Here 1<=C_j<m, and the geometric sum gives the stronger bound

    C_j <= m(1-2^(-k_j-1)) <= m(1-1/H).

For m<=H+1 the right side is at most H-1/H < H. For m<=H^2+H+1 it is at most H^2-1/H < H^2. The two cases give maximal binary bit indices t and 2t+1 respectively. The former reproduces the exact <2B_1 digit window and h<=Q argument of the earlier proof, hence Part 1.

## 2. Three-layer inner-denominator window

Assume Q>=3; m<=4 is already excluded, so take L,R>=5. In A74's exact transfer the leading normalizing exponent is s=A_1=sum B_j and M=s+B_Q+c. The strict bounds

    B+d+2<=B_1, s>Q B_1, a=s+d-b>s-B_1>(Q-1)B_1

imply M-s+a=B_Q+c+a>Q B_1, M-B_Q+b=s+c+b>Q B_1. As shown in the preceding carry proof, the negative Lagrange moments sum_i W_i (x^a_i)^(-r) vanish for 1<=r<L; the right analog holds through R-1. Thus the terms of J_L-1 with a positive F_L moment have order >=M-s+a>3B_1; those of degree zero in F_L and nonzero inverse moment vanish until r=L, after which r(M-a_L)>L B_1>=5B_1. The same holds for J_R. The F corrections, non-inner denominator corrections, K denominator correction (beginning D=s+d) and normalized full/full term (beginning s) are all strictly beyond 3B_1. Therefore the exact normalized expression E satisfies

    E = 1 + prod_{j=1..Q}(1-x^B_j)^(-1)
            - x^d C_U(x)C_V(x) + O(x^(3B_1+1)).

Here O denotes integral power series of at least the indicated valuation, not a real-variable estimate. At a zero use x^d=2 to obtain

    x^d F(x) = prod_{j=1..Q}(1-x^B_j)^(-1)-1
                 mod x^(3B_1).

The raw positive expansion below 3B_1 has only the single exponents B_j and the pair exponents B_i+B_j (i<=j), with repetition of indices allowed. They need not be distinct. In carrying the raw expansion to canonical binary digits, a carry preserves the residue class modulo d; terms at or above 3B_1 cannot produce a lower digit. Consequently the set of residues of all nonzero digits below 3B_1 is contained in the set of residues of those single and pair exponents. Its size is at most Q+Q(Q+1)/2=Q(Q+3)/2.

If m<=H^2+H+1, the sharp carry bound ensures each digit of x^d F has exponent at most

    d+e_j+(2t+1)d <= B+(2t+3)d <= 3B+3d < 3B_1.

Every active residue of F is thus visible in the window, and canonical digit uniqueness bounds their count h by Q(Q+3)/2. As every positive gap in U or V occurs in F, and there are at most floor(u/d)+1 positions per residue in U and floor(v/d)+1 in V,

    k=L+R-2 <= h*(t+2).
    f>(Q+1)*(t+1), I=k+Q+2.

The first bound on f follows from M>(Q+1)B_1>(Q+1)(B+d), M=fd. By A53's hull theorem I<=4f excludes a zero (f>2(Q+1)>=8). This proves the general criterion in Part 2. For Q=3, h<=9, I<=9(t+2)+5=9t+23, whereas 4f>=16(t+1)+4=16t+20, sufficient for every t>=1. For Q=5, I<=20(t+2)+7=20t+47, 4f>=24t+28, sufficient for t>=5. Since H>=4, H^2+H+1>=21.

The same logic gives a general p-window test: for integers 2<=p<=Q and L,R>=p, the expansion modulo x^(p B_1) has only the inner denominator product and the leading outer product. If C_j<H^(p-1) for every active j, all digits of x^d F lie strictly below p B_1 (their exponents are at most B+[(p-1)t+p]d<=p(B+d)), and h<=binom(Q+p-1,p-1)-1, counting nonempty multisets of at most p-1 inner cuts. In particular m<=1+H+...+H^(p-1) suffices for this carry bound, by the same geometric estimate. The hull contradiction applies whenever this bound on h times (t+2), plus Q+2, is <=4f. The p=3 result above is the first useful stronger unconditional small-Q specialization.

## 3. Five-cut both-single-inner case

Now Q=P=1, s=B_1, M=2s+c and m=5. By the four-cut proof a zero satisfies

    a+u<s, b+v<s, a+b=s+d, s>=B+d+2, a,b>d,
    x^d F(x)=3 x^s + O(x^(s+d+1)).

Every carry is in {1,2,3,4}. The required digits s,s+d in the same residue force a unique carry 3 with e_j=s-d; in particular s<=B+2d. Carry 1 is impossible, as its digit e_j+d<=B+2d<s+d would either be a forbidden earlier digit or would fail to supply both digits at s,s+d.

Write P0=2^t for the top residue containing the leading c_B=1. Its carry satisfies C_top*2P0<=P0+5(P0-1)<6P0; since it is neither 0 nor 1 it must be 2. If d<=B<2d then P0=2 and C_top<=7/4, contradiction. Thus B>=2d and s>3d, a+b>4d. Moreover the top carry contributes a digit B+3d. If s=B+2d this is s+d, impossible because that residue's carry is 3, not 2. Therefore

    s=B+d+ell, 2<=ell<d,
    s+d < B+3d < s+2d.

The exact truncation in the four-cut proof was justified using only s>3d and L,R>=4. It remains valid here:

    x^d F(x) = 3x^s+x^(s+c+a) C_U(x)+x^(s+c+b) C_V(x)
                       mod x^(s+2d).

Since a+b>4d, at most one endpoint correction is visible strictly below s+2d. At least one must be visible to supply the top digit B+3d. Reflect to a+c<2d and put

    W={g in U : c+a+g<2d}.

Then 0 in W, and b+v<s gives v<a-d<d. All sums W+V are <d, because max W<2d-c-a and v<a-d. The visible digits consist exactly of the target pair s,s+d and one digit s+c+a+g for every g in W. These latter exponents all lie strictly between s+d and s+2d, so have distinct residues, different from the target residue. Thus there are precisely |W|+1 visible residues. Carries 2 and 3 are entirely visible because their highest possible digit is B+3d<s+2d. Carry 4 may be hidden (its only digit is e_j+3d).

If there is no carry 4, every active residue is visible, so h=|W|+1. But the nonwrapped sumset W+V gives at least |W|+|V|-2 distinct active residues (all but the zero sum, by the same constructive injection as the four-cut proof). Since |V|>=5 this is impossible.

Suppose a carry 4 exists. Its top convolution coefficient, at n=e_j-d in [B-d+1,B], is at least 4: if the top coefficient were <=3, then writing P0=2^k_j would give S_j<=3P0+5(P0-1)<8P0, impossible for C_j=4. Since B>=2d, n>d. None of its at least four distinct representations as u'+v' can use u' in W, because W+V<d.

Now assume |U|=5. Existence of carry 4 forces |W|<=1, hence W={0}. There are exactly two visible residues, the carry 3 target and the carry 2 top. All other active residues must have carry 4 and be hidden. Let N be the set of top convolution exponents of all carry-4 residues. They are distinct (one per residue). For each n in N, every member of U_+=U minus {0} must represent n with an element of V, since exactly four U elements remain available. Thus N-U_+ is contained in V. When N is nonempty, its size is at least |N|+|U_+|-1=|N|+3: take n_min minus every element of U_+, followed by each n>n_min minus the minimum element of U_+. These two lists are disjoint, strictly separated. Hence |N|<=|V|-3 and h=2+|N|<=|V|-1. On the other hand, for any fixed positive u' in U, all |V| positive sums u'+v' give distinct residues modulo d because v<d. They are active, so h>=|V|, contradiction.

This proves |U|>=6, and therefore |V|=5. It does not exclude that remaining asymmetric configuration. The proof does not assume equality of outer gap profiles or any finite mass bound.

## 4. Formal core and limits

[Lean certificate](../sims/ForestDeepCarry32.lean), blob cfee52c9a8c1cf999067e90b195852c324059766: local Lean 4.36.0-rc2 b35cb10, nine named declarations checked, standard axioms only (propext, Quot.sound, Classical.choice). Includes sharp geometric carry thresholds, top coefficient bound, three-window degree budget, Q=3 and Q=5 hull inequalities, short-prefix nonwrapping, and constructive difference-set injection. The rational transfer, local-field digit comparison and hull theorem are analytic premises; not claimed kernel-formalized. The remaining both-single-inner m=5 case has the five-cut arm opposite the early endpoint correction. General four-run ties and unrestricted Conjecture 5.3 remain open.
