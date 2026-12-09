#!/usr/bin/env python3
"""Lossless varint + XZ codec for the sparse integer duals."""
import json,lzma,sys
from pathlib import Path

def varint(n):
 assert isinstance(n,int) and n>=0
 a=[]
 while n>=128:a.append(n%128+128);n//=128
 a.append(n)
 return bytes(a)

def encode(data):
 out=bytearray(varint(len(data)))
 for c in data:
  assert c['level']==3 and c['gap']>0
  out.extend(bytes(c['T']+c['d']));out.extend(varint(c['gap']));out.extend(varint(len(c['y'])))
  prev=0
  for i,v in c['y']:
   assert i>=prev and v<0
   out.extend(varint(i-prev));prev=i
  for i,v in c['y']:out.extend(varint(-v))
 return lzma.compress(out,preset=9)

def decode(blob):
 b=lzma.decompress(blob);pos=0
 def get():
  nonlocal pos
  n=0;s=0
  while True:
   assert pos<len(b);v=b[pos];pos+=1;n|=(v&127)<<s;s+=7
   if v<128:return n
 count=get();out=[]
 for _ in range(count):
  assert pos+8<=len(b)
  T=list(b[pos:pos+4]);d=list(b[pos+4:pos+8]);pos+=8
  gap=get();k=get();row=0;rows=[]
  for _ in range(k):row+=get();rows.append(row)
  y=[[i,-get()] for i in rows]
  out.append(dict(T=T,d=d,level=3,y=y,gap=gap))
 assert pos==len(b)
 return out

if __name__=='__main__':
 p=Path(sys.argv[2]);q=Path(sys.argv[3]);mode=sys.argv[1]
 if mode=='pack':
  z=json.loads(p.read_text());blob=encode(z);assert decode(blob)==z;q.write_bytes(blob)
 elif mode=='unpack':q.write_text(json.dumps(decode(p.read_bytes())))
 else:raise SystemExit('pack|unpack SOURCE DEST')
