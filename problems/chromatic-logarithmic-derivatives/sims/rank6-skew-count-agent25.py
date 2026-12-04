import collections,math,pathlib
root=pathlib.Path('.')
done={}
for line in open('done'):
 v,i,s=map(int,line.split());assert (v,i) not in done;done[v,i]=s
T=[0]*4;C=[0]*4;counts=[];nodes=0;depth=0
for v in range(6,11):
 f=open(f'kernels-{v}.txt');n,v,p=map(int,f.readline().split());total=[0]*4;completed=[0]*4;nc=0
 coeff=[[1]+[0]*55]
 for k in range(3):coeff.append([sum(coeff[-1][max(0,j-20):j]) for j in range(56)])
 for i,line in enumerate(f):
  a=list(map(int,line.split()));mult=collections.Counter(zip(a[::2],a[1::2]));dp=[1,0,0,0]
  for m in mult.values():
   nxt=[0]*4
   for j in [m-1,m]:
    for k in range(4-j):nxt[k+j]+=dp[k]*math.comb(m,j)
   dp=nxt
  c=[dp[k]*sum(coeff[k][:56-p]) for k in range(4)]
  bands=[sum(dp[k]*coeff[k][j] for k in range(4)) for j in range(56-p)]
  total=[a+b for a,b in zip(total,c)]
  if (v,i) not in done:continue
  assert done[v,i]==0,(v,i,done[v,i])
  s=(root/f'logs/{v}-{i}.out').read_text().split();assert s[:4]==['PASS',str(v),str(i),'counts'];assert list(map(int,s[4:8]))==c;assert s[8]=='nodes' and s[10]=='depth' and s[12]=='bands';assert list(map(int,s[13:]))==bands
  nodes+=int(s[9]);depth=max(depth,int(s[11]));completed=[a+b for a,b in zip(completed,c)];nc+=1;counts.append((v,i,*c))
 T=[a+b for a,b in zip(T,total)];C=[a+b for a,b in zip(C,completed)];print(v,n,nc,total,completed)
print('TOTAL',T,sum(T),'completed',C,sum(C),'kernels',len(counts),'nodes',nodes,'depth',depth)
