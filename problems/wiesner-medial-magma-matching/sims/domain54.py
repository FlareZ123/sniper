import itertools,math,numpy as np
from nonheavy_profiles54 import comps

def histograms(m):
 return np.array([tuple(b-a-1 for a,b in zip((-1,)+s,s+(19+m-1,))) for s in itertools.combinations(range(19+m-1),m-1)],dtype=np.int16)

def domain(g,allH):
 m=len(g);a=19-m
 H=allH[(allH<=a+(g>0).sum(axis=0)).all(axis=1)]
 for b in g:
  B=b.copy();B[0]+=m;o=np.minimum(H,B).sum(axis=1);H=H[(o>=1)&(o<=9)]
 for z in range(m):
  if g[:,z].max()==a:H=H[H[:,z]>0]
 for U in range(1,1<<m):
  idx=[z for z in range(m) if U>>z&1];outside=[z for z in range(m) if not U>>z&1]
  k=int((g[:,outside].sum(axis=1)==0).sum())
  if k:H=H[H[:,idx].sum(axis=1)>=k]
 return H

def ranks(g,H):
 m=len(g);a=19-m
 ret=[]
 for z in range(m):
  caps=[int(H[:,z].max())]
  for k in range(2,a+1):
   den=math.comb(k,2);c=sum(math.comb(max(0,int(g[u,v])-a+k),2) for u in range(m) for v in range(m) if v!=z);caps.append(min(caps[-1],9-(c+den-1)//den))
  ret.append(caps)
 return np.array(ret)

def residuals():
 text='635-636,650,653,656-675,678-687,691-692,742,745-746,773,776,790-793,804-806,817-818,820,822-823,832-841,846-849,851,854,861-862,864-871,875-886,889-907,909-916,918-929,931-944,949-963,967'
 return [i for r in text.split(',') for i in range(int(r.split('-')[0]),int(r.split('-')[-1])+1)]
if __name__=='__main__':
 P=np.loadtxt('profiles7.txt',dtype=np.int16).reshape(-1,7,7); A=histograms(7)
 sizes=[]
 for i in residuals():
  g=P[i-1];H=domain(g,A);N=len(H);R=ranks(g,H);H=H[(H<=R[:,0]).all(1)];sizes.append(len(H));print(i,N,len(H),R[:,0].tolist(),g.tolist(),flush=True)
 print('sizes',min(sizes),max(sizes),np.median(sizes))
