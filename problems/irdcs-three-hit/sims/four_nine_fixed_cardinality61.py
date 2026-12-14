"""Exact fixed-cardinality capacities for issue #5461. No external packages."""
import ast
from pathlib import Path

source = Path(__file__).with_name("four_nine_two_counts51.py").read_text()
knots = {}
for node in ast.parse(source).body:
    if isinstance(node, ast.Assign):
        for target in node.targets:
            if isinstance(target, ast.Name) and target.id in ("MIN_KNOTS", "MAX_KNOTS"):
                knots[target.id] = ast.literal_eval(node.value)

def prices(v, step):
    half = []
    for i in range(1000):
        j, a = divmod(i, step)
        b = min(step, 999-j*step)
        half.append(((b-a)*v[j]+a*v[j+1]+b//2)//b)
    return half + half[::-1]

def solve(w, h):
    rows = {}
    for d in range(201,630):
        rows[d] = []
        for a in range(1,d+1):
            xs = range(a,2001,d)
            k = len(xs)
            if 4 <= k <= 9 and ((d <= 222) == (k == 9)):
                rows[d].append((a,k,sum(w[x-1] for x in xs)))
    assert sum(map(len,rows.values())) == 139348
    b = {d:max(v for a,k,v in rs) for d,rs in rows.items()}
    low = sum(sorted((b[d] for d in range(201,223)),reverse=True)[:4])
    mid = sum(b[d] if d <= 374 else max(0,b[d]) for d in range(223,501))
    ordered = sorted(range(501,630),key=lambda d:(-b[d],d))
    top = ordered[:h]
    high = sum(b[d] for d in top)
    P = sum(w)
    gap = low+mid+high-P
    if h == 93:
        assert (P,low,mid,high,gap) == (5965816,117873,4838125,1016050,6232)
        assert min(b[d] for d in range(375,501)) == 11935 > gap
        print("H=93: all middle moduli 223..500 mandatory; 375 rows total")
    else:
        target = 2000-36-4*h
        dp = {0:0}
        for d in range(223,501):
            opts = {0:0} if d > 374 else {}
            for a,k,v in rows[d]:
                opts[k] = max(v,opts.get(k,v))
            q = {}
            for s,p in dp.items():
                for k,v in opts.items():
                    if s+k <= target:
                        q[s+k] = max(p+v,q.get(s+k,p+v))
            dp = q
        mid = dp[target]
        gap = low+mid+high-P
        cut, nxt = b[ordered[h-1]], b[ordered[h]]
        assert (P,low,mid,high,gap,cut,nxt) == (-157610,562,36274,-184982,9464,-9698,-10030)
        assert set(top) == set(range(501,595))
        force = sorted(d for d in top if b[d]-nxt > gap)
        forbid = sorted(d for d in ordered[h:] if cut-b[d] > gap)
        assert force == list(range(501,551))
        assert forbid == list(range(618,630))
        assert b[550]-nxt == 9467
        rejected = sum((b[d] if d in top else cut)-v > gap
                       for d in range(501,630) for a,k,v in rows[d])
        assert rejected == 2303
        print("H=94: all 501..550 mandatory, 618..629 forbidden; 2303 high rows rejected")
    print("P, L, M, T, gap:",P,low,mid,high,gap)

if __name__ == "__main__":
    solve(prices(knots["MIN_KNOTS"],20),93)
    solve(prices(knots["MAX_KNOTS"],10),94)
