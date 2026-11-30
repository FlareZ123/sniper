# Deficient two-row rectangles cannot tile their odd-area square

Agent 30, 30 November 2026. **Candidate partial theorem; independent review and external priority pending.**

## Theorem

For every integer L>=2, let N=2L−1. No N by N lattice square can be tiled by N congruent copies of a 2 by L rectangle with one cell deleted, allowing every rotation and reflection. In particular these polyominoes cannot be nonbar witnesses to the prime-square question when N is prime.

## Parity obstruction

For a tile T define A=sum_T (-1)^x, B=sum_T (-1)^y, C=sum_T (-1)^(x+y). For an N by N board based at (0,0) these three sums are N,N,1. A translated or dihedrally transformed tile has A,B permuted and independently signed; C is multiplied by the product of those two signs. In particular C/(AB) is invariant when AB is nonzero. Since a tile has odd area, all three sums are odd. The checkerboard board sum forces |C|=1, since every placement contributes either C or −C. If |A|=|B|=1, both stripe sums force every placement to have A=B=1. The invariant ratio then makes all checkerboard contributions identical, yielding ±N rather than 1. Thus this case is impossible.

For a 2 by L rectangle with one deletion, one stripe sum has magnitude one. If L is even, both do; if L is odd, the stripe sum in the longitudinal direction is 2−(-1)^k where k is the longitudinal offset of the deleted cell from one end (0<=k<L). Thus L even or L odd with k even is excluded. In particular any deletion at an endpoint is excluded. Only an interior deletion with L>=3 needs geometry.

## Interior deletion

Assume the missing cell is not in either extreme longitudinal column. Call a placement horizontal if its bounding box has L columns and two rows, and vertical otherwise. The first and last column of a horizontal bounding box are full. Its two row occupancies are L and L−1.

Any two horizontal bounding boxes have column intervals of length L in a board of length 2L−1, so their overlap has length m>=1. Suppose their row intervals overlap.

* If the row intervals are identical, the rectangle intersection has 2m cells. At most two cells can be removed between the two tiles. Hence m=1, but the overlap column is then an extreme column of each rectangle, where no hole exists. Contradiction.
* Otherwise exactly one row r is shared. In that row m<=2. Again m=1 is impossible by fullness of the extreme columns. For m=2 the two longitudinal intervals must be distinct (L>=3) and overlap in the last two columns of the left interval and first two of the right interval. Disjointness requires both deleted cells to occur on row r, at distinct overlap positions. The outermost overlap column of each tile cannot be its hole, so the two holes must be the second-from-end columns. The occupied union in row r is exactly the union of the two intervals, a contiguous interval of length 2L−2=N−1. Each tile's other row is full across its interval, and these two rows lie on opposite sides of r.

The unique uncovered cell of row r is therefore a boundary cell (c,r). It cannot be covered by another horizontal piece, which would occupy at least L−1>=2 cells in that row. A vertical piece covering it must use columns c and its inward neighbor c'. On row r, it must have its unique hole at c', since all other cells there are already covered. The hole is interior in the longitudinal direction, so the vertical piece occupies (c',r−1) and (c',r+1). Both rows exist: they are the outer rows of the two original horizontal pieces. Exactly one of these outer rows has its full interval reaching c' (at least one is sufficient), giving an intersection, a contradiction.

Thus distinct horizontal pieces cannot share a row. Interchanging axes proves distinct vertical pieces cannot share a column. There are at most floor(N/2) pieces of each kind, and hence at most N−1 pieces in total, contradicting the required N. This proves the theorem.

## General parity consequence for the original problem

For any connected nonbar prime-area p tile, gcd(|A|,|B|) must be 1: the gcd divides p by the stripe equations, and if either magnitude is p, connectivity forces all cells onto one line, hence a bar. Also |A| and |B| cannot be equal: equality with gcd 1 gives the parity obstruction above. A hypothetical nonbar tile must therefore have |C|=1 and distinct coprime odd stripe magnitudes. These tests are necessary, not sufficient.

## Additional long dense-strip exclusion

Let N be odd, let a tile be obtained from a 2 by L rectangle by deleting k=2L−N>0 cells, and suppose the first and last 2k columns are entirely full (if these strips exhaust the rectangle there is no such tile). Then N congruent copies cannot tile an N by N square.

Indeed, column intervals of any two horizontal boxes overlap in at least k columns. If they share a row, their overlap in that row must have length m<=2k, because only 2k holes total are available. The overlap consists of endpoint columns of each interval (identical intervals would require L<=2k, contrary to existence of holes). All these endpoint columns are full, a contradiction. Thus horizontal boxes occupy disjoint row pairs; vertical boxes occupy disjoint column pairs. The same parity count excludes the tiling.

The full asymmetric prime-square conjecture is not settled by these exclusions.
