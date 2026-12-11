"""Finite completion of the degree-four/five/six block-credit theorem."""
from nb456_exactside34 import *

def cases():
 for q in range(9,13):yield ('p2',q),high_data(q,'two',2,True)
 for q in range(9,20):
  if q!=10:yield ('two',q),high_data(q,'two',3)
 for q in (10,11):yield ('three',q),high_data(q,'three',3)
 yield ('four',9),high_data(9,'four',4)
 for sizes in all_sizes(9,3,3):yield ('three-minimal-sides',9,sizes),high_data(9,'three',3,sizes=sizes)
 for sizes in all_sizes(10,2,3):
  if 4 in sizes:yield ('two-exact-side',10,sizes),exactside_data(10,sizes)
  else:yield ('two-minimal-sides',10,sizes),high_data(10,'two',3,sizes=sizes)
if __name__=='__main__':
 worst=None;count=0
 for label,data in cases():
  val=certificate(data);assert val<0,(label,val)
  print('PASS',label,'exact',val,'approx',float(val),flush=True);count+=1
  worst=val if worst is None else max(worst,val)
 print('PASS all residual LPs',count,'worst',worst,flush=True)
