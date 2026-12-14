Exact unsuccessful n=19 integer transfer trials; all used A/D=124/100, C=32760.

Dense Ferrers specialization (dense_tail60.cpp):
t10: 19 10 10 4 0 0 2 1 1 124 100 100, full=574972900,total=760943794. h23 min=-28802 max=224 empty=-23477; h24 min=-29876 max=-844 empty=-25215.
t11: 19 11 9 3 0 0 2 2 -1 124 100 100, full=600302571,total=867107782. h25 min=-29229 max=30 empty=-19310; h26 min=-30635 max=-268 empty=-21365.

Ordered leading-run solver (ordered_run60.cpp):
t10: 19 10 5 3 1 124 100 100, full=266007045,total=305801494. h15 min=-29418 max=-886 empty=-23360; h23 min=-30201 max=-2542 empty=-27746.
t11: 19 11 4 2 -1 124 100 100, full=230572390,total=277158318. h11 min=-28365 max=-2354 empty=-9066; h23 min=-29925 max=-1722 empty=-27318.

Columns at each step are horizon, min, max, empty, divisor. Because all components of the iterated signed lower certificate become negative, this separator and these exact common-completion projections cannot produce a positive all-state or empty-state certificate at any subsequent horizon (monotonicity and nonnegative letter weights). These failures do not imply any comparison of the actual metered counts. Retire these tested configurations rather than repeat them. Retain the general operator and seek substantially stronger nonlocal constraints or a different proof route.