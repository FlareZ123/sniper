# Unbounded one-sided overhang at bounded opposite deficit (A46)

**Author-level theorem.** Write q=z+i+j, top length p=z+j, adjacent bottom overlap y=z+i, bottom length r=y+v, outer width a=q+v. Suppose i,j>=1, z>=2 and v>=1. Thus the top row lies wholly in the middle row, the bottom overhang is v, and the proper overlap deficits are i,j. If j<=7, the original normalization N! Omega(t), N=p+q+r, is a nonnegative **integral** sum of degree-N products with shifts in 0,...,a-1. The variables i,z,v are unrestricted; rotation gives the other one-sided orientation. For v=1, the [one-cell theorem](one-outer-overhang-agent46.md) already handles every j. This proof closes 42 unbounded parameter sectors, not a finite diagram census.

## 1. Double common-factor cancellation

Use T_l=product_(h=0)^(l-1)(t+h), H_l=T_l/t, J_z=H_z/(t+1), W(c,l)=product_(h=0)^(l-1)(t+c+h). In Kreweras' determinant for lambda=(a,a,r), mu=(a-p,v,0), set

    D=N!/(p!q!r!), B1=D p/(q+1),
    B2=N!/(p!(a+1)!(y-1)!), C=B2 p/(a+2),
    B3=N!/((a+2)!q!(z-2)!), E=N!/((q+1)!(a+1)!(z-2)!).

Every factorial ratio is integral (the denominator factorial arguments sum to N), and E/B3=(a+2)/(q+1). The six permutation terms of det binom(t+lambda_h-mu_l-1,lambda_h-mu_l-h+l) group after extracting G=T_q H_y J_z as

    (t+1) W(z,j) [t W(y,v)((D-B1)t+B1)
                 - W(q,v)(t-1)((B2-C)t+2C)]
    + t W(y,v) W(r,j)(t-1)[(E-B3)t+2B3-E].

This follows by direct determinant expansion as in the one-cell proof, with arbitrary v. Set k=min(v,j), b=min(j,i+v). W(y,v) and W(q,v) overlap in W(q,v-k); W(z,j) and W(r,j) overlap in W(r,j-b). Both common factors divide every term with full multiplicity, even when the intervals themselves intersect. Extract both. The integer residual quotient of degree d=k+b+3 is

    F=(t+1) W(z,b)[t W(y,k)((D-B1)t+B1)
                   - W(a-k,k)(t-1)((B2-C)t+2C)]
       + t W(y,k) W(a-b,b)(t-1)[(E-B3)t+2B3-E].

All extracted factors are permitted shift words with shifts <=a-1.

## 2. Exact endpoint coefficients

Put A=a-1. Homogenize F to degree d. If F(t,s)=sum f_m t^(d-m)(t+A s)^m, then f_m=[Z^m]F(A,Z-1)/A^d. Define

    P=(A+Z-1) A[(i+1)A+p(Z-1)],
    S=-(A+Z-1)(A+1-Z)[(a+2-p)A+2p(Z-1)],
    R=A(A+1-Z)[(v+1)A+(q-v)(Z-1)],
    den=a(a+1)(a+2), n1=q r(q+1), n2=p r(z-1).

Let (c)_l denote rising products, with empty product 1, and set

    V0=prod_(h<k) (A-y-h+(y+h)Z),
    L0=prod_(h<b) (A-z-h+(z+h)Z),
    Q0=Z prod_(h<k-1) (A-(a-k+h)+(a-k+h)Z),
    U0=Z prod_(h<b-1) (A-(a-b+h)+(a-b+h)Z),
    M=den (a-b)_(b-1).

Q0 and U0 omit scalar A from their last factors A Z. Factorial cancellation gives

    (B2/D)(q+1)/(a+2) * (a-k)_k/(y)_k = n1/den,
    (B3/D) * (a-b)_b/(z)_b = n2/den.

Indeed y+k=min(q,r), a-k=max(q,r), z+b=min(p,r), a-b=max(p,r). Also k<=b, hence (a-b)_(b-1)/(a-k)_(k-1)=(a-b)_(b-k).

Define the explicit integer polynomial

    Fpoly=M V0 L0 P + n1 (y)_k (a-b)_(b-k) Q0 L0 S
                       + n2 (z)_b V0 U0 R.

Substitution gives exactly

    f_m = D [Z^m]Fpoly / ((q+1) M A^d).                       (1)

## 3. Direct conductor certificate on unbounded orthants

For fixed j the following sectors exhaust v>=2 (v=1 is already proved separately):
* v>=j: z=2+X, i=1+Y, v=j+V, k=b=j (j=1 also includes v=1).
* 2<=v<j fixed, i>=max(1,j-v): z=2+X, i=max(1,j-v)+Y, k=v,b=j.
* 2<=v<j fixed, 1<=i<j-v fixed: z=2+X, k=v,b=i+v.

Every free parameter X,Y,V is an arbitrary nonnegative integer. Let q_min,p_min,r_min be the minimum lengths in the sector, m0=min(p_min,r_min). By binomial unimodality,

    D=binom(N,q)binom(p+r,p)
      >= binom(N,q_min)binom(p+r,m0)
      = Dlow / C0,

where Dlow is the product of q_min falling factors starting at N and m0 falling factors starting at p+r, C0=q_min! m0!. For the first comparison q_min<=q and q_min<=p+r; for the second m0<=p,r. These inequalities hold in every sector.

Set B(Z)=d(A-1)(1+Z+...+Z^(d-1))+Z^d. The entire conductor bound follows from a single ordinary integer polynomial coefficient certificate per sector:

    Dlow Fpoly - C0 (q+1) M A^d B(Z) >= 0                 (2)

coefficientwise in the independent indeterminates X,Y,V,Z (omit fixed ones). For j=1,...,7 expand (2) exactly. Every nonzero coefficient is a positive integer. Counts:

    j     sectors   positive coefficients
    1        1             4712
    2        1            14009
    3        2            35361
    4        4            74613
    5        7           139590
    6       11           239517
    7       16           385019
    total   42           892821

Nonnegative coefficients give (2) on every nonnegative integer orthant. Since B has strictly positive coordinates and all denominators in (1) are positive, (2) implies [Z^m]Fpoly>0, permitting replacement of Dlow/C0 by D without reversing the inequality. Thus f_m>=d(A-1) for m<d, f_d>=1. No finite residual is needed.

Apply the unscaled integer conductor proved in the [contained outer rows manuscript](contained-outer-rows-agent46.md): express the homogeneous integer F initially in the signed integer basis t^(d-h)(t+s)^h; then for each interior-factor level divide coefficients by A with Euclidean residues 0,...,A-1, using A(t+s)=(A-1)t+(t+A s). The retained residues at a fixed level cost at most A-1 in each endpoint coordinate (a sub-sum of binomial probabilities), and in the final all-(t+A s) coordinate the total cost is strictly less than 1. The f bounds leave nonnegative integral endpoint multiplicities. Reattaching the extracted word proves the theorem with original N! normalization.

## Reproduction and scope

Run python3 BoundedOneSide46.py 1 7 with Python 3 and SymPy. The checker performs exact sparse integer polynomial operations, and additionally checks 3,072 literal Kreweras determinant evaluations at z=2,3,4; i=1,...,4; j,v=1,...,8; t=1,2,3,7. The universal sign certificate is the proof; literal evaluations are a separate diagnostic. The same coefficient test is executable for arbitrary j; no uniform-in-j sign proof is claimed. General j>=8 with v>=2, or both positive outer overhangs, remain unresolved by this theorem. Independent review and scoped novelty remain pending; not Lean formalized; no new original-problem count.
