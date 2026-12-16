#!/usr/bin/env python3
"""Independently verify parametric witness intervals by the three-chain DP.

This program does not import the reverse-state recurrence or its search.
It computes all six ordinary defects from admissible ranking optimization,
then uses the elementary fixed-bundle shift identity to recover intervals.
"""
import argparse
import json
from fractions import Fraction
from pathlib import Path
from general_score_dp_agent48 import max_defect


def main(path):
    verified = []
    for row in map(json.loads, Path(path).read_text().splitlines()):
        m = row['m']
        for item in row['witnesses']:
            word = tuple(map(int, item['word']))
            assert len(word) == m
            lo,hi = Fraction(-1),Fraction(1)
            defects = {}
            for i in [1,2,3]:
                for j in [1,2,3]:
                    if i == j or j not in word:
                        continue
                    ordinary = max_defect(word,i,j,tuple(range(m,0,-1)))
                    slope = word.count(j)-1-word.count(i)
                    defects[f'{i}->{j}'] = {'ordinary':str(ordinary),'slope':slope}
                    if slope < 0:
                        lo = max(lo,-ordinary/slope)
                    elif slope > 0:
                        hi = min(hi,-ordinary/slope)
                    else:
                        assert ordinary <= 0,(m,item,i,j,ordinary)
            assert lo <= hi,(m,item,lo,hi)
            assert [str(lo),str(hi)] == item['interval'],(m,item,lo,hi)
            # Directly solve the scoring problem again at both rational endpoints.
            for beta in set([lo,hi]):
                scores = tuple(Fraction(t)+beta for t in range(m,0,-1))
                for i in [1,2,3]:
                    for j in [1,2,3]:
                        if i != j and j in word:
                            got = max_defect(word,i,j,scores)
                            assert got <= 0,(m,item,beta,i,j,got)
                            ordinary = Fraction(defects[f'{i}->{j}']['ordinary'])
                            slope = defects[f'{i}->{j}']['slope']
                            assert got == ordinary+beta*slope
            verified.append({'m':m,'word':item['word'],'interval':[str(lo),str(hi)],
                             'ordinary_defects_and_slopes':defects})
    print(json.dumps({'witness_intervals_checked':len(verified),'checks':verified},
                     indent=2,sort_keys=True))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('log',type=Path)
    main(parser.parse_args().log)
