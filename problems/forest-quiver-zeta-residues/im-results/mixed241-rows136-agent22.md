# A22: mixed A=241 rows 1,3,6 excluded (2026-12-15)

**Conditional theorem.** Retain A62's mixed triple-tie geometry and intermediate-residue equation, A75's fine-face hypothesis (mandatory proper prefix 121 on both light suffixes), and [A22's X>=1301 theorem](mixed241-mass-bound-agent22.md). Rows 1,3,6 are impossible. Original Conjecture 5.3 is not solved, and independent review remains required.

Let y,z>=1,y+z<=120 be the tied light leaf weights, S,T subsets of 1..240 including 121. Write p=sum_{s in S}(y+s)-y, q=sum_{t in T}(z+t)-z. The maximum arm has >=7 upper prefixes and exponent sum X>=1301.

## Transfer

Reuse the [row-5 arm transfer](mixed241-row5-agent22.md). For rho=2^(1/1089), A=241, M=1089, a tied arm of weight w with prefix set S_w contributes at label h the normalized factor

    t_w(1-rho^(-A(h+1))) - (1-rho^(-(M+w+A)(h+1))),
    t_w=(-1)^|S_w| rho^(-L) (1-rho^(M+w+A))/(1-rho^A)
         * product_{s in S_w}(1-rho^(w+s))/(1-rho^(M-s)),
    L=sum_{s in S_w}(w+s).

An untied leaf contributes 1-rho^(-(M+w)(h+1)). Every factor's shift acts on both label exponent and coefficient. In A62's eight rows the core starting exponents are (2M-1,2M-1,-1), since outward degrees are (3,3,1). Attachments follow the exact table. Row 1: x->y,x->z, a=z,b=y; row 3: y->x->z,a=z,b=x; row 6: x->z<-y,a=x,b=z, where a,b are zero-light-arm and untied-light attachments.

For shifted exponents Ex,Ey,Ez, E=Ex+Ey+Ez, use kernels with denominator exponents:
- row 0/1: (Ex,Ex+Ey,E) plus (Ex,Ex+Ez,E) with extra numerator rho^(Ex+Ez), from disjoint label orders x>=y>=z and x>=z>y.
- row 2/3: (Ey,Ey+Ex,E).
- row 4/5: (Ex,Ex+Ey,E).
- row 6/7: (Ex,Ey,E).

Each kernel follows by summing independent nonnegative label differences as a rational identity. Normalize negative denominator exponents, retain signed integer multiplicities, and check nonzero denominator exponents. The result is F0(t_y,t_z)+t_x F1(t_y,t_z)=0, F_i=sum c_ijk t_y^j t_z^k.

## Valuation simplification

In Q_2(pi), pi^M=2 (Eisenstein), v(pi)=1,v(2)=M. All positive-exponent binomials are units and v(t_w)=-L. The checker verifies the exact coefficient valuations over every weight pair by aligned expansion in F_2[T]/T^1089. Bit order 000,001,010,011,100,101,110,111:

| row | valuations |
|---|---|
|0| -4111-y-z,-4232-y,-4232-z,-3868,-4111-y-z,-4232+z,-4232+y,-3143+y+z |
|1,4| -3991-y,-4232-y,-4112+y+z,-4353+y+z,-4111-y-z,-4232+z,-4232+y,-3143+y+z |
|2,3| -4111-y-z,-4232+z,-4232-z,-4353+y+z,-4111,-3869+y+z,-4232+y,-3143+y+z |
|6| -3991+z,-4232+z,-4112+y+z,-4353+y+z,-4111,-3869+y+z,-4232+y,-3143+y+z |

Each non-x monomial is strictly above its x-linear counterpart (closest gap X-1210>=91). The constant x-linear term is above the y term since p>=121. Subtracting -X, minima are B=-4232-p,C=-4232+h-q,D=-3143-p-q, h=0 for rows 0,1,4 and h=363+y for rows 2,3,6. Exactly two must tie (one or three residue units cannot sum to zero in F_2). Hence BC: q=p+h<1089; BD: q=1089,p>1089-h; CD: p=1089-h,q>1089.

## Exact real envelope and decoding

Use the row-5 outward dyadic arithmetic (scale 2^80), exact root bracket, monotone factors r_s=(1-rho^(-w-s))/(rho^(M-s)-1) in (0,1), and signed count classes 1..7, even>=8,odd>=9. Unknown max magnitude bounded by seven largest factors; mandatory121 used in light ranges. Exact interval corners of the trilinear expression and p,q mass ranges exclude impossible classes. Enumerate retained short arm (<=3 prefixes) by the row-5 linear necessary inequality and monotone interval binary search.

The known arm has normalized unit P_w/H modulo pi^848, P_w=product(1+T^(w+s)), H=1+T^241 (omitted denominator exponents >=849). If m=min F1 monomial valuation, v0=min F0 monomial valuation, F1=0 after normalization modulo T^g, g=v0+1301-m, by dividing full equation by t_x. For known short arm, align affine parts U+V*t_other of F1 after multiplying both by H. Verify v(U)=v(V)-L_other=m; then P_other=H*unit(U)/unit(V) modulo T^n, n=min(w_other+241,g,available precision,848). Greedy factor decoding unique: smallest differing exponent changes its coefficient after cancellation of common factors. Check exponents, mandatory121, exact mass and count. Unknown masses, insufficient precision and long classes are retained, not rejected. For decoded pairs, test exact real corners; if still possible, compute X=v(F1)-v(F0) (or upper bound from lower bound for v(F0)) via binary expansion. X<1301 contradicts the mass theorem.

## Results and reproducibility

All 7140 weight pairs per row, zero unresolved:
|row|short shapes|decodes attempted|largest forced X among final valuation rejects|
|---:|---:|---:|---|
|1|289257|154831|1076 (20 pairs)|
|3|182|121|not needed|
|6|225|225|not needed|

Local shards covered y=1..15,16..60,61..119 for row1 and 1..50,51..119 for rows3/6. Run `python3 sims/mixed241_row_closure22.py ROW 1 119` for ROW=1,3,6; asserts no unresolved and complete weight coverage. [CI commit](https://github.com/FlareZ123/sniper/commit/5bac94365169b418c6798550cc6be827b70b83c5), [run 49435030293](https://github.com/FlareZ123/sniper/actions/runs/49435030293) queued at preparation. Residual rows 0,2,4. No original increment.
