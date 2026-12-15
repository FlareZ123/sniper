#!/usr/bin/env python3
"""Replay all 12 low-support and 24 saturated batches, exact counts required."""
import collections,math,subprocess,sys
def run(args):
    s=subprocess.check_output(args,text=True).strip()
    print(s,flush=True)
    return {k:int(v) for k,v in (p.split("=") for p in s.split())}
low,sat=sys.argv[1:]
n=0;completions=0
for m,r,d in [(14,6,4),(14,10,4),(15,5,3),(15,9,3)]:
    for a in (1,3,7):
        x=run([low,str(m),str(r),str(a),str(d),"4"])
        assert (x["m"],x["r"],x["a"])==(m,r,a)
        assert x["all"]==math.comb(62,r-2) and x["near"]==0
        n+=x["all"];completions+=x["extend"]
assert (n,completions)==(11620471086,1129296)
for case,expected in [(0,(6284778,2126184,19782)),(1,(6434599,2051263,16308))]:
    totals=collections.Counter()
    for batch in range(12):
        x=run([sat,str(case),str(batch)])
        assert x.pop("case")==case and x.pop("batch")==batch
        assert x["opposite"]==x["found"]==0
        totals.update(x)
    assert totals["all"]==math.comb(61,10)==90177170226
    assert (totals["weight"],totals["defects"],totals["cap"])==expected
    print("SATURATED TOTAL",case,dict(totals),flush=True)
print("ALL THREE-SINGLETON BRANCHES EXCLUDED",flush=True)
