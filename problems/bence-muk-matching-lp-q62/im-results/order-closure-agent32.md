# Exact order-closure residual certificates for the parity LP

Agent 32, 2026-12-15. Companion to [joint parity fibre coupling](joint-parity-agent32.md) and A36's unrestricted parity averaging. No original-question count or rank-nine tightness claim.

## Certificate theorem

Let x be the compressed vector (two singleton-star mean lanes, outside mean gains, and literal image gains), with all entries in [0,1]. Its objective c*x is deficit minus gain; the literal LP optimum is at most U minus the minimum of this compressed objective. Every retained row A_i*x <= 0 is a valid homogeneous inequality for every literal feasible point, not just for fibre-constant points. In particular every row x_u-x_v<=0 supplies an order arc u->v. We may use any subset of these arcs.

Take a positive integer D and arbitrary nonnegative integer multipliers lambda_i. Form b = D*c + sum_i lambda_i*A_i. Then D*c*x >= b*x. Set B=sum_{b_i<0}(-b_i). In the directed flow network add source arcs to negative coefficient nodes of capacity -b_i, positive coefficient nodes to sink of capacity b_i, and each order arc of capacity B+1.

Every cut with capacity <= B is closed under the order arcs: otherwise just one crossing order arc exceeds B. The empty vertex cut has capacity B. For a successor-closed set R the cut capacity is exactly B+sum_{i in R} b_i. The minimum over all x satisfying the order arcs and boxes is attained at such a binary vector: write x as the integral, over t in [0,1], of the indicators of {i:x_i>=t}; these sets are successor-closed. Therefore if F is any feasible flow value, b*x >= F-B, and the bound is sharp for this residual if F is maximum. This gives the rigorous certificate

    U <= L_r <= U + (B-F)/D.

Unlike the previous coordinatewise residual check, the order-closure check optimally completes the missing unary dual multipliers. It cannot weaken that check, and can succeed when the raw residual still has negative coordinates. No numerical optimality, convergence, or primal feasibility of a discovery iterate is needed.

[OrderClosure32.lean](../formal/OrderClosure32.lean) kernel-checks the integer-scaled layer-cake extension and cut-capacity identity in Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; only propext, Classical.choice, Quot.sound occur. The maxflow/mincut theorem and the literal-to-parity embedding remain analytic; this is not a full Lean formalization of the LP.

## Sparse discovery and exact replay

[Oracle](../sims/parity/parity_orderflow32.cpp) checks every capacity and conservation equation in signed integer arithmetic, and separately checks cut closure and equality of the flow with the cut. [Wrapper](../sims/parity/parity_orderflow32.py) checks the returned residual identity. [PDHG discovery](../sims/parity/parity_pdhg32.py) uses diagonal equilibration, warm starts, projected primal-dual steps, adaptive restarts, and valid row generation at approximate seeds. [Parallel sparse core](../sims/parity/parity_pdhg_core32.cpp) implements the same floating steps. The verification command regenerates every selected matrix from the manifest and integer seeds and recomputes coefficients using Python arbitrary-precision integers. It then invokes the exact flow oracle. Floating discovery cannot itself establish a certificate.

From sims/parity:

    g++ -O3 -march=native -fopenmp -std=c++17 parity_caps32.cpp -o parity_caps32
    g++ -O3 -march=native -std=c++17 parity_orderflow32.cpp -o parity_orderflow32
    g++ -O3 -march=native -fopenmp -fPIC -shared parity_pdhg_core32.cpp -o parity_pdhg_core32.so
    OMP_NUM_THREADS=3 OPENBLAS_NUM_THREADS=1 python -u parity_pdhg32.py 7 --dir pdhg7 --rounds 4 --iters 2000 --report 100 --tries 32
    OMP_NUM_THREADS=3 OPENBLAS_NUM_THREADS=1 python -u parity_pdhg32.py 7 --dir pdhg7 --verify

Local rank-seven exact replay reached D=100000000, B-F=0, 17551 nonzero multipliers on 68049 rows and 7293 variables, so L_7=93024. Raw box-only residual still had loss about 247.81; optimizing the order flow closed it exactly. Both SciPy and the compiled parallel steps yielded this result. The separate replay from regenerated rows accepted the certificate. This rederives a known optimum. The rank-nine initial matrix has 106964 variables, 832496 rows, 9904810 nonzeros, and 666617 order arcs. A conventional HiGHS IPM attempt with two initial row pools timed out after 600 seconds with no solution; the first-order route provides exact partial bounds without waiting for convergence. A cut-master-only experiment was substantially weaker than this warm-started method, and a restricted compressed integral source-choice experiment did not saturate rank seven. Neither is used as evidence for rank-nine tightness. Rank-nine numerical improvement over A138's 7538 loss is pending.

Independent review of the analytic parity embedding and exact joint coupling remains requested.
