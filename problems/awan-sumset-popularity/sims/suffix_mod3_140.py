"""Length-independent finite residue proof for 2/3-diagonal omitted suffixes."""
from itertools import product
from collections import Counter
from terminal_mod3_140 import add,sub,row,rank

def root_forms(rt,root):
 p,q=(1,0),(0,1);delta,alpha,beta=root;X,Y=row(a=p),row(b=q)
 tip=row(c=sub(p,q)) if rt=='s' else row(a=sub(p,q))
 jr1=add(Y,row(c=p)) if rt=='s' else add(add(tip,Y),row(c=q))
 jr2=sub(X,row(c=q))
 return [(1,tip),(1,X),(1,Y),(-(1-alpha),jr1),(-(1-beta),jr2),(-delta,add(X,Y))]

def group_forms(P,Q,ft,i,j):
 R=add(P,Q);d=add(row(a=P),row(b=Q));a=row(a=R);b=row(b=R);pc=row(c=P);qc=row(c=Q)
 if ft=='a':z,D,J=a,add(d,qc),sub(a,qc)
 elif ft=='b':z,D,J=b,sub(d,pc),add(b,pc)
 elif ft=='++':z,D,J=sub(a,add(pc,qc)),sub(d,pc),sub(a,qc)
 else:z,D,J=add(b,add(pc,qc)),add(d,qc),add(b,pc)
 return [(1,z),(-i,D),(-j,J)]

def forms(P,Q,rt,root,kind,ft,mask):
 f=root_forms(rt,root)
 for t,(i,j) in enumerate(mask):
  f.extend(group_forms(P,Q,kind if t<len(mask)-1 else ft,i,j))
  if kind=='a':P=add(P,Q)
  else:Q=add(P,Q)
 return f

def matrix(P,Q,rt,root,kind,ft,mask):
 p,q=(1,0),(0,1);f=forms(P,Q,rt,root,kind,ft,mask)
 M=[[sum(s*L[x]*L[y] for s,L in f)%3 for y in range(6)] for x in range(6)]
 H=[[(P[x]*Q[y]+Q[x]*P[y]-p[x]*q[y]-q[x]*p[y])*2%3 for y in range(2)] for x in range(2)]
 for x,y in product(range(2),repeat=2):
  M[x][4+y]+=H[x][y];M[4+y][x]+=H[x][y]
  M[2+x][4+y]-=H[x][y];M[4+y][2+x]-=H[x][y]
  M[4+x][4+y]-=2*H[x][y]
 return [[x%3 for x in r] for r in M]

def masks(m):
 for s,t in product(range(m+1),repeat=2):
  yield tuple((int(k<s),int(k<t)) for k in range(m))

def covered(m,rt,kind,ft,rm,mask):
 if rt=='n' and kind==ft=='a':return 1
 if rt=='n' and kind==ft=='b':
  if m==2 and rm in ((0,0,0),(1,0,1),(1,1,0)) and mask in (((1,1),(0,1)),((1,1),(1,0))):return 2
  if m==3 and rm==(0,0,0) and mask in (((0,1),)*3,((1,0),)*3,((1,1),(0,0),(0,0)),((1,1),(1,1),(0,0))):return 2
 if rt=='s' and m==2 and rm==(1,1,1) and mask==((1,1),(1,0)) and (kind,ft) in (('a','++'),('b','--')):return 3
 return 0

if __name__=='__main__':
 root=[(0,0,0)]+[(1,a,b) for a,b in product(range(2),repeat=2)]
 residues=[((a,b),(c,d)) for a,b,c,d in product(range(3),repeat=4) if (a*d-b*c)%3==1]
 assert len(residues)==24
 cnt=Counter();bad=Counter()
 for m in (2,3):
  for rt,kind,ft,rm,mask,(P,Q) in product('ns','ab',['a','b','++','--'],root,list(masks(m)),residues):
   R=rank(matrix(P,Q,rt,rm,kind,ft,mask));cnt[m,R]+=1
   if R<=2:
    fam=covered(m,rt,kind,ft,rm,mask)
    assert fam,(m,rt,kind,ft,rm,mask,P,Q,R)
    bad[fam]+=1
 expected=Counter({(2,6):8206,(2,5):6374,(2,4):2164,(2,3):490,(2,2):46,
                   (3,6):12568,(3,5):12604,(3,4):4788,(3,3):702,(3,2):50,(3,1):8})
 assert cnt==expected,(cnt,expected)
 assert sum(bad.values())==104
 print('PASS 48000 exact residues, 47896 rank >=3:',dict(sorted(cnt.items())))
 print('104 residual cases covered by analytic families:',dict(sorted(bad.items())))
