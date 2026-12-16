"""Rooted-refinement certificates for the two extra abelian positive cases."""
from runpy import run_path
from pathlib import Path
positive = run_path(str(Path(__file__).with_name("rank-two-finite-agent43.py")))["positive"]
positive((6,2,2),[(0,1,0),(1,0,0),(1,0,1),(1,1,1),
                  (2,0,1),(2,1,1),(3,0,0),(3,0,1),(3,1,0),(5,0,0)],
         [4,8,28,46,48])
positive((4,2,2,2),[(0,0,1,0),(0,1,0,0),(0,1,0,1),(0,1,1,1),
                    (1,0,0,0),(1,0,1,0),(1,0,1,1),(1,1,0,0),(1,1,0,1),
                    (2,0,1,1),(2,1,1,1),(3,0,0,1),(3,0,1,0),(3,1,0,0)],
         [4,6,24,52,64])
