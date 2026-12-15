#!/usr/bin/env python3
"""Verify rational upper bounds on the old cap limits using A7 exact balls."""
from contour_certificate_agent7 import *
import sys
CASES={3:(12,2,1),4:(128,2235,1000),5:(512,2300,1000),6:(2048,23165,10000),7:(4096,23206,10000),8:(16384,23216,10000)}
if __name__=="__main__":
 s=int(sys.argv[1])
 N,num,den=CASES[s]
 if s==3:
  # Source's all-order strict upper bound R_(n,2)<2.
  assert num==2*den
 else:
  c=critical_cert(Series(s-1))
  assert c.qlo*num>Q*den
 print("OLD_UPPER_PASS",s,N,num,den,flush=True)
