# Near-full partial overlap: bounded deficits and unbounded lengths (A31)

**Companion theorem.** Write p,q,r for the three nonempty row lengths and x,y for adjacent overlap lengths. Set i=q-x, j=q-y, u=p-x, v=r-y. After rotation if needed, suppose 0<=i,j<=4, i+j>0, 1<=u<=8, v>=u, and q>=max(i+j+3,u+1). Then N! Omega of the shape has an unscaled nonnegative integral shift-word expansion with shifts at most a-1, where a=q+u+v is its normalized width. The middle length q and larger outer overhang v are simultaneously unbounded. Both overlap deficits i,j may be positive. The 192 fixed (i,j,u) parameter sectors are certified by exact symbolic inequalities, not finite shape enumeration. Author-level companion, independent review pending, no original count.

## Six-term reduction

Put z=q-i-j>=3, x=q-i, y=q-j, p=x+u, r=y+v, P=q+u, R=q+v, N=p+q+r, a=q+u+v, A=a-1. The normalized shape is (a,R,r)/(a-p,v,0). Its Kreweras determinant entries are binomial(t+lambda_k-mu_l-1,lambda_k-mu_l+l-k). Expanding the determinant gives the following six multinomial coefficients (listed with unsigned magnitudes):
```
D=N!/(p!q!r!)
B1=N!/((P+1)!(x-1)!r!)
B2=N!/(p!(R+1)!(y-1)!)
C=N!/((a+2)!(x-1)!(y-1)!)
B3=N!/((a+2)!q!(z-2)!)
E=N!/((P+1)!(R+1)!(z-2)!)
```
Use H_k=prod_{l=1}^{k-1}(t+l), T_k=t H_k, J_z=H_z/(t+1). All six terms share the allowed word G=T_r H_z J_z. For the degree-d quotient F, d=u+i+2j+3, write W(k,n)=prod_{l=0}^{n-1}(t+k+l). Direct cancellation gives
```
F = D t^2(t+1) W(z,u+j) W(z,i+j)
 - B1(t-1)t(t+1) W(z,u+i+j) W(z,j)
 - B2(t-1)t(t+1) W(r,j) W(z,u+j) W(z,i)
 + C(t-1)(t-2)(t+1) W(r,u+j) W(z,j) W(z,i)
 - B3(t-1)(t-2)t W(r,u+j) W(z,i+j)
 + E(t-1)^2 t W(r,j) W(z,u+i+j).
```
For example the third transposition before cancellation is -B3(t-1)(t-2)T_a T_q J_z, and the second cycle is E(t-1)^2 T_P T_R J_z. The cancellation works uniformly in r; it requires no comparison between p,r,q. All terms have degree d and integer coefficients, and G F=N! Omega.

## Symbolic endpoint inequality certificate

Let rise(b,n)=prod_{l=0}^{n-1}(b+l). Take K1=rise(p+1,i+1), K2=rise(r+1,u+j+2), K=K1 K2. Factorial cancellation gives K/D times (D,B1,B2,C,B3,E) as the integer polynomial tuple
```
K,
rise(x,i+1) K2,
rise(y,j+1) K1 rise(r+j+2,u+1),
rise(x,u+1) rise(y,j+1) K1,
rise(z-1,u+j+2) K1,
rise(z-1,i+j+2) rise(r+j+2,u+1).
```
Homogenize F in t,s, replacing each t+l by t+l s, and substitute t=A, s=Z-1. Let H(Z) be the resulting six-term expression multiplied by K/D using the tuple above. The rational endpoint coefficient f_k of t^(d-k)(t+A s)^k is exactly D [Z^k]H/(K A^d).

For a fixed sector let qb=i+j+3 and q0=max(qb,u+1). At fixed a,u,i,j we have r=a-u-j and p=q-i+u, and N=a+2q-i-j. The ratio
```
D(q+1)/D(q) =
 (a+2q-i-j+1)(a+2q-i-j+2)/((q+1)(q-i+u+1))
 >= 4
```
follows because a>=i+j+1 and a+i-j>=2u, as q>=qb, v>=u in the actual shape; these inequalities remain true in the intermediate comparison at fixed a. Thus D>=4^(q0-qb) D(qb). Cancelling K2 in D(qb) yields
```
D/(K A^d) >= 4^(q0-qb) rise(a+3,2qb-i-j-2)
 / ((qb-i+u)! qb! K1 A^d).
```
This lower bound is stronger for the last endpoint coefficient than one beginning at the smallest possible triple overlap z=2.

The exact finite algebra certificate in [ThreeDenseDeviations31.py](../sims/ThreeDenseDeviations31.py) uses q=Q+q0, v=V+u. For every fixed (i,j,u) in the theorem and every k=0,...,d it verifies that the integer polynomial
```
4^(q0-qb) rise(a+3,2qb-i-j-2) [Z^k]H
 - (qb-i+u)! qb! K1 A^d g_k
```
has strictly positive constant and every nonzero coefficient strictly positive, where g_k=d(A-1) for k<d and g_d=1. Hence all these inequalities hold simultaneously for every Q,V>=0, not just integer samples. In particular [Z^k]H>0 and the stated bound on D proves f_k>=g_k.

Apply the refined integral endpoint conductor proved in [full-middle-dense-tail-agent31.md](full-middle-dense-tail-agent31.md): Euclidean carry from the signed t,t+1 basis using A(t+1)=(A-1)t+(t+A) leaves nonnegative endpoint coefficients after at most d(A-1) mass in each coordinate, and strictly less than 1 in the last coordinate. Therefore F has an unscaled nonnegative integral expansion on shifts {0,1,A}; multiplying by G proves the theorem.

## Exact reproduction

The symbolic checker uses SymPy's sparse integer polynomial-ring arithmetic. It also constructs carries at three sample points in each sector and compares G F with a separately expanded literal six-term determinant, using only exact integers. Run python ThreeDenseDeviations31.py FIRST_I LAST_I (defaults 0 4), with sibling A31 word, determinant and conductor utilities.
```
PASS i=0: 432 endpoint inequalities, 190332 positive coefficients, 96 determinant identities, 8682 compressed quotient terms.
PASS i=1: 540 endpoint inequalities, 261817 positive coefficients, 120 determinant identities, 11122 compressed quotient terms.
PASS i=2: 580 endpoint inequalities, 327641 positive coefficients, 120 determinant identities, 12756 compressed quotient terms.
PASS i=3: 620 endpoint inequalities, 403736 positive coefficients, 120 determinant identities, 14549 compressed quotient terms.
PASS i=4: 660 endpoint inequalities, 490862 positive coefficients, 120 determinant identities, 16413 compressed quotient terms.
```
Totals: 192 infinite sectors, 2832 symbolic inequalities, 1674388 positive integer coefficients, 576 sample determinant identities, 63522 compressed quotient terms. No exceptions in the stated sector. This is a finite computer-assisted algebraic proof in bounded i,j,u, not a proof for all three-row shapes. General unbounded deficits/overhangs remain open.
