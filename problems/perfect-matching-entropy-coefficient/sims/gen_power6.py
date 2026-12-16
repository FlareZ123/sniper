import math,struct,time
S=1<<40;T=1<<16
# 65/48 < c3 < 42/31 by exact integer comparisons.
assert 2**130>3**82 and 2**84<3**53
# enclosure of t**(a/b) at exact grid t=i/T.
def floorpower(i,a,b):
 if i in (0,T): return 0 if i==0 else S
 # estimate is only a starting point: exact integer proof adjusts both directions.
 k=int(S*(i/T)**(a/b));target=pow(i,a)*pow(S,b);den=pow(T,a)
 while pow(k,b)*den>target:k-=1
 while pow(k+1,b)*den<=target:k+=1
 assert pow(k,b)*den<=target<pow(k+1,b)*den
 return k
st=time.time()
with open('/tmp/power6.bin','wb') as f:
 for i in range(T+1):
  lo=floorpower(i,42,31);hi=min(S,floorpower(i,65,48)+1)
  f.write(struct.pack('<qq',lo,hi))
print('power table exact',T+1,'entries',time.time()-st)
