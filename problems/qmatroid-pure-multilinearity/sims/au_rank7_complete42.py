#!/usr/bin/env python3
"""Complete seven-head census and exact complementary reconstruction.
Usage: python3 complete.py STAR_BINARY COMPLEMENT_BINARY [workers]
Both binaries must be built with assertions enabled; no time limit is passed.
"""
import collections, concurrent.futures, itertools, re, subprocess, sys
HEADS=(131,137,157,251,151,173,0)

def mul(a,b,f,d):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&(1<<d):a^=f
 return c

def hmul(h,c):return mul(h&3,c,7,2)|(mul(h>>2,c,7,2)<<2)
def ab(z):return hmul(z&15,2)|(mul(z>>4,2,11,3)<<4)
def split_coords():
 basis=[17,ab(17)];span={0,17,basis[1],17^basis[1]}
 for j in range(7):
  if 1<<j not in span:
   basis.append(1<<j);span|={v^(1<<j) for v in span}
 to=[]
 for x in range(128):
  v=0
  for j in range(7):
   if x>>j&1:v^=basis[j]
  to.append(v)
 assert basis==[17,34,1,2,4,8,64] and len(set(to))==128
 return to,{x:i for i,x in enumerate(to)}

def split_reps():
 to,fr=split_coords();G=[]
 for hp in range(1,16):
  if hp in (1,2,3):continue
  gi={}
  for x,u in enumerate(to):
   v=(u&3)^hmul(hp,(u>>2)&3)^((u>>4)<<4);gi[fr[v]]=x
  assert len(gi)==128 and gi[1]==1 and gi[2]==2 and gi[4]==4
  assert all(gi[fr[ab(to[x])]]==fr[ab(to[gi[x]])] for x in range(128))
  G.append(gi)
 assert len(G)==12
 reps=[b for b in range(128) if min(g[b] for g in G)==b]
 assert reps==list(range(20))+list(range(64,84))
 return reps

def A_table(m):
 if m:return [mul(2,x,m,7) for x in range(128)]
 to,fr=split_coords();return [fr[ab(x)] for x in to]

def check_star(m,cols):
 a=A_table(m);b=[0]*128
 for x in range(1,128):b[x]=b[x&(x-1)]^cols[(x&-x).bit_length()-1]
 assert any(b[a[x]]!=a[b[x]] for x in range(128))
 ns=collections.Counter();supports=collections.Counter()
 for z in range(1,128):
  T={0,z,a[z],b[z],z^a[z],z^b[z],a[z]^b[z],z^a[z]^b[z]};assert len(T)==8
  supports[frozenset(T)]+=1
  for x,y in itertools.combinations(T-{0},2):ns[tuple(sorted((x,y,x^y)))]+=1
 assert all(n in (3,9,21) for n in ns.values())
 return len(supports)

def job(args):
 star,comp,m,c,sh=args
 cmd=[star,str(m),str(c),'0']+([str(sh)] if sh>=0 else [])
 out=subprocess.check_output(cmd,text=True)
 rows=[l for l in out.splitlines() if l.startswith('mod=')];assert len(rows)==1
 row=rows[0];mat=re.match(r'mod=(\d+) b0=(\d+) shard=(-?\d+) stop=(\d+) solutions=(\d+) scalar=(\d+) leaves=(\d+)',row);assert mat,row
 mm,cc,ss,stop,sol,comm,leaf=map(int,mat.groups());assert (m,c,sh,stop)==(mm,cc,ss,0)
 cand=[tuple(map(int,l.split()[1].strip(',').split(','))) for l in out.splitlines() if l.startswith('NONSCLR')]
 assert len(cand)==sol-comm and len(set(cand))==len(cand)
 cr=[]
 for cols in cand:
  assert len(cols)==7 and cols[0]==c
  support=check_star(m,cols)
  text=subprocess.check_output([comp,str(m),*map(str,cols)],text=True).strip()
  assert 'WITNESS' not in text and f'supports={support} leaves=0 ' in text,text
  cr.append((cols,text))
 return m,c,sh,sol,comm,leaf,row,cr

def main():
 star,comp=sys.argv[1:3];workers=int(sys.argv[3]) if len(sys.argv)>3 else 4
 jobs=[(star,comp,m,c,-1) for m in HEADS for c in range(4,128,4) if (m,c)!=(0,4)]
 jobs += [(star,comp,0,4,s) for s in split_reps()];assert len(jobs)==256
 sums=collections.defaultdict(lambda:[0,0,0,0,0]);candidates=set()
 with concurrent.futures.ProcessPoolExecutor(max_workers=workers) as pool:
  futures=[pool.submit(job,j) for j in jobs]
  for fut in concurrent.futures.as_completed(futures):
   m,c,sh,sol,comm,leaf,row,cr=fut.result();s=sums[m];s[0]+=1;s[1]+=sol;s[2]+=comm;s[3]+=len(cr);s[4]+=leaf
   print(row,flush=True)
   for cols,text in cr:
    assert (m,cols) not in candidates;candidates.add((m,cols));print(text,flush=True)
 expected={131:[31,31,31,0,35310],137:[31,31,31,0,33103],157:[31,31,31,0,35866],251:[31,0,0,0,60280],151:[31,11,0,11,80373],173:[31,13,12,1,49079],0:[70,11,6,5,287703]}
 assert dict(sums)==expected,(dict(sums),expected)
 print('COMPLETE',dict(sorted(sums.items())),'noncommuting complementary candidates',len(candidates),'zero reconstructions',flush=True)
if __name__=='__main__':main()
