import json,itertools,sys
D=json.load(open('cores.json'));N=55
for cid in map(int,sys.argv[1:] or [37,54,56,63,36,53]):
 c=D[cid];p=len(c['S']);A=c['aut'];short=[{j for j in range(p) if w>>j&1} for w in c['code'] if w.bit_count()==2];U=set(range(p));unseen=set(range(p));marks=[]
 while unseen:
  a=min(unseen);orb={g[a] for g in A};unseen-=orb;marks.append(a)
 print('core',cid,'p',p,'max orbits',marks)
 for bs in [6,7,8]:
  rows=[];total=0
  for a in marks:
   G=[g for g in A if g[a]==a];opts=[]
   for vv in itertools.combinations(U-{a},bs):
    v=set(vv);pref=U-v
    if any(not q<=pref for q in short):continue
    H=[g for g in G if {g[i] for i in v}==v];P={tuple(g[i] for i in sorted(pref-{a})) for g in H};opts.append((len(P),len(H),vv))
   if not opts:break
   _,_,vv=max(opts);v=set(vv);pref=U-v;H=[g for g in G if {g[i] for i in v}==v];P={tuple(g[i] for i in sorted(pref-{a})) for g in H};n=0
   for L in range(6,13):
    for g in P:
     seen=set(pref-{a});f=[1]+[0]*N;mapping=dict(zip(sorted(pref-{a}),g))
     while seen:
      i=min(seen);cyc={i};j=mapping[i]
      while j!=i:cyc.add(j);j=mapping[j]
      seen-=cyc;h=len(cyc);r=[0]*(N+1)
      for l in range(1,L+1):
       for s in range(N+1-h*l):r[s+h*l]+=f[s]
      f=r
     n+=sum(v*max(0,min(bs*L,N-L-s)-bs+1) for s,v in enumerate(f))
   assert n%len(P)==0;n//=len(P);total+=n;rows.append((a,','.join(map(str,vv)),len(P),n))
  print('  block',bs,'profiles',total,'cases',len(rows))
  for r in rows:print('   ',*r)
