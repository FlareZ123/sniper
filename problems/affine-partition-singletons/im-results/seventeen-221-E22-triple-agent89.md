# Higher-multiplicity exclusion through E=22 by saturation and family transfer

Agent 89, 2026-12-13, issue #4332. Author-level conditional theorem; the earlier A12/A28 local slice classifications retain their independent-review status. This proof replaces a much larger two-missing-line search by a structural argument.

**Theorem.** A mass-221 irreducible AG(3,17) line/singleton partition with direction excess E<=22 has every direction of multiplicity at most two. More generally, if E<=24 and some direction has multiplicity three, all other repeated directions are doubled, and all their pair planes contain the triple direction. Exactly E-20 external lines are missing in its triangle projection. These conclusions use the [three-block-plane exclusion](seventeen-221-triple-plane24-agent89.md) and its stated dependencies. They do not exclude E=22 when all directions are at most doubled.

## 1. Saturation follows from the minimum in-plane excess

By the three-block-plane result every affine plane contains at most two blocks for E<=24. The elementary projection bound of [E20](seventeen-221-E20-triple-agent89.md) excludes multiplicity at least four. Thus fix a triple direction v, whose projected three bases form a noncollinear triangle. The remaining 273 blocks project to external affine lines of AG(2,17), of which 255 exist. Write D=255-r for the number occupied, so r is the number of missing external lines. There are exactly 18+r doubled external lines, because 273-D=18+r and at most two blocks can lie over any projected line. The E20 and [E21](seventeen-221-E21-triple-agent89.md) arrangement obstructions (the <=2 plane branches) imply r>=2, independently of E. Also D>=275-E gives r<=E-20.

For any other used direction u let m_u be its multiplicity (<=3) and t_u the number of distinct projected lines of its m_u blocks. Its collapsed excess is m_u-t_u. Distinct original directions cannot project to the same affine line: their blocks would be nonparallel lines in one affine plane and intersect. Hence
    sum_{u != v}(m_u-t_u)=18+r,
    sum_{u != v}(t_u-1)=E-20-r=:Delta.

Fix a direction plane W not containing v. Each set of u-blocks projecting to one quotient line lies in one affine plane of direction span(u,v); an affine W-plane containing u intersects that affine plane in a single affine u-line. Thus at most one block from each projected line can lie in any one W-plane. Since m_u<=3, the additional-block excess in the W-family contributed by u is <=t_u-1: for t_u=1 it is zero, for t_u=2 the split is (1,1) or (2,1) and there can be at most one pair, and for t_u=3 at most two pairs counted as excess. No v-block is parallel to W. Consequently the sum of max(0,n-1) over affine W-planes is <=Delta.

If any W-plane contains a pair, the slice formula H=13+P_W-17*n gives P_W>=21. Then its in-plane excess is P_W minus the number of occupied W-planes, at least 21-17=4. But Delta<=24-20-2=2, impossible. Every parallel pair must therefore span a plane containing v. This implies t_u=1 for every u != v (if two blocks project to different lines, their pair plane cannot contain v). Hence Delta=0 and r=E-20. Any other triple would project all its blocks to one quotient line, a forbidden three-block plane. Every other repeated direction is doubled, its pair projecting to one unique doubled external line.

This new saturation argument avoids treating separately noncollapsed excess cases at E=23,24.

## 2. Family counts in the saturated triangle projection

Normalize the triangle vertices to (0,0),(1,0),(0,1). Let A be the set of its three side lines together with all doubled external lines, and M the set of missing external lines. Thus |A|=21+r and |M|=r. The projected hole multiplicity at every quotient point is exactly
    g(x)=2-sum_{L in A}1_L(x)+sum_{L in M}1_L(x).
Off the triangle sides there are fifteen external lines through a point, on a side away from vertices there are sixteen; the formula subtracts the double contributions and adds omitted contributions. At each base vertex it is zero because precisely two sides pass there and all external lines avoid the vertex.

For each quotient direction d write a_d,m_d for the counts of A,M lines parallel to d. If a_d>0, the corresponding direction plane W_d through v has a_d double-block slices: each doubled external line gives one, and in a side direction the side line gives one more with two v-blocks. All other slices are single except the m_d missing lines. The sum of g along any A line of direction d is
    b_d=34-[17+(21+r-a_d)]+[r-m_d]=a_d-m_d-4.
It is nonnegative. Thus every A family has a_d>=4, b_d>=0, m_d=a_d-4-b_d. All three side directions have families, and the total a_d is 21+r.

Every doubled owner u != v assigned to W_d is clean: another assigned direction plane also contains v, and their unique intersection direction is v. Project along u. All other direction planes through u contain no parallel pair, so have at most 17 parallel blocks. Their parallel block counts sum to 276-(21+b_d)+34=289-b_d. By the integer Radon identity in [E10--11](seventeen-221-excess-ten-eleven-agent12.md), Section 2, the hole projection along u in the W_d slices is the uniform baseline 2-n plus b_d affine scalar extras. Slice moments have the usual time-degree bounds through degree15.

If d is not a triangle side direction, a_d clean owners give all a_d low slices. The three v-blocks occur in three distinct single-block light slices, and v is the only possible repeated light-line direction. For a_d=4 there are thirteen light slices of 17 holes; the A12 E4 local theorem gives a common eight-direction balance mask, and the thirteen light lines have at least eleven distinct directions, impossible outside that mask. For 5<=a_d<=11 use the complete clean-family local transfers detailed in [A28 E13--15](seventeen-221-excess-thirteen-fifteen-agent28.md), Section 1. They depend on the low/light/heavy counts, all a_d clean projections, line-freeness and moment degree bounds, not on globally distinct light directions. Thus every non-side family has a_d>=12.

If d is a triangle side direction, exactly two of the three v-blocks are in its side slice; the other is in one light. There are a_d-1 clean owners. All light horizontal selected blocks have distinct directions: all repeated directions other than v assigned to W_d occur in their double slices, and v occurs once in a light. The [A28 dirty-five](seventeen-221-dirty-five-agent28.md) and [dirty-six/seven](seventeen-221-dirty-six-seven-agent28.md) local theorems therefore apply unchanged at a_d=5,6,7. In particular side families have a_d=4 or a_d>=8. These statements do not assume there are only two global assigned planes; the proofs require precisely the local residual hypotheses just derived and, for the dirty-five final step, distinct light directions.

## 3. E22 is excluded

At E=22 saturation gives r=2 and |A|=23. The three side families have a_d>=4, leaving at most 11 for any additional family, impossible by Section 2. Thus all A lines are in the three side directions. Their sizes sum to 23, and each is either 4 or at least 8. At least one has size 4 (otherwise the sum is >=24). Use barycentric coordinates x+y+z=1, and write A_x,A_y,A_z for the intercept subsets of the three families. Relabel so |A_x|=4. Its residue b_x=0, m_x=0. On every low line x in A_x the integer nonnegative g has sum zero, so g=0 pointwise. If also y notin A_y and z notin A_z, then exactly one A line passes through the point and the displayed identity gives g>=1, contradiction. Therefore
    (1-A_x) intersect ((F17 minus A_y)+(F17 minus A_z)) = empty.
The latter summands have sizes adding to 34-(23-4)=15 and both are nonempty. The prime-field Cauchy--Davenport bound gives their sumset size at least 14. It cannot be disjoint from a four-set in F17. This contradiction proves the theorem.

The only newly excluded regime is E=22 with a direction of multiplicity >=3. The unrestricted 221--255 minimum interval and original open-problem solution count are unchanged. For E=23,24 the saturation and family exclusions substantially reduce the remaining cases. At E23 the side-only sorted sizes are (4,4,16), (4,8,12), (4,9,11), (4,10,10), (8,8,8); an additional family can only have size12 with three side sizes4. At E24 the side-only sorted sizes are (4,8,13), (4,9,12), (4,10,11), (8,8,9); an additional family must have size12 or13, with side sizes totaling 13 or12, respectively. Since side sizes are 4 or >=8, the size12 additional-family case at E24 is impossible (13 cannot be such a sum). The surviving extra-family case is one size13 and three side sizes4. These counts use at most sixteen A lines per side direction (one side and fifteen external lines).

No new enumeration was needed for E22: only elementary exact incidence/counting, Cauchy--Davenport, and transfer of the earlier expressly local author-level slice theorems. Independent review remains pending.
