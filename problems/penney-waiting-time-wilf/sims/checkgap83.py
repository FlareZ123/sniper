#!/usr/bin/env python3
import re,sys
from math import comb,isqrt
from pathlib import Path

def c2(a,d,c):return comb(2*a+d,a)*comb(2*c+d,c)
def c3(a,d,c):
 left=[comb(2*a+d+t,a)*comb(a+d+t,t) for t in range(a+1)]
 right=[comb(3*c+d-r,c)*comb(2*c+d-r,c-r) for r in range(c+1)]
 out=0
 for t,l in enumerate(left):
  h=d-1+a-t;term=1;subtotal=0
  for r,v in enumerate(right):
   subtotal+=term*v;term=term*(r+h+1)//(r+1)
  out+=l*comb(h,a-t)*subtotal
 return out

def check(path):
 lines=Path(path).read_text().splitlines();header=lines[0];m=re.fullmatch(r'D=(\d+) a=\[0,(\d+)\) Bmax=(\d+) small=(\d+) tail=(\d+) crossings=(\d+) fallback=(\d+) interval=(\d+) mpfr=(\d+) exact=(\d+) maxX=(\d+) collisions=(\d+)',header);assert m,header
 d,T,B,*_,count=map(int,m.groups());assert T==d*(d+1);assert len(lines)==count+1
 rows=set();k=(d+1)*(d-2)//2;n=d*d*(d*d-1)//4
 expected={(k+u,d,k+n//u+1,k+u+1,d,k+n//u) for u in range(1,isqrt(n)+1) if n%u==0 and u<n//u}
 if d==2:expected.add((0,2,13,2,2,11))
 for l in lines[1:]:
  vals=list(map(int,re.findall(r'\d+',l)));assert len(vals)==7,l
  m,a,D,c,b,E,x=vals;assert D==E==d and a+d+c==b+d+x==m and a<b<=x
  assert c2(a,d,c)==c2(b,d,x),l
  assert c3(a,d,c)<c3(b,d,x),l
  rows.add((a,d,c,b,d,x))
 assert len(rows)==count
 assert rows==expected,(d,rows^expected)
 print(header,'all c3 strictly separated; exact divisor set matched',flush=True)
if __name__=='__main__':
 for p in sys.argv[1:]:check(p)
