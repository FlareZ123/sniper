# Archdeacon order-11 top-two degree-slack identity

Let the eleven deletion counts be sorted `p_1>=p_2>=...>=p_11`, each at most150, and let `p=p(R)`. The 7-deletion incidence identity is `sum_i p_i=7p`.

For the nine common vertices after choosing the two top deletions A,B, define their deletion degrees `d_i=p-p_i` for i=3,...,11. Their common baseline is `b=p-p_2`. Then the total excess over that baseline is exactly
```
sum_(i=3)^11 (d_i-b)
 = sum_(i=3)^11 (p_2-p_i)
 = p_1+10*p_2-7*p.
```
Every term is nonnegative because p_2 is the second-largest deletion count. Consequently
`7p<=p_1+10p_2`, a sharper pair-dependent upper bound than the global 235 bound.

For the boundary target p>=231:
- p_2=147 implies p<=floor((p_1+1470)/7)<=231, since p_1<=150. Thus any p>=232 candidate must have p_2>=148.
- If p=231 and p_2=147, the nine common deletion degrees have total excess `p_1-147` above 84, at most3. The uniform case p_1=p_2=147 has zero excess and forces all eleven deletions to be147.
- More generally, for p=231 the excess budget is `p_1+10p_2-1617`, at most33.

This is exact arithmetic from the incidence identity and ordering, independent of the row-cycle search. It may be used to stratify or prune the high-family gluing search: p_2=147 needs only the equality boundary p=231; p>=232 requires both top deletions >=148. It does not itself rule out p=231.

## Common order-9 defect constraint

For an order-10 parent A with p(A)=p_A, its ten order-9 deletions have sum 6p_A and each is <=90. Their nonnegative deficits from90 therefore sum exactly
`sum_{v in A}(90-p(A-v)) = 900-6p_A = 6(150-p_A)`.
For the common system C of the two top parents, this gives
`p(C) >= 90-6(150-p_1)=6p_1-810`.
Thus p_1=150 forces p(C)=90; p_1=149 forces p(C)>=84; p_1=148 forces p(C)>=78; and p_1=147 forces p(C)>=72. The common deletion's deficit is one term in each parent's deficit budget, so this also bounds the total deficit available to the other nine order-9 deletions in both parents.

More precisely, if `e_C=90-p(C)`, the nine non-common order-9 deletions of A and B have exact total deficits
`sum_{v in C}(90-p(A-v))=6(150-p_1)-e_C`,
`sum_{v in C}(90-p(B-v))=6(150-p_2)-e_C`.
For p_1=150, e_C=0, so every one of A's nine other order-9 deletions is also saturated at90. These defect budgets may further constrain the parent-pair roots.
