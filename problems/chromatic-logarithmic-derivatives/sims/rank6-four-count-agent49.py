#!/usr/bin/env python3
import hashlib,math,pathlib,collections,csv
root=pathlib.Path('.')
keys=['marks','aut','groups','profiles','indexed','intervals','bulk','affine','conditional','enum','axis','box','point','pointnodes']
fields=['v','kernels','marksets','signatures','groups','profiles','indexed','intervals','bulk','affine','conditional','enum','axis','box','point','pointnodes','sig_sha256','log_sorted_sha256']
rows=[]
for v in range(6,11):
 p=v+5; M=55-p
 coeff=[1]+[0]*M
 for _ in range(4):
  coeff=[sum(coeff[max(0,n-20):n]) for n in range(M+1)]
 assert all(coeff[n]>0 for n in range(4,M+1))
 profiles=sum(coeff); groups=M-3
 # independent inclusion-exclusion for capped weak compositions
 for n in range(4,M+1):
  assert coeff[n]==sum((-1)**i*math.comb(4,i)*math.comb(n-1-20*i,3) for i in range(5) if n-1-20*i>=3)
 sig=root/f'sig-{v}.txt'; lines=sig.read_text().splitlines();vv,pp,ns,marks=map(int,lines[0].split());assert (vv,pp)==(v,p) and ns==len(lines)-1
 expected={}
 for line in lines[1:]:
  a=list(map(int,line.split()));i,m,aut=a[:3];assert i not in expected and m>0 and aut in [1,2,3,4,6,8,12,24];expected[i]=(m,aut)
 assert sum(m for m,a in expected.values())==marks
 kernels=list((root/f'kernels-{v}.txt').read_text().splitlines());n,kv,kp=map(int,kernels[0].split());assert n==len(kernels)-1 and (kv,kp)==(v,p)
 allmark=0
 for line in kernels[1:]:
  a=list(map(int,line.split()));mult=collections.Counter(zip(a[::2],a[1::2]));dp=[1,0,0,0,0]
  for m in mult.values():
   nxt=[0]*5
   for j in [m-1,m]:
    for k in range(5-j):nxt[k+j]+=dp[k]*math.comb(m,j)
   dp=nxt
  allmark+=dp[4]
 assert allmark==marks
 log=root/f'census-{v}.log';actual={};tot=collections.Counter();sortedlines=[]
 for line in log.read_text().splitlines():
  s=line.split();assert s[:2]==['PASS',str(v)];i=int(s[2]);assert i not in actual and s[3::2]==keys;d=dict(zip(keys,map(int,s[4::2])));assert (d['marks'],d['aut'])==expected[i];assert (d['groups'],d['profiles'],d['indexed'])==(groups,profiles,profiles*d['marks']);assert d['intervals']>=8*groups;actual[i]=line;tot.update(d)
 assert actual.keys()==expected.keys();assert tot['indexed']==allmark*profiles
 assert not (root/f'census-{v}.err').read_text().strip()
 h=lambda b:hashlib.sha256(b).hexdigest()
 row={'v':v,'kernels':n,'marksets':marks,'signatures':ns,'sig_sha256':h(sig.read_bytes()),'log_sorted_sha256':h(('\n'.join(actual[i] for i in sorted(actual))+'\n').encode())}
 for k in fields[4:-2]:row[k]=tot[k]
 rows.append(row)
 print('PASS',v,'marks',marks,'signatures',ns,'groups',tot['groups'],'profiles',tot['profiles'],'indexed',tot['indexed'],'intervals',tot['intervals'],'axis',tot['axis'],'box',tot['box'],'point',tot['point'])
print('TOTAL', {k:sum(r[k] for r in rows) for k in fields[1:-2]})
with open('four-summary.csv','w') as f:
 w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(rows)
