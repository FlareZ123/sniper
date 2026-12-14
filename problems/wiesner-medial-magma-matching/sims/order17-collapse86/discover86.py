#!/usr/bin/env python3
"""Regenerate strict integer packing certificates. Exact replay is separate."""
import os,sys,json,subprocess
from pathlib import Path
import condpack86 as coarse
import grouppack86 as grouped
from expand86 import expand
from replay86 import sha
OPEN={
6:{54,65,78,82,97,118,129,168,177,200},
7:{2,107,129,215,231,242,257,260,266,279,283,296,304,322,346,354,394,407,415,424,539,542,602,608,615,646,660,674,713},
8:{28,88,92,109,118,142,147,214,218,339,351,354,357,360,363,387,395,399,408,426,431,577,824,828,832,836,840,875,879,883,887,891,896,900,906,909}}
HASH={
'coarse6':'bdfe436469667ffe733c37901e26c1b39cc39963e4741e1ffec4380f32e64bb7',
'coarse7':'01f9a699388f6c3feed738c98000c6e936b3471ad972f0b03f6ee228acdbeec6',
'coarse8':'6cd802f3d8f07ebc5e2e15db864741a0c60ab3b9266d1b40fe41f55db1044c20',
'rank1':'002746d9f006e33150e4824884c470d3e05c1322c176b2817f1a7f5ade061ecf',
'exception':'864445ef55de696048930ac2cb9f07c072a884a7b806c65cc7841eebe3eba116',
'zero':'05121a1767b7491b207cffc67dcd51f348d736682c9710a881b3d56168f92d53'}
def run(*a):subprocess.run(a,check=True)
def generate(fn,key,solver,skip=()):
 lines=Path(fn).read_text().splitlines(True)
 assert sha(fn)==HASH[key],(fn,sha(fn))
 iscoarse=solver is coarse.solve
 mod=coarse if iscoarse else grouped
 orbit=lambda i:coarse.parse(lines[i])[-2] if iscoarse else grouped.parse(lines[i])[3]
 ids=[None]*len(lines);keys=[];by={};prev=None
 for i in sorted(range(len(lines)),key=orbit):
  if i+1 in skip:continue
  t=orbit(i)
  if t!=prev:mod.BANK.clear();prev=t
  status,d=solver(lines[i]);assert status=='NO' and d['gap']>0,(fn,i+1,status,d)
  cert=[d['blens'],d['u'],d['extra']] if iscoarse else [d['u'],d['extra']]
  enc=json.dumps(cert,separators=(',',':'))
  if enc not in by:by[enc]=len(keys);keys.append(cert)
  ids[i]=by[enc]
  if (i+1)%100==0:print(key,i+1,len(keys),flush=True)
 assert sum(x is None for x in ids)==len(skip)
 print(key,'NO',len(lines)-len(skip),'OPEN',len(skip),'literal keys',len(keys),flush=True)
 return dict(sha256=sha(fn),keys=keys,ids=ids),[l for i,l in enumerate(lines,1) if i in skip]
if __name__=='__main__':
 os.chdir(Path(__file__).resolve().parent)
 C={}
 for src in ('collapse17_86','refined17_86'):run('g++','-O3','-std=c++17',src+'.cpp','-o',src)
 for m in (6,7,8):
  f=f'collapse-17-{m}.surv';run('./collapse17_86','17',str(m))
  run(sys.executable,'weightedfilter86.py',f);run(sys.executable,'imagefilter86.py',f+'.weight')
  key=f'coarse{m}';C[key],rem=generate(f+'.weight.image',key,coarse.solve,OPEN[m])
  Path(f'res17m{m}.txt').write_text(''.join(rem))
  ex=[z for l in rem for z in expand(l)];assert len(ex)==len(set(ex))=={6:10,7:33,8:46}[m]
  Path(f'expanded17m{m}.txt').write_text(''.join(ex))
 run('./refined17_86','expanded17m6.txt','expanded17m7.txt','expanded17m8.txt')
 lines=Path('refined17.surv').read_text().splitlines(True)
 r1=[l for l in lines if l.split()[4]=='3'];assert len(r1)==5089 and len(lines)==39629
 Path('rank1ref17.txt').write_text(''.join(r1))
 C['rank1'],_=generate('rank1ref17.txt','rank1',grouped.solve)
 run(sys.executable,'except17_86.py')
 C['exception'],_=generate('except17.txt','exception',grouped.solve)
 C['zero'],_=generate('zero17.txt','zero',grouped.solve)
 Path('certs86.json').write_text(json.dumps(C,separators=(',',':'))+'\n')
 print('Discovery complete; run replay86.py for exact proof.',flush=True)
