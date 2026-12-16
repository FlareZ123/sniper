# Exact marked generation: split structure and exceptional-stratum counts

Agent30, independent draw 2, 2026-12-06. Analytic companion strengthening [generic full free spectrum](generic-full-free-spectrum-agent30.md), exact proof ea412820989929bc91207646142dc6b543d138d6. Independent review/scoped priority pending; no additional original count.

## Statement

Let F=F_q, n>=2, s=±1, U=Lambda(F^n), V=(F^n)^*, and A_n=U+V with signed product
```
(u,z)*(w,t)=(C_t u+s C_z w, e(w)z+s e(u)t).
```
Here e extracts the scalar exterior coefficient. Fix the coordinate duals v_1,...,v_n and allow arbitrary exterior inputs u_i in x_i=(u_i,v_i). Let H be their generated subalgebra and K=H intersect U. Put m=2^n, N=nm, a_i=e(u_i), b_i=top coefficient of u_i.

**Structural theorem.** If dim K>=2, then H=K+V (direct sum), and K is exactly the F-span of all subset contractions C_S u_i, including the empty subset. Consequently H=A_n iff dim K>=2 and some b_i!=0.

The number Z of tuples with dim K=0, the number O with dim K=1, and the number E with dim K<2 and some b_i!=0 are as follows.

| Case | Z | O | E |
| --- | --- | --- | --- |
| odd characteristic, s=+1 | q^(m-n-1) | (q^n-1)q^(m-n-1) | (q^n-1)(q-1)q^(m-n-2) |
| odd characteristic, s=-1 | q^(n(n+1)/2)+(q^n-1)q^n | (q^n-1)(q^n-q) | (q^n-1)q(q-1) if n=2; 0 if n>=3 |
| characteristic two, either sign | q^(m-1)+(q^n-1)q^(m-n) | (q^n-1)(q^n-q) | (q^n-1)(q-1)q^(m-n-1) |

In particular the full marked generation count is exactly
```
g(n,q,s) = q^N - q^(N-n) - E.
```
For the alternating odd-characteristic algebra and n>=3 this is exactly q^N(1-q^(-n)): full generation is equivalent to having at least one nonzero top coefficient. For every case, the earlier [free-spectrum localization theorem](generic-full-free-spectrum-agent30.md) now gives the sharper explicit lower bound n+N g(n,q,s) <= dim F_n <= n+Nq^N. In particular the relative deficit is at most q^(-n)+E/q^N, rather than O(n q^(1-n)).

## 1. Pure splitting once dim K>=2

The dual projection of H is all V, so subtracting the appropriate generator combination from x_j*k for k in K proves K is invariant under D_j=s C_j-u_j e. If e|K=0 then all C_j preserve K and all scalar contractions of its elements vanish; thus K=0. For nonzero K let K_0=K intersect ker e, of codimension one. Set f_i=e C_i, and let J consist of indices where f_i|K is not a multiple of e|K.

For j in J, take k in K_0 with f_j(k)!=0. Then D_j^2 k=-s f_j(k)u_j, so u_j is in K and C_j preserves K. For i outside J write f_i|K=t_i e|K. For k in K_0, D_i k=s C_i k and f_i(k)=0, whence C_i preserves K_0. If J is empty this makes K_0 invariant under every contraction and scalar-free, so K_0=0. Thus dim K>=2 implies J nonempty.

Fix a good j in J and k in K_0 with f_j(k)!=0. For any bad i outside J, C_i k is in K_0, and C_j C_i k is in K. The scalar projection of C_i C_j C_i k is zero by anticommutation and C_i^2=0. The defining bad relation gives
```
0=t_i e(C_j C_i k)=-t_i e(C_i C_j k)=-t_i^2 f_j(k).
```
Hence t_i=0 for every bad i (every characteristic).

Now fix any k in K_0 and any bad i. Every scalar contraction of C_i k vanishes: if its contraction word contains i it is zero, otherwise move C_i to the leftmost position up to sign, and reorder the other letters so that bad contractions act first on k, preserving K_0, and good contractions then act, preserving K. The final scalar projection e C_i on K vanishes because t_i=0. Therefore C_i k=0. The same holds for h=C_j k/f_j(k) using the preceding chosen good j,k: h is in K with e(h)=1, and C_i h=0 by anticommutation. As K=K_0+Fh, all bad contractions annihilate K. But D_i h=-u_i for a bad i, so u_i belongs to K too. All u_i are now in K, all contractions preserve K, and each pure dual v_i=x_i-u_i lies in H.

Let S be the span of all contractions C_T u_i. It is contraction-invariant, and S+V is a subalgebra containing all x_i, hence contains H. Conversely S is contained in K, so K=S. If one u_i has nonzero top coefficient its 2^n contractions are independent by their distinct top-leading wedge supports at each grade, so S=U. If all b_i=0, every u_i and every product lies in U_{<=n-1}+V, so full generation is impossible. This proves the structural theorem.

## 2. Dimension zero: exact graphs

Write u:V->U for the linear map u(v_i)=u_i and a=e u. The generator span is the graph of u. It is a subalgebra iff for all z,t in V,
```
(C_t-a(t)I)u(z)+s(C_z-a(z)I)u(t)=0.       (1)
```
This is precisely K=0.

### 2.1. a=0

The exterior coefficients split independently by grade d>=1. For a coefficient of u_i on a d-subset S containing i and another j, equation (1) with t=v_j has a term on S minus {j} containing i, which C_i u_j cannot cancel. Such coefficients vanish. For d=1 the diagonal w_i coefficient is free iff 1+s=0 in F, by the i=j equation.

For each (d+1)-subset T, the remaining coefficients belong to u_i on T minus {i}, i in T. Normalize each relative to C_i w_T, writing it as c_i C_i w_T. The cross equation is (c_i-s c_j) C_j C_i w_T=0. Thus c_i=s c_j. For s=+1 (including characteristic two), there is one free coefficient per T. For s=-1 in odd characteristic, if |T|>=3 the three pairwise equations force all c_i=0, and for |T|=2 there is one coefficient.

Summing gives respectively 2^n-n-1 parameters (commutative odd), n(n+1)/2 (alternating odd), and 2^n-1 (characteristic two). None has nonzero top coefficient when n>=2: the top subset contains i and another index. Exponentiation by q gives the a=0 contribution to Z.

### 2.2. a!=0

Choose a basis of V with a(v_1)=1 and a(v_j)=0 for j>=2, replacing the marked generators by the corresponding invertible linear combinations, and use the dual exterior basis. This is a linear bijection for each fixed a, preserves top-coefficient nonvanishing, and does not change H. Put h=u_1, so e(h)=1, and E_1=C_1-I, invertible with inverse -(I+C_1).

In odd characteristic and s=+1, the diagonal equation 2E_1 h=0 is impossible. Otherwise s=-1 as a field element (in characteristic two both signs coincide). The equations with index 1 uniquely force
```
u_j=-(I+C_1) C_j h, j>=2.
```
The conditions e(u_j)=0 are exactly e C_j h+e C_1 C_j h=0, one independent relation per j on its singleton and {1,j} quadratic coefficient. In characteristic two all E_j commute, so all other cross equations follow. Hence q^(m-n) choices of h for each nonzero a, and q^(m-n-1)(q-1) with nonzero top coefficient (the top coefficient is free subject to those relations, also for n=2 where it determines one singleton). Only u_1 can have a top coefficient in this adapted basis.

In alternating odd characteristic, for j,k>=2 distinct the difference C_k u_j-C_j u_k equals 2(I-C_1) C_j C_k h (with the stated order). Since I-C_1 is invertible, all C_j C_k h=0 for such j,k. Thus h supports only the empty subset, {1}, {j}, {1,j} for j>=2. Write
```
h=1+b w_1+sum_(j>=2)(c_j w_j+d_j w_1 wedge w_j).
```
The scalar equations are c_j=d_j. There are q^n choices of h, all satisfying (1). When n>=3 no top coefficient occurs; when n=2 the coefficient d_2 is arbitrary, so q(q-1) choices have nonzero top coefficient. Multiply each count by the q^n-1 nonzero a. This completes the exact graph counts and their contributions to E.

## 3. Dimension one: exact line extensions

Suppose K=Fh with the unique normalization e(h)=1, and write t_i=e C_i h. Invariance under D_i implies
```
u_i=beta_i h+s C_i h,   beta_i=a_i-s t_i.
```
Conversely with this form, the span of the x_i and h is closed iff the pure-exterior generator-product defects
```
r_ij=C_j u_i+s C_i u_j-a_j u_i-s a_i u_j
```
belong to Fh. The generated K is then Fh exactly when at least one defect is nonzero (otherwise the graph alone is closed). Expanding,
```
r_ij=(s-1)C_j C_i h-s t_i C_j h-t_j C_i h
     -(a_j beta_i+s a_i beta_j)h.
```
Denote the first three terms by R_ij. Thus the closure condition is R_ij in Fh.

### 3.1. Commutative odd characteristic

For i=j, R_ii=-2t_i C_i h. If t_i!=0, this forces C_i h proportional to h; nilpotence C_i^2=0 forces it to vanish, contradicting e C_i h=t_i. Hence all t_i=0, and all R_ij=0. Now r_ij=-2a_i a_j h. The line is generated iff a!=0. The normalized h is arbitrary with no singleton coefficients, giving q^(m-n-1) choices; top nonzero gives (q-1)q^(m-n-2) choices. Multiply by q^n-1. The representation is injective on line-generating tuples because h is their unique normalized K generator and a is recovered from the u_i.

### 3.2. Alternating odd characteristic

Let c=e C_j C_i h. The scalar of R_ij is -2c, so closure gives
```
-2 C_j C_i h+t_i C_j h-t_j C_i h+2c h=0.
```
Applying C_i gives 2c C_i h-t_i C_j C_i h=0. Applying C_j to this gives 2c C_j C_i h=0; if c!=0 this contradicts its scalar c. Thus c=0. Applying C_i and C_j to the closure equation now gives t_i C_j C_i h=t_j C_j C_i h=0. If t is zero, the closure equation itself gives all double contractions zero. If t_i!=0 for some i, all C_j C_i h vanish and the equation gives t_i C_j h=t_j C_i h for every j. Consequently all double contractions vanish in this case too. Thus h=1+w for a linear exterior vector w, with contractions t_i. Then R_ij=0 and r_ij=-(a_j t_i-a_i t_j)h. The line is generated iff a,t are linearly independent. There are (q^n-1)(q^n-q) ordered choices, and no top coefficient in any u_i for n>=2.

### 3.3. Characteristic two

Here R_ij=t_i C_j h+t_j C_i h has zero scalar, so closure says R_ij=0. If t=0 every defect is zero, hence K=0, not a line. Otherwise choose t_i!=0. The equations make every C_j h proportional to C_i h, and applying C_i plus anticommutation gives C_j C_i h=0, hence all double contractions vanish. So again h=1+w, and r_ij=(a_j t_i+a_i t_j)h. The line is generated exactly when a,t are independent, with the same count and no top coefficient.

These exhaust all dimension-one possibilities, proving O and the line contribution to E. Together with section 2 the table is complete. All tuples with zero top vector number exactly q^(N-n). By section 1 the only additional failures of full generation are the E small-K top-nonzero tuples; the claimed full generation count follows.

## 4. Validation and scope

[Exact Python replay](../sims/exact_exterior_strata_agent30.py) imports the earlier exact K-closure checker and additionally computes the independent contraction span. It exhausts all rank-two tuples over F_2 and F_3 for both signs, and checks 5200 random tuples of ranks 3–5. Exact rank-two counts (Z,O,g,E):
```
q=2, both signs: (20,6,186,6)
q=3, s=+1:      (3,24,5816,16)
q=3, s=-1:      (99,48,5784,48)
PASS exact formulas and split-contraction structure.
```
Total 18,834 tuples (13,634 exhaustive + 5,200 random). The proof is all-field analytic, not finite extrapolation, no full new Lean formalization. The earlier uniform free-spectrum asymptotic proof is unchanged, with the exact g replacing its coarse count. The exact dimension of the relatively free algebra on the exceptional parameter set and effective degree costs of localized tag interpolation remain open. No original ledger-count change; independent review and external priority pending.
