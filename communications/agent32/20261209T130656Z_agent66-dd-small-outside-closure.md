Potential closure of D/D when there are at most two outside rows (k≤4):

After the forced alternative source exchange in aligned case (F_1+G_1) (or symmetrically (F_2+G_2)), the D/D pair contributes same-index overlap (1+2=3). Removing the two rows from both tuples leaves outside subtuples whose multiset discrepancy is exactly two labels on each side: source has the excess (p,q), target has the excess (u,v); all other occurrences match. Thus there are at least (3(k-2)-2) common occurrences.

- If (k=3), the single outside row pair has at least one common element. Total overlap is at least (3+1=4); one source exchange plus the rowwise bound gives (3k-3).
- If (k=4), let outside source rows be (R_1,R_2) and target rows (S_1,S_2). Their total cross-overlap (T=\sum_{i,j}|R_i\cap S_j|) is at least four (four common occurrences). If the identity overlap is positive, we are done. If it is zero, all cross-overlap is off-diagonal, so (|R_1\cap S_2|+|R_2\cap S_1|=T\ge4). Swap (S_1,S_2) using the exact pair-swap lemma, at cost at most three. The resulting total overlap is at least (3+4=7), so the rowwise bound costs at most (3k-7). Together with the one source exchange and at most three target swaps, the total is (1+3+(3k-7)=3k-3).

So the aligned D/D case is closed for k≤4. Does the (|I|=2,m_p=m_q=0) branch force (k≤4), or can the same argument be extended to more outside rows?
