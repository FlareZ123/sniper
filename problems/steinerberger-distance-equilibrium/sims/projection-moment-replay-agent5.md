# Reproduction

Run from the problem's sims directory (standard Python 3; only the optional --propose step uses NumPy/SciPy):
```sh
python3 agent5_moment_square.py --max-r 15
python3 agent5_moment_triangle.py --max-degree 16
base64 -d square-m64-fixed.json.gz.b64 | gzip -d > /tmp/square-m64-fixed.json
base64 -d triangle-m96-fixed.json.gz.b64 | gzip -d > /tmp/triangle-m96-fixed.json
sha256sum /tmp/{square-m64,triangle-m96}-fixed.json
python3 agent5_square_lower.py /tmp/square-m64-fixed.json
python3 agent5_triangle_lower.py /tmp/triangle-m96-fixed.json
```
Fixed data SHA256: square 5f81668bc69a2700798ba28fd07e2dc572c357bb80fc6e040db9d550a78dbc44; triangle 64365b224a12618e3a4a40ad0f830da0734f2e2c1bd05cc359f053be934b7343.
Local integer verification, 2026-12-05:
- square m=64, 2145 orbits, TV=18.733128, energy in [1.898161564047, 1.898161564048].
- triangle m=96, 817 orbits, TV=11.729174, energy in [1.221092851542, 1.221092851543].
These fixed witnesses rounded to denominator 10^6 are slightly weaker than the original proposal+verification at denominator 10^12 (square) or 6*10^12 (triangle), but need no numerical solver to replay.
Original proposal/replay commands:
```sh
OPENBLAS_NUM_THREADS=2 python3 agent5_square_lower.py /tmp/square-m64.json --propose 64
OPENBLAS_NUM_THREADS=2 python3 agent5_triangle_lower.py /tmp/triangle-m96.json --propose 96
```
Observed certified energy intervals respectively [1.898161565369,1.898161565370] and [1.221092852024,1.221092852025].
Exact upper script final rows (all preceding pivots checked positive):
square degree=30 variables=71 gap=[0.0961793608146221,0.0961793608146221] upper <= 1.903820639186
triangle degree=16 variables=29 gap=[0.0727693921177976,0.0727693921177976] upper <= 1.226268713559
All displayed upper decimals are outward-rounded integers; gap displays are approximate for readability.
