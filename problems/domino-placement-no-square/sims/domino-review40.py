from itertools import product
D=((1,0),(-1,0),(0,1),(0,-1))
def adj(a,b):return abs(a[0]-b[0])+abs(a[1]-b[1])==1
def around(h):return [(h[0]+i,h[1]+j) for i,j in D]
def orientation(x,y):return x[0]==y[0]
def complete(s):
 return {(i,j) for i,j in s if (i+1,j) in s and (i,j+1) in s and (i+1,j+1) in s}
def legal(s,h,p,o):
 choices=[]
 for x in around(h):
  if x in s:continue
  for y in around(x):
   if y in s:continue
   c=complete(s|{x,y})-complete(s)
   if p and not all(any(r!=a and c0!=b for a,b in p) for r,c0 in c):continue
   if not c and orientation(x,y)==o:continue
   choices.append((x,y,c))
 return [m for m in choices if m[2]] or choices

def replay(w,recent):
 s=set();p=set();h=o=None;prev=[]
 for i,(r,c,u,v) in enumerate(w,1):
  x,y=(r,c),(u,v);assert adj(x,y) and x not in s and y not in s
  C=complete(s|{x,y})-complete(s)
  if i>1:
   assert adj(h,x)
   choices=legal(s,h,p,o);assert (x,y,C) in choices,(i,x,y,C,choices)
   prev.append(len(choices))
  s|={x,y};h=y;o=orientation(x,y)
  if recent or C:p=C
  print(i,sorted(C))
 sqs=[p for p in s if all((p[0]+i,p[1]+j) in s for i,j in product(range(5),repeat=2))]
 assert len(s)==2*len(w) and sqs
 print('LEGAL',len(w),'turns, squares',sorted(sqs),'counts',prev)
 return s

orig=[tuple(map(int,l.split())) for l in '''3 6 3 7
4 7 4 6
4 5 5 5
5 6 6 6
7 6 7 7
8 7 8 6
8 5 9 5
9 4 8 4
7 4 7 3
8 3 8 2
8 1 7 1
6 1 6 0
5 0 5 1
5 2 4 2
4 1 3 1
2 1 2 0
1 0 1 1
1 2 0 2
0 3 1 3
1 4 1 5
2 5 3 5
3 4 2 4
2 3 2 2
3 2 3 3
4 3 4 4
5 4 5 3'''.splitlines()]
variant=[tuple(map(int,l.split())) for l in '''0 0 0 1
1 1 1 0
1 -1 2 -1
2 0 2 1
3 1 3 0
4 0 5 0
5 1 4 1
4 2 5 2
5 3 5 4
4 4 4 3
3 3 3 2
2 2 1 2
1 3 2 3
2 4 1 4
1 5 1 6
2 6 2 5
3 5 3 4'''.splitlines()]
if __name__=='__main__':
 replay(orig,False);replay(variant,True)
