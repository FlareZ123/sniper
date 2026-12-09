from functools import lru_cache

def column_types(k):
 q=1<<k;R=4;s=6*q*q-5*q-1;d=q**4-2*s;j=q**3+q*q+q-5
 return [tuple(sum(((n>>(r*k+c))&1)<<r for r in range(R)) for n in (s,d,j)) for c in range(k)]

# State each row = 2*carry + previous A2 bit, carry <=3; packed base 8.
@lru_cache(None)
def trans(R,state,S,D,J):
 out=set()
 def go(r,pr3,ns):
  if r==R:
   if not pr3:
    if ns in out:out.remove(ns)
    else:out.add(ns)
   return
  old=(state>>(3*r))&7;carry=old>>1;pr2=old&1
  for a in range(4 if (S>>r)&1 else 1):
   for b in range(2 if (D>>r)&1 else 1):
    n=carry+pr2+pr3+(a in (1,3))+b
    if n%2 != (J>>r)&1:continue
    v=2*(n//2)+(a==2)
    assert v<8
    go(r+1,a==3,ns|(v<<(3*r)))
 go(0,False,0)
 return tuple(sorted(out))

def advance(V,R,T):
 W={}
 for st,val in V.items():
  for nxt in trans(R,st,*T):W[nxt]=W.get(nxt,0)^val
 return {st:v for st,v in W.items() if v}

def accept(V,R):
 z=0
 for state,mask in V.items():
  if state>>(3*(R-1)):continue
  z^=(mask>>state)&1
 return z

def initial():
 return {8*i:1<<i for i in range(512)}

def main():
 R=4;T=column_types(10)
 assert T[:4]==[(5,8,13),(3,11,1),(5,12,0),(3,10,1)]
 assert T[4:]==[(3,12,1)]*6
 V=initial()
 for t in T[:4]:V=advance(V,R,t)
 seen=[V]
 for n in range(1,7):
  V=advance(V,R,T[4]);seen.append(V)
  print(n,len(V),accept(V,R))
 assert [accept(V,R) for V in seen[1:6]]==[1]*5
 assert seen[6]==seen[2]
 print("Uniform certificate: all positive repeat counts accepted.")

if __name__=="__main__":main()
