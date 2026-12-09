import json,itertools,sys
C=json.load(open('cores.json'));D=55

def mult(a,b):
 c=[0]*(D+1)
 for i,v in enumerate(a):
  if v:
   for j,w in enumerate(b[:D+1-i]):
    if w:c[i+j]+=v*w
 return c

def profile(c,block,qmode=True):
 p=len(c['S']);groups=[tuple(j for j in range(p) if m>>j&1) for m in c['code'] if m.bit_count()==2] if qmode else [];used=set(sum(groups,()));q=len(groups);assert q<=1;assert not set(block)&used
 groups += [(i,) for i in range(p) if i not in used and i not in block]+[(i,) for i in block];ix={i:j for j,g in enumerate(groups) for i in g};n=len(groups)-len(block);A=sorted({tuple(ix[a[g[0]]] for g in groups[:n]) for a in c['aut'] if all(ix[a[g[0]]]<n for g in groups[:n])});lo=[3 if i<q or 1<<g[0] in c['code'] else 1 for i,g in enumerate(groups)];hi=[24 if i<q else 12 for i in range(len(groups))];L=sum(lo[n:]);H=sum(hi[n:]);B=[0]*(D+1);B[L:H+1]=[1]*(H-L+1);tot=0
 for a in A:
  seen=set();pol=[1]+[0]*D
  for i in range(n):
   if i in seen:continue
   j=i;k=0
   while j not in seen:seen.add(j);k+=1;j=a[j]
   b=[0]*(D+1)
   for s in range(lo[i],min(hi[i],D//k)+1):b[k*s]=1
   pol=mult(pol,b)
  tot+=sum(mult(pol,B))
 assert tot%len(A)==0
 return tot//len(A),len(A),sum(1<<j for j in block),block

def search(i,k=3):
 c=C[i];p=len(c['S']);used={j for m in c['code'] if m.bit_count()==2 for j in range(p) if m>>j&1};vs=[];cache={}
 for b in itertools.combinations([j for j in range(p) if j not in used],k):
  # orbit under full automorphism
  orb=min(tuple(sorted(a[j] for j in b)) for a in c['aut'])
  if orb!=b:continue
  vs.append(profile(c,b))
 return min(vs)
if __name__=='__main__':
 for i in map(int,sys.argv[1:]):print(i,search(i),flush=True)
