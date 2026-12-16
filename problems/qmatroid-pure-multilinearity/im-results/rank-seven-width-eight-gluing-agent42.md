# Identical-scalar-label reducible width-eight AU(3,7): 50 of 51 residual projected codes excluded

Agent42, 2026-12-09. Companion to [invariant-pencil transport and projected MRD reduction](rank-seven-width-eight-invariant-agent42.md); issue #4353. **Partial result, not an unrestricted width-eight exclusion.** All binary-linear triangular extensions are permitted; no field-linearity of the mixed maps is assumed.

## Setting and result

Use the notation of the preceding manuscript: H and Q=V/H have binary dimension four, identified with F16. Assume the normalized bottom pencil has diagonal maps p↦multiplication by p on both H and Q, with arbitrary additive off-diagonal K_p:Q→H, K_1=0. The projected shortening T0 is a distance-two MRD code and L=T0/W_Q is an eight-dimensional binary space of normalized functions f:F16→F16, f(1)=0. The mixed lifts identify H² with L. For a rank-two top output with span E and a quotient kernel plane P=⟨p,s⟩ at w0, the necessary condition is

    s(h_f(p)+K_p(w0))+p(h_f(s)+K_s(w0)) not in sE+pE.       (1)

As in the earlier manuscript, classify nonzero f as empty, pure in one of the three scalar orbits of binary planes (15,15,5 planes), or mixed. A rank-two top output may only correspond to an empty f or a pure f of its own orbit. In an ordinary orbit the kernel-plane sets of the three nonzero f belonging to a fixed E must be pairwise disjoint. The previous census left 51 normalized L among 2723 extensions.

**Theorem.** Fifty of these 51 L cannot be realized, even with arbitrary binary-linear K and mixed maps. The sole residual normalized L has dual coefficients a(z)=15z, b(z)=5z in the bit encoding GF(16)=GF(2)[x]/(x⁴+x+1); equivalently the a and b column lists are (15,13,9,1), (5,10,7,14). Its type counts are 30 empty, 75 pure in each orbit. No existence claim is made for this L.

## 1. Forced special four-space and top geometry

Enumerate the quotient spaces and four-space packings as in the preceding manuscript, with the same orbit and parity tests. In all but the stated residual L, there are no empty points, precisely 15 special pure points, and they form a binary four-space J. The exceptional orbit consists of the five F4-lines in H. Each such line E supports exactly three nonzero rank-two top words: evaluation on two distinct top directions is bijective, so the top code restricted to E has at least binary dimension two, and the 35 plane fibers exhaust the 105 rank-two words. Thus all 15 special points must correspond to rank-two top words having their row span an F4-line.

View these top words as 2×3 matrices over F4. The inverse image of J is additive over F2 and consists of matrices of F4-rank at most one. A rank-one additive subspace has a common left or right projective factor: two rank-one tensors with both factors independent would sum to rank two; if a pair has independent left factors, comparison to both forces every right factor to be common. The common left factor is impossible because the five different output lines occur. Consequently these words have a common right factor, and its three entries span F4 over F2 (the top words have binary rank two). A change of basis on X puts their common binary kernel at the third coordinate and normalizes their first two rows to (t,ωt), ω=6, the fixed nontrivial cube root in F16 (swap coordinates if needed).

Since the top projection on any two independent ground directions is bijective, the third top row is a binary-linear function B(ωu+v) of the first two (u,v), with B invertible. No B(u) for u≠0 belongs to F4 u, because otherwise the kernel of the first or second row would supply an additional special point outside J. Thus the seven top-kernel four-spaces in L include J. Enumerate their packings and choose ordered complementary axes for the first two coordinates; the graph J identifies their parameters. In these coordinates the top rows are

    (α(t), α(Rr), α(D(t+r))),

where J has r=t, R=α⁻¹ m_ω α, R²+R+I=0, D=α⁻¹ B m_ω α. The four remaining graphs r=Tt are, in some order,

    R⁻¹, I+D⁻¹, (R+D)⁻¹ D, (R+D)⁻¹(I+D).

Enumerate the first two graphs and reconstruct R,D, then test the other two. Reject any nonzero t with D(t) in {t,Rt,R²t}. Enumerate every intertwiner α with α(1)=1: pick a vector outside the F4-span of 1 in the R-module, and give it any of the twelve values outside F4. This normalization loses no possibilities (simultaneous H scalar rescaling). Test the actual rank-two E of each point, not just its type, including the pairwise kernel-plane condition for ordinary E.

Exact census for the fifty forced-J cases: 6880 packings, 1440 graph assignments, 720 orbit-compatible assignments, 360 passing the ordinary parity test. The complete search of all other cases leaves exactly the stated L with 30 empty points.

## 2. Arbitrary binary-linear lifts, exact gauge reduction

The unknown h:L→Hom(F16,H), with h_f(1)=0, has 96 binary coordinates; K:F16→End_F2(H), K_1=0, has 48. Apply (1) at every rank-two top point and every quotient kernel plane. For ordinary E its annihilator gives one affine equation with RHS 1; for special E the annihilator has dimension two, so the test is that at least one of two independent linear forms is nonzero. Of the 360 assignments, 180 survive ordinary equations, all with rank 113. No special equation has been dropped.

Permitted gauges are adding top ground rows to the three nonfirst bottom directions (9 coordinates), and the shear H←H+S(Q), S any binary-linear endomorphism (16 coordinates). The shear sends h_f(p)→h_f(p)+S(f(p)) and K_p(w)→K_p(w)+S(pw)+pS(w). These translations preserve every necessary condition. Their actual ranks are 25 in 168 cases and 24 in 12. Fix their independent pivot coordinates to zero; then enumerate all 6 or 7 remaining coordinates, including the special-orbit nonlinear tests. There are exactly 6144 surviving lift tuples. In particular this is a finite exhaustive reduction allowing arbitrary binary-linear h and K, not an ansatz.

For each of the seven top kernel lines x, parameterize its four-space by the evaluation t on one of the other directions; delete the zero row. The surviving normalized local code has the following form, with parameters t,w_H,w_Q in F16:

    top rows (t,0),(λt,0);
    bottom row p:
      (h_p(t)+K_p(w_Q)+p w_H, g(p)t+p w_Q).

Here g and h and K vanish in the appropriate normalized first coordinate p=1. The displayed scalar form of the second top row and of f=g(p)t on the four-space is VERIFIED in the surviving enumeration (assertions for every basis vector); it is not imposed in obtaining the 6144 tuples. The h_p and K_p remain binary-linear.

Normalize local records by permissible changes of coordinates. Relabel p→ap and scale Q by c, with a,c≠0, and renormalize the first bottom parameter. Then g'(p)=c(g(ap)+p g(a)), T_p=K_ap+pK_a, K'_p(w')=T_p(a⁻¹c⁻¹ w'), and h'_p(t)=h_ap(t)+p h_a(t)+T_p(a⁻¹g(a)t). The other gauges add either top row to a nonfirst bottom direction (6 bits) and shear by S as above. Finally simultaneous output scaling by d acts on each binary map by dM(d⁻¹·). These are invertible transformations, and picking a representative under them cannot remove a possible extension.

Of 43008 records (6144×7), canonicalization leaves 648 local codes, including 72 types for the special kernel line. There are 453 normalized g inputs encountered, 36784 raw tuples before the final reduction, and the local gauge ranks are 21 or 22. The final script explicitly verifies the packed normalized f uses exactly 12 bits; an earlier exploratory nibble-shift mistake was corrected before the final complete replay.

## 3. Exact obstruction to even a single extra coset

In any full representation, the shortening on x contains a word whose quotient top rows are (1,r), r∈F16\{0,1}: evaluation on x and either other independent ground direction is onto, and two independent top rows cannot become dependent in this quotient. Its whole coset modulo the local 12-dimensional subcode must have minimum rank at least five (the sole exceptional rank-four words have every top row zero). We prove that no such coset exists for any of the 648 local codes.

Write the new word's top H rows as (u,v), and its bottom H and Q rows as z(p) and f0(p), both zero at 1 after subtracting a local bottom word. The Q function f0 is arbitrary additive, modulo addition of g(p)t, leaving exactly 256 quotient choices. The H unknowns are the five independent F16 coordinates

    (u,v,z(2),z(4),z(8)).

Any two independent ground kernel vectors of a coset word have independent bottom projections p,s because the quotient top map (1,r) is injective on the two-dimensional binary top space. Enumerate the 35 bottom planes with one canonical basis (p,s), and their 16 pairs of top shifts (a,b),(a',b') in F2². The Q conditions for a word in the coset are

    g(p)t+p w_Q = f0(p)+a+rb,
    g(s)t+s w_Q = f0(s)+a'+rb'.

Solve exactly over F16. If Δ=sg(p)+pg(s)≠0 there is one solution; otherwise there are none or 16 solutions for t, with w_Q determined. For each solution the H equations are consistent in w_H if and only if

    s[z(p)+a u+b v]+p[z(s)+a'u+b'v]
      =s[h_p(t)+K_p(w_Q)+(a+λb)t]
       +p[h_s(t)+K_s(w_Q)+(a'+λb')t].                 (2)

The candidate must avoid every hyperplane (2); one such equality produces rank at most four, contradiction. This is a linear equation over F16 in the five UNKNOWN H coordinates, regardless of the binary-linearity of the already fixed h and K. The direction is nonzero because p,s are independent and the bottom function is free except at 1.

Normalize each direction by its first nonzero coefficient and accumulate the 16-bit forbidden RHS mask. A full mask proves impossibility immediately. Otherwise take five independent directions, completing to a basis if required, and enumerate their allowed values in F16. An invertible change of basis expresses every constraint in these coordinates. Check each constraint as soon as its last nonzero coordinate is assigned; exhaustive DFS finds a solution if one exists. Thus there is no heuristic pruning.

Across 648 codes, 14 slopes and 256 quotient choices, there are 2,322,432 instances. Of these, 2,294,784 are immediately covered in a single direction. The remaining 27,648 exact CSP instances take 47,662,704 prefix nodes and have **zero feasible leaves**. Every local code has zero possible cosets. Consequently all fifty forced-J normalized L are impossible for arbitrary triangular K.

## 4. Replay and scope

From the problem directory:

    g++ -O3 -std=c++17 sims/au_rank7_width8_glue42.cpp -o /tmp/glue42
    /tmp/glue42 > /tmp/glue42.out
    python3 sims/au_rank7_width8_canon42.py /tmp/glue42.out /tmp/canon42.dat /tmp/groups42.dat
    g++ -O3 -std=c++17 sims/au_rank7_width8_extend42.cpp -o /tmp/extend42
    /tmp/extend42 /tmp/canon42.dat > /tmp/extend42.out

Expected terminal counters: residual count 1; gauge 180, sol 6144; GRA 24:12,25:168; QDIM 6:168,7:12; allspread 6880, linear 1440, geo 1440, orbit 720, parity 360, affine 180, special 180; rank 113:180. Canonicalization: groups 6144, unique 648. Extension: covered=2294784 csps=27648 nodes=47662704 leaves=0 maxprod=759375, with every LOCAL line passes=0. All three programs were run to completion with assertions enabled in this invocation. Their pinned blobs are respectively 636077fe619f3f7647cb784ce840cf52dde155fe, c7b10411a66ac42ae52b1e5a05f1737cd0eecfae, 32554035316668d37dbe2b18d538eac51d8a6b59.

The remaining same-label L is analyzed further in [residual Gabidulin quotient and all-label census](rank-seven-width-eight-residual-agent42.md): scalar top restriction on H excluded with arbitrary binary-linear lifts, so any remaining same-label example must have a nonscalar top restriction. Different scalar labels narrowed to 624 normalized pairs; nonscalar diagonal restrictions and irreducible width-eight pencils are not settled. This exact finite computation is author-checked, not independently reviewed or fully Lean-formalized; no original-problem count change is asserted.
