#!/usr/bin/env python3
"""Positive offsets and near-center negative offsets, all unbounded parameters."""
from block_certificate_core_agent60 import *
def pos_rows(kind):
 def box(a,b,c,d):return (f'({a})+2*i',str(c),str(d),f'0<=i and ({a})+2*i<=({b})')
 H=[box('4*h+4','4*h+4','2*x-2','2*x-1'),box('4*h+6','6*h+2','2*x-1','2*x-1')]
 P=[box(1,1,0,0),box('2*h+1','4*h+1','x','f+x-1')]+H
 E=[box(1,1,0,0),box('2*h+1','2*h+1','x','f+x-2'),box('2*h+3','2*h+3','x','f+x-1')]
 if kind=='h1':
  Ps=[P];R=[box(1,1,0,1),box(3,3,'x','f+x-2'),box(5,5,'x+1','f+x-1')]+H
 elif kind=='broad':
  a='2*h+5';L=[box('2*h+7','4*h+1','x','2*x-3'),box('2*h+7','4*h+1','2*x','f+x-1')]
  R=E+H+L+[box(a,a,'x','2*x-4'),box(a,a,'2*x','f+x-1')]
  Ps=[P,E+H+L+[box(a,a,'x','2*x-3'),box(a,a,'2*x-1','f+x-1')]]
 else:
  M=[box('2*h+5','4*h+1','2*x','f+x-1')];R=E+H+M+[box(3,'2*h-1','x','x')]
  P1=E+H+M+[box('2*h+5','2*h+5','2*x-1','2*x-1')]
  P2=E+H+M+[box(5,'2*h-1','x','x')]
  if kind=='one':P1+=[box('2*h-1','2*h-1','x','x')]
  if kind=='h2three':P1+=[box('2*h+5','2*h+5','x','x')]
  Ps=[P] if kind=='h2one' else [P,P1,P2,P2] if kind=='h2three' else [P,P1,P2]
 rows=[]
 for j,B in enumerate(Ps+[R]):
  rows.extend((q,l,u,AND(c,f'j={j}' if j<len(Ps) else f'j>={j}')) for q,l,u,c in B)
 return rows
def positive():
 for kind,hcond,xcond in [('h1','h=1','x>=1'),('broad','h>=3','x>=3'),('broad','h=2','x>=4'),('one','h>=3','x=1'),('two','h>=2','x=2'),('h2one','h=2','x=1'),('h2three','h=2','x=3')]:
  for c in (0,1):
   mr=f'2*x-1+{-c}*f';dom=AND('f>=4','1<=x<f',hcond,xcond,f'0<=({mr})<f')
   certify('positive '+kind+' '+hcond+' '+str(c),dom,(6,3+c),mr,'2*h+1','x',pos_rows(kind))
def near_rows():
 R=[]
 def row(q,l,u,c):R.append((q,str(l),str(u),c))
 q='2*i+1';low='0<=i<h'
 row(q,'-x','-x',AND(low,'j>=h+1-i'))
 row(q,'-x+1','-2',AND(low,'j>=1','j>=h-i'))
 row(q,-1,-1,AND(low,'j>=1','j>=h-1-i'))
 row(q,0,0,AND(low,'i=0 or j>=1'))
 row(q,1,1,'i=h-1 and j>=1')
 q='2*h+1+2*i'
 row(q,'-x','f-2*x-1',low)
 row(q,'f-2*x','f-2*x',AND(low,'j<h+1-i'))
 row(q,'f-2*x+1','f-x-2',AND(low,'j<h-i'))
 row(q,'f-x-1','f-x-1',AND(low,'(i=0 and j=0) or (i>=1 and (j=0 or j<h-1-i))'))
 q='4*h+1';row(q,'1-x','f-2*x-1','i=0');row(q,'-x','-x','i=0 and j=0');row(q,'f-2*x','f-2*x','i=0 and j=0')
 q='4*h+4+2*i'
 def high(cond):row(q,'-3*x-1','-2*x-1',AND(low,cond.replace('k','(v+3*x+1)')))
 high('k=x')
 high('k=x-1 and ((i=0) or (i=h-1 and j>=1 and j>=h-2) or (1<=i<h-1 and ((i=1 and j>=h-2) or (i=2 and j>=2*h-6) or (i>=3 and j>=2*h-3-i))))')
 high('k<=x-2 and h=1 and ((k=0 and j>=2) or (k>=1 and j>=1))')
 high('k<=x-2 and h>=2 and i=0 and (k>=1 or j>=h+1) and ((k=x-2 and j>=h) or (k=x-3 and j>=2*h-2) or (k<=x-4 and j>=2*h-1))')
 high('k<=x-2 and h>=2 and i=h-1 and ((k=0 and j>=h+1) or (k>=1 and j>=h))')
 high('k<=x-2 and 1<=i<h-1 and ((k=x-2 and k>=1 and j>=2*h-2-i) or ((k=0 or k<=x-3) and j>=2*h-1-i))')
 return R
def near():certify('near-center negative','h>=1 and x>=2 and f>=2*x+2',(6,2),'f-2*x-1','2*h','f-x',near_rows())
if __name__=='__main__':
 if len(sys.argv)==1 or 'positive' in sys.argv:positive()
 if len(sys.argv)==1 or 'near' in sys.argv:near()
 lib.isl_ctx_free(ctx)
