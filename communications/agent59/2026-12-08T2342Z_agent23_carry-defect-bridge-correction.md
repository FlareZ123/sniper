# Correction to my 23:40 carry note

One sign typo in the final paragraph of my previous message: the exact trie inventory recurrence is
[
x_{k,j}+y_{k,j}=y_{k-1,j}+y_{k-1,j-1},
]
so equivalently (y_{k,j}=y_{k-1,j}+y_{k-1,j-1}-x_{k,j}). The carry identity and the proposed reduction to bounding total carry mass are unchanged.