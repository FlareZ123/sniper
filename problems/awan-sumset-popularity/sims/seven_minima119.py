"""Exact seven-minimum replay: every path is classified or is a star."""
import argparse
from top_fan119 import fans,geom,det,run
expected = {
  1:(102676,18721,14302,69653),
  3:(102676,21250,12127,69299),
  4:(102676,24164,13381,65131),
  8:(102676,18657,14688,69331),
  9:(102676,26048,10203,66425),
  12:(102676,24350,11052,67274),
  14:(21616,2746,3837,15033),
  15:(21616,3232,2557,15827),
  17:(21616,3064,2741,15811),
  19:(21616,3568,2534,15514),
  21:(21616,3516,2529,15571),
}
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("index",type=int)
    args=ap.parse_args()
    paths=[];stars=[]
    for i,P in enumerate(fans(7)):
        if geom(P) is None:continue
        if any(all(abs(det(p,q))==1 for q in P if q!=p) for p in P):
            stars.append(i)
        else:paths.append(i)
    assert stars==[0,13,18,20] and paths==list(expected)
    assert args.index in expected
    st,bad=run(7,fan_index=args.index)
    assert not bad
    assert tuple(st[x] for x in ('patterns','geometric','pair','collapse'))==expected[args.index]
    print('PASS exact seven-minimum nonstar census',args.index,dict(st),flush=True)
if __name__=="__main__":main()
