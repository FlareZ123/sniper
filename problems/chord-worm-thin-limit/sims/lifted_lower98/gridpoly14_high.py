#!/usr/bin/env python3
"""Close the uncovered A106 upper-width strip [259/200,13/10].
Reuse the unmodified gridpoly14 checker and enlarge the affine-shift box to 3/10.
"""
import gridpoly14 as g
from fractions import Fraction as F
import sys

def configure():
    g.WMIN=F(259,200)
    g.WMAX=F(13,10)
    g.D=g.WMAX-1

def main():
    configure()
    if sys.argv[1]=='verify':
        g.verify2(0,1,int(sys.argv[2]),sys.argv[3],len(sys.argv)>4)
    else:
        m=int(sys.argv[1]);cap=int(sys.argv[2]);path=sys.argv[3]
        g.check_assumptions()
        with open(path,'w') as f:g.search_nodes([(g.root2(0,1,m),0)],f,'high',cap)

if __name__=='__main__':main()
