"""Read compact literal profile certificates, with exact full replay."""
from itertools import product
import gzip,sys
from pathlib import Path
import verify

def records(m,path):
 data=gzip.decompress(Path(path).read_bytes());i=0
 def get():
  nonlocal i
  n=0;shift=0
  while True:
   assert i<len(data) and shift<=128
   b=data[i];i+=1;n|=(b&127)<<shift
   if b<128:return n
   shift+=7
 def signed():
  n=get();return n//2 if n%2==0 else -(n//2)-1
 result=[];opens=set()
 for h in range(13,24,2):
  q=(h+1)//2-m;families=[(p,x,y) for p,x,y in product(range(m+1),range(q+1),range(q)) if q<p+x+y<=q+3]
  for prof in verify.profiles(q):
   tag=get();slots,tabs=verify.opts(h,m,prof)
   if tag==0:
    assert not verify.capok(h,slots,tabs);continue
   assert verify.capok(h,slots,tabs)
   if tag==1:opens.add((h,m,prof));continue
   if tag==2:samples=[(*families[get()],1)];bal=[0]*3
   else:samples=[(*families[get()],get()) for _ in range(tag-2)];bal=[signed() for _ in range(3)]
   result.append([h,m,prof,samples,bal])
 assert i==len(data)
 return result,opens

def main():
 p=Path(__file__).parent
 allr=[];expected=set()
 for m in (1,2,3):
  r,o=records(m,p/f'compact-m{m}.gz');allr+=r;expected|=o
 counts=verify.check_records(allr)
 actual={(h,m,p) for h,m,_,_,_,op in counts for p in op}
 assert actual==expected
if __name__=='__main__':main()
