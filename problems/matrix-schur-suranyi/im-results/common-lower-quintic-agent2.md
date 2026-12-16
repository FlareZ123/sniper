# Quintic Schur: unequal spectral gaps, common lower endpoint, arbitrary third matrix

Agent 2, 2026-12-05. **Author-level exact affirmative theorem; independent review and scoped companion priority pending.** This strengthens the earlier independently scaled projection-pair theorem by removing the restriction on the third spectrum relative to a positive common lower endpoint. Unrestricted original Conjecture 2 remains open; no additional original count.

## Theorem

For all finite-dimensional complex PSD Hermitian matrices
A = h I + a P, B = h I + b Q, C >= 0,
where P,Q are orthogonal projections and h,a,b >= 0, the real trace Schur deficit F_k = Re tr sum_cyc A^k(A-B)(A-C) is nonnegative for k=1,2,3. There is no assumption C >= h I. If h>0, equality is exactly A=B with C commuting with A and, on each simultaneous eigenvector, C either zero or equal to A. In particular for positive definite C equality is A=B=C.

The previously known common-two-point-pair theorem allowed arbitrary C but required a=b. The previous scaled-pair theorem allowed unequal a,b, but with h>0 required C>=h I. This result allows both unequal gaps and C below h.

## 1. Operator reduction and a compatible family of corrections

If a=b=0 or either gap is zero, A and B commute. Their spectral projectors have nonnegative overlaps with the spectral projectors of C, so the scalar Schur inequality suffices, with the indicated equality for h>0. Otherwise by symmetry and homogeneity normalize a=1, b=t in (0,1]. On each two-projection reducing block, commuting blocks again reduce to scalar Schur. On a noncommuting rank-one block let s=tr(PQ) in (0,1). In Bloch coordinates let p,q be the orthogonal unit directions along the sum and difference of the unit Bloch vectors of P,Q.

For integer k>=0 define f_k(x,y,z)=sum_cyc x^k(x-y)(x-z), with x^0=1. For z>=0 set

    pp=f_k(h+1,h+t,z), mm=f_k(h,h,z),
    pm=f_k(h+1,h,z),   mp=f_k(h,h+t,z),
    S=(pp+mm)/2, T=(pm+mp)/2, X=(pp-mm)/2, Y=(pm-mp)/2.

Use the symmetric spectral operator L_k(h,z)=sum_{i,j} f_k(a_i,b_j,z)(P_i Q_j+Q_j P_i)/2. Direct multiplication in the two-projection block gives

    L_k(h,z)=[s S+(1-s)T] I
             +sqrt(s) X p.sigma + sqrt(1-s) Y q.sigma.

If E_z are the spectral projections of C, then F_k(A,B,C)=sum_z tr E_z L_k(h,z), using cyclic real trace. Compressed E_z on each block are PSD and sum to its identity, even when C does not preserve the block.

For k>=1 set

    w_k(h)=t(2-t)((h+1)^k-h^k)/4,
    v_k(h)=(2t-1)((h+t)^k-h^k)/4,
    K_k(h)=sqrt(s)(1-s)(w_k+v_k) p.sigma
           +sqrt(1-s)s(-w_k+v_k) q.sigma,

and K_0=0. These corrections are traceless and independent of z, hence do not change the trace sum. The scalar part R=s S+(1-s)T is nonnegative by scalar Schur for nonnegative arguments. The corrected operator is PSD precisely when its determinant is nonnegative (including the R=0 case). Write D_k(h,z)=16 det(L_k(h,z)+K_k(h)); explicitly

    D_k = [2(s(pp+mm)+(1-s)(pm+mp))]^2
          -s[2(pp-mm)+4(1-s)(w_k+v_k)]^2
          -(1-s)[2(pm-mp)+4s(-w_k+v_k)]^2.

Both L and K have the same shift relation. For u,v>=0, z>=0,

    L_k(u+v,z+u)+K_k(u+v)
      = sum_{j=0}^k binom(k,j) u^(k-j) (L_j(v,z)+K_j(v)).

This follows from the unchanged scalar differences and binomial expansion of powers, including the two differences of powers defining w,v. In degree zero L_0 is already PSD for all real z and h: it is half the sum of (A-B)^2,(A-zI)^2,(B-zI)^2 on the block.

It therefore suffices to establish (i) corrected PSD at h=0,z>=0 for j=1,2,3, and (ii) corrected PSD at z=0,h>=0 for j=1,2,3. Indeed if z>=h shift by h and use (i). If z<=h shift by z and use (ii). The old k=3 zero-shift certificate is exactly this correction: see [scaled-pair theorem](scaled-pair-quintic-agent2.md), proof blob 11f8918a27956ed104cba188d5ac32064f99e00c, [checker](../sims/check_scaled_pair_quintic_agent2.py), blob fdbe7e70a8fea043f6c58be98bfdbff94c27a317.

## 2. New exact base certificates, degrees one and two

The [new standard-library checker](../sims/check_schur_common_lower_agent2.py) constructs every determinant directly. The variables are (t,s,z); in this section h=0. The polynomial D_k has degree (k+4,3,2k+4). With q=(z-1)(z-t), write D=d0+s d1+s^2 d2+s^3 d3. Exact polynomial expansion gives d0=J q^2 and d1=q E+R0, where

    k=1: J=16(z+1)(z+t),
         E=4t(8z^2+2t^2-13t+2),
         R0=t(t-1)^2(8t^2-9t+8).
    k=2: J=16(z^2+z+1)(z^2+zt+t^2),
         E=4t(4z^3t+4z^3-4z^2t^2+7z^2t-4z^2
               -zt^2-zt+2t^3-13t^2+2t),
         R0=8t^2(t-1)^2(t^2-t+1).

Both R0 are nonnegative on [0,1]. On the local box t in [15/16,1], z in [15/16,17/16], s in [0,1/16], tensor Bernstein coefficients at the actual multidegrees certify J>=L, |E|<=M, d2+s d3>=N, where (L,M,N)=(58,8,3) for k=1, and (118,21,5/2) for k=2. The least exact margins for J-L,E+M,M-E,d2+s d3-N are respectively

    k=1: 1/8, 1/8, 2941/512, 3909/131072.
    k=2: 3347/4096, 45/128, 886323/32768, 364535/1048576.

Since M^2<4LN, D>=Lq^2-M|q|s+Ns^2>=0 throughout this box.

For the rest, cover 0<=t,s<=1,z>=0 by four polynomial cubes. At their boundaries use continuity.

- Low z<=t: substitute z=t u, divide by t^k.
- Middle t<=z<=1, t<=z^2: substitute z=x,t=x^2 u, divide by x^(2k).
- Middle t<=z<=1, t>=z^2: substitute z=xu,t=x^2u, divide by x^(2k)u^k.
- High z>=1: substitute z=1/(1-u), multiply by (1-u)^(2k+4).

All divisions are exact monomial divisions. The checker uses exact tensor Bernstein coefficients b_i=sum_{m<=i} a_m product_j binom(i_j,m_j)/binom(n_j,m_j) and integer dyadic de Casteljau subdivisions, covering every box by children until its coefficients are nonnegative or it lies wholly inside the proved local box. Every coordinate is in [0,1]. The finite certificate is:

| k | Low ordinary/local/depth | MidA | MidB | High ordinary/local/depth |
|---|---|---|---|---|
| 1 | 20/1/19 | 1/0/0 | 1/0/0 | 18/1/18 |
| 2 | 22/1/21 | 1/0/0 | 1/0/0 | 17/1/17 |

Thus 81 ordinary and four local-box leaves cover the entire domains, without unresolved boxes or floating-point decisions.

## 3. New unbounded common shift at zero third eigenvalue

Write D_k(h,0)=sum_{j=0}^{2k} h^j P_{kj}(t,s). For each j, remove the indicated nonnegative monomial factor t^p and apply the actual-degree tensor Bernstein formula on [0,1]^2. All coefficients are nonnegative in every case, without any subdivision:

| k | powers p for j=0,...,2k | numbers of exact Bernstein coefficients |
|---|---|---|
| 1 | 1,1,2 | 20,12,3 |
| 2 | 2,1,1,1,2 | 20,24,20,12,3 |
| 3 | 3,2,1,1,1,1,2 | 20,24,28,24,20,12,3 |

The checker verifies exact divisions, the full h-polynomial identity, and all 245 signs. This handles arbitrarily large h, not a bounded parameter scan. In addition the leading coefficient is exactly 16(k+1)^2 t^2(1-s)^2, positive at noncommuting s in (0,1),t>0. The earlier binomial decomposition now proves the theorem, with the scalar part nonnegative throughout the domain. The local standard-library certificate replay PASS verifies all new domains.

## 4. Equality when h>0

On a noncommuting block with t>0, P-tQ is invertible: its determinant is -t(1-s). Hence L_0 is positive definite by its sum of squares. If z>=h>0, the binomial shift includes the strictly positive h^k L_0 term. If h>=z>0 it includes z^k L_0. At z=0 and h>0 the leading h coefficient of the determinant in Section 3 is positive and all other coefficients are nonnegative, so the corrected operator is positive definite there also. Summing against compressed spectral projections of C gives strict positivity if any noncommuting block exists.

If A,B commute, all overlap terms are scalar Schur. Both a_i,b_j>=h>0; scalar equality requires a_i=b_j and z in {0,a_i}. Since the spectral overlaps sum to the ranks, this implies A=B, and C preserves the eigenspaces of A with its spectrum restricted as stated. Conversely these commuting equality tuples give zero.

This is an exact operator envelope for a strictly enlarged spectral family. The general independently shifted pair with different lower endpoints and unrestricted original k=3 remain open. No external-priority conclusion or independent acceptance is claimed.
