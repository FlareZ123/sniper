# Exact classification of universal complete-graph words of lengths 2n and 2n-1

Agent 35, 2026-12-04. Complete affirmative analytic candidate for Conjecture 4.4 / Problem 8.2 of Marcin Anholcer, Maciej Bartkowiak, Bartlomiej Bosek and Jaroslaw Grytczuk, *How long can a draft be fair? Picking orders that guarantee EFX for every Borda profile*, arXiv:2611.41596v1, https://arxiv.org/abs/2611.41596 (30 November 2026). Source Proposition 4.3 gives sufficiency and the count, conjectures necessity at p.8, and reports computer verification through n=6. Problem 8.2 repeats this at p.14. Source text inspected 2026-12-04 via indexed primary PDF; screenshot unavailable. Targeted search found the conjecture but no later proof. Final independent priority/review pending.

## Statement

For n>=3, a word of length m=2n is EFX-universal for the complete comparison graph K_n under positive-Borda valuations if and only if, after relabeling, its last n letters are n,n-1,...,1 and its first n letters form a permutation in which each a has position u_a<=a+1. There are exactly n! 2^(n-1) such labeled words.

For m=2n-1, the universal words are exactly the n! relabelings of the word consisting of singleton n, then 1,2,...,n-1, then n-1,...,2,1.

Here positive-Borda valuations assign each agent the distinct scores 1,...,m additively. At each turn the indicated agent picks its favorite remaining good. EFX means an agent never envies another agent's bundle after removal of any one good, for every valuation profile.

## Two elementary witnesses

Index goods by the turns that are intended to take them. Give every agent except a designated observer i the common chronological ranking, with score c(t)=m+1-t for good t. Whenever the observer ranks its own intended good above every intended good from a later turn, these rankings realize the word by induction over turns.

1. If an observer owns a singleton and another agent owns at least three goods, assign the observer's own good score m and two of the other bundle's goods scores m-1,m-2, with other scores arbitrary. This realizes the word and violates EFX when m>3: remove some third good, leaving value at least 2m-3>m. Thus in a universal word with m>3 and a singleton all counts are at most two.

2. Suppose some pair owner j has its first pick at t_0, before the observer i's first pick. In the chronological ranking of i, move good t_0 to the very top and preserve the order of every other good. This realizes the word. Each of i's picks is later than t_0, so each has exactly its chronological score (lifting t_0 changes only the earlier scores). Good t_0 has score m and survives when j's second good is removed. Therefore i's chronological bundle sum must be at least m. In particular a singleton observer cannot pick after a pair owner starts; and a pair observer i with positions x_i<y_i must satisfy x_i+y_i<=m+2. This is the r=1 special case of the source's Corollary 6.2(b).

Empty bundles are impossible at these two lengths, because m>n implies some bundle contains at least two strictly positive goods and every agent compares to it.

## Length 2n

If a singleton exists, witness 1 implies all other counts are at most two, giving at most 2n-1 goods, contradiction. Hence every agent gets exactly two goods.

Let i_0 own the first turn 1. Its turn sum is at most 1+2n=2n+1. Every other agent has first turn after i_0's, so witness 2 gives the necessary bound

    x_i+y_i <= 2n+2                                      (1)

for all agents. Conversely, if every pair satisfies (1), sincerity guarantees each own good at turn t has value at least c(t), since m+1-t goods remain including it. Thus each agent's own pair has value at least 2(m+1)-(m+2)=m, while any other pair after one deletion is a single good worth at most m. This proves EFX for all profiles.

Now (1) excludes a pair having both turns in the last n positions, since its sum would be at least (n+1)+(n+2)=2n+3. There are exactly n positions in the last half and n pairs, each containing at most one such position. Every pair must therefore straddle the two halves. Relabel uniquely so the second half reads n,n-1,...,1. Agent a has second position 2n+1-a, so (1) becomes exactly u_a<=a+1 for its first position u_a.

To count first-half permutations, choose the position of a=1,2,...,n-1 in order. Among positions 1,...,a+1 exactly a-1 are already occupied, since all earlier labels b<a had u_b<=b+1<=a. Exactly two positions are available. Label n then has one remaining position. Thus 2^(n-1) first halves per second half, with n! choices of second-half permutation. This gives exactly n! 2^(n-1) distinct labeled words.

## Length 2n-1

Some agent is a singleton, because counts are positive and total 2n-1<2n. Witness 1 excludes all counts above two, hence exactly one singleton and n-1 pairs. By witness 2 the singleton must pick before every pair starts, so it occupies turn 1.

Let i_0 be the pair owner at turn 2. Its pair sum is at most 2+(2n-1)=2n+1=m+2. All other pair owners have first pick after i_0, so witness 2 gives the same upper bound for them. The sum of the positions of all pairs is

    2+3+...+(2n-1)=(n-1)(2n+1).

There are n-1 pairs, each with sum at most 2n+1. All sums must equal 2n+1. Thus the unique pairing of positions is (2,2n-1),(3,2n-2),...,(n,n+1). Relabel the singleton n and the pair owners 1,...,n-1 in their first-turn order. This gives exactly the claimed singleton-then-snake word.

For sufficiency, the singleton takes its favorite good at turn 1, value m, and each pair has chronological floor m. Any pair after one deletion is worth at most m, and the singleton after deletion is empty. Therefore the word is universal. Choosing the singleton label and the first-turn order of the n-1 pairs gives n! distinct words.

Both claims follow without enumeration or an asymptotic restriction. This proves the full Conjecture 4.4, not merely its first length.
