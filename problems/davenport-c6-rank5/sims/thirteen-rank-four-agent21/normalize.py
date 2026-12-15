import itertools,functools
xor=lambda a:functools.reduce(int.__xor__,a,0)
Ps=[]
for l in open('patterns.log'):
 if ' z ' not in l:continue
 Z=[int(x.split(':')[0]) for x in l.split()[2:] if x.endswith(':0')];N=[int(x.split(':')[0]) for x in l.split()[2:] if x.endswith(':1')]
 h=xor(Z); W=sorted([0]+[z^h for z in Z]);assert len(W)==8 and all(a^b in W for a in W for b in W)
 K=set(W)|{h^w for w in W};assert len(K)==16 and all(n not in K for n in N)
 # normalize h=1,W=<2,4,8>, choose three W bases, exterior vector arbitrary
 best=None; bestmaps=[]
 for w1,w2,w3 in itertools.permutations(W[1:],3):
  if not (w1^w2^w3):continue
  # basis of K plus any exterior basis
  for e in set(range(32))-K:
   m=[xor([v for j,v in enumerate([h,w1,w2,w3,e]) if i>>j&1]) for i in range(32)];assert len(set(m))==32
   inv={a:i for i,a in enumerate(m)};p=tuple(sorted(inv[a] for a in N))
   if best is None or p<best:best=p;bestmaps=[inv]
   elif p==best:bestmaps.append(inv)
 print(l.split()[0], 'Nnorm', best, 'stab',len(bestmaps))
 if best not in Ps:Ps.append(best)
assert Ps==[(16,17,18,19,20,21),(16,17,18,20,25,31),(16,17,18,20,24,30)]
print('distinct',len(Ps))
for i,N in enumerate(Ps):print('norm',i,*[f'{g}:{z}' for g,z in sorted([(1^w,0) for w in range(2,16,2)]+[(g,1) for g in N])])
