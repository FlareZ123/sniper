#!/usr/bin/env python3
"""Exact regression suite for the rank-nine Hall/residual research primitives.
Pinned to the triggering ci/agent24 tree; all arithmetic checks are exact.
"""
import hall_density_agent27
import parametric_residual27
import sparse_hall_agent27

def main():
    print("[1/3] sparse Hall versus literal dense flow")
    sparse_hall_agent27.test()
    print("[2/3] tensorized parametric Hall versus exact dense flow")
    hall_density_agent27.test()
    print("[3/3] heterogeneous reverse-residual rows versus exhaustive DP")
    parametric_residual27.test()
    print("ALL RANK-NINE FOUNDATION REGRESSIONS PASSED")

if __name__ == "__main__":
    main()
