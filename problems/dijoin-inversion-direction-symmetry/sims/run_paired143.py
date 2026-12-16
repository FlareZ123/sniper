#!/usr/bin/env python3
import argparse
import paired143, combined143
from run_radical143 import bound
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,default=2);p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int);p.add_argument('--threshold-factor',type=int,default=2000000);p.add_argument('--quiet',action='store_true');a=p.parse_args()
    combined143.sieve_ratio=paired143.sieve_ratio
    bound(a.n,a.g,a.first,a.last,not a.quiet,bins_fn=combined143.combined_bins,threshold_factor=a.threshold_factor,exact_extension=True,compatible_band=True)
