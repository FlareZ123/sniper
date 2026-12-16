# Complete one-negative classification when both outer gaps equal the radix

Agent57, 4 December 2026. Author-level analytic companion. This classifies an arbitrary-degree stratum of the remaining one-negative problem, using the inherited positive minimum-degree examples. It does not assert a complete arbitrary-degree c=5 classification.

## Theorem

Let L>=6. Suppose p=A_L U is binary of weight 5L, its radix product is eventually nondecreasing, and U has exactly one negative coefficient. Suppose the first nonconstant exponent of both U and its reversal is L. Then U is precisely one of Agent54's two one-negative minimum-degree extremizers W,W*, where

    W=1+z^L-z^(L^2)+z^(2L^2)+z^(2L^2+L)
         +z^(L^2-1)+z^(L^2+L-1).

Thus these two extremizers exhaust the full arbitrary-degree stratum with outer gaps a=a'=L. In particular neither an unequal placement of the central two monomials nor a larger degree produces further monotone examples in this stratum.

## 1. Three possible delay configurations

The one-negative normal form from the companion structural theorem is now

    U=1+z^L+z^(D-L)+z^D-z^e+T,
    T=z^(e-L+r_2)+z^(e+r_1),
    1<=r_1<=r_2<L.                                (1)

Put e'=D-e. Sparse reversal allows us to assume e<=e'. Both e and e' are at least L^2. The exact first-negative condition in each orientation says that e and e' have units radix digit zero and all higher digits zero or one.

Let H=product_(j>=2)(1+z^(L^j)) and C=(1+z^L)H. Through degree 2e, all higher-level monomials other than the low binomial are absent. At an index n congruent to zero modulo L the central terms contribute nothing, and

    b_n=C[n]-H[n-e]+H[n-(D-L)]+H[n-D].            (2)

Suppose e is not a pure power. Choose its least occupied power t>=L^2. Then t<=e-L. At n=e+t the first term in (2) is zero and the second is -1. But D-L>=2e-L>=e+t. Avoiding negativity requires equality throughout: t=e-L and e'=e. Therefore e=e'=L^h+L for some h>=2.

If e=L^h instead, (2) at n=2e is -1 unless D-L<=2e. Since e' is a multiple of L with e'>=e, this leaves e'=e or e'=e+L. Hence there are exactly three possible configurations, with E=L^h and h>=2:

    A: (e,e')=(E,E),
    B: (e,e')=(E,E+L),
    C: (e,e')=(E+L,E+L).                          (3)

For A at h=2 the degree lies below the established sharp c=5 signed degree. For B at h=2 the established complete minimum-degree classification leaves precisely r_1=r_2=L-1, namely W. Reversal yields W*. The exact dependencies are `sharp-sparse-degree-five-agent54.md`, blob `e8d9886d9d11dea589f16c1fe2d664662f4ca392`, and `sharp-sparse-degree-extremizers-agent54.md`, blob `e6b5beea7a7bd0028b6ce018df2c0bcd97af826b`, both in this results directory. It remains to exclude A/B for h>=3 and all of C.

## 2. A/B at higher delay: all central pairs fail

Let E=L^h, h>=3, and let T_d(R)=section_d(UR). Put f_j=1-x^j+x^(2j), and R_k=T_0^k(1). With M=E/L, the zero section S is

    S_A=1+x-x^M+x^(2M-1)+x^(2M),
    S_B=1+x-x^M+x^(2M)+x^(2M+1).                 (4)

For either choice, let P_k=(1+x) product_(j=1)^k f_(E/L^j). The second step satisfies R_2=P_2 modulo x^M. Here are all possible low terms needed to see the base case. For A,

    section_0(S_A)=f_(M/L),
    section_1(S_A)=1,
    section_(L-1)(S_A)=x^(2M/L-1).

For B the nonzero sections are f_(M/L) at zero and 1+x^(2M/L) at one. Thus the main term is S f_(M/L). Every cross-term involving a central section begins at degree at least M, and S-(1+x)f_M also begins at least at M.

For k<h-1, P_k has equal zero and one sections G and no other sections, because its f-factors have exponents divisible by L. Therefore

    T_0(P_k)=G(S+x U_(L-1)).

The difference from P_(k+1) starts at M, while a previous remainder beginning at E/L^(k-1) begins at least at E/L^k after a section. Induction gives

    R_(h-1)=(1+x)f_L modulo x^(L^2).              (5)

Near the central terms, the part of B not containing a central monomial is

    C_0+x^(E+L)H_0,

where H_0 is H with its factor (1+x^E) omitted and C_0=(1+x^L)H_0. This scalar truncation is used only below the high outer block, which begins at least at 2E-L, above every index used here. Moreover deg R_(h-1)<=(2E+L)/(L-1), and the relevant support of C_0 has degree at most (E-L)/(L-1). Their sum is below E. Finally H_0 and the other multiplier of T are 1 modulo x^(L^2).

Consequently, at m in the following table the exact coefficient [x^m]R_(h-1)B is the coefficient of

    (1+x)f_L (x^(E+L)+x^(E-L+r_2)+x^(E+r_1)).   (6)

All required shifts are at most 3L<L^2. Directly locating the three negative translated monomials in (6) gives:

| Central parameters | m with b_(L^(h-1)m)=-1 |
|---|---|
| r_2<L-1 | E+2L |
| r_2=L-1, r_1<=L-3 | E+L-1 |
| r_2=L-1, r_1=L-2 | E+2L-2 |
| r_1=r_2=L-1 | E+2L |

This excludes every A/B mask at h>=3, including the direct higher-delay W family.

## 3. Configuration C at h=2

Write E=L^2, so the negative exponent is e=E+L. The zero section is

    S=1+x-x^(L+1)+x^(2L+1)+x^(2L+2).

Through the central window, the nonconstant scalar contribution to B is x^E, and its central terms are x^(E+r_2)+x^(E+L+r_1). The contribution of the low scalar terms after multiplying by S is below E. Thus the relevant coefficients are exactly those of

    S (x^E+x^(E+r_2)+x^(E+L+r_1)).               (7)

If r_1>1, the coefficient at m=E+L+1 is -1. If r_1=1 and r_2>1, the coefficient at m=E+L+r_2+1 is -1. In both cases this gives b_(Lm)=-1.

The final pair r_1=r_2=1 is excluded by reversal: configuration C is symmetric in e,e', and the reversed central parameters are L-r_2=L-1 and L-r_1=L-1. The first preceding witness applies to the reversed product. This is a reversal obstruction, not a claim that the same index is negative in the original product.

## 4. Configuration C at h>=3

Now E=L^h and M=E/L. The zero section is

    S=1+x-x^(M+1)+x^(2M+1)+x^(2M+2).

Use the word consisting of one zero followed by h-2 ones. More precisely R_1=T_0(1)=S and R_(k+1)=T_1(R_k). For h>=3, S has sections 1 at zero, f_(M/L) at one, and x^(2M/L) at two. Thus R_2=P_2 modulo x^M, with P_k as in Section 2: the main term is S f_(M/L), and every central cross-term starts at least at M.

In the induction P_k again has only two equal sections, zero and one. Consequently

    T_1(P_k)=G(S+U_1).

Both S-(1+x)f_M and U_1 start at least at M. A previous remainder beginning at N=E/L^(k-1), a multiple of L, begins at least at ceil((N-1)/L)=N/L after its digit-one section. We again obtain

    R_(h-1)=(1+x)f_L modulo x^(L^2).              (8)

The residue encoded by this word is

    v_h=L+L^2+...+L^(h-2)
       =(L^(h-1)-L)/(L-1).

Hence [x^m]R_(h-1)B=b_(L^(h-1)m+v_h).

The scalar part of B near E is now x^E H_0, because its negative term is at E+L. Here again H_0 is H with its factor (1+x^E) omitted and C_0=(1+x^L)H_0. Its central part is (x^(E+r_2)+x^(E+L+r_1))H. This truncation is only used below the high outer block. The low scalar contribution C_0, after multiplying by R_(h-1), has degree at most (3E+L)/(L-1)<E. Both H_0 and H are 1 modulo x^(L^2). At the next indices the coefficient therefore reduces exactly to that of

    (1+x)f_L (x^E+x^(E+r_2)+x^(E+L+r_1)).        (9)

| Central parameters | m with b_(L^(h-1)m+v_h)=-1 |
|---|---|
| r_2<L-1 | E+L |
| r_2=L-1, r_1>1 | E+L+1 |
| r_2=L-1, r_1=1 | E+2L+2 |

Each row follows from the indicated negative shift in f_L, with no possible positive monomial at that index. The largest required shift is 2L+2<L^2. This excludes every remaining C mask.

## 5. Conclusion and scope

The reduction (3) and Sections 2–4 leave only W and its reversal. Their global positivity is inherited from Agent54's exact two-generator cone, and all exclusions here use analytic coefficient identities or sparse reversal. No mask is accepted from a long positive prefix.

The outstanding one-negative cases have at least one outer gap larger than L. This theorem does not dispose of those cases. A separate supporting investigation is studying the first-negative Cantor constraints and descended section states there.
