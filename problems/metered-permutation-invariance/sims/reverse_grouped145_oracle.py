import itertools, subprocess, fractions, random, os
CAP=65520
rng=random.Random(145)
def test(caps,t,sg,H):
 n=sum(caps); G=len(caps); groups=tuple(g for g,c in enumerate(caps) for _ in range(c))
 # Literal sites in physical reverse order; states chronological newest-first.
 Q=[q for p in range(t+1) for q in itertools.permutations(range(n),p)]
 states={tuple(groups[i] for i in q) for q in Q}
 outcomes={s:[] for s in states}
 for q in Q:
  s=tuple(groups[i] for i in q); O=set(q); z=[]
  for p in range(n):
   j=next((x for x in range(p,-1,-1) if x not in O),None)
   if j is not None: z.append((groups[j],)+s[:t-1])
  outcomes[s].append(z)
 f={s:CAP for s in states}; rows=[]
 for h in range(1,H+1):
  mx=max(f.values()); d=max(1,(n*mx+CAP-1)//CAP)
  v={s:(sg*min(sum(sg*f[x] for x in z)//d for z in zs)) for s,zs in outcomes.items()}
  ratio=(min if sg>0 else max)(fractions.Fraction(v[s],f[s]) for s in states)
  rows.append((min(v.values()),max(v.values()),v[()],d,ratio));f=v
 p=subprocess.run(['/tmp/a145/reverse_grouped145',str(t),str(H),str(sg),str(n), '1','999',*map(str,caps)],env=dict(os.environ,OMP_NUM_THREADS='2'),capture_output=True,text=True,check=True)
 for i,line in enumerate(p.stdout.splitlines()[1:]):
  x={k:int(v) for k,v in (s.split('=') for s in line.split())}
  a=(x['min'],x['max'],x['empty'],x['divisor'],fractions.Fraction(x['ratio_num'],x['ratio_den']))
  assert a==rows[i],(caps,t,sg,i,a,rows[i])
 assert len(p.stdout.splitlines())==H+1
 return len(Q),len(states)
cases=0; literal=0; projected=0
for n in range(2,7):
 for mask in range(1<<(n-1)):
  cs=[]; c=1
  for i in range(n-1):
   if mask>>i&1: cs.append(c);c=1
   else:c+=1
  cs.append(c)
  for t in sorted({1,n-1,rng.randrange(1,n)}):
   for sg in (-1,1):
    a,b=test(cs,t,sg,4);literal+=a;projected+=b;cases+=1
print('PASS',cases,'signed cases',literal,'literal states',projected,'projected states; four iterations each')
