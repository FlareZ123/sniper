import re,pathlib
D={}
for line in open('done'):
 i,s=map(int,line.split());assert i not in D and s==0;D[i]=s
it=iter(map(int,open('cores.txt').read().split()));nc=next(it);assert nc==71
A=[0]*5;bands=0;depth=0
for _ in range(nc):
 i,ng,nt=next(it),next(it),next(it)
 for j in range(10+ng*10+nt*3):next(it)
 expected=[next(it) for j in range(56)]
 assert i in D
 L=[l for l in open(f'logs/{i}.out') if l.startswith('PASS ')]
 assert len(L)==46
 for M,l in zip(range(10,56),L):
  f=l.split();assert f[:4]==['PASS',str(i),str(M),'count'];assert int(f[4])==expected[M]
  vals=[int(m[1]) if (m:=re.search(r'\b'+k+r' (\d+)',l)) else 0 for k in ['count','bulk','point','fallback','nodes']]
  assert vals[0]==sum(vals[1:4]);A=[x+y for x,y in zip(A,vals)];bands+=1
  if m:=re.search(r'\bdepth (\d+)',l):depth=max(depth,int(m[1]))
assert set(D)==set(range(nc))
print('kernels',nc,'bands',bands,'profiles bulk point fallback nodes',A,'maxdepth',depth)
