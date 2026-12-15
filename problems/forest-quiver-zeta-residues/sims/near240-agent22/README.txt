Exact generic mixed A=240 triple-tie reduction, agent22, 2026-12-15.
Assumptions: forest-quiver A30/A54/A62/A75 coarse/fine faces and intermediate
field equation, one tied maximum 121, two tied light leaves y,z, untied light
121-y-z, all light weights >=2. See accompanying mathematical note.
Run in a directory containing these sources:
  python3 project240.py > a240-proj.txt
  g++ -O3 -std=c++17 sparse240.cpp -o sparse240
  ./sparse240 < a240-proj.txt > a240-upper-hits.txt
  python3 replay240.py
  python3 show240.py
  g++ -O3 -std=c++17 mass240.cpp -o mass240
  ./mass240 < a240-proj.txt > mass.log
  python3 test240.py field
  python3 closure240.py 0
  python3 test240.py residual 0
The low-support core indices range 0..29 and each covers 6786 weights.
The high-support core indices refer to the full 1035-core enumeration, not
those 30 cores. high240.py reports any unresolved cases in JSON, and may be
used with test240.py high to test that a given core's residual list is empty.
No finite precision or unresolved affine case is treated as an exclusion.
