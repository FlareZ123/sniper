import sys,re,math
from collections import Counter,defaultdict
from fractions import Fraction
from pathlib import Path
D=Path(sys.argv[1] if len(sys.argv)>1 else 'row-shards')
files=sorted(D.glob('*.log'));shards=set();ns=nt=nj=0
seeds=Counter();reps=Counter();stab=defaultdict(Counter);fixed=defaultdict(Counter);long=[]
for f in files:
 lines=f.read_text().splitlines();m=re.fullmatch(r'N 5 shard (\d+) of (\d+) jobs (\d+) / (\d+) seeds (\d+) transitions (\d+) seconds .*',lines[0]);assert m
 a,b,c,d,e,g=map(int,m.groups());assert b==16 and d==4626 and a not in shards;shards.add(a);nj+=c;ns+=e;nt+=g;ln=lt=0
 for line in lines[1:]:
  p=line.split()
  if p[0]=='long':long.append(p[1]);continue
  assert p[0]=='period' and p[2]=='seeds' and p[4]=='reps' and p[6]=='stab' and p[19]=='fixed' and len(p)==32
  i,j,k=map(int,[p[1],p[3],p[5]]);ln+=j;lt+=i*j;seeds[i]+=j;reps[i]+=k
  for s,x in enumerate(map(int,p[7:19]),1):stab[i][s]+=x
  for h,x in enumerate(map(int,p[20:])):fixed[i][h]+=x
 assert ln==e and lt==g
assert shards==set(range(16)) and nj==4626
mac=math.prod(Fraction(i+j+k-1,i+j+k-2) for i in range(1,6) for j in range(1,6) for k in range(1,6));assert mac==ns==sum(seeds.values())==267227532
assert nt==sum(i*j for i,j in seeds.items())
print('jobs',nj,'seeds',ns,'transitions',nt,'orbits',sum(reps.values()))
for i in sorted(seeds):
 assert seeds[i]==i*reps[i]
 assert sum(stab[i].values())==reps[i]
 assert sum(s*c for s,c in stab[i].items())==sum(fixed[i].values())
 assert fixed[i][0]==reps[i]
 assert all((c*s)%12==0 for s,c in stab[i].items())
 print('period',i,'seeds',seeds[i],'orbits',reps[i],'stab',dict((s,c) for s,c in sorted(stab[i].items()) if c),'sym orbits',sum(s*c for s,c in stab[i].items())//12,'fixed',[fixed[i][h] for h in range(12)])
print('sym orbits total',sum(sum(s*c for s,c in stab[i].items())//12 for i in stab))
assert len(long)==len(set(long))==12;print('long reps:',*sorted(long),sep='\n')
