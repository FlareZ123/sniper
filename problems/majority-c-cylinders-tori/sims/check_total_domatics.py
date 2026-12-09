"""Self-contained certificate for total domatic cylinder classification."""
from itertools import product

LOOPS={
4:{5:['01120','22021','02001','01122'],6:['011220','220011','022011','011022'],13:['0112201201220','2200101201011','0120121222011','0120120011022'],14:['01122112200120','22000000112121','01011220202001','01220011201122']},
5:{5:['01120','22021','00021','01121','22001'],6:['011220','220011','021021','001221','221001'],13:['0110221001120','2220101222021','0010100010021','0012222011121','2210011022001'],14:['01102210021120','22201012120021','00121002121021','00121200001221','22100211221001']},
6:{5:['01120','22021','00011','01202','21202','00211'],6:['011220','220011','020011','011222','211002','002211'],13:['0112211220120','2200000010121','0001122012001','0122011002112','2110022210002','0022110012211'],14:['01122112200220','22000000111111','00011220022001','01220011001122','21100222200002','00221100112211']}}
SEVEN={4:['0012012','1212012','1201010','1201220'],5:['0011022','1222011','0001020','2111022','0022011'],6:['0011021','2222021','0100110','0100212','2221202','1001201']}

def valid(rows):
 n=len(rows);m=len(rows[0]);assert all(len(r)==m for r in rows)
 for j,row in enumerate(rows):
  for i in range(m):
   s={row[(i-1)%m],row[(i+1)%m]}
   if j:s.add(rows[j-1][i])
   if j+1<n:s.add(rows[j+1][i])
   if s!=set('012'):return False
 return True

def boundary(row):
 m=len(row);v=[]
 for i in range(m):
  a,b=row[(i-1)%m],row[(i+1)%m]
  if a==b:return None
  v.append(3-a-b)
 return tuple(v)

def impossible_four(m):
 pairs=[]
 for a in product(range(3),repeat=m):
  b=boundary(a)
  if b is not None:pairs.append((a,b))
 count=0
 for a,b in pairs:
  if a[0]!=0:continue
  for d,c in pairs:
   count+=1
   if all(len({a[i],c[i],b[(i-1)%m],b[(i+1)%m]})==3 and len({b[i],d[i],c[(i-1)%m],c[(i+1)%m]})==3 for i in range(m)):
    raise AssertionError((m,a,b,c,d))
 return len(pairs),count

def concatenate(cols):
 return [''.join(r) for r in zip(*cols)]

def horizontal(m,h):
 assert h in (4,5,6) and m>=3
 if m%3==0:return ['012'*(m//3)]*h
 if m in (4,8):
  assert h>4
  a='0011'*(m//4);b='1100'*(m//4);c='2'*m
  return [a,c,b,c,a] if h==5 else [a,c,b,b,c,a]
 if m==7:return SEVEN[h]
 if m==5:return LOOPS[h][5]
 assert m>=10
 lengths=[]
 while m>=15:lengths.append(5);m-=5
 lengths.extend({10:[5,5],11:[5,6],12:[6,6],13:[13],14:[14]}[m])
 return concatenate([LOOPS[h][l] for l in lengths])

def reflect(rows,n):
 k=len(rows);d=n-k;assert d>=0
 b=next(b for b in range(d//k+1) if (d-b*k)%(k-1)==0)
 a=(d-b*k)//(k-1)
 out=list(rows);cur=list(rows)
 for overlap in [True]*a+[False]*b:
  cur=cur[::-1];out.extend(cur[1:] if overlap else cur)
 assert len(out)==n
 return out

def construct(m,n):
 if m%3==0:return ['012'*(m//3)]*n
 if n==2:return None
 if n==3:
  if m%4:return None
  a='0011'*(m//4);return [a,'2'*m,'1100'*(m//4)]
 if n==4:
  if m in (4,8):return None
  return horizontal(m,n)
 if m%4==0:return reflect(construct(m,3),n)
 if n in (5,6):return horizontal(m,n)
 if n==9:return reflect(horizontal(m,5),n)
 return reflect(horizontal(m,4),n)

if __name__=='__main__':
 for h,tab in LOOPS.items():
  seams=set()
  for l,rows in tab.items():
   assert all(len(r)==l for r in rows) and valid(rows)
   seams.add((tuple(r[-1] for r in rows),tuple(r[0] for r in rows)))
  assert len(seams)==1
  assert valid(SEVEN[h])
 for m in (4,8):print('infeasible height 4:',m,impossible_four(m))
 count=0
 for m in range(3,101):
  for n in range(2,101):
   rows=construct(m,n)
   expected=(m%3==0 or (n==3 and m%4==0) or (n==4 and m not in (4,8)) or n>=5)
   assert (rows is not None)==expected,(m,n)
   if rows:assert valid(rows),(m,n,rows);count+=1
 print('checked constructions:',count)
