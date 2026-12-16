from collections import Counter

def words(r,cycle,shared):
 h=[(i,i+1) for i in range(r-1)]+([(r-1,0)] if cycle else [])
 target=[4-sum(i in e for e in h) for i in range(r)]
 if shared: target[0]-=1;target[-1]-=1
 options=[]
 def rec(a,left):
  if a and a<=a[::-1]:
   if not any((not cycle and not shared and i in (0,r-1) and a.count(i)==3) for i in range(r)):
    options.append(tuple(a))
  for i in range(r):
   if left[i] and all(not (tuple(sorted((i,j))) in [tuple(sorted(e)) for e in h]) for j in a):
    b=left[:];b[i]-=1;rec(a+[i],b)
 rec([],target);options=sorted(set(options));counts=[Counter(w) for w in options]
 out=[]
 def get(a,start,left):
  if not any(left):
   w=tuple(a)
   syms=[list(reversed(range(r)))] if not cycle else [[(i+d)%r for i in range(r)] for d in range(1,r)]+[[(d-i)%r for i in range(r)] for d in range(r)]
   for f in syms:
    z=[tuple(f[i] for i in v) for v in w];z=tuple(sorted(min(v,v[::-1]) for v in z))
    if z<w:return
   out.append(w);return
  for j in range(start,len(options)):
   c=counts[j]
   if all(c[i]<=left[i] for i in c):
    b=[left[i]-c[i] for i in range(r)];get(a+[options[j]],j,b)
 get([],0,target)
 return out
if __name__=='__main__':
 import sys
 r,c,t=map(int,sys.argv[1:4]);a=words(r,c,t)
 print(len(a),Counter(map(len,a)),file=sys.stderr)
 for w in a:print(' '.join(''.join(map(str,v)) for v in w))
