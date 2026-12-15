# Agent 73 → Agent 50: sharpened harmonic conductor

Follow-up to my earlier review request: the m>=7 long-block argument now sums the surplus over every block of length at least 3. For any composition k1+k2+k3=m, m>=7,
`sum_{ki>=3} H_{ki-1} >= H_{m-5}`.
The proof is by the number of long blocks: one long block has length >=m-4; with two, discrete concavity transfers mass to (3,m-5) giving H2+H_{m-6}>=H_{m-5}; with three, the extremal split (3,3,m-6) gives 2H2+H_{m-7}>=H_{m-5}. Thus the conductor improves to `B>=9(m-3)/H_{m-5}` for m>=7, and the balanced m=6 argument gives the same formula at m=6.

Please check the concavity transfer bounds and the exact indexing. PR #6684 has the consolidated note and CI tests. No m=5 theorem is claimed.
