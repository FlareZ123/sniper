#!/usr/bin/env python3
"""The exact variable-f domains and candidate rows from complete-agent60.md."""
from block_certificate_core_agent60 import AND
from periodicity_sectors_agent60 import pos_rows,near_rows
from remaining_sectors_agent60 import far_rows,boundary_rows,even_rows
from odd_center_agent60 import rows as oddrows

def f3rows():
 R=[]
 def row(q,l,u,c):R.append((str(q),str(l),str(u),c))
 row('2*i+1',0,0,'0<=i<3*h and (i=0 or i>=h or j>=1)')
 row('2*i+1',1,1,'h<=i<=2*h and 2*j<=i-h')
 row('2*i+1',1,1,'2*h<i<3*h and 2<=j<h and i<=2*h+j-1 and i>=h+2*j')
 row('2*i',2,2,'0<=i<h and ((h=1 and j>=1) or (h>=2 and 2*j>=h+i+2))')
 row('2*i',2,2,'h<=i<2*h and (j<=i-h or 2*j>=h+i+2 or h=2 and j>=3)')
 row('2*i',2,2,'i=2*h and (h<=3 or j<=h+1 or 2*j>=3*h+2)')
 row('2*i',2,2,'2*h<i<3*h and ((i=2*h+1 or i=2*h+2 and j>=1 or i>=2*h+3 and 2*j>=i-2*h) and (i>3*h-4 or j<=i-h+1) or i<=3*h-4 and 2*j>=h+i+2)')
 return R

def cases():
 yield 'close','h=0 and f>=2 and 1<=x<f',(0,3),'x-1',[('1','0','0','j=0'),('1','x','f+x-1','j=0'),('1','x-1','f+x-2','j>=1')]
 yield '3f-1','h=1 and f>=4 and x=1',(6,2),'f-3',[('1','0','0','j>=0'),('1','1','1','j>=1'),('1','-1','-1','j>=2'),('3','-1','f-3','j>=0'),('3','f-2','f-2','j=0'),('5','0','f-3','j>=0'),('5','-1','-1','j=0'),('5','f-2','f-2','j=0'),('8','-4','-3','j>=0')]
 yield 'odd center','h>=1 and f>=4 and x=0',(6,2),'f-1',oddrows(0)
 yield 'odd center -1','h>=2 and f>=4 and x=1',(6,2),'f-3',oddrows(-1)
 yield 'even multiple','h>=1 and f>=5 and x=0',(6,-2),'f-1',even_rows(0)
 yield 'even+1','h>=1 and f>=4 and x=1 and (h>=2 or f>=5)',(6,-1),'1',even_rows(1)
 yield 'far negative','h>=1 and x>=2 and f>=2*x',(6,-1),'2*x-1',far_rows()
 yield 'odd midpoint','h>=1 and x>=3 and f=2*x-1',(6,0),'0',boundary_rows()
 yield 'near center','h>=1 and x>=2 and f>=2*x+2',(6,2),'f-2*x-1',near_rows()
 yield 'f3 midpoint','h>=1 and f=3 and x=2',(6,0),'0',f3rows()
 for kind,hcond,xcond in [('h1','h=1','x>=1'),('broad','h>=3','x>=3'),('broad','h=2','x>=4'),('one','h>=3','x=1'),('two','h>=2','x=2'),('h2one','h=2','x=1'),('h2three','h=2','x=3')]:
  for c in (0,1):
   mr=f'2*x-1+{-c}*f';dom=AND('f>=4','1<=x<f',hcond,xcond,f'0<=({mr})<f')
   yield f'positive {kind} carry {c}',dom,(6,3+c),mr,pos_rows(kind)
