#!/usr/bin/env python3
import hashlib,math,pathlib,collections,csv
import sys
K=int(sys.argv[1])
root=pathlib.Path('.')
keys=['marks','aut','groups','profiles','indexed','intervals','bulk','affine','conditional','enum','axis','box','point','pointnodes']
fields=['v','kernels','marksets','signatures','groups','profiles','indexed','intervals','bulk','affine','conditional','enum','axis','box','point','pointnodes','sig_sha256','log_sorted_sha256']
rows=[]
for v in range(6,11):
 p=v+5; M=55-p
 coeff=[1]+[0]*M
 for _ in range(K):
  coeff=[sum(coeff[max(0,n-20):n]) for n in range(M+1)]
 assert all(coeff[n]>0 for n in range(K,M+1))
 profiles=sum(coeff); groups=M-K+1
 # independent inclusion-exclusion for capped weak compositions
 for n in range(K,M+1):
  assert coeff[n]==sum((-1)**i*math.comb(K,i)*math.comb(n-1-20*i,K-1) for i in range(K+1) if n-1-20*i>=K-1)
 sig=root/f'sig{K}-{v}.txt'; lines=sig.read_text().splitlines();vv,pp,ns,marks=map(int,lines[0].split());assert (vv,pp)==(v,p) and ns==len(lines)-1
 expected={}
 for line in lines[1:]:
  a=list(map(int,line.split()));i,m,aut=a[:3];assert i not in expected and m>0 and aut>0 and math.factorial(K)%aut==0;expected[i]=(m,aut)
 assert sum(m for m,a in expected.values())==marks
 kernels=list((root/f'kernels-{v}.txt').read_text().splitlines());n,kv,kp=map(int,kernels[0].split());assert n==len(kernels)-1 and (kv,kp)==(v,p)
 allmark=0
 for line in kernels[1:]:
  a=list(map(int,line.split()));mult=collections.Counter(zip(a[::2],a[1::2]));dp=[1]+[0]*K
  for m in mult.values():
   nxt=[0]*(K+1)
   for j in [m-1,m]:
    for k in range(K+1-j):nxt[k+j]+=dp[k]*math.comb(m,j)
   dp=nxt
  allmark+=dp[K]
 assert allmark==marks
 log=root/f'census{K}-{v}.log';actual={};tot=collections.Counter();sortedlines=[]
 for line in log.read_text().splitlines():
  s=line.split();assert s[:2]==['PASS',str(v)];i=int(s[2]);assert i not in actual and s[3::2]==keys;d=dict(zip(keys,map(int,s[4::2])));assert (d['marks'],d['aut'])==expected[i];assert (d['groups'],d['profiles'],d['indexed'])==(groups,profiles,profiles*d['marks']);assert d['intervals']>=8*groups;actual[i]=line;tot.update(d)
 assert actual.keys()==expected.keys();assert tot['indexed']==allmark*profiles
 assert not (root/f'census{K}-{v}.err').read_text().strip()
 h=lambda b:hashlib.sha256(b).hexdigest()
 row={'v':v,'kernels':n,'marksets':marks,'signatures':ns,'sig_sha256':h(sig.read_bytes()),'log_sorted_sha256':h(('\n'.join(actual[i] for i in sorted(actual))+'\n').encode())}
 for k in fields[4:-2]:row[k]=tot[k]
 rows.append(row)
 print('PASS',v,'marks',marks,'signatures',ns,'groups',tot['groups'],'profiles',tot['profiles'],'indexed',tot['indexed'],'intervals',tot['intervals'],'axis',tot['axis'],'box',tot['box'],'point',tot['point'])
print('TOTAL', {k:sum(r[k] for r in rows) for k in fields[1:-2]})
with open(f'summary{K}.csv','w') as f:
 w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(rows)
