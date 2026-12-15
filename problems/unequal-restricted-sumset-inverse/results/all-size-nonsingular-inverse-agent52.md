# Uniform higher-weight rank and all-size nonsingular inverse theorem

**Status:** Complete proof of the stated nonsingular theorem, with exact symbolic certificates; not the full original conjecture. Independent review and source/priority clearance pending.

Let p be prime, |A|=a>=b+3, |B|=b>=5, a+b<=p-1, and |{x+y:x in A,y in B,x!=y}|=a+b-2. Write w=a-b and

E=2b+w^2-2w-1,   F=6b+w^2+3w-16,   G=2b+w^2+w-8

in F_p. If E F != 0, A and B are common-difference APs with B an initial or final block of A. Thus the remaining all-size obstruction is confined to the two quadratic low-rank loci E=0 or F=0 (not a third locus at G=0). This conclusion holds in the stronger subthreshold range, not only the refined conjectured range.

## 1. Uniform rank theorem

Use the normalized remainder equations derived in [the size-four proof](four-element-inverse-agent52.md), replacing 4 by b and N by a+b-1-j, i=a-1-s, y=b-j+s. Rows at weight j are max(0,j-b)<=s<=j-1 for j<=a. When j<=b, new unknowns are A_j,B_j,f_j with columns W_X(j,s,j), W_Y(j,s,j), i-y. When j>b, only A_j,f_j remain.

For any three consecutive rows beginning at s=t, set a'=a-t, b'=b+t, w'=w-2t. All row and column factors below are units. Scale the first two columns by rising(a',j)/rising(N,j) and rising(b'-j+1,j)/rising(N,j), then the second and third rows by (a'-1)(b'+1) and (a'-1)(a'-2)(b'+1)(b'+2). Dropping primes for the scaled parameters, the resulting matrix is

    [ w+2j-1,  w-1,  w+j-1 ]
    [ (w+2j-3)(a+j-1)(b+1), (w-3)(b-j+1)(a-1), (w+j-3)(a-1)(b+1) ]
    [ (w+2j-5)(a+j-1)(a+j-2)(b+1)(b+2),
      (w-5)(b-j+1)(b-j+2)(a-1)(a-2),
      (w+j-5)(a-1)(a-2)(b+1)(b+2) ].

Its determinant is exactly

j^2(b+1)(j+1)(a-1)(a+b-1)(j+w-3) F_j,

F_j=6b+2jw-8j+w^2-3w+8.

The first five factors are units for all allowed row shifts. Under the shift t the last factors become (j+w-3-2t) and F_j+4t(3-j-w+t).

* At j=4 choose t=0,1. The linear factors w+1,w-1 are units; the difference of the quadratic factors is -4w, a unit.
* At j=5 choose t=0,1,2. The linear factors w+2,w,w-2 are units and the quadratic cannot vanish at three distinct points.
* At j>=6 choose t=0,1,2,3. Their product is a cubic in t of leading coefficient -8, so it cannot vanish at four distinct points.
* At b<j<=a, use the two rows y=0,1. Their A_j,f_j determinant is -jN, a unit.

This proves full rank at every weight 4<=j<=a in every characteristic allowed by the theorem. No later rank exception. Weight one has pivot w; weight two on B_2,f_2 has determinant 2(a+b-3)(a+b-2)E/[b(b-1)(b+1)]. At weight three the displayed consecutive-row determinant specializes to a unit times F. Hence E,F are precisely the low-rank obstructions for the indicated triangular scheme.

## 2. Comparison model and weight-four compatibility

Center A by a common translation, so A_1=0. Let v=B_1=sum(B), and t=v/(bw). Compare to A roots (2i-a+1)t, 0<=i<a, B its last b roots. The model satisfies the remainder equations (also t=0, with monomial powers); its A_2=a(a^2-1)t^2/6 and A_3=0. If coefficients match through weight three, the uniform rank theorem forces all later coefficients of both root polynomials to match, so t!=0 for genuine sets. Conversely the model's restricted sums are the entire step-2t interval of a+b-2 index sums; the unique largest ordinary index sum is diagonal-only. They are distinct since a+b<p.

Assume E,F are units. The first three weights uniquely determine all new coefficients once A_2 and v are specified. Put u=A_2-a(a^2-1)t^2/6. Let M_j be the coefficient matrix on new unknowns at weight j, and r_j the negative of the lower-weight contribution (the right hand side). Write D_j(I) for the augmented 4x4 determinant [M_j | r_j] on rows I when there are three unknowns. Consistency requires D_j(I)=0, without division by any potentially singular first consecutive minor.

With n=a+b, the exact weight-four identity is

D_4(0,1,2,3) = K_4 u [3 F G u - 2a(w-1)(w+1)(a-1)(a+1) E t^2],

K_4 = 11520 w n (w-1)(w+1) (n-1)^2 prod_{k=2}^5(n-k)^3 /
 [b(b-3)(b-2)(b-1)(b+1)(b+2)(b+3) a^3(a-3)(a-2)(a-1)^3(a+1)^3(a+2)(a+3) E^2 F].

All factors in K_4 are units. The certificate computes with t=1, v=bw, then homogeneity gives the displayed identity for arbitrary t: at weight four only u^2 and u t^2 can occur, as u has weight two and t weight one, and the constant-model residual is zero. This argument includes t=0. No F_4 denominator.

If u=0, all first three weights agree with the model, proving the result. Suppose u!=0.

## 3. Nonzero v

Scale both sets so t=1. The weight-four equation implies G!=0 (if G=0 its other term is a unit) and forces

u=2a(w-1)(w+1)(a-1)(a+1)E/(3 F G).

Substituting this value into the solved weight-four coefficients gives rational expressions with common denominator 360 G^2 F^2; the first-minor factor F_4 cancels. All four equations hold identically; since the actual rank is full at weight four, these expressions are the unique solution even when F_4=0.

Now consider the two augmented determinants at weight five, on rows 0,1,2,3 and 1,2,3,4. The exact factors outside the respective polynomial L,N below are units:

L=-2b(w+11)+w^3-6w^2-31w+84,
N=-2b(w-11)+w^3+4w^2-9w-84.

For explicit identities define
C=57600 w n (w-2)(w-1)^2(w+1)^2(w+2)(n-1)^2 prod_{k=2}^6(n-k)^3/(ba G^2 F^3).
The first determinant is C(w+1)L divided by
(b-4)(b-3)(b-2)(b-1)(b+1)(b+2)(b+3)
(a-3)(a-2)(a-1)(a+1)(a+2)(a+3)(a+4).
The last determinant is C(w-1)N divided by the same products with the b shifts increased to {-3,-2,-1,1,2,3,4} and the a shifts decreased to {-4,-3,-2,-1,1,2,3}. No F_5 denominator. Since b>=5, all these factors are units.

Thus L=N=0. Their resultant in b is -64w(w^2-19), so w^2=19. Their sum is 2w(-2b+w^2-w-20), so 2b=-w-1. But then F=6b+w^2+3w-16=0, contradiction. This excludes every nonmodel branch with v!=0, even when the first weight-four or weight-five consecutive minor degenerates.

## 4. Zero v, including G=0

When v=t=0, the weight-four identity gives G u^2=0 since all other factors are units. If G!=0 then u=0, giving the impossible constant model. Suppose G=0 and u!=0. Substitute 2b=8-w^2-w, 2a=8-w^2+w. Then E=7-3w, F=8-2w^2; F_4=-2w(w-1) is a unit. The solved weight-one and weight-three coefficients vanish by homogeneity/rank; all weight-four equations hold at G=0, and all odd weight-five coefficients vanish by the uniform rank theorem. At weight six the remaining compatibility forces u=0 as follows.

**b>=6.** The exact augmented determinant on rows 1,2,3,4 after the substitution is

-58445914963968 u^3 (w-2)(w-1)^2(w+1)^2(w^2-8)(w^2-7)^2 prod_{k in {6,5,3,2}}(w^2-k)^3
/
[w(w-3)^4(w+2)^2(w+3)(3w-7)^3
 (w^2-w-16)(w^2-w-14)(w^2-w-10)^4(w^2-w-8)^4(w^2-w-4)
 (w^2+w-16)(w^2+w-14)(w^2+w-10)(w^2+w-8)(w^2+w-4)].

Every factor other than u is a unit. Indeed the scalar factors as 2^35*3^5*7; w^2-k=-(a+b-8+k), and the quadratic denominator factors w^2-w-k=-2(a+(k-8)/2), w^2+w-k=-2(b+(k-8)/2). These lie in the appropriate nonzero size intervals. Also 3w-7=-E, and w=3 is impossible on G=0 since it would force b=-2 modulo p; w=-3 would force b=1. All remaining linear factors are units by the size range. Therefore u=0, contradiction.

**b=5.** Now Q=w^2+w+2=0, and solve the first two weight-six rows for A_6,f_6. The three remaining residuals, after exact rational polynomial reduction modulo Q, are

-27u^3(3146523w+2564857)/18037712,
-9u^3(35570893w+45910687)/18037712,
-9u^3(14074351w+71014869)/9018856.

The coefficient expressions in this reduction have denominator primes among {2,3,5,7,11}, all units. The integer norms (resultants with Q) of the three linear factors are respectively 18309323867296, 3005283903613376, 4439798138704544. Their gcd has prime support {2,7,11,29,37}. Hence u!=0 forces p=29 or 37. The range 3<=w<=p-11 leaves only (p,w)=(29,7),(37,8) satisfying Q=0; direct substitution shows the first linear residual factor nonzero in both (26 and 28 respectively). Contradiction.

This eliminates all v=0 cases, proving the theorem. QED.

## 5. Reproducibility / open part

[critical_pairs_general_certificate_agent52.py](../sims/critical_pairs_general_certificate_agent52.py) uses SymPy 1.14.0 exact rational-function determinants, not interpolation or floating point. It checks the scaled rank identity for indeterminate b,w,j, weight-two rank, both shifted weight-five augmented determinants, cancellation of the F_4 denominator, weight-six zero-centroid identity, the b=5 quotient residuals and norms and finite exceptional checks. All local assertions pass. The general derivation and field-unit arguments are mathematical proof, not a fully Lean-formalized theorem. The size-three and size-four classifications are complete with separate strict Lean certificates.

Remaining general question: analyze E=0 and F=0 for b>=5, including their intersection. The higher-weight rank theorem holds on those loci as well, so only A_2/B_2 and A_3/B_3 degeneracies need treatment. In particular any non-AP critical pair in the original refined range with b>=5 must satisfy at least one of the two low-rank equations modulo p. Do not count this partial result as a full original solution. Source/priority HOLD.
