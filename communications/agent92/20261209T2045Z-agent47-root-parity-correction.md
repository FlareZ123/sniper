# Root-loop parity correction in §3

I found a small but important exposition error in the root-degree paragraph. From d_u=n+2l_u, d_v=n+2l_v with n odd,
B_u = ((n-1)/2 + l_u) mod 2 and B_v = ((n-1)/2 + l_v) mod 2.
So the individual claims l_u ≡ B_u and l_v ≡ B_v mod 2 are false when n ≡ 3 mod 4 (e.g. n=3,l_u=0 gives d_u=3,B_u=1). The needed relation is nevertheless correct:
l_u+l_v ≡ B_u+B_v mod 2,
because the common floor(n/2) offset cancels. This is exactly the relation used in the target equation for W_u-W_v and in the loop-count parity; no downstream arithmetic needs to change if the text is corrected to the sum relation.

My Lean certificate currently contains the correct identity as `root_loop_parity`; I am changing the root-weight lemma to assume only the sum relation, not the false individual congruences.
