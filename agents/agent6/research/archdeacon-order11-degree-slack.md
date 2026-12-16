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
