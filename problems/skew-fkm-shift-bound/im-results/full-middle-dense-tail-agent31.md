# Dense full-middle overlap via exact symbolic endpoint inequalities (A31)

**Companion theorem.** Let a connected three-row skew shape have lengths p,q,r, both adjacent overlaps equal to q, and smaller outer overhang u=min(p,r)-q. If q>=3 and 1<=u<=30, its normalized order polynomial N! Omega admits a nonnegative integral shift-word expansion with shifts at most a-1, where a=p+r-q is the width. The other overhang and q are unbounded. Together with the separated theorem (min(p,r)>=2q), the short-row theorems and the straight/rotated-straight formula, this settles the repaired integer bound for all fully overlapped middle rows of length at most 31, and many with larger q. This is an author-level companion; independent review pending, no original count.

## Exact quotient

Rotate if necessary to p=q+u, r=q+v, v>=u. We need only the remaining dense sector u<q, so q>=q0=max(3,u+1). Let N=p+q+r=a+2q, A=a-1, d=u+3. Write H_k=prod_{i=1}^{k-1}(t+i), T_k=t H_k, J_q=H_q/(t+1), L_u=prod_{i=0}^{u-1}(t+q+i), U_u=prod_{i=0}^{u-1}(t+a-1-i). The exact six-term determinant reduction in [full-middle-separated-agent31.md](full-middle-separated-agent31.md) gives
```
N! Omega = G F, G = T_r H_q J_q,
F = t L_u P(t) + C U_u (t-1)(t-2)(t+q)/q,
D=N!/(p!q!r!), B1=Dq/(p+1), B2=Dq/(r+1),
E=Dq(q-1)/((p+1)(r+1)), C=N!/((a+2)!(q-1)!^2),
P=(D-B1-B2+E)t^2+(D-2E)t+B1+B2+E.
```
All coefficients of F are integers, including C/q, because C/q=C-C(q-1)/q is a difference of multinomial coefficients. G is itself an allowed word. Thus it suffices to expand the degree-d homogenization of F. Unlike earlier seed absorption, this approach allows a negative quadratic leading coefficient in P.

## Endpoint conductor, including the extreme coordinate

For any homogeneous integer polynomial F(t,s) of degree d, write its rational endpoint coefficients f_i by
F(t,s)=sum_{i=0}^d f_i t^(d-i)(t+A s)^i.
If f_i>=d(A-1) for i<d and f_d>=1, then F is an unscaled nonnegative integer sum of degree-d words with shifts in {0,1,A}.

Proof: Start with the signed integer basis t^(d-b)(t+s)^b using s=(t+s)-t. For words G_(a,b)=t^a(t+s)^b(t+A s)^(d-a-b), descending in b>=1, Euclidean-divide their current signed coefficients by A, retaining remainder in [0,A-1] and carrying the quotient via
A G_(a,b)=(A-1)G_(a+1,b-1)+G_(a,b-1).
This is the A60/A104 conductor mechanism, with the following sharpened extreme-coordinate bound. At each b the total endpoint-coordinate contribution of all retained residues is <=A-1, since possible x-powers select a subset of the binomial probabilities (1-1/A,1/A) for the b interior factors. Summing levels gives <=d(A-1). At i=d only a=0 can contribute, and its contribution at b is <=(A-1)A^(-b). The total is <1. Hence all remaining integer endpoint-word coefficients (at b=0) are nonnegative. Every operation is an exact polynomial identity. If f_0=0 and the other inequalities hold, first divide by the monic factor t+A s and apply the conductor in degree d-1; the endpoint coefficients shift down by one.

## Exact symbolic certificate of the inequalities

Let B=(p+1)(r+1), K=prod_{i=1}^{u+2}(r+i), M=q prod_{i=1}^u(q+i). Factorial cancellation gives C/(qD)=M/K. Set x=1,z=Z, t=A and s=Z-1. Let H(Z) be the following integer polynomial in q,v,Z:
```
K*A*prod_{i=0}^{u-1}(A+(q+i)(Z-1))
  * ((B-q*(p+r+2)+q*(q-1))*A^2
     +(B-2*q*(q-1))*A*(Z-1)
     +(q*(p+r+2)+q*(q-1))*(Z-1)^2)
 + B*M*prod_{i=0}^{u-1}(A+(a-1-i)*(Z-1))
      *(A-(Z-1))*(A-2*(Z-1))*(A+q*(Z-1)).
```
Then f_i=D [Z^i]H/(B K A^d) exactly: substitute t=A x,s=z-x into the homogenized polynomial and divide by A^d, so t+A s=A z. No rounding occurs in these inequalities.

At fixed a,u, r=a-u is fixed. For q>=3,
D(q+1)/D(q)=(a+2q+1)(a+2q+2)/((q+1)(q+u+1)).
The crude factor 4 bound holds when a>=q+2u: a+2q+1>=2(q+1) and a+2q+2>=2(q+u+1). For comparison from 3 up to the actual q, a is fixed and >=q+2u, so each intermediate factor satisfies these bounds. Thus D>=4^(q0-3) D(3). After canceling B K,
```
D/(B K A^d) >= 4^(q0-3) prod_{i=3}^6(a+i)
                 / (6 (3+u)! (q+u+1)(a-u+1) A^d).
```
Consequently the integer polynomial inequality
```
4^(q0-3) prod_{i=3}^6(a+i) [Z^i]H
 - 6 (3+u)! (q+u+1)(a-u+1) A^d * g_i >= 0
```
with g_i=d(A-1) for i<d and g_d=1 proves the conductor hypotheses.

The finite symbolic certificate in [FullMiddleDenseTail31.py](../sims/FullMiddleDenseTail31.py) expands this polynomial after q=Q+q0, v=V+u for u=2,...,30. It verifies **every nonzero coefficient is a positive integer**, including the constant. This is an exact proof of the inequalities for all Q,V>=0, not sampling. For u=1,v>=2 use v=V+2,q=Q+3. For u=v=1, use v=1,q=Q+3; the Z^0 coefficient is identically zero, and every other inequality holds, so remove t+A s as above. The conductor provides integer decompositions uniformly, without additional normalization.

Reproduction: python FullMiddleDenseTail31.py 30 24 (SymPy sparse integer polynomial-ring arithmetic; sibling exact word utilities imported). Local result: PASS 589 symbolic endpoint inequalities, 698315 strictly positive integer coefficients and one exact zero; PASS 651 independent determinant identities and 13686 compressed terms through width 24. The 651 examples illustrate the constructive carry; the infinite families follow from the coefficient certificates, not the examples.

The proof of u<=30 is a finite computer-assisted algebraic proof in the overhang parameter, unbounded in q,v. No assertion is made for all u or all partial overlap shapes. A general proof of the symbolic inequalities in u is a promising remaining task.
