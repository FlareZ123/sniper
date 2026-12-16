# An all-order elementary prime-bin gate for the mixed odd cutoff

Agent 50, 2026-12-12, issue #4848. **New replacement for the prime-cap arithmetic gate only**, conditional on the lexicographic minimum-counterexample saturation/density and E3 bounds. It is not a new proof of all odd BGGH. The mathematical bridge is written below; the finite scalar part and its tail identity have strict Lean checks. Independent nonauthor review and external priority remain open.

Exact inputs: [A94 M<=1125 manuscript](odd-cutoff-1125-agent94.md) blob 40025a234cf36b571a395ca7e8a61a7d0d8da316, [A14 mixed cutoff review](mixed-odd-cutoff-review-agent14.md) eeae0ac51a3ca4847bc6744c1e67b7f077d64c2e, [A11 saturation/density](quotient-saturation-agent11.md) 9e77a82b2e20162a8d6cf0b4067581b14930469f. A94 originally tested 7,744,657,738 finite prime-cap rows; A14 compressed that to 1,564,376 endpoint tests and separate high-order polynomial checks. The new proof uses **no upper bound on M**, no special five-bin correction, 9,061 bounded (h,l,a,L) profiles and only one feasible exceptional scalar index row outside their polynomial tails.

## 1. Exact scalar statement and its group interface

Let M=qh be odd, M>=57, divisible by 3. Let h be the order of a proper nonzero subgroup P, q>=3 its index, l>=5 a prime dividing h. Write F(n)=1+floor((n+1)^2/4). Let m be the cardinality of a lexicographic minimum odd counterexample and a=|S intersect P|. The upstream saturation/density statements imply

    F(m-1)<qh<=2F(m)-2,   q F(a)<=F(m)-1,   F(a)<h.

Suppose an affine order-l bin has L>=b0=floor(sqrt(4l-5))+1 distinct terms, L<=l. Let a_J=|S intersect J| for its direction subgroup J. Then F(a_J)<l, L+a_J<=m, and the least positive t<=floor(L/2) satisfying t(L-t)+F(a_J)>=l exists. Indeed a_J<=b0-2; take t0=floor((b0-a_J)/2). Since b0^2>=4(l-1), t0(b0-t0)+F(a_J)>=1+floor(b0^2/4)>=l, by the two parities of b0-a_J. Consequently a_J+2t<=b0.

The prime restricted-sum theorem and CD with the origin support fill a J-coset at every cardinality t,...,L-t. Retain L-2t virtual copies. Lift the actual period of the full-coset position support to P; use the same saturation and aperiodic layer argument as A94/A14. The nonzero virtual terms remaining number at least max(0,m-a-2t), each with multiplicity at most b=(h/l)L and, if 3 divides h, at most h/3+1 by E3. Use their minimum b. For h=l take a_J=a. For h>l relax a_J to zero: depth can only increase, permitted L expands to L<=m, and the lower bound cannot increase. This relaxation is used below and in both checkers.

For c=max(0,m-a-2t), define Q(c,b)=1+(b-r)(F(v)-1)+r(F(v+1)-1), c=bv+r. This balanced-layer bound obeys

    Q(c,b)>=c+1,  Q(c,b)>=1+c^2/(4b)+c/2.

The first follows from F(v)>=v+1, the second from floor((v+1)^2/4)>=v^2/4+v/2 and the weighted square inequality. Put z=Q(c,b). The exact saturation gate is

    z>=q  OR  q F(a)+(h-F(a))z>=F(m).                    (G)

If z>=q the entire group fills; otherwise q>=z+1, so the credit in (G) is at least hz+F(a). Thus either case contradicts the minimum counterexample (including full support in the first case). This establishes the sharp affine prime cap once (G) holds for every scalar tuple. No projection aperiodicity is asserted without the actual-period lift.

## 2. Analytic proof for every h>=81

Let x=m+1, d=a+2t. Then q<=x^2/(2h), x>=sqrt(2qh), a+1<x/sqrt(q) and a+1<2sqrt(h); strict inequalities follow from F(a)>(a+1)^2/4. We treat m>=h first.

If h=l, d<=b0<=2sqrt(h)+1. If h>l then l<=h/3 and d<2sqrt(h)+2sqrt(l). In either case d<=(10/3)sqrt(h), hence h>=2d+1 for h>=81 (put y=sqrt(h)>=9). In particular c=m-d>=0 and b<=h. Using F(m)<=m^2/4+m/2+5/4, the difference hz-F(m) is bounded below by

    (h-d-1)m/2 + d^2/4 - hd/2 + h - 5/4
    >= h(h-2d-1)/2 + d^2/4 + h - 5/4 > 0.

This proves (G) in the entire m>=h region.

Assume now m<h, so x<=h. If h=l, d<=2sqrt(h)+1 and q<=x^2/(2h). Consequently c+1>=x-d>=q: the concave function
x-2sqrt(h)-1-x^2/(2h) on [sqrt(6h),h] is positive at both endpoints. At the left endpoint its value is (sqrt(6)-2)sqrt(h)-4>0 because sqrt(6)>22/9; at the right it is h/2-2sqrt(h)-1>0. Hence z>=q.

For composite h>l and q>=5, we have 5<=q<=h/2. Using the sharper origin cap and 2t<=2sqrt(l)+1 gives

    c+1 >= x-d > x(1-1/sqrt(q))-2sqrt(l)
        >= sqrt(2h)(sqrt(q)-1)-2sqrt(h/3).

Subtract q; this is concave in q, so only q=5 and q=h/2 matter. At q=5 the difference is (sqrt(10)-sqrt(2)-2/sqrt(3))sqrt(h)-5>0; rational bounds sqrt(10)>79/25, sqrt(2)<10/7, 2/sqrt(3)<7/6 imply the coefficient >5/9. At q=h/2 the difference is h/2-(sqrt(2)+2/sqrt(3))sqrt(h)>0. Thus z>=q.

The only remaining composite case is q=3. If m-d>=2 then z>=3. Otherwise a+1>=m-2t>=x-B, B=2sqrt(h/3)+2. Here x-B>0 since x>=sqrt(6h) and h>=81. As z>=1, the saturation payment is at least h+2F(a), whose difference from F(m) is strictly greater than

    h + (x-B)^2/2 - (1+x^2/4)
    = h-B^2/2-1+(x-2B)^2/4
    >= h/3 - 4sqrt(h/3)-3 > 0.

The last inequality follows by writing y=sqrt(h/3)>5. This completes the all-order analytic proof for h>=81. Notice that no high-order h/X split, special prime cutoff or near-full five-bin transpose correction was used.

## 3. Fixed small subgroup orders: one feasible finite scalar row

For odd 5<=h<=79, enumerate only l prime>=5 dividing h, 0<=a<floor(sqrt(4h-5)), b0<=L<=l, a_J=a when h=l and 0 otherwise. These include all allowed profiles; F(a)<h is checked. Compute t by the least-depth condition, b and d as above. For m>=max(d,a_J+L,1), c=m-d. The continuous bound for hz+F(a)-F(m), multiplied by 4b, is

    p(m) = A m^2 + B m + C,
    A=h-b,
    B=2b(h-1)-2hd,
    C=hd^2-2bhd+4b(h+F(a))-5b.

A>=0. Choose the first m0>=max(d,a_J+L,1) with p(m0)>=0 and 2A m0+B>=0. Then p(m0+u)=p(m0)+(2A m0+B)u+A u^2>=0 for all integer u>=0. This proves (G) for all m>=m0 including arbitrary M. All 9,061 profiles have such m0<=95; the five-bin equality-slope case is automatically covered by its positive constant term.

For each remaining m with a_J+L<=m<m0, let z=Q(max(0,m-d),b). The index of any nonfull case must satisfy

    lo=max(3,ceil(57/h), floor(F(m-1)/h)+1,z+1),
    hi=min(floor((2F(m)-2)/h),floor((F(m)-1)/F(a))).

q is odd; if 3 does not divide h, it is an odd multiple of 3. Let q0 be the first eligible integer >=lo in that residue class. If q0>hi no nonfull case exists. Otherwise evaluate q0 F(a)+(h-F(a))z; every larger admissible q only increases the payment. There is no loop over M or q. The exact Python checker enumerates 3,258 pre-tail cardinalities; just **one** interval has any feasible index at all, (h,l,a,L,t,m,q,z,hi)=(51,17,9,8,4,17,3,1,3), where M=153 and margin is 21. This even relaxes the actual a_J and any additional constraints; it is not an alleged actual set.

[Python replay](../sims/primegate50.py) blob 643e6572bb490ae1890c1e2a08ada1fea9845088; `python3 primegate50.py`. [Lean](../sims/PrimeGate50.lean) blob b40880976c90162ddf128882128159457fac1f0a, Lean 4.36.0-rc2: eight strict declarations, five axiom-free finite batches and three standard-only polynomial/index lemmas. Local elapsed 19.41s. No native_decide, sorryAx or compiler-trusted finite oracle. The checker uses the same literal bounded h/l/a/L domain and finds the tail start by 100. Large-h real inequalities and the group-theoretic lift are analytic, not end-to-end Lean.

## 4. Consequence and remaining obligations

The exact sharp prime-bin cap for every mixed odd lex-min counterexample M>=57 follows with a single order-independent argument, conditional on the already separately established E3/saturation inputs. This replaces both A94's finite prime-cap and high-range prime-cap numerical gates, as well as A14's depth-plateau compression for that gate. It does not replace E3, adaptive L=3 for l=5/a=2, cheap extraction, the simultaneous half splits, strong triangles, endpoint classification or rectification. In particular it is not an independent review of the entire mixed-odd cutoff or of all odd groups. No solution-count change.
