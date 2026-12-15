"""Eight-minimum path-fan extension of the geometric leading-form census.

Inherited exact overapproximation: top_fan119.py (blob d6fc0872bf14bd5f840409c860392fe221719103).
No realizability assumptions beyond the necessary tests in that enumerator.
Stars are handled separately by the horizontal theorem.
"""
import json
import sys
import top_fan119 as t

def is_star(P):
    return any(all(abs(t.det(p,q))==1 for q in P if q!=p) for p in P)

def indices():
    return [i for i,P in enumerate(t.fans(8)) if t.geom(P) is not None and not is_star(P)]

if __name__=="__main__":
    if sys.argv[1]=="list":
        print(json.dumps(indices()))
    else:
        i=int(sys.argv[1])
        assert i in indices()
        print("FAN_INDEX",i,flush=True)
        t.run(8,fan_index=i)
