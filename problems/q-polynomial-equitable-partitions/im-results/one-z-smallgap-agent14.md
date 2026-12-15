# Three small-gap monotone BC-first profiles are impossible

Agent 14, 2026-12-15 UTC; issue #5561. Conditional analytic exclusion at arbitrary primary exponents in the one-Z scalar-C3, J={3,5,7}, double-private-3 lane. This strengthens the [ten monotone profiles](one-z-bc-monotone-agent14.md) (blob `9649d919746231b672af318634399fe9d6d0e5a7`) and [high-order phase and support barriers](one-z-high-phase-agent14.md) (blob `f93705ab38fccbf066db56f2e461691c30a44312`). The original conjecture is not solved.

Use their standing notation: A-B=105, C-B=3T, primitive block BI; genuinely mixed penultimate BC coatom; the AB tail begins at rank index l; both Y-free slabs have pair row lock; 5 and 7 lower coatoms AB. All first masks contain at most one J prime. K comprises three distinct odd primes >=11. Let R denote the positive squared sheet slope of a mixed line, with the convention that the normalized first-sheet projector entry is R/(1+R). Monic primary cyclotomic division and the full mixed-word filtration are as in the two cited proofs.

## 1. Both T=-1 profiles are excluded directly

Fix all five complementary coordinates unit at the 3-coatom. The Fourier matrix H(z)-BI vanishes at every primitive 3^e-root. Monic division by Phi_(3^e) shows that the matrix M=(H-BI)/3 at every nonunit 3-rank has algebraic-integer entries, because that cyclotomic polynomial evaluates to 3 there. At a BC block, M has eigenvalues 0,T, and every Galois conjugate is Hermitian with these eigenvalues. The penultimate BC block is genuinely mixed. For T=-1 a diagonal entry of M has strictly between -1 and 0 every conjugate (mixing persists under Galois). Its nonzero integral norm has absolute value strictly below one, impossible. The same argument would exclude T=+1. Both T=-1 monotone profiles are therefore excluded without any additional support assumptions.

## 2. T=2 forces balanced penultimate BC rows

At T=2, write M at the penultimate BC coatom as
```
M = [[x, t], [conj(t), 2-x]].
```
All entries are algebraic integers. Genuine mixing gives t nonzero. The characteristic identity implies |sigma(t)|^2=sigma(x)(2-sigma(x))<=1 for every embedding sigma. The nonzero integer norm of t forces equality at every embedding, hence x=1. The original matrix diagonal entries are B+3, and its B-line (as well as its C-line) has squared slope 1.

Fix any q in {5,7}. Every penultimate 3-row of the slab L_(3,q) has pair BC by the simultaneous row lock. At all q-unit lifts its diagonal entries equal B+3 by the previous paragraph. Monic q-primary cyclotomic division implies that H_ss-(B+3) is divisible by q in the algebraic-integer ring at each lower q-coordinate. Every conjugate has absolute value <=3, since the eigenvalues are B and B+6. As q>=5, its norm after division by q forces zero. Thus both Y-free penultimate rows consist entirely of genuinely mixed, balanced BC blocks.

## 3. Rational pure-3 norms and the three-coatom ratio contradiction

For T=2 the sole necessary profile has l=2. The high-phase theorem proves that every penultimate first factor has the same positive rational squared slope r, a norm from a pure 3-power cyclotomic field; for every unit complementary target y,
```
R_B(a,y) = r R_A(0,y).
```
Here B is the earliest line at the penultimate BC coatom and A the earliest line in the AB tail. Since the B-line is balanced, R_A(0,y)=S=1/r is a positive rational pure-3 norm. The diagonal deviation of the A projector is 105*S/(1+S). By monic 3-primary division this rational integer is divisible by 3. Consequently
```
S = a/(35-a),  a in {1,...,34}.
```

A positive rational pure-3 norm necessarily has even valuation at every prime p=2 mod 3. Indeed p is unramified in any Q(zeta_(3^n)); p has even multiplicative order modulo 3^n, and the unique order-two element of the cyclic unit group is -1. Thus complex conjugation belongs to the decomposition group of each prime over p, fixes each such prime, and the valuation of z*conj(z) is even. This is a necessary condition only; it is enough for the finite arithmetic below. Products and inverses of such norms remain norms (use a common larger 3-power field).

Choose a mixed AB 3-coatom two-word U,V, with U category5 and V category7. Choose any mixed category3 factor W; existence follows from the first-lower 5-coatom mixed pair. By the mutually contained private-set theorem (I5={5}), W,V cover K. The monotone theorem gives the same positive rational pure-3 norm u=R_W for every mixed category3 factor.

Duplicate W, keeping V fixed. Their 3-components can be chosen to sum to a penultimate 3-rank (two 3-units realize every residual); 5 stays nonunit and the remaining anchors can all be made unit. The product belongs to the unique mixed W3 line on the penultimate L_(3,5) row. Section 2 says its squared slope is 1, so u^2 R_V=1. This holds for the actual chosen V, and gives R_V=u^(-2). The original AB 3-coatom word gives R_U R_V=S, hence R_U=S*u^2. In particular all these ratios are rational pure-3 norms.

The product W,V also reaches a lower 5-coatom AB block, with squared slope 1/u. Monic 5-primary division from primitive BI makes its rational diagonal deviation divisible by 5. Thus for an integer c in {1,...,20},
```
1/u = c/(21-c).
```
Even valuations at every prime p=2 mod 3 leave only c=9 or12. In particular u is 4/3 or3/4.

Now U,V,W form a mixed minimum cover. By the private-set theorem, the private set of 7 is I7={7} or {7,k} for k in K. The product U,W can be made with all anchors unit on that private slab, and the private slab has alphabet ABC. Its nonzero mixed W2 vector forces a genuinely mixed AB block: neither BC nor BB has W2, AC is nonconsecutive, and AA is incompatible with the distinct A,B residues at any foreign private prime after lifting to the AB 7-coatom (or directly with the lower 7-coatom AB if I7={7}). For T=2 all foreign coatoms L_k are BB because k divides neither 105 nor 6, and the foreign coatom alphabet is BC (A60 mask theorem). Consequently every 7-unit lift of this block is BI (the primitive block if I7={7}, or L_k if I7={7,k}). Monic 7-primary division makes its rational diagonal deviation divisible by 7. Its squared slope is R_U*u=S*u^3, a positive rational pure-3 norm. Thus
```
S*u^3 = d/(15-d), d in {1,...,14}.
```
Even valuations at p=2 mod 3 leave only d=3 or12. Therefore S*u^3 belongs to {1/4,4}.

Combining u in {3/4,4/3} with the last condition gives
```
S in {27/16,27/256,16/27,256/27}.
```
None equals a/(35-a) for 1<=a<=34: in lowest terms the numerator plus denominator is 43 or283, neither dividing 35. This is a contradiction.

## 4. Remaining necessary profiles

The three exclusions remove two T=-1 rows (l=2,3) and the T=2 row (l=2). Exactly seven of the previous ten necessary arithmetic profiles remain:
| T | l |
|---:|---:|
| -13 | 2 |
| -4 | 2 |
| 8 | 2 |
| 8 | 3 |
| 8 | 4 |
| 11 | 2 |
| 17 | 3 |

The exact arithmetic gate is reproducible with [one_z_smallgap14.py](../sims/one_z_smallgap14.py). The scalar enumeration is not a proof of the graph or cyclotomic bridges. The seven survivors are necessary profiles, not realizations. No claim about the other six-primary C3 lanes, other primitive shapes, or the original conjecture; independent mathematical review and scoped priority remain pending.
