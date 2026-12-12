#!/usr/bin/env python3
"""Exact scalar verification of the signed cyclic count envelopes.
Usage: python verify_cycle_agent91.py t rate_num rate_den sign const_num const_den file.csv [start_m=21]
The CSV contains one row per block boundary, with divisor leading to next row.
Optional part2/part3 are raw unrounded intermediate continuation dots.
"""
import csv,sys
from fractions import Fraction
def verify(t,num,den,sign,constant,path,start_m=21):
    rows=[{k:int(v) if v else None for k,v in row.items()} for row in csv.DictReader(open(path))]
    P=1; ps={}; values={}; final=rows[-1]; h1=final['h']; h0=h1-t
    assert final['cyc_cert']==1 and rows[0]['h']==0
    for row in rows:
        h=row['h']; m=t+h; ps[h]=P
        assert sign*row['min']>0 and sign*row['max']>0
        for k,r in [('dot0',0),('dot1',1),('part2',2),('part3',3)]:
            d=row.get(k)
            if d is not None:
                val=Fraction(abs(d)*P*den**(m+r),32760*num**(m+r))
                assert sign*d>0
                if m+r in values:values[m+r]=(max if sign>0 else min)(values[m+r],val)
                else:values[m+r]=val
        assert row['divisor']>0
        P*=row['divisor']
    ratio=Fraction(final['ratio_num'],final['ratio_den'])*Fraction(ps[h1],ps[h0])
    assert sign*(ratio-Fraction(num,den)**t)>=0
    vals=[values[m] for m in range(start_m,t+h1)]
    worst=(min if sign>0 else max)(vals)
    assert sign*(worst-constant)>0
    print('PASS t=',t,'base=',h0,h1,'exact block ratio=',ratio,'worst normalized count=',worst,'approx=',float(worst))
if __name__=='__main__':
    t,num,den,sign,cn,cd=map(int,sys.argv[1:7])
    verify(t,num,den,sign,Fraction(cn,cd),sys.argv[7],int(sys.argv[8]) if len(sys.argv)>8 else 21)
