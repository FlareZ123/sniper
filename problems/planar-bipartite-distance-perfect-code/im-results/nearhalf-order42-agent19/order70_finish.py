#!/usr/bin/env python3
import order70 as E,pickle,sys,collections as C
rem=int(sys.argv[1]) if len(sys.argv)>1 else 4
s=[]
for i in range(rem):s+=pickle.load(open(f'ordinary_emb_70_{i}_{rem}.pkl','rb'))
ct=C.Counter();assert len(s)==2
for x in s:
 assert x[-1]==0 and len(x[2])==2
 bad=[[w for w in ww if not E.disk(w,0)] for ww in x[3]]
 assert list(map(len,bad))==[1,1]
 a,b=bad[0][0],bad[1][0];K,u,v,r=E.G.demand(a+b)
 if min(u,v)<0:ct['negative']+=1;assert sorted(map(len,x[2]))==[6,6];continue
 assert v==0 and set(t for t,c,s in a+b)<=set('BCDF')
 assert sum(t=='F' for t,c,s in a)!=sum(t in 'BD' for t,c,s in a)
 assert not E.Z.annulus(a,b,0)[0];ct['annulus excluded']+=1
 assert sorted(map(len,x[2]))==[2,6]
assert ct==C.Counter({'negative':1,'annulus excluded':1}),ct
print(ct,'PASS: no order-70 realization')
