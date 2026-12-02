import itertools as I

def groups(q):
 if q==6:
  yield 'C6',lambda x,y:(x+y)%6,lambda x:x%2
  pp=list(I.permutations(range(3)));ix={p:i for i,p in enumerate(pp)}
  yield 'S3',lambda x,y:ix[tuple(pp[x][pp[y][j]] for j in range(3))],lambda x:sum(pp[x][i]>pp[x][j] for i in range(3) for j in range(i+1,3))%2
 if q==8:
  yield 'C8',lambda x,y:(x+y)%8,lambda x:x%2
  yield 'C4xC2',lambda x,y:((x//2+y//2)%4)*2+((x^y)&1),lambda x:x&3
  yield 'C2^3',lambda x,y:x^y,lambda x:x
  yield 'D8',lambda x,y:((x//2+(-1 if x&1 else 1)*(y//2))%4)*2+((x^y)&1),lambda x:x&3
  # encode Q8 i^a j^b, a mod4,b mod2, j^2=i^2, ji=i^-1 j
  yield 'Q8',lambda x,y:((x//2+(-1 if x&1 else 1)*(y//2)+2*(x&1)*(y&1))%4)*2+((x^y)&1),lambda x:x&3

def completion(q,mul):
 m=q-1; a=(q-2)//2; t=q//2; full=(1<<q)-1
 masks=list(I.combinations(range(1,q),a))
 inv=[next(j for j in range(q) if mul(i,j)==0 and mul(j,i)==0) for i in range(q)]
 def side(used):
  todo=[i for i in range(1,q) if i not in used]; res=set()
  for cs in I.permutations(range(q),t):
   ss=[mul(c,i) for i,c in zip(todo,cs)]
   if len(set(ss))==t: res.add((sum(1<<c for c in cs),sum(1<<s for s in ss)))
  return res
 sides={a:side(a) for a in masks}
 z={}
 for rr in I.combinations(range(q),t):
  for cc in I.combinations(range(q),t):
   rm=sum(1<<i for i in rr); cm=sum(1<<i for i in cc); zs=set()
   for p in I.permutations(cc):
    ds=[mul(inv[r],c) for r,c in zip(rr,p)]
    if 0 not in ds and len(set(ds))==t: zs.add(sum(1<<s for s in ds))
   z[rm,cm]=zs
 out={}
 for aa in masks:
  for bb in masks:
   poss=set(); by_s={}
   for r,s in sides[bb]: by_s.setdefault(s,[]).append(r)
   for c,s in sides[aa]:
    for r in by_s.get(full^s,[]): poss.update(z[full^r,full^c])
   out[aa,bb]={ss for ss in masks if ((full^1)^sum(1<<s for s in ss)) in poss}
 return out
if __name__=='__main__':
 import functools,operator,time
 for q in (6,8):
  for name,mul,ab in groups(q):
   st=time.time();A=completion(q,mul);M=list(I.combinations(range(1,q),(q-2)//2));bad=[];invalid=[]
   def p(x):return functools.reduce(operator.xor,(ab(i) for i in x),0)
   for (r,c),s in A.items():
    for ss in M:
     ok=p(r)^p(c)^p(ss)==0
     if ok and ss not in s:bad.append((r,c,ss))
     if not ok and ss in s:invalid.append((r,c,ss))
   print(name,'profiles',len(A)*len(M),'completed',sum(map(len,A.values())),'missing quotient',len(bad),'invalid',len(invalid),'time',time.time()-st,flush=True)
   assert not invalid
   if q==6:
    for i in range(3):print('univ',i,sorted(set(M)-{x[i] for x in bad}))
    if name=='S3':print('bad',bad)
   if q==8 and bad:print('bad sample',bad[:20])
