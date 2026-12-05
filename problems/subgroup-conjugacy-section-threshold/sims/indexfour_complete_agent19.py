"""Finite last coefficient table for complete index-four forbidden-section theorem."""
from indexfour_rankfour_agent19 import maps, margin
from collections import Counter

def main():
    e=(2,1,1,1,1)
    results=Counter()
    for a,b in maps(5):
        if not a: continue # only two-dimensional square images
        results[bool((a|b)&1),2*margin(e,0,a,b)]+=1
    assert results==Counter({(False,2078):35,(True,3102):120}),results
    print("rank-five one-long rank-two coefficient table PASS",dict(results))

if __name__=="__main__":main()
