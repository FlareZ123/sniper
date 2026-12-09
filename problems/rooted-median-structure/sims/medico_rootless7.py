import sys,itertools
D=int(sys.argv[1]);N=1<<D;B=[1<<i for i in range(D)];V=lambda x:x+1
base=f'/tmp/medico-{D}-all.cnf'
with open(base) as f:
 _,_,nvar,ncl=f.readline().split();nvar=int(nvar);ncl=int(ncl);lines=f.readlines()
# Remove global pair feasibility constraints, retain zero absent, AM, noBad0.
lines=lines[:1]+lines[1+D*(D-1)//2:];extra=[];bad=[[] for _ in range(N)]
for triple in itertools.combinations(B,3):
 mask=sum(triple);free=[sum(c for c,bit in zip(triple,z) if bit) for z in itertools.product((0,1),repeat=3)]
 for x in range(N):
  if x&mask:continue
  for z in free:
   if z.bit_count()<2:continue
   nvar+=1;s=nvar
   extra.append([-s,-V(x|z)])
   extra.extend([[-s,V(x|q)] for q in free if q!=z])
   extra.append([s,V(x|z)]+[-V(x|q) for q in free if q!=z])
   for r in range(N):
    if ((r^z)&mask).bit_count()<=1:bad[r].append(s)
extra.extend([[-V(r)]+bad[r] for r in range(N)])
extra.append(list(range(1,N+1)))
# Fix a minimum rank to break coordinate symmetry, optional.
if len(sys.argv)>2:
 k=int(sys.argv[2]);extra.append([V((1<<k)-1)]);extra.extend([[-V(x)] for x in range(N) if x.bit_count()<k])
fn=f'/tmp/medico-{D}-rootless'+('-'+sys.argv[2] if len(sys.argv)>2 else '')+'.cnf'
with open(fn,'w') as f:
 f.write(f'p cnf {nvar} {len(lines)+len(extra)}\n');f.writelines(lines);f.writelines(' '.join(map(str,c))+' 0\n' for c in extra)
print(fn,nvar,len(lines)+len(extra),flush=True)
