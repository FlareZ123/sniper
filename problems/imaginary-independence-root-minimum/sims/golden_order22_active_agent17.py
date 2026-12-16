"""Generate the original exact journals using the faster LP heuristic."""
import sys
import golden_order22_hull_agent17 as H
from active_solver_agent17 import Active
H.CB.T=H
H.CB.linprog=Active()
r,q,e,sec=map(int,sys.argv[1:5]);ok=H.CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify');sys.exit(0 if ok else 2)
