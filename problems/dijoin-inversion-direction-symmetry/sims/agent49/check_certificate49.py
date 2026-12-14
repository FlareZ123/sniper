#!/usr/bin/env python3
"""Check all 89 rank minima and the exact strict-asymmetry certificate."""
import argparse,json
from pathlib import Path
from tight import good_symmetric

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("certificate",type=Path)
    parser.add_argument("inherited",type=Path)
    args=parser.parse_args()
    c=json.loads(args.certificate.read_text())
    old=json.loads(args.inherited.read_text())
    assert c["n"]==old["n"]==45 and c["g"]==old["g"]==1
    den=int(c["denominator"],16)
    assert den==int(old["denominator"],16)==good_symmetric(45)
    prev={row["d"]:int(row["bound"],16) for row in old["ranks"]}
    new={int(d):int(b,16) for d,b in c["new_rank_bounds"].items()}
    assert set(prev)==set(range(2,91)) and set(new)==set(range(74,87))
    ranks={row["d"]:int(row["bound"],16) for row in c["ranks"]}
    assert len(c["ranks"])==89
    assert ranks=={d:min(v,new.get(d,v)) for d,v in prev.items()}
    B=sum(ranks.values())
    assert B==int(c["numerator"],16)<den
    print("ALL 89 RANKS; EXACT PASS",B,den,"ratio",B/den)
if __name__=="__main__":main()
