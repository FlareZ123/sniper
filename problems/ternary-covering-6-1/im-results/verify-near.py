"""Exact verification of near-covers and three 73-word completions."""
from pathlib import Path
from itertools import product
p=[3**i for i in range(6)]
N=729
def digits(x):
    return tuple(x//q%3 for q in p)
def uncovered(code):
    assert len(code)==len(set(code)) and all(0<=x<N for x in code)
    cd=[digits(c) for c in code]
    return [x for x in range(N) if all(sum(a!=b for a,b in zip(digits(x),c))>1 for c in cd)]
holes_expected=[[606,609],[211,348],[327,329],[96,123]]
for i,line in enumerate(Path(__file__).with_name("near-covers.txt").read_text().splitlines()):
    c=list(map(int,line.split()))
    assert len(c)==72
    holes=uncovered(c)
    assert holes==holes_expected[i]
    extra=[603,None,327,96][i]
    if extra is not None:
        assert extra not in c and uncovered(c+[extra])==[]
    print(i+1,len(c),holes,"73-completion",extra)
