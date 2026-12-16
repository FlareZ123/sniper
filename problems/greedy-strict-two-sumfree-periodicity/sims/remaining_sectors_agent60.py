#!/usr/bin/env python3
"""Remaining sectors for first seed f>=5, plus many f=4 cases.
Uses exact integer-set certificate, not a sampled finite check."""
from block_certificate_core_agent60 import *

def far_rows():
 R=[]
 def row(q,l,u,c):R.append((str(q),str(l),str(u),c))
 low='0<=i<h';q='2*i+1'
 row(q,0,0,AND(low,'i=0 or j>=1'))
 row(q,-1,-1,AND(low,'x>=3',OR('i=h-1 and j>=1','h=2 and i=0 and j>=2','h=3 and i<=1 and j>=2','h>=4 and i=h-2 and j>=h-1','h>=4 and i=h-3 and j>=2*h-5','h>=4 and i<=h-4 and j>=h-1+i')))
 row(q,-2,-2,AND(low,'x>=4','(i=h-1 and j>=h+1) or (i<h-1 and j>=h+1 and j>=h+i)'))
 row(q,-3,-3,AND(low,'x>=5','j>=h+1 and (i=h-1 and j>=2*h-1 or i<h-1 and j>=h+1+i)'))
 row(q,'2-x',-4,AND(low,'j>=h+1+i'))
 row(q,'1-x','1-x',AND(low,'x>=3',OR('x=3 and i=h-1 and j>=h+2','x=3 and i<h-1 and j>=h+2 and j>=h+i+1','x=4 and j>=h+2 and ((i=h-1 and j>=2*h-1) or (i<h-1 and j>=h+i+1))','x>=5 and j>=h+2 and j>=h+i+1')))
 small=[[1],[2,1],[2,2,1],[3,3,3,1],[3,4,3,3,1]]
 for h,tt in enumerate(small,1):
  for i,t in enumerate(tt):row(q,-1,-1,f'x=2 and h={h} and i={i} and j>={t}')
 row(q,-1,-1,AND(low,'x=2 and h>=6',OR('i=h-1 and j>=1','i=h-2 and 2*j>=h+1','i=h-3 and h%2=0 and j>=h-1','i=h-3 and h%2=1 and j>=h-2','i=h-5 and h%2=1 and 2*j>=h+i','i<=h-4 and (i!=h-5 or h%2=0) and 2*j>=h+i+2')))
 q='2*h+2*i'
 row(q,'x+1','f',low)
 row(q,'x','x',AND(low,'i>=1 or j=0'))
 row(q,'f+1','f+1',AND(low,'x>=3','j<=i+1'))
 row(q,'f+2','f+x-2',AND(low,'j<=i'))
 row(q,'f+x-1','f+x-1',AND(low,'j=0 or (x>=3 and i<h-1 and j<=i-1) or (x=2 and i<h-1 and 2*j<=i)'))
 q='4*h+2*i'
 row(q,'x','x',AND(low,OR('i=0','x=2 and (i<=1 or 2*j>=i)','x>=3 and j>=i+1')))
 row(q,'x+1','2*x-3',AND(low,'j>=i'))
 row(q,'2*x-2','2*x-2',AND(low,'x>=3','j>=i-1'))
 row(q,'2*x-1','2*x-1',low)
 row(q,'2*x','2*x','i=0')
 return R

def boundary_rows():
 R=[]
 for q,l,u,c in far_rows():
  if q!='2*i+1' or l=='1-x':continue
  R.append((q,l,u,c))
 def row(q,l,u,c):R.append((q,str(l),str(u),c))
 row('2*i+1','1-x','1-x','0<=i<h and j>=h+2 and (i=0 or j>=h+3) and j>=h+i+1')
 row('2*i','x+1','f-1','h<=i<=2*h')
 row('2*i','x','x','h<=i<=2*h and (i>h or j=0 or j>=h+3)')
 row('2*i+1',0,0,'h<=i<3*h')
 row('2*i+1',1,1,'h<=i<=2*h and j<=i-h+1')
 row('2*i+1',2,'x-2','h<=i<2*h and j<=i-h')
 row('2*i+1','x-1','x-1','h<=i<2*h and (j=0 or i<2*h-1 and j<=i-h-1)')
 row('2*i','x','x','2*h<i<3*h and j>=i-2*h+1')
 row('2*i','x+1','f-2','2*h<i<3*h and j>=i-2*h')
 row('2*i','f-1','f-1','2*h<i<3*h and j>=i-2*h-1')
 return R

def even_rows(y):
 R=[]
 def row(q,l,u,c):R.append((str(q),str(l),str(u),c))
 row(1,0,0,'i=0')
 row(1,-1,-1,OR('h=1 and j>=1','h=2 and j>=2',f'h>=3 and j>={3-y}'))
 q='2*i+1'
 if y==0:
  row(q,-3,-3,'2<=i<h and ((h<=4 and j>=6-i) or (h>=5 and ((i=2 and j>=5) or (i>=3 and j>=4))))')
  row(q,-2,-2,'2<=i<h and ((i=2 and j>=3) or (i>=3 and j>=2))')
 else:
  row(q,-1,-1,'1<=i<h and (i=h-1 and j>=1 or i<h-1 and j>=2)')
  row(q,-2,-2,'2<=i<h and j>=3')
 q='2*h+2*i';low='0<=i<h'
 if y==0:
  row(q,1,'f-4',low)
  row(q,0,0,AND(low,'i>=1 or j=0'))
  row(q,'f-3','f-3',AND(low,'i<=1 or j<=1 or i>=4 and j<=2'))
  row(q,'f-2','f-2',AND(low,'i<=1 or j=0'))
  row(q,'f-1','f-1',AND(low,'j=0 or i=2 and j=1'))
  q='4*h+2*i'
  row(q,0,0,'i=0')
  row(q,-1,-1,'1<=i<h')
  row(q,-2,-2,AND('1<=i<h',OR('i=1','i=2 and j>=1','i>=3 and j>=2')))
 else:
  row(q,2,'f-2',low)
  row(q,1,1,AND(low,'i>=1 or j=0'))
  row(q,'f-1','f-1',AND(low,'i<=1 or j<=1'))
  row(q,'f','f',AND(low,'j=0'))
  q='4*h+2*i'
  row(q,1,1,low)
  row(q,2,2,'i=0')
  row(q,0,0,'1<=i<h and (i=1 or j>=1)')
 return R

def simple():
 rows=[('1','0','0','j=0'),('1','x','f+x-1','j=0'),('1','x-1','f+x-2','j>=1')]
 certify('close seeds','h=0 and f>=2 and 1<=x<f',(0,3),'x-1','1','x',rows)
 rows=[('1','0','0','j>=0'),('1','1','1','j>=1'),('1','-1','-1','j>=2'),('3','-1','f-3','j>=0'),('3','f-2','f-2','j=0'),('5','0','f-3','j>=0'),('5','-1','-1','j=0'),('5','f-2','f-2','j=0'),('8','-4','-3','j>=0')]
 certify('3f-1','h=1 and f>=4 and x=1',(6,2),'f-3','2','f-1',rows)

if __name__=='__main__':
 certify('far-negative','h>=1 and x>=2 and f>=2*x',(6,-1),'2*x-1','2*h','x',far_rows())
 certify('odd-boundary','h>=1 and x>=3 and f=2*x-1',(6,0),'0','2*h','x',boundary_rows())
 certify('even multiple','h>=1 and f>=5 and x=0',(6,-2),'f-1','2*h','0',even_rows(0))
 certify('even+1','h>=1 and f>=4 and x=1 and (h>=2 or f>=5)',(6,-1),'1','2*h','1',even_rows(1))
 simple()
 lib.isl_ctx_free(ctx)
