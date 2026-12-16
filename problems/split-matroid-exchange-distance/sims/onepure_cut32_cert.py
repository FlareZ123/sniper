#!/usr/bin/env python3
"""Exhaustive shared-missing-label roots and literal replay of positive paths."""
import collections,hashlib,json,subprocess,sys
from pure_cut32_cert import replay

def main(gen,search):
 roots=[]
 for n in range(5,9):
  for r in (1,2):
   for h in range(r+1):
    out=subprocess.check_output([gen,str(n),str(r),str(h)],text=True)
    roots.extend(line for line in out.splitlines() if line.startswith('ROOT '))
    print(out.splitlines()[-1],flush=True)
 out=subprocess.check_output([search],input='\n'.join(roots)+'\n',text=True)
 lines=out.splitlines();assert len(lines)==len(roots)
 d=hashlib.sha256();hist=collections.Counter();nroots=collections.Counter()
 for i,(root,line) in enumerate(zip(roots,lines)):
  a=root.split();b=line.split();assert b[0]=='PASS' and int(b[1])==i
  n,r,h=map(int,a[1:4]);assert a[4]=='X' and a[5+n]=='Y' and a[6+2*n]=='F'
  X=tuple(map(int,a[5:5+n]));Y=tuple(map(int,a[6+n:6+2*n]));F=frozenset(map(int,a[7+2*n:]))
  rev,length=map(int,b[2:4]);assert rev in (0,1) and len(b)==4+n*length
  path=[tuple(map(int,b[4+j*n:4+(j+1)*n])) for j in range(length)]
  fixed,gain=replay(X,Y,F,bool(rev),path)
  hist[length,gain,fixed]+=1;nroots[n]+=1
  d.update(json.dumps((X,Y,sorted(F),rev,path),separators=(',',':')).encode()+b'\n')
 print('PASS',len(roots),'by n',sorted(nroots.items()),'path histogram',sorted(hist.items()),'digest',d.hexdigest())
if __name__=='__main__':main(*sys.argv[1:])
