import itertools,sys,re
from pathlib import Path
n=7;target=14;p=17;inf=17
G=[[((x+1)%p if x<p else inf) for x in range(18)],[(3*x%p if x<p else inf) for x in range(18)],[(pow(x,-1,p) if 0<x<p else 0 if x==inf else inf) for x in range(18)]]
sets={sum(1<<x for x in c) for c in itertools.combinations(range(18),n)}
reps=[];sizes=[]
while sets:
 x=min(sets);sets.remove(x);Q=[x];i=0
 while i<len(Q):
  y=Q[i];i+=1
  for g in G:
   z=sum(1<<g[j] for j in range(18) if y>>j&1)
   if z in sets:sets.remove(z);Q.append(z)
 z=min(y for y in Q if (y&3)==3 and y>>17&1);rep=tuple(i for i in range(2,17) if z>>i&1);reps.append(rep);sizes.append(len(Q))
 print(len(Q),rep)
assert len(reps)==10 and sum(sizes)==31824
print('orbits',len(reps))
s=Path(__file__).with_name('FourValueEight10.cpp').read_text().replace('constexpr int target=13;',f'constexpr int target={target};')
s=re.sub(r'const int times\[17\]\[5\]=[^;]*;',f'const int times[{len(reps)}][{n-3}]={{'+','.join('{'+','.join(map(str,a))+'}' for a in reps)+'};',s).replace('U f[5][17]','U f['+str(n-3)+'][17]').replace('d<5;',f'd<{n-3};').replace('dfs(~0ull,31)',f'dfs(~0ull,{(1<<(n-3))-1})')
Path(sys.argv[1] if len(sys.argv)>1 else '/tmp/FourValueSeven10.cpp').write_text(s)
