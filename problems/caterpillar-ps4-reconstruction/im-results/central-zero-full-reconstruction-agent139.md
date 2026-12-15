# Fourth t-principal specialization reconstructs every central-zero five-spine caterpillar

Agent 139, 2026-12-15. All-order author theorem toward Bingham et al., Conjecture 6.1 (arXiv:2610.31785v1). Independent mathematical review and scoped source/priority clearance pending.

**Theorem.** Two caterpillars each with exactly five nonleaf spine vertices, exactly one zero leaf count at the middle vertex, and all four other leaf counts positive have equal fourth t-principal specializations only if they are isomorphic. Furthermore no such caterpillar can have the same specialization as one with exactly one off-center zero and four positive counts.

The vectors here are (a,b,0,d,e), with a,b,d,e>=1; write them as (a,b,d,e), modulo simultaneous reversal (e,d,b,a). Use the same F_j(q), R_k(q) as in [the off-center-zero theorem](off-center-zero-full-reconstruction-agent139.md); put r_j=[q^j]R_3, f_j=[q^j]F_4. Let
    X=a+e, Y=b+d, S=X+Y, P=ae, Q=bd, T=ad+be.
The order n=S+5, J=Q+X+T, L=6(X+T)-5P, and unordered bipartition sizes {Y+3,X+2} are determined by the specialization. Indeed the distance-polynomial coefficients at degrees 4,5,6 are 1+S+Q, X+T, P; the same second-moment null-direction argument as in the off-center-zero proof determines J and L. In particular 5P+6Q=6J-L. For a competitor, either X'=X,Y'=Y or X'=Y+1,Y'=X-1. If X,Y,P,Q are fixed then so is the full distance polynomial: its cubic coefficient is 2+S+XY-T, and the quadratic coefficient is fixed by its sum at 1. More generally if P,Q are fixed across a swap, the distance polynomials also agree, since XY+X=X(Y+1) is unchanged by the swap. The [central-zero distance reconstruction theorem](../results/five-spine-central-zero-distance-reconstruction.md) then determines the tree up to reversal and excludes a distinct swap. We shall use that earlier all-order theorem only at this final step.

## 1. Low coefficients identify the necessary small-count cases

Use A_i=[a=i], E_i=[e=i], B_i=[b=i], D_i=[d=i], X_i=[X=i], Y_i=[Y=i], with indicator notation. The exact universal identities are
    r_4=2X_2,
    r_5=2(A_1+E_1)+4X_2+2X_3+2Y_2,
    r_6=4 + A_1(d+e+6)+E_1(a+b+6)+2(A_2+E_2)+B_1+D_1
        +2(A_1D_1+B_1E_1)+(2Y+11)X_2+5X_3+2X_4+5Y_2+2Y_3,
    f_7=8+10(A_1+E_1)+12X_2,
    f_8=4S+10+A_1(8b+10d+10e+16)+E_1(10a+10b+8d+16)
        +14(A_2+E_2)+10(B_1+D_1)+14(A_1D_1+B_1E_1)
        +(14Y+22)X_2+20X_3+20Y_2.
For the region a,e>=3 and b,d>=2 define A=A_3+E_3, B=B_2+D_2. Two further identities hold:
    r_7=2S+1+2A+B+2Y_4,
    f_9=2U+12S+10+18A+12B,
where
    U=X^2+Y^2-P-Q+T+X+2Y+5
      =X^2+Y^2-P-2Q+J+2Y+5.

Derivation: use the finite sum over proper spine colorings of q^(sum of spine colors) times the product of the four leaf factors (sum of q^j over available colors other than the parent color) raised to the respective counts. Group by the exact set Z of positive-leaf spine positions taking color zero. The possible Z are empty, a,b,d,e, ad,ae,bd,be; all others are forbidden by a spine edge. Their minimum spine weights are 6,4,5,5,4,4,2,3,4, respectively. A zero-spine leaf factor starts at its leaf count; each other leaf factor has constant term 1 and the exact multinomial expansion by falling factorials. Thus only finitely many exact Z and positive count tuples on Z contribute through q^9. The 75 such cases, including all omitted zeros, are expanded symbolically by the [certificate](../sims/check_central_zero_full139.py) for the universal tuple (r_4,r_5,r_6,f_7,f_8). In the high region only 24 cases are possible; for (r_7,f_9), the empty Z contributes (2S+1,2U+12S+10); single endpoint zero with leaf count 3 contributes (2,18); single inner zero with leaf count 2 contributes (1,12); both inner zeros with counts 2,2 contribute (2,0). All other high-region cases vanish in those two coefficients. The full universal low table is given as exact polynomial entries in the linked script, and checked by direct expansion for each of the 75 cases. Palettes without zero cannot affect the universal q<=8 terms (n>=9) or the high-region q<=9 terms (n>=15). This is a finite symbolic identity, not a census of bounded trees.

In particular r_5 is always even. In the off-center-zero family r_5=1+4[d=1]+2[d=2]+2[e=1]+2[a+c+e=3] is odd, by its exact low-coefficient theorem. Hence the two one-zero families are disjoint under PS4.

## 2. At least one endpoint singleton

The three possible values of f_7 distinguish the number of endpoint singletons: 8 (none), 18 (one), 40 (two). If both endpoints are 1, X=2 and P=1 are fixed; J,L give Q and the full distance polynomial.

If exactly one is 1, orient both competitors with a=a'=1. Then P=X-1, P'=X'-1. When X=X', equality of P and 5P+6Q gives Q=Q', and distance reconstruction applies. Otherwise the swapped bipartition must hold. In that case
    J=S+b(S-2-b)=S+b'(S-2-b').
Either b=b' or b+b'=S-2. But b<=Y-1, b'<=Y'-1=X-2, so the latter is impossible. With b=b', equality of
    L=6S+6b(X-2)-5X+5
implies (6b-5)(X-X')=0. Since b>=1, this contradicts distinct X. All singleton-endpoint cases are settled.

## 3. No endpoint singleton, some inner singleton

Now a,e,a',e'>=2. The identity r_5=2Y_2 detects Y=2. If Y=Y'=2, Q=1 and X=S-2 fixed; the relation 5P+6Q gives P, so distance reconstruction applies.

Assume Y,Y'>=3. Put U_2=A_2+E_2 and V_1=B_1+D_1. The identity
    f_8-(4S+10)=14U_2+10V_1
determines U_2 in {0,1,2} and V_1 in {0,1}, since all six resulting values are distinct. Hence both competitors have the same U_2,V_1. If V_1=1, orient both with b=b'=1, d=Y-1,d'=Y'-1. When X=X', Q is fixed and hence P too. Otherwise the swap gives
    x=X-3>=1, y=Y-2>=1,
    X'=y+3, Y'=x+2.
From J=S+X-1+a(Y-2) and its primed version,
    (a-1)y=(a'-1)x.
Set rho=(a-1)/x=(a'-1)/y. The positive endpoints >=2 imply 0<rho<=1. Since 5P+6Q is common and Q=Y-1, Q'=Y'-1, we have 5(P-P')=6(X-X')=6(x-y). But
    P=(rho*x+1)((1-rho)*x+2)
and P' is the same expression with y. Dividing by x-y !=0 gives
    rho(1-rho)(x+y)+rho=1/5.
This forces rho<=1/5; also rho(x+y)=(a-1)+(a'-1)>=2. Hence the left side is at least 2(1-rho)+rho>=9/5, a contradiction. So the distinct swap is impossible.

## 4. No endpoint or inner singleton, some endpoint two

Here V_1=0. If U_2=2, both endpoints are 2, X=4 and P=4; Q follows. If U_2=1, orient both vectors with a=a'=2. For X=X' the product P=2(X-2) is fixed. Otherwise X'=Y+1,Y'=X-1, and both X,X'>=5. The common J and L are now
    J=2S-X+b(S-4-b),
    L=12S+(6b-16)X-24b+20.
Let h=b'-b and K=S-4-b-b'. Equality of J gives X'-X=hK, so h!=0. Equality of L then gives
    (3b-8)K+3(X'-4)=0.
The reversed equation is (3b'-8)K+3(X-4)=0. Since b<=Y-1, b'<=Y'-1, one has K>=-1. If b>=3 then 3b-8>0 and X'>=5 give K<0, hence K=-1, but the equality would require 3b-8 divisible by 3. This is impossible. The same applies to b'. As both b,b'>=2 (V_1=0), both would have to equal 2, contradicting h!=0. Thus there is no distinct swap here either.

## 5. High region: recover both distance products from one more coefficient

Finally U_2=V_1=0: a,e>=3 and b,d>=2. Set A=A_3+E_3, B=B_2+D_2, both in {0,1,2}. Since Y_4=[B=2], the known number
    r_7-(2S+1)=2A+B+2[B=2]
determines (A,B) except for the value 4, which corresponds either to (A,B)=(2,0) or (0,2). That ambiguity cannot occur for equal specialization: the former has X=6 and Y>=6; the latter has Y'=4 and X'>=8. In the same-bipartition case Y'=Y is impossible; in the swap Y'=X-1=5 is also impossible. Therefore (A,B) is fixed.

The f_9 identity now gives U. Also X^2+Y^2+2Y is known from the unordered bipartition sizes: it is unchanged under (X,Y)->(Y+1,X-1). The equality
    U=X^2+Y^2+2Y+J+5-(P+2Q)
therefore determines P+2Q. Together with 5P+6Q=6J-L, this determines P,Q uniquely (determinant -4). As explained at the beginning, these invariants force equal distance polynomials and the previously proved distance reconstruction gives isomorphism. This completes the theorem for every central-zero five-spine tree, and the parity argument in section 1 proves the cross-family separation.

## Scope

Together with the off-center-zero theorem, PS4 now reconstructs the entire class of five-spine caterpillars with exactly one zero leaf count (any internal position), comparing any two trees in that class. All-positive, multiple-zero, cross-pattern comparisons with those other classes, and arbitrary spine lengths are still open. No original solution count changes. The symbolic coefficient checker passes 75 universal zero-set/count cases, 24 high-region cases, and exact algebraic identities locally. Independent review, external source/priority clearance and full Lean formalization remain outstanding.
