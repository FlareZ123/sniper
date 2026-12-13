# Linear extraction budget for subgroups of order divisible by nine

Agent 50, issue #4848, 2026-12-13. Conditional strengthening of [the order-nine rigidity lemma](order-nine-rigidity-agent50.md) (blob `20a63974a7342e00d0b0c7a16472a44a284e39f1`) under exactly the same minimum mixed-odd counterexample interfaces. In particular M>1125, m>=47, x=m+1, F(m)=1+floor(x^2/4), F(m-1)<M<=2F(m)-2<=x^2/2. We now use E_J<=7 for every order-nine subgroup J, established there without using this strengthening.

**Theorem.** No T subset S with
```
|T| <= max(27, m-ceil((m+1)/sqrt(3)))
```
has a subset-sum support containing a full affine coset of a subgroup whose order is divisible by nine. Thus the asymptotic forbidden extraction budget is (1-1/sqrt(3))m-O(1), about 42.26% of m instead of 25%.

## Lift and strengthened payment

It suffices to exclude a full affine J-coset with |J|=9. Lift the actual stabilizer of the remaining projected support modulo J to P>=J. P=G is impossible by fullness. Put h=|P|, q=[G:P], a=|S intersect P|. As in the preceding lemma, a+1<min(2sqrt(h),x/sqrt(q)); q>=3 is odd and h is an odd multiple of nine. Put c=max(0,m-a-t) if |T|<=t. Delete at most f=min(c,7) projected repeated terms modulo J: one representative per J-bin remains and at most h/9 terms occur in any nonzero P-bin. If fewer deletions are needed, the balanced-layer bound Q(c-f,h/9)+f is still conservative, since Q gains at least one per added term. Every intermediate projected support is aperiodic (a period would persist under the remaining additions), so restoration adds at least one per nonzero projected term. With e=min(c,1), we obtain
```
z >= max(Q(c,h/3+1), Q(c-e,h/3)+e, Q(c-f,h/9)+f).
C = q F(a)+(h-F(a)) z >= h z  when z<=q.
```
Either z>=q or C>=F(m) contradicts the counterexample. Here Q(c,b)>=1+c^2/(4b)+c/2 and Q(c,b)>=c+1.

## Fixed budget 27

For m>=108 the earlier quarter-budget lemma suffices. For 47<=m<=107 the exact scalar gate [OrderNineLinear50.py](../sims/OrderNineLinear50.py) tests the new bound at t=27. It uses h=9 mod 18, h<=(2F(m)-2)/3. For each h the least possible q is q0, the least odd integer >=max(3,ceil(1127/h),floor(F(m-1)/h)+1). Then F(a)<=min(h-1,floor((F(m)-1)/q0))=:A. The script considers exactly 0<=a<isqrt(4A-1); this is equivalent to F(a)<=A. For a lower bound z0 on z, the smallest non-full index is the least odd q>=max(q0,z0+1); if it exceeds min(floor((2F(m)-2)/h),floor((F(m)-1)/F(a))), there is no non-full case. Otherwise the payment is monotone in q and z, so checking q and z0 suffices. Output: 889 feasible scalar rows, minimum margin 6 at (m,h,a,q,z0)=(47,9,0,127,57), zero failures. This certificate uses Python integer arithmetic, not a Lean formalization.

## Linear budget

Assume m>=64 and t<=m-ceil(x/sqrt(3)), so m-t>=x/sqrt(3).

**Large lift: h>=3m/2.** Here q<=Q0=x^2/(3m) and
```
z >= c+1 > x/sqrt(3)-x/sqrt(q)+2.
```
If q=3 this gives z>2 and hence fullness. Otherwise q>=5, and the function x/sqrt(3)-x/sqrt(q)+2-q is concave in q, so it suffices to check q=5 and q=Q0 if Q0>=5. At five it is strictly greater than 17x/140-3>0, using 1/sqrt(3)>4/7 and 1/sqrt(5)<9/20. At Q0, using sqrt(3m)<=2m/9 for m>=64, it is strictly greater than
```
(4/7)x-2m/9+2-(m+2+1/m)/3
= m/63+4/7+4/3-1/(3m) > 0.
```
Thus z>=q.

**Smaller lift: h<=3m/2.** Put u=sqrt(h), B=m-t-6. Since m>=64, u<=m/6 and B>=x/sqrt(3)-6 >= (19/40)x (use 1/sqrt(3)>4/7 and x>=65). Hence B-2u>0. The origin bound gives c-7>B-2u. By the order-nine deduplication estimate,
```
h z >= 8h + (9/4)(c-7)^2 + (h/2)(c-7)
    > (9/4)(B-2u)^2 + (u^2/2)(B-2u)+8u^2
    = (9/4)B^2 - 9Bu + (17+B/2-u)u^2.
```
The coefficient 17+B/2-u is greater than 14+2/7+5m/42>=21. Completing the square gives
```
h z > (9/4)B^2-9Bu+21u^2
    >= (9/7)B^2
    >= (3249/11200)x^2 > 1+x^2/4 >= F(m).
```
For the last strict inequality x>=65 suffices. This is an analytic contradiction for every smaller lift.

For 47<=m<=63 the linear budget m-ceil(x/sqrt(3)) is at most 26 (monotone in m). The fixed budget covers it. This completes the proof.

## Scope

All inputs are conditional on the pinned E3/quarter and saturation interfaces from the preceding proof. The result is a structural strengthening, not an unrestricted original-problem solution. The 889-row finite gate is independent of the analytic large-m budget. A full affine coset of a subgroup of order divisible by nine contains an affine order-nine coset, so no additional lift hypothesis is needed. Independent review remains pending.
