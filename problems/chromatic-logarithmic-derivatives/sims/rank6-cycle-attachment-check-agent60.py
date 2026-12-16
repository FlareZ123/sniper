import sys,glob,collections,hashlib,csv,math
f=iter(map(int,open(sys.argv[1]).read().split()));r,n=next(f),next(f);assert (r,n)==(5,67)
expected={};connected=[];records={}
for i in range(n):
 c,p,A,R,B=[next(f) for _ in range(5)];assert i==c and B==31
 sig=[next(f) for _ in range(p)];aut=[[next(f) for _ in range(p)] for _ in range(A)];terms=[[next(f) for _ in range(3)] for _ in range(R)];words=[next(f) for _ in range(B)];cs=[w for w in words if not any(w!=v and w&v==v for v in words)]
 q=1
 while True:
  z=q
  for w in cs:
   if w&q:z|=w
  if z==q:break
  q=z
 if q!=(1<<p)-1:continue
 connected.append(c);agg=[0]*50
 for a in aut:
  seen=set();cyc=[]
  for j in range(p):
   if j in seen:continue
   k=j;s=0
   while k not in seen:seen.add(k);k=a[k];s+=1
   cyc.append(s)
  v=[1]+[0]*49
  for s in cyc:
   v=[sum(v[m-s*l] for l in range(1,10) if m>=s*l) for m in range(50)]
  agg=[x+y for x,y in zip(agg,v)]
 for m in range(max(9,p),min(49,9*p)+1):
  assert agg[m]%A==0
  if agg[m]:expected[c,m]=agg[m]//A
assert len(connected)==48
for path in sys.argv[2:]:
 for l in open(path):
  if l.startswith(('FAIL ','UNRESOLVED ')):raise RuntimeError((path,l))
  if not l.startswith('PASS '):continue
  vals=list(map(int,l.split(' piv')[0].split()[1:]));c,m,e,b,p,f,x,u,k,*rest=vals;key=c,m
  assert key not in records,(key,path)
  assert key in expected and e==expected[key] and e==b+p+f+x and not u,(key,vals,expected.get(key))
  records[key]=(e,b,p,f,x,k)
assert set(records)==set(expected),(len(records),len(expected),sorted(set(expected)-set(records)),sorted(set(records)-set(expected)))
with open('band-counts.csv','w',newline='') as h:
 w=csv.writer(h,lineterminator='\n');w.writerow(['core','M','orbits','bulk','point','fallback','nonsimple_reject','fallback_nodes'])
 for (c,m),v in sorted(records.items()):w.writerow([c,m,*v])
with open('core-counts.csv','w',newline='') as h:
 w=csv.writer(h,lineterminator='\n');w.writerow(['core','bands','orbits','bulk','point','fallback','nonsimple_reject','fallback_nodes'])
 for c in connected:
  rows=[v for (k,m),v in records.items() if k==c];w.writerow([c,len(rows),*map(sum,zip(*rows))])
print('cores',len(connected),'bands',len(records),'total columns',list(map(sum,zip(*records.values()))))
print('band sha256',hashlib.sha256(open('band-counts.csv','rb').read()).hexdigest())
print('core sha256',hashlib.sha256(open('core-counts.csv','rb').read()).hexdigest())
