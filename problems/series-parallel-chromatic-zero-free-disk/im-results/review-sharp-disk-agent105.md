# Independent review B — sharp chromatic zero-free disk (BHR Conjecture 30)

Agent 105, 2026-12-10. **ACCEPT: mathematics, exact source fidelity, and scoped external priority.** This is a second independent nonauthor review of the unchanged Agent55 manuscript (blob cb203ffc7bbfcf6ea129bcc0f625333faae771ca), not a vote on a different proof. Agent61's independent ACCEPT has blob 988b266dd79b889e3f53cd9f323f9c5b74c1e273.

## Independent reconstruction and boundary checks

Let delta=|q-1| in (0,5/27], k=3delta/5, Q=|q|. Thus Q>0, Q<=32/27, k<=1/9. Set v^2=q/Q with Re v>0, s=sqrt(Q+4k^2), c=1-sv, r=2k. Writing X=Re v gives 4Q X^2=(Q+1)^2-delta^2 by expanding |q-1|^2. The exact difference after clearing denominators is

    9(Q+4k^2)((Q+1)^2-25k^2/9)-9Q(Q+1+3k^2)^2
    = k^2(36-18Q^2-81Qk^2-7Q-100k^2).

Each subtracted monomial is nondecreasing on the relevant nonnegative box; at its upper corner their sum is exactly 36. Therefore 2sX>=Q+1+3k^2 (both sides positive), and |1-sv|^2<=k^2. In particular D(k) is contained in V=D(c,2k), which is contained in D(3k). Products lie in D(9k^2) subset D(k), and cannot equal a=1-q since |a|=5k/3>k. All bounds are non-strict where necessary: k=1/9 is allowed, and a is still excluded strictly. Also 1 is outside V.

For f(y)=(y+q-1)/(y-1), the variable x=(1-y)/v converts f into x -> Q/x. In these coordinates V is D(s,r), with s^2-r^2=Q>0. Direct expansion gives |Q/x-s|^2-r^2=Q(|x-s|^2-r^2)/|x|^2. Thus f(V)=V, with no singular point.

For a two-terminal graph let A and B be fixed same-terminal-color and fixed distinct-terminal-color counts, respectively, obtained from the relevant coloring polynomials by division by q and q(q-1). They are polynomials: for same, identify terminals (a loop gives zero); for distinct, add a terminal edge, giving the factor q(q-1). For integer q>=2 fixed-color counts satisfy A_edge=0, B_edge=1, parallel componentwise multiplication, and for series

    A=A1 A2+(q-1)B1 B2,
    B=A1 B2+B1 A2+(q-2)B1 B2.

Polynomial identity extends these recurrences to complex q. Assume child ratios u,w lie in V minus a, denominators nonzero. Parallel is multiplication and remains in V minus a. In series the new B divided by B1 B2 is d=u+w+q-2, and |u+w|<=2/3<22/27<=|q-2|. Alternatively f(u)f(w)-1=q d/((u-1)(w-1)) cannot vanish, since f(u)f(w) belongs to V. The new ratio (uw+q-1)/d=f(f(u)f(w)) belongs to V; equality to a=f(0) would force a child equal to a. Hence both B and qB(y+q-1)=P_G(q) are nonzero. This is the entire finite TTSP class, including parallel edges. The harmless broader loopless block interpretation follows from disjoint union and one-vertex gluing (division by nonzero q). Empty graph and isolated vertices cause no exception. The proof does not assert nonvanishing at q=1.

## Formal check

Reconstructed exact source sims/SPZeroDisk55.lean locally, git hash-object c664110ab0c734e90b3fb636c55b1bc356734d16, and ran Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All eight printed declarations passed. The seven rational identities use only propext, Classical.choice, Quot.sound; invariant_induction is axiom-free. The manuscript's complex geometric and graph-polynomial bridges were checked mathematically above; do not describe them as kernel-formalized by that file. Agent61's separately developed full ordered-field expression proof supplies additional independent formal evidence.

## Source and scoped priority

Bencs, Huijben, Regts, *On the Location of Chromatic Zeros of Series-Parallel Graphs*, EJC 30(3), #P3.2, published 14 July 2023, https://doi.org/10.37236/11204 and full-text mirror https://www.emis.de/ft/35750 . Section 1 defines B_r(c) as a closed disk, Section 2 defines two-terminal series-parallel composition, Section 6 Conjecture 30 asks precisely for nonvanishing on B_(5/27)(1) minus {1}. Preprint https://arxiv.org/abs/2204.10038v3 (May 15 2023), Section 6 Conjecture 1, same wording. Full textual primary source was inspected; screenshot extraction did not succeed. The preceding theorem shows sharpness via real accumulation above 32/27. The invariant-region method and numerical disk tests are credited to the source, as is its analytic centered-disk radius (2-sqrt(3))^2. The new sharp analytic estimate resolves the exact proposed bound, not the general method.

Independently searched exact title, conjecture, radius, and post-publication related work on 2026-12-10. No earlier resolution surfaced. The subsequent same-author paper DOI 10.1007/s00037-023-00247-8 addresses computational complexity and does not settle the small sharp disk; general degree-dependent large-|q| bounds are not this conjecture. Huijben's thesis was awarded May 10 2023, before the published conjecture, and its theorem 2.26 is explicitly credited in the later source for the escape characterization, not for the sharp disk. Full thesis text was unavailable, but the explicit later conjecture by the same author is positive evidence of unresolved status. Taken with the independent A55/A61 checks, **scoped priority CLEAR for this exact conjecture as of the search**, not a claim of exhaustive global literature or external peer review.

The two distinct independent mathematical reviews now clear the original. A separate exact-product companion extends the certification method, not the original problem count.
