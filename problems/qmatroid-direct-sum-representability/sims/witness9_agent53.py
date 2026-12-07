from pathlib import Path
q=3;m=9;Q=q**m;p_low=64;r=13712
G=[(1,0),(0,1),(12648,9648),(4779,2569),(5469,759)]
def digits(a,n=m):
 return [(a//q**i)%q for i in range(n)]
def enc(a):
 return sum((x%q)*q**i for i,x in enumerate(a))
def add(a,b):
 return enc([x+y for x,y in zip(digits(a),digits(b))])
def neg(a):
 return enc([-x for x in digits(a)])
def smul(c,a):
 return enc([c*x for x in digits(a)])
def mul(a,b):
 d=[0]*(2*m-1)
 for i,x in enumerate(digits(a)):
  for j,y in enumerate(digits(b)):
   d[i+j]=(d[i+j]+x*y)%q
 p=digits(p_low)
 for i in range(2*m-2,m-1,-1):
  for j in range(m):d[i-m+j]=(d[i-m+j]-d[i]*p[j])%q
 return enc(d[:m])
def powk(a,b):
 v=1
 while b:
  if b&1:v=mul(v,a)
  a=mul(a,a);b//=2
 return v
assert powk(q,Q)==q and powk(q,q**3)!=q
assert powk(r,q**3)==r and r>=q

def det(a,b):return add(mul(a[0],b[1]),neg(mul(a[1],b[0])))
def lin(c):
 a=b=0
 for k,(x,y) in zip(c,G):a=add(a,smul(k,x));b=add(b,smul(k,y))
 return a,b

def inverse_certificate(rows):
 # 8 columns in F3^9. Gauss-Jordan on A^T augmented I_8.
 a=[digits(w)+[int(i==j) for j in range(8)] for i,w in enumerate(rows)]
 piv=[];k=0
 for j in range(m):
  t=next((i for i in range(k,8) if a[i][j]),None)
  if t is None:continue
  a[k],a[t]=a[t],a[k]
  c=a[k][j];a[k]=[(c*x)%q for x in a[k]]
  for i in range(8):
   if i!=k:
    c=a[i][j];a[i]=[(x-c*y)%q for x,y in zip(a[i],a[k])]
  piv.append(j);k+=1
  if k==8:break
 assert k==8
 cert=[]
 for i in range(8):
  # RREF row i = combination of original A rows; RREF restricted to pivot columns I.
  # Need inverse of square original row matrix on pivot columns, columns of transform.
  z=[0]*m
  for j,p in enumerate(piv):z[p]=a[j][m+i]
  for j,w in enumerate(rows):assert sum(x*y for x,y in zip(z,digits(w)))%q==int(i==j)
  cert.append(enc(z))
 return cert
rows=[];certs=[];count=0
for x in range(q**5):
 c=digits(x,5)
 j=next((i for i,d in enumerate(c) if d),None)
 if j is None or c[j]!=1:
  rows.append([]);certs.append([]);continue
 u=lin(c);rr=[]
 for i,g in enumerate(G):
  if i==j:continue
  d=det(u,g);rr+=[d,mul(r,d)]
 rows.append(rr);certs.append(inverse_certificate(rr));count+=1
assert count==121
print('PASS irreducibility criterion, cubic ratio and all',count,'independent left inverse certificates')
def lean_arr(x):return '#['+','.join(map(str,x))+']'
with open('/tmp/a53/tables.lean','w') as f:
 for name,tab in [('rows',rows),('certs',certs)]:
  f.write(f'def {name} : Array (Array Nat) := #[\n')
  f.write(',\n'.join('  '+lean_arr(t) for t in tab));f.write('\n]\n')
