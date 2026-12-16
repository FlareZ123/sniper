#!/usr/bin/env python3
"""Replay A61's marked-cross bound with A143's rank-stratified correction."""
import argparse
import sharper61
from update143 import restriction
from refined import census as orig_census
sharper61.restriction=restriction
p=argparse.ArgumentParser()
p.add_argument('n',type=int)
p.add_argument('--g',type=int,default=2)
p.add_argument('--first',type=int,default=2)
p.add_argument('--last',type=int)
p.add_argument('--detail',action='store_true')
p.add_argument('--hultman',action='store_true')
a=p.parse_args()
if a.hultman: sharper61.census=lambda N,d,mode: orig_census(N,d,'hultman')
sharper61.bound61(a.n,a.g,a.first,a.last,a.detail)
