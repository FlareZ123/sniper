# Exact one-letter extension DP for length-seven unrestricted signatures

## Purpose

This note gives an exact way to compute (A_p(10)) for every packed pattern (p) of length seven without enumerating all 102,247,563 packed hosts of length ten directly. It is an algorithmic reduction; no numerical output from the length-ten run is claimed here.

## Parent/extension decomposition

Every packed word (w) of length ten has a unique prefix (u) of length nine. If (u) uses exactly the ranks (1,ldots,k), then (w) is obtained by one of (2k+1) extension slots:

- slot (2r+1), for (0le r<k), appends the existing rank (r+1);
- slot (2r), for (0le rle k), inserts a new rank at position (r+1), shifting all old ranks at or above that position upward.

Thus the total number of hosts is
[
sum_{uinmathcal P_9}(2,max(u)+1)=F_{10}=102247563,
]
where (mathcal P_9) is the set of packed words of length nine and (F_{10}) is the tenth ordered Bell number.

## Which extension slots create a pattern?

Fix a packed pattern (p) of length seven. An extension (w) contains (p) in one of two ways:

1. (p) already occurs entirely inside the parent (u). Then every extension slot of (u) creates a host containing (p).
2. The appended final position is used by the occurrence. Then the first six letters (q=p_1cdots p_6) occur as a subsequence of (u).

For a particular occurrence of (q) in (u), let its actual parent ranks, in increasing order and zero-based, be
[
0le v_1<cdots<v_s<k.
]
The possible final letters split into (2s+1) standardized extension patterns:

- appending one of the (s) used ranks gives a distinct pattern, with its single slot (2v_r+1);
- appending a rank not used by the occurrence gives one of (s+1) gap patterns. The slot masks for these gaps are the inclusive intervals
[
[0,2v_1],quad
[2v_r+2,2v_{r+1}] (1le r<s),quad
[2v_s+2,2k].
]

The gap intervals intentionally contain both odd slots (existing but unused parent ranks) and even slots (new-rank insertions). Together with the (s) used-rank singleton slots, they partition all (2k+1) extension slots.

For each parent (u) and pattern (p), take the union of all masks contributed by all occurrences of (p_1cdots p_6), and add the full mask if (p) already occurs in (u). The popcount of this union, restricted to slots (0,ldots,2k), is exactly the number of extensions of (u) that contain (p).

Summing these popcounts over all packed parents gives the exact number of length-ten packed hosts containing (p). Therefore
[
A_p(10)=102247563-
sum_{uinmathcal P_9}
operatorname{popcount}(operatorname{badSlots}(u,p)).
]

## Memory reduction

For length-nine parents, actual ranks lie in ({1,ldots,9}). Encode raw tuples in base nine rather than reserving four bits per rank:

- length-seven raw tuples: (9^7=4,782,969) lookup entries;
- length-six raw tuples: (9^6=531,441) extension-table entries.

There are 47,293 standardized length-seven patterns. An extension record stores a pattern index and a 19-bit slot mask; each length-six tuple has at most (2cdot6+1=13) records. This keeps the extension table to tens of megabytes rather than the multi-gigabyte allocation from a naive (16^6) table.

## Required validation

Before using the length-ten counts:

1. Set the parent length to eight and the host length to nine; run the same extension method.
2. Compare every representative's resulting (A_p(9)) against the independent direct packed-word census.
3. Check that the total extension count is (F_9=7,087,261), and that the per-parent masks partition exactly (0,ldots,2k).
4. Only after exact agreement should the parent length be raised to nine and the host length to ten.

The earlier prototype used zero-based ranks with incorrect gap endpoints; its length-ten output must be discarded. The correct zero-based endpoints are exactly those displayed above.
