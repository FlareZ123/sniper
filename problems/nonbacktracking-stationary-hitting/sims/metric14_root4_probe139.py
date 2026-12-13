"""Probe the root-degree-4 boundary case of the d=14 six-cut local dual.

The six-cut certificate is applied only to proper cuts of the non-root core.
For a root of degree four, the root cut itself is the unique external 4-cut.
The remaining core cuts are assumed to have size at least six.  The profile
census therefore runs the existing exact certificate on t-1 internal vertices
and J-5 internal degree-defect units, while retaining the root's fixed
degree-four contribution in the local potential.

This is an exact-rational finite-profile probe, not a proof of the required
structural hypothesis.  It disables the spectral shortcut for root degree 4
and reports any residual profiles for subsequent exact treatment.
"""
from pathlib import Path

SOURCE = Path(
    "problems/nonbacktracking-stationary-hitting/sims/metric14_six_cut139.py"
)
src = SOURCE.read_text()

def replace_once(old, new):
    global src
    count = src.count(old)
    if count != 1:
        raise RuntimeError(f"expected exactly one source occurrence, got {count}: {old!r}")
    src = src.replace(old, new, 1)

# Admit root degree 4; all non-root vertices remain in the six-edge-connected
# metric core and hence have degree at least 6.
replace_once(
    "                if root==4:continue # 6-edge-connected core cannot have degree 4\n",
    "",
)

# Exclude the root's external four-cut from the internal cut census.  Its
# degree defect is 5, so internal cuts see (t-1, J-5); s remains a safe global
# upper bound on non-unit/virtual incidences.
replace_once(
    "                        rr=hmin-hi(P['zeta'])-hi(finite_cut(B,t,J,ss))+lo(gamma)*q-hi(2*incidence_leaf(B,J,ss))*ss-0",
    "                        cut_t,cut_J=(t-1,J-5) if root==4 else (t,J)\n"
    "                        rr=hmin-hi(P['zeta'])-hi(finite_cut(B,cut_t,cut_J,ss))+lo(gamma)*q-hi(2*incidence_leaf(B,cut_J,ss))*ss-0",
)

# Apply the same root-excluded internal-cut profile to the second-stage
# refinement, retaining the root's fixed H-potential in hmin.
replace_once(
    "        A,z=ref_cut(B,t,J,ss); H,I,theta=leaf_data(B,J,ss)",
    "        cut_t,cut_J=(t-1,J-5) if root==4 else (t,J)\n"
    "        A,z=ref_cut(B,cut_t,cut_J,ss); H,I,theta=leaf_data(B,cut_J,ss)",
)

# The global spectral shortcut was not certified for a degree-four root.
replace_once(
    "                        spec=spectral(t,J,q,p,root)",
    "                        spec=None if root==4 else spectral(t,J,q,p,root)",
)

# Run the shared exact profile engine, but replace its old six-cut-only
# __main__ assertions with a root-4-specific report.
marker = "if __name__=='__main__':"
if src.count(marker) != 1:
    raise RuntimeError("expected exactly one original main block")
src = src.split(marker, 1)[0]

ns = {"__name__": "metric14_root4_probe139"}
exec(compile(src, str(SOURCE), "exec"), ns)

checked, first, rows = ns["sweep"](True)
second, remaining = ns["refine_profiles"](rows, True)
root4 = [r for r in remaining if r[2] == 4]
assert not root4, ("ROOT4_RESIDUALS", len(root4), root4)
print("ROOT4_PROFILE_CLOSED", flush=True)
print("ALL_RESIDUALS", len(remaining), remaining, flush=True)
print("ROOT4_COUNTS", {
    "checked": checked,
    "first_stage": dict(first),
    "second_stage": dict(second),
}, flush=True)
