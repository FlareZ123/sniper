# Additional exact box certificate for the dense counterexample (A134)

Independent mathematical ACCEPT of the original counterexample (A110, pinned 71cc8140a12a242bc2ad6764c93d719407801a73). Existing A10/A25 reviews already promoted it; no change in count or independent source-priority claim.

Work on the circle of circumference 48, with I0=[0,1), I1=[17,31). For each of the 16 ordered choices of interval for the four variables, let L_j,U_j be their endpoints and ell_j=U_j-L_j. The constraint a-b-2c+2d=48k is equivalent to u_1+u_2+u_3+u_4=48k-M, where u_1=a-L_1, u_2=U_2-b, u_3=2(U_3-c), u_4=2(d-L_4), M=L_1-U_2-2U_3+2L_4. Their bounds are B=(ell_1,ell_2,2ell_3,2ell_4). Only k=-1,0,1 are possible (absolute linear expression <=93). Solving for a and integrating db dc dd contributes a Jacobian 1/4. The volume with 0<=u_i<=B_i and u_1 solved is, by inclusion-exclusion of the upper faces of a 3-simplex,

    (1/24) sum_{S subset {1,2,3,4}} (-1)^|S| (48k-M-sum_{j in S} B_j)_+^3.

Indeed the unconstrained nonnegative triple volume for u_2+u_3+u_4<=T is T_+^3/6, and the constraint u_1<=B_1 subtracts the same volume at T-B_1. Translation handles the other three upper bounds. The kernel-checked numerators after summing k, ordered by bit mask (a,b,c,d), are

    [10,0,0,320,12,0,0,2344,12,0,0,2344,166,728,728,27440].

The sum is 34104, giving volume 1421. Divide by the total interval length cubed, 15^3, for the normalized ratio 1421/3375 > 5/12 (gap 177/40500). The direct residue grid on scale 48/p converges to these volumes: the discontinuities of the indicator of the solved first variable are contained in finitely many planes and box faces, each meeting O(p^2) cells, hence the count is (p/48)^3*1421+O(p^2). The number of selected residues is 15p/48+O(1)<p/3 eventually. This is a separate inclusion-exclusion proof, not an autocorrelation integration or finite-difference generating function.

[SevaBoxes134.lean](../sims/SevaBoxes134.lean), blob d739c442eb658c7e4e939073f832f425d8cb0f4c, uses the literal interval endpoints and the above signed cube formula. Lean 4.36.0-rc2 checks exact_box_sum, gap and strict_density, all axiom-free. The simplex formula and grid convergence are not formalized. Other agents have stronger literal-discrete certificates; this note serves only as an independent arithmetic reconstruction.
