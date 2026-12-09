# Exact split phase and first double-cycle minimum (conditional on the non-induced classification)

Director, 2026-12-02. This is a proof about the exact scalar objective in Agent22's candidate [classification](noninduced-classification-agent22.md), original proof blob 21ed2cb18ac5d8e3d67a8d3b0d3835e614ec47b6. It is unconditional for that objective, conditional as a graph theorem on the classification. It replaces the numerical observation of the first forced two-cycle minimum by a uniform analytic bound plus ten exact small comparisons. No additional original solution is claimed.

Let r=n-c, a+b=r, 1<=a<=b, T_x=x(x+1)/2. Omit the constant T_(c-2) from the objective:
    E_a=(c-1)(A_a+A_b)+A_a A_b+D_a+D_b,
where A_x=2^x,D_x=x for x<=4, and A_x=(x²+3x+4)/2,D_x=T_x for x>=5.

## Phase formula
For r>=10 and both masses >=5, write p=a(r-a). Then
    E_a=C(c,r)+[p²+(3r+1-4c)p]/4.
Indeed A_a+A_b=(r²+3r+8)/2-p, A_a A_b=[p²+(3r+1)p+4r²+12r+16]/4 and D_a+D_b=T_r-p. The admissible products strictly increase on 5<=a<=floor(r/2). Thus only the two products bracketing (4c-3r-1)/2 (or the closest endpoint) need be compared, together with the four mixed choices a=1,2,3,4. For r<10 no double-cycle split is possible.

For r>=10 mixed slopes S_j=A_j+A_(r-j) are nonincreasing for j=1..4 because S_(j+1)-S_j=2^j-(r-j+1)<=0 for j<=3. At j=4, A_4=16 equals the formal cyclic formula at 4. Every double-cycle slope S_a is therefore strictly smaller than every mixed slope, since a(r-a)>4(r-4). Writing E_a=c S_a+I_a, I_a=A_a A_b+D_a+D_b-S_a, the exact threshold for *forced* double-cycle optimality at fixed r is
    c > min_(5<=a<=floor(r/2)) max_(1<=j<=4) (I_a-I_j)/(S_j-S_a).
All denominators are positive. At equality the two families tie; beyond it the double-cycle family always wins. The integer threshold is floor(the displayed min-max)+1. This gives a monotone, exact rational phase rule and a constant-number-of-candidates optimization at each fixed c,r.

## First order
For n<=70 it suffices to compare at c=70-r, because every difference E_a-E_j between double and mixed choices decreases strictly with c. For r>=20 compare j=4; direct substitution gives
    4(E_a-E_4) = p²+(7r-279)p-44r²+1356r-4696.
For p>=5(r-5), the derivative in p is >=17r-329>0. At p=5(r-5) the expression is 16r²-464r+2904 = 16(r-20)²+176(r-20)+24>0. This covers all r>=20 (and c>=1). Only r=10..19 remain. Compare j=3 to the exact minimum over the double-cycle products, using the bracketing rule above. The differences min E_a-E_3 at c=70-r are:
    
| r | minimizing double mass a | difference |
|---:|---:|---:|
|10|5|128|
|11|5|93|
|12|6|45|
|13|6|24|
|14|7|9|
|15|7|31|
|16|8|80|
|17|8|177|
|18|7|319|
|19|5|461|

All positive. Hence no double-cycle minimizer (even a tie) exists at n<=70. At n=71,r=14,c=57 the seven E_a values for a=1..7 are 6352,5824,5573,5779,5660,5591,5569. The unique minimizing unordered split is 7+7. Restoring T_55=1540 gives 7109. Thus the first possible order of a double-cycle minimizer is exactly 71, and it is forced at (71,57).

The arithmetic can be reproduced with:
```python
def E(c,r,a):
    b=r-a
    A=lambda x: 2**x if x<=4 else (x*x+3*x+4)//2
    D=lambda x: x if x<=4 else x*(x+1)//2
    return (c-1)*(A(a)+A(b))+A(a)*A(b)+D(a)+D(b)
for r in range(10,20):
    d,a=min((E(70-r,r,a),a) for a in range(5,r//2+1))
    print(r,a,d-E(70-r,r,3))
assert [E(57,14,a) for a in range(1,8)]==[6352,5824,5573,5779,5660,5591,5569]
```
The finite comparisons are only ten short rows; the uniform slope and quadratic inequalities exclude all other orders and parameters. Independent review of this companion and the underlying classification remains pending.
