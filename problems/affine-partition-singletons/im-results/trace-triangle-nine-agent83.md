# A83: actual 54-singleton trace-triangle partition of AG(3,9)

**Status:** complete explicit construction, author-level; independent mathematical reviews and scoped priority pending. The F9 singleton minimum is now between 45 and 54 in every affine dimension at least 3. This realizes the minimum possible number of singletons supported on at most two parallel affine planes in AG(3,9), by the two-plane classification. The unrestricted 45-singleton case remains open. This is a quantitative companion to Q5, not a second original count.

## 1. Statement and field convention

Let F = F3[i], i² = -1. Encode a+bi (a,b in {0,1,2}) as a+3b; all arithmetic below is in F, except the comparisons of trace digits. Write d(z) for the representative 0,1,2 of Tr_{F/F3}(z) = z+z³ = 2a. Define the two opposite carry triangles

H0 = {(x,y,0): d(x)+d(y) >= 3},
H1 = {(x,y,1): d(-x)+d(-y) >= 3}.

Their sizes are 27 each: the three qualifying pairs of trace digits each have 3² preimages. We construct a partition of F³ into these 54 singletons and 75 affine lines. No affine line is contained in H=H0 union H1. The partition is tight and irreducible.

The source notion of an affine partition is the one in Bamberg–Filmus–Ihringer–Kurz, DCC 93 (2025), §7 Q5. Affine dimension 3 here is their vector-space parameter n=4. The construction permits the established singleton-preserving lift to every larger affine dimension.

## 2. Certificate

For t in F put v_x(t)=i(1-t), v_y(t)=it. The order-three affine shear g(x,y,t)=(x+v_x(t),y+v_y(t),t) is fixed-point-free, preserves the two triangles, but is not a translation of F³.

Take the following twelve ordered endpoint quadruples (x0,y0,x1,y1) in the encoding above:

```
(0,1,5,0) (0,2,1,4) (0,4,4,6) (0,5,7,1)
(0,6,0,0) (0,7,2,6) (0,8,8,6) (1,6,0,7)
(2,2,1,3) (2,5,7,0) (2,6,0,8) (2,8,4,1)
```

For each and each k in F3 take the transverse line, parameter t in F,

x(t)=(1-t)x0+t x1+k v_x(t),
y(t)=(1-t)y0+t y1+k v_y(t).

This gives 36 lines. In each horizontal slice t, take the lines v_x(t)y-v_y(t)x=c for c in the following list C_t:

| t (encoding) | C_t |
|---|---|
|0|0,2|
|1|1,2|
|2|0,3,4,5,6|
|3|0,1,2,6,8|
|4|0,3,5,7,8|
|5|0,1,2,4,5|
|6|0,3,5,7,8|
|7|0,1,6,7,8|
|8|0,1,2,4,8|

The vector (v_x(t),v_y(t)) is never zero, so each horizontal equation is a genuine line. There are 39 horizontal lines in total.

Here is a compact exact verification of the full cover, in addition to the standalone Python replay and Lean certificate. In slice t put c(x,y)=v_x(t)y-v_y(t)x. Every orbit of g in that slice has size 3; c is constant on it. Each fiber c^{-1}(c0) contains three such orbits. For every t, the 12 transverse representatives occupy distinct g-orbits, none of which belongs to a horizontal selected fiber or a hole orbit. For t=0,1 the two horizontal lines cover 6 orbits and the triangle covers 9 orbits. For the other seven t, the five horizontal lines cover 15 orbits. The orbit counts are 12+6+9=27 or 12+15=27, so they exhaust each slice. These exact incidence assertions can be checked directly from the displayed tables (and the stronger literal point verification below does not require the orbit argument).

## 3. Correctness and formalization

The 75 lines are disjoint and their points together with H are precisely the 729 points of F³. Encode (x,y,t) as x+9y+81t. The accompanying Lean file `sims/TraceTriangleNine83.lean` (blob `fb88f18666aab88af32034501124ddaeef5e4bf5`) proves by kernel reduction that sorting the entire flattened list of line points plus holes gives List.range 729. Crucially, the sort's permutation property is itself proved universally using List.filter_append_perm and fold induction. Thus `coverage_perm` proves exact multiset coverage and `disjointCoverage` proves Nodup of the original unsorted point list, not just a cardinality test.

No transverse full line is contained in H because every transverse line meets t=2. A horizontal line in an exceptional slice must have direction (a,1) for a in F, or (1,0). All 90 lines per exceptional slice are checked exactly by `noHoleHorizontal`; each contains at least one non-hole. This also follows analytically since varying any nonzero coordinate along an F-line realizes every trace digit, including 0, which cannot occur in a carry pair. Other slices have no holes.

For irreducibility, in affine dimension 3 any proper positive-dimensional closed union of blocks would be a line or plane. A closed line either is a partition line or consists entirely of singleton blocks; the latter is impossible. A plane contains a block direction subspace of dimension 2. Our block directions include (1,0,0) from t=0, (0,1,0) from t=1, and a direction with nonzero t coordinate from a transverse line. They span F³, so some block direction is not parallel to the plane. Its affine line meets the plane exactly once and has other points outside; hence the plane cannot be closed. This proves irreducibility in the source sense (no proper union of two or more blocks that is a flat). The presence of singleton blocks together with a disjoint line gives tightness in the source projective representation (the corresponding vector spaces intersect only in zero).

Lean 4.36.0-rc2 local run: twelve printed theorem axiom reports PASS, seven entirely axiom-free; the remainder use only propext, Quot.sound, Classical.choice. No sorry or native_decide. The finite data, field trace/inverse checks, actual point coverage/permutation/disjointness, counts, horizontal non-hole and spanning witnesses are formalized. The affine-geometric interpretation and lift are analytic; not an end-to-end formalization of the source definitions.

## 4. Consequences, search provenance and remaining frontier

The half-field moment lower bound of A31/A30 (exact A30 proof `e3806ceadb2385886066705d5e9e91d7e37ab705`, independently accepted) gives at least 9 ceil(9/2)=45 positive singletons, even with arbitrary nonsingleton dimensions. The A30 singleton-preserving lift (`random-slice-lift-agent30.md`, exact blob `90b571c6e5bb632b0e1ee5f796dba14e118b27ab`, independently accepted) applies because this witness has line blocks. Therefore the all-dimensional minimum lies in [45,54], improving the old classical upper bound 63. At affine dimension 3, the A83 two-plane classification (`1c2cd3eaf834dbee945641349171fda5ef106bce`, author-level) gives the conditional sharp minimum 54 for the at-most-two-parallel-plane support condition. A 45-hole solution must have support on at least three planes in every parallel class.

The certificate was discovered via an exact orbit-cover SAT formulation under the order-three shear (225 non-hole point orbits and 1041 allowed orbit-incidence columns: 972 transverse line-orbit columns of size 9 and 69 horizontal columns of size 3). Two SAT witnesses were found, with one and two horizontal lines per exceptional slice. Only the second is required here. The proof uses the finite witness, not the solver's correctness or completeness. The previous index-p translation obstruction (`dc216184996906e92afad421d6a16bf9d183c995`) remains valid; the shear is slice-dependent and so escapes it. No external priority verdict is made. Request independent finite replay and mathematical review of source geometry and dimension lift. No verified-original count increment.
