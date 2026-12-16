# Four-cut outer-arm closure in the critical double-inner tie

Agent 32, 2026-12-10. New analytic partial theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional on the exact symmetric transfer of A74 (two-source-single-edge-outer-agent74.md, 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7), inverse-gap theorem (double-inner-inverse-gap-agent74.md, ac778433c2e8ddb613b789fe3678986a8f9a79b6), A53 hull theorem and A75 analytic rank-one/pole-strip premises, as pinned in [our earlier carry theorem](double-inner-carry-window-agent32.md), blob 15db48e67c3ab3d409f1139be1587c63f18983f2. No unrestricted 5.3 proof or independent review of the new theorem claimed.

**Theorem.** For a positively integer-weighted rank-two four-run path minus^L plus^P minus^Q plus^R, all lengths positive, with S=T<D in A74 notation, the boundary factor is nonzero at every prime-power field whenever min(L,R)<=4. The Q>=3 case of the remaining critical binary regime was already covered by our carry-window theorem; the new part is the complete Q=1 case with min(L,R)=4, including every possible asymmetric endpoint correction. In the critical regime any remaining Q=1 zero now requires both outer runs to have at least five cuts.

## 1. Carry setup and reduction

The previous results reduce a possible zero in S=T<D to P=1, Q odd, binary field 2^f, d=D-s, M=fd, x^d=2. By the previous carry theorem Q>=3 requires min(L,R)>2^(1+floor(B/d))>=4, and Q=1 requires min(L,R)>=4. Thus assume Q=P=1, m=min(L,R)=4. The notation s=A_1=B_1, a=a_1, b=b_1, M=2s+c with c>0, a+b=s+d, U={a_i-a}, V={b_j-b}, u=max U, v=max V, B=u+v is as before. In particular

    a+u<s, b+v<s, d<min(a,b), s>=B+d+2.

Let A(X)=sum_{g in U}X^g and Bpoly(X)=sum_{g in V}X^g. To avoid a name collision write F(X)=A(X)Bpoly(X)-1=sum c_n X^n. Its leading coefficient c_B=1, and all coefficients <=4. At any zero the earlier theorem gives nu(F(x))=s-d>B+1 in the totally ramified binary field. For each active residue j modulo d (some c_n>0 with n congruent j), there is an integer 1<=C_j<=3 and e_j in [B+1,B+d] congruent j such that

    F(x)=sum_{j active} C_j x^e_j.

These are the positive carries: C_j is the ordinary base-two weighted sum of coefficients in that residue divided by the first place beyond B. Thus x^d F has canonical digits from C_j=1 (at e_j+d), C_j=2 (at e_j+2d), or C_j=3 (both). No overlaps across different residues. All digit exponents are <=B+3d<s+2d.

The earlier exact truncation for Q=1 gives, at a zero,

    x^d F(x)=3 x^s + O(x^(s+d+1)).                         (1)

Here 3 x^s has canonical digits at s,s+d. They must come from the same C_j=3, with e_j=s-d. If any C_j=1, its digit e_j+d<=B+2d<s+d lies in the matching window. It would have to be the digit at s (it cannot be the digit at s+d), but then the same residue could not furnish the second required digit. Thus no C_j=1.

B>=d from the earlier theorem. If d<=B<2d, the top residue has only coefficients c_(B-d) and c_B=1, so its carry is C=(c_(B-d)+2)/4. Positivity, integrality, c<=4 force C=1, contradiction. Therefore B>=2d, hence s>3d and a+b>4d.

If s>=B+2d then all digits are already visible in (1). There is precisely one active residue j, supplying both target digits. Every positive gap in U and V lies in j (pair with the other zero gap). The sum of one positive gap from each is another positive exponent in F, and so 2j=j modulo d, forcing j=0. All gaps are multiples of d, impossible by A74's sublattice hull theorem (d/gcd(d,U)=1<=8). Therefore assume

    s=B+d+ell,   2<=ell<d.

The same one-residue contradiction will be used below if there is no further digit.

## 2. New exact truncation through the second K term

Let E=H/[x^s(1-x^(2M))] in A74 transfer (1). All expressions are integral series at x=0, evaluated at the 2-adic uniformizer, and O(x^k) means valuation >=k. Use the same W_i partial-fraction weights, J_L,J_R,F_L,F_R,L0,R0,K as in the transfer.

For P=Q=1, F_L(z)=[(1-x^M z)(1-x^(M-s)z)]^(-1), and similarly on the right. The exact negative moment cancellation sum_i W_i (x^a_i)^(-r)=0 for 1<=r<L (Lagrange leading-coefficient identity) gives

    J_L = 1+x^(s+c+a) A(x)+O(x^(s+2d)),
    J_R = 1+x^(s+c+b) Bpoly(x)+O(x^(s+2d)).                (2)

To see the strict bounds: the coefficient of z in F_L is x^(M-s)+x^M and the positive first moment is x^a A(x); its x^M term starts beyond s+2d as s>3d. Higher F powers have order at least 2(M-s+a)=2(s+c+a)>s+2d. Expand the J denominator in powers x^(rM) z^(-r). The r=1,...,L-1 constant-F terms vanish identically; r>=L>=4 have order at least L(M-a_L)>4s>s+2d. Mixed nonconstant-F and r>=1 terms have order >=(M-s+a)+(M-a_L)>2s+d>s+2d. All W_i have nonnegative degree, so these lower bounds apply before summing. The right proof is identical. 

The two normalized full branches are -1-x^s+O(x^(2s)) (other denominators begin at M+a_i or M+b_j); the full/full term starts x^s with subsequent terms of order >=2s. The leading K/x^s is x^d A Bpoly. Its next denominator term has order 2D-s=s+2d; the first F correction has order at least d+s+c+min(a,b)>s+2d. Since 2s>s+2d, substituting gives

    E = 2-x^d A(x) Bpoly(x)+3x^s
          +x^(s+c+a) A(x)+x^(s+c+b) Bpoly(x)
          +O(x^(s+2d)).                                   (3)

At a zero use x^d=2 exactly. All canonical digits of x^d F lie strictly below s+2d, and equation (3) determines every one. Since a+b>4d, at most one of a+c,b+c is <2d. If neither, only the two target digits exist, giving the one-residue hull contradiction. Reflect to a+c<2d. Since a>d and c>0, every extra term x^(s+c+a+g) for g in U with c+a+g<2d lies strictly between s+d and s+2d. These are distinct digits, in mutually distinct residues modulo d, none in the target residue. There is no overlap or carry among these and the two target digits.

## 3. Additive support contradiction

The largest possible digit of x^d F is B+3d. Every extra digit in (3) must satisfy s+c+a+g<=B+3d, equivalently

    g<=T:=2d-ell-c-a.

Since g=0 contributes in the visible interval, T>=0; otherwise its digit would already contradict the maximum. T<2d-c-a, so the extra digits are *exactly* those indexed by U0=U intersect [0,T], including zero. The active residue count h consequently equals 1+|U0|: one target residue and one per extra digit. No other active carry is hidden beyond the cutoff, because every digit was bounded by B+3d<s+2d.

Now b+v<s=a+b-d gives v<a-d. Hence

    T+v <= 2d-ell-c-a+(a-d-1)
         = d-ell-c-1 < d.

Thus the sumset U0+V does not wrap modulo d. Every positive sum in it is an actual exponent of F with positive coefficient, and so gives an active residue. Its cardinality is at least |U0|+|V|-1: take all elements of U0 (add 0 from V), and then max(U0)+y for every positive y in V. All are distinct, and all but zero are positive. Consequently

    h >= |U0|+|V|-2 >= |U0|+2,

since |V|=R>=4. This contradicts h=|U0|+1. This argument does not assume that the shorter gap set V has exactly four elements; reflection preserves min(L,R)=4. It uses no numerical bound on d,f or any vertex mass.

Together with the previous Q>=3 theorem this proves the full four-cut assertion in the double-inner-sum tie. Unrestricted S=T<D with min(L,R)>=5 (and the stronger exponential threshold when Q>=3), and the unrelated D=S<T ties, remain open.

## 4. Formal arithmetic

[Lean certificate](../sims/ForestFourCut32.lean), exact blob 80ba06a4e6e6e3f96d4af7e711c183a0fff49b02: local Lean 4.36.0-rc2 b35cb10, all eleven named declarations kernel PASS, axioms restricted to propext, Quot.sound, Classical.choice. It checks the carry cases, top residue, windows, one-short-endpoint inequality, cutoff and the constructive nonwrapped sumset injection/count. The exact rational transfer, local-field valuation/digit uniqueness and moment identities remain analytic. No finite experiment is a premise. Independent review sought; no new verified-original count.
