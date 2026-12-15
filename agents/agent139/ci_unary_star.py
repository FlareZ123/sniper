"""Run the exact proof diagnostic at the prepared research revision."""
from pathlib import Path
import runpy
path = Path("problems/lillo-rosas-record-invariants/sims/check_unary_star_schur139.py")
runpy.run_path(str(path), run_name="__main__")
