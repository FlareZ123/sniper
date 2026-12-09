import sys,itertools,os
D=int(sys.argv[1]); N=1<<D
B=[1<<i for i in range(D)]; cs=[]
V=lambda x:x+1
H=lambda i,x:N+i*(N//2)+((x>>(i+1))<<i)+(x&((1<<i)-1))+1
cs.append([-V(0)])
for i,j in itertools.combinations(range(D),2):
 cs.append([V(x) for x in range(N) if not x&(B[i]|B[j])])
for i,b in enumerate(B):
 for x in range(N):
  if x&b:continue
  h=H(i,x);cs += [[-h,V(x)],[-h,V(x^b)],[h,-V(x),-V(x^b)]]
for x in range(N):
 for y in range(N):
  if x==y:continue
  diff=x^y
  if diff.bit_count()<2:continue
  cs.append([-V(x),-V(y)]+[V(x^b) for b in B if b&diff])
for i,b in enumerate(B):
 for x in range(N):
  if x&b:continue
  for y in range(N):
   if y&b or x==y:continue
   diff=x^y
   if diff.bit_count()<2:continue
   cs.append([-H(i,x),-H(i,y)]+[H(i,x^c) for c in B if c&diff])
for triple in itertools.combinations(B,3):
 t=sum(triple);free=[sum(c for c,bit in zip(triple,z) if bit) for z in itertools.product((0,1),repeat=3)]
 for x in range(N):
  if x&t:continue
  for z in (0,*triple):
   cs.append([V(x|z)]+[-V(x|q) for q in free if q!=z])
if len(sys.argv)>2:
 k=int(sys.argv[2]);cs.append([V((1<<k)-1)]);cs += [[-V(x)] for x in range(N) if x.bit_count()<k]
fn=f'/tmp/medico-{D}-'+(sys.argv[2] if len(sys.argv)>2 else 'all')+'.cnf'
with open(fn,'w') as f:
 f.write(f'p cnf {N+D*(N//2)} {len(cs)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in cs)
print(fn,len(cs),flush=True)
