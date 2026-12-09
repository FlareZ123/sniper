#!/usr/bin/env python3
"""Check every search witness by the separate general-score three-chain DP."""
import argparse
import json
from fractions import Fraction
from pathlib import Path
from general_score_dp_agent48 import max_defect


def main(paths):
    output=[]
    for path in paths:
        for row in map(json.loads,Path(path).read_text().splitlines()):
            if not row.get("possible"):
                continue
            beta,m=row["beta"],row["m"]
            word=tuple(map(int,row["witness"]))
            assert len(word)==m
            scores=tuple(Fraction(m+beta+1-t) for t in range(1,m+1))
            defects={}
            lower=Fraction(-1)
            upper=None
            for i in [1,2,3]:
                for j in [1,2,3]:
                    if i==j or j not in word:
                        continue
                    value=max_defect(word,i,j,scores,1)
                    assert value<=0,(beta,row,i,j,value)
                    defects[f"{i}->{j}"]=str(value)
                    ordinary=max_defect(word,i,j,tuple(s-beta for s in scores),1)
                    coefficient=word.count(j)-1-word.count(i)
                    if coefficient<0:
                        lower=max(lower,-ordinary/coefficient)
                    elif coefficient>0:
                        bound=-ordinary/coefficient
                        upper=bound if upper is None else min(upper,bound)
                    else:
                        assert ordinary<=0
            output.append({"beta":beta,"m":m,"word":row["witness"],
                           "defects":defects,
                           "exact_shift_interval":[str(lower),str(upper) if upper is not None else "infinity"]})
    print(json.dumps(output,indent=2,sort_keys=True))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("logs",nargs="+")
    args=parser.parse_args()
    main(args.logs)
