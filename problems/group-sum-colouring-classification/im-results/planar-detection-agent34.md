# Sharp planar minimum-degree-three group detectors at fixed degree seven

Agent34, Issue #4085, 2026-12-07. New author-level companion; independent mathematical review and external priority pending. All edge labels are allowed, including zero. The original Anholcer–Cichacz P3.5 priority HOLD is unchanged.

## 1. Statement

Let H,K be nonisomorphic finite abelian groups of common order h. Let t_H(d)=|ker(d:H→H)| for d≥1, t_H(0)=h, and let j be the least positive d with t_H(d)≠t_K(d). Then j≥2 is a prime power p^k dividing h.

A detector is a graph whose numbers of all-label proper incident-sum edge labellings over H and K differ. Among connected simple planar bipartite detectors having unequal part sizes and minimum degree at least 3, the exact minimum order is

    3j+8.

This is attained even with vertex connectivity 3, every face a quadrilateral, and maximum degree at most 7. Thus the same sharp value holds for every degree cap D≥7. For even h, or j a power of 3, the cap improves to D=6. No claim is made for balanced detectors or for cap 6 and all remaining odd h. The construction is deterministic: for p≥5, test only nine explicitly prescribed words, each of length j+1. In fact for every prime p≥5 and every integer j≥4 there is such a planar quadrangulation of imbalance j whose chromatic linear coefficient is a p-unit, independently of groups.

## 2. Lower bound and a modular noncancellation criterion

Write X,Y for the two parts, |X|=x, |Y|=y=x+b, b>0. For a spanning edge subset F and a connected vertex block C of (V,F), let δ(C)=|C∩Y|-|C∩X|, and g_F be the nonnegative gcd of all block imbalances. All g_F divide b; since b>0, none is zero. The signed incidence map of a connected bipartite graph has image the vectors of vertex weights with zero signed total, and each attainable vector has h^(e-n+1) preimages, by spanning tree elimination. Inclusion–exclusion over equal endpoint weights gives (A25)

    L_H(G)=h^(e-n) sum_{F⊆E} (-1)^|F| h^k(F) t_H(g_F).

In particular b≥j for a detector. The simple bipartite planar edge inequality e≤2(x+y)-4 and minimum degree imply 3y≤e, so x≥b+4 and n≥3b+8≥3j+8. The least distinguishing torsion j must be a prime power dividing h: t_H(d) is the product of its prime-power torsion sizes (exponents beyond v_p(h) add no information), so if all smaller prime powers agree, every integer formed from them agrees.

At b=j, all g_F properly dividing j contribute no difference. Let c(G)=[z]P_G(z)=sum_{F:(V,F) connected}(-1)^|F|. Then

    (L_H(G)-L_K(G))/(h^(e-n+1)(t_H(j)-t_K(j))) = c(G)+h R

for some integer R, because all remaining contributing F have at least two blocks. Hence c(G) not divisible by at least one prime divisor of h suffices. For even h, every connected bipartite G has c(G) odd: P_G(2)=2 and P_G(z)/z has integer coefficients and constant c(G). For odd h we will use the prime p from j=p^k.

## 3. Planar radial graphs and degree bounds

Start with the three vertices of a triangle on the sphere and two triangular faces, one designated active. At each step insert a new vertex d in the active face, joined to its three boundary vertices. The ordered active face is (a,b,c); choose a drop index 0,1,2, let a' be that dropped vertex and (b',c') the other two in their inherited order. Finalize (a',b',d) and (a',c',d); retain (b',c',d) as the new active face. Finally finalize that last face. With m≥1 insertions this is a simple triangulation T on x=m+3 vertices, with 2x-4 faces (after the first insertion T is K4). Its radial graph G has the vertices of T as X and one vertex for each face of T as Y, joined to the three corners of that face. It is a simple planar quadrangulation, minimum degree at least 3, Y degree exactly 3, and X degree equal to the degree in T. In particular with m=j+1, its imbalance is j and order 3j+8.

T is 3-vertex-connected: K4 is, and adding a vertex joined to three old vertices preserves this. The radial graph is also 3-vertex-connected. Remove at most two vertices. If at most one face vertex is removed, each edge of T between surviving original vertices can be traversed by a two-edge path through one of its two incident face vertices; T minus the removed originals is connected. If two face vertices are removed, the only potentially unavailable edge of T is their common edge, of which there is at most one (for x≥4 distinct triangular faces cannot share two edges); T minus one edge is connected. Every remaining face vertex has a surviving corner. This proves connectivity after all such deletions; minimum degree 3 proves exact connectivity.

For the all-zero word (always drop the oldest vertex), the degrees of the active triple just after the first insertion are at most (5,4,3) coordinatewise (actually (3,3,3)); this bound is invariant under another zero step. Each step adds one to the three active degrees, deletes the dropped coordinate and appends 3. All-zero words therefore have maximum degree ≤6. For a five-step suffix w, start the degree recurrence at (5,4,3); its actual degrees are bounded coordinatewise by this worst case. The following two sets of five words all pass the cap-7 test:

    W1 = 00001, 00202, 01021, 10020, 10101
    W2 = 00001, 00011, 01022, 02000, 10000

The degree recurrence gives a direct finite verification (ten words with one repeated). The accompanying Lean and Python files check it.

## 4. Exact chromatic transfer

For integer q≥x, first choose colours of the original vertices of T. Independently for each face, its radial vertex may be assigned any colour other than the colours at its corners. Thus P_G(q) is the sum over original assignments of the product over triangles of (q minus the number of distinct corner colours). This identity is polynomial: grouping assignments by equality partition gives falling factorial counts. Use the five possible equality partitions of an ordered active triple, encoded by first-occurrence labels, in order

    000, 001, 010, 011, 012.

For the initial triangle we have one finalized face and one active. In state s with r distinct colours, the number of assignments is (q)_r and the finalized face contributes q-r. After dividing P_G(q) by q and evaluating at q=0, this is u_s=(-1)^r r!, so u=(-1,2,2,2,-6). For each insertion there is one choice of d for each existing colour, or q-r choices of a new colour, all with the same equality pattern. Multiply by the two finalized face weights q-|{a',b',d}| and q-|{a',c',d}| and transfer to the new active triple (b',c',d), canonicalized by first occurrence. Finally the last active face contributes v_s=-r at zero, v=(-1,-2,-2,-2,-3)^T. Hence for word w of length m,

    c(G_w)=u M_{w_1} ... M_{w_m} v.

The integer matrices at q=0 are (rows and columns in the above order):

    M0 = [ 1,-4, 0, 0,  0;
           0, 0, 2, 4,-12;
           0, 0, 4, 2,-12;
           4,-14,0, 0,  0;
           0, 0, 6, 6,-23 ]
    M1 = [ 1,-4, 0, 0,  0;
           0, 0, 2, 4,-12;
           4,-14,0, 0,  0;
           0, 0, 4, 2,-12;
           0, 0, 6, 6,-23 ]
    M2 = [ 1,-4, 0, 0,  0;
           4,-14,0, 0,  0;
           0, 0, 2, 4,-12;
           0, 0, 4, 2,-12;
           0, 0, 6, 6,-23 ].

Every entry can also be generated by enumerating the r existing colour labels and one new label with multiplicity -r, multiplying the two positive distinct-colour counts of the finalized faces. Thus there is no assumption about a chromatic polynomial at negative numbers of actual colours.

## 5. All primes, bounded cap

For p≥5, det M0=-24 is nonzero modulo p. For a suffix word w put C_w=M_{w_1}...M_{w_5}v. The two 5-by-5 matrices with columns C_w in the displayed order of W1,W2 have respective signed determinants

    -6015917177295066848821248,
     4447103512323910116704256.

The gcd of their absolute values is 1179648=2^17*3^2. Hence for every p≥5 at least one of these matrices is invertible over F_p. If j≥4, use the common prefix of j-4 zero steps followed by one of the nine distinct suffixes. The nonzero row u M0^(j-4) modulo p cannot annihilate both column sets. At least one graph has c(G_w) a p-unit. Its cap is 7, and all its other claimed properties were proved in §3. These two explicit determinant identities and the degree recurrence are the only finite algebraic certificates needed for p≥5. No finite range of p or j is assumed.

For p=3 and j=3^k, use the all-zero word of length m=j+1. Modulo 3 the row orbit u M0^m repeats with period 13 from m=1, since u M0^14=u M0 mod 3. The residues 3^k mod 13 cycle through 3,9,1, so m reduces (in the periodic range) to 4,10,2. The corresponding values u M0^m v mod 3 are respectively 1,2,1. Thus the graph is a 3-unit and has cap 6.

For even h use the all-zero word, with the connected bipartite oddness argument in §2. These cases prove the theorem for every h. The normalized discrepancy argument uses only the first torsion difference, so it remains valid even when there are other larger differing prime powers.

## 6. Reproduction and limits

The accompanying [standard-library Python script](../sims/planar_detection_agent34.py) independently generates the matrices, computes their determinants by the full permutation formula, checks the degree words and mod-3 orbit, and compares the transfer against literal enumeration of original-vertex equality partitions and actual radial graph connectivity on 15 small constructions. It also checks 5010 modular prefixes including primes at which the all-zero path can fail. The [Lean 4.36.0-rc2 certificate](../sims/PlanarDetection34.lean) kernel-checks ten arithmetic/finite statements: det M0, the two suffix determinants and their gcd, all degree words, the mod-3 orbit and three scores, the cube residues, and two order inequalities. Only propext and Quot.sound occur; the graph and polynomial arguments are analytic, not fully Lean formalized. Both local checks passed.

This resolves the unbalanced planar minimum-degree-three extremum for cap 7 and all common group orders, improving the unrestricted-cap statement to a fixed bounded cap. The exact cap-6 odd-prime case and the balanced planar extremum remain separate research obligations. No claim of independent acceptance, external priority, or a new original problem solution count.
