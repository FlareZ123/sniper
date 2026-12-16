def poly(n,edges):
 prev=[[0]*(n+1) for _ in range(n+2)];prev[0][0]=1
 bad=[n+1]*(n+1)
 for i in range(n,-1,-1):
  bad[i]=min([b for a,b in edges if a>i],default=n+1)
 for i in range(1,n+1):
  for j in range(i):
   if i<=bad[j]:
    for k in range(n):prev[i][k+1]+=prev[j][k]
 return [sum(prev[i][k] for i in range(n+1) if bad[i]==n+1) for k in range(n+1)]
def fams(n,a=0,b=0):
 yield ()
 for i in range(a+1,n+1):
  for j in range(max(b+1,i),n+1):
   for rest in fams(n,i,j):yield ((i,j),)+rest
def fails(d):
 n=len(d)-1
 return [(i,'LC' if d[i]*d[i]<d[i-1]*d[i+1] else 'ULC') for i in range(1,n) if i*(n-i)*d[i]*d[i]<(i+1)*(n-i+1)*d[i-1]*d[i+1]]
if __name__=='__main__':
 for n in range(1,11):
  count=0;bad=0;lc=0
  for e in fams(n):
   d=poly(n,e);f=fails(d);count+=1
   if f:
    if bad==0:print('FIRST ULC',n,e,d,f,flush=True)
    bad+=1
    if any(t=='LC' for _,t in f):
     print('FIRST LC',n,e,d,f,flush=True);lc+=1;break
  print(n,count,bad,lc,flush=True)
  if lc:break
