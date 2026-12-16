from math import comb
N=comb(22,11);R=11
n=[0,1,1,5,1,1,1,1,1,1,1,1,0,1,1,1,1,1,0,1,1]
def dp(n,r):
 h=len(n);D=[[0]*h for _ in range(r+1)];D[0][0]=1
 for i,c in enumerate(n):
  for _ in range(c):
   for k in range(r,0,-1):
    a=D[k];b=D[k-1];D[k]=[u+b[(y-i)%h] for y,u in enumerate(a)]
 return D

def incidence(n,r):
 h=len(n);P=dp(n,r);cols=[]
 for i,c in enumerate(n):
  if not c:cols.append([0]*h);continue
  q=[1]+[0]*(h-1)
  for k in range(1,r):q=[u-q[(y-i)%h] for y,u in enumerate(P[k])]
  cols.append([q[(y-i)%h] for y in range(h)])
 return list(map(list,zip(*cols)))
occ=[i for i in range(21) if n[i]]
D=incidence(n,R)
mask=set(sum((row[i]%2)<<j for j,i in enumerate(occ)) for row in D)
print('masks',len(mask),flush=True)
profiles=[];num=0
for x in range(1<<len(occ)):
 if any((v&x).bit_count()%2 for v in mask):continue
 for c in range((x>>occ.index(3))&1,6,2):
  b=[0]*21
  for j,i in enumerate(occ):b[i]=(x>>j)&1
  b[3]=c
  if sum(b)%2!=1 or sum(b)>11:continue
  num+=1
  a=[0]*42
  for i in occ:
   a[i if i%2==0 else i+21]=n[i]-b[i]
   a[i if i%2==1 else i+21]=b[i]
  if dp(a,R)[R]==[N//42]*42:profiles.append(a)
print('parity candidates',num,'C42 uniform',len(profiles),flush=True)
assert num==3940 and not profiles
print("PASS exceptional C21 exclusion")
