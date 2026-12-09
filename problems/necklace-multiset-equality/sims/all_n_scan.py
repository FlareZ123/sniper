import sys,time
from necklace_roots41 import divisors,gcd,exceptions,exception_polynomial
K=int(sys.argv[1]) if len(sys.argv)>1 else 60
L=int(sys.argv[2]) if len(sys.argv)>2 else 4
start=time.monotonic();profiles=0;ex=[]
for k in range(L,K+1):
 for q in range(3,k):
  for g in divisors(k):
   if gcd(g,q)==1:continue
   for t in divisors(g):
    profiles+=1
    e=exceptions(k,q,g,t)
    if e:
     rec=(k,q,g,t,e);ex.append(rec);print('EXCEPTION',rec,flush=True)
 if k%10==0:print(k,profiles,len(ex),round(time.monotonic()-start,2),flush=True)
 exception_polynomial.cache_clear();exceptions.cache_clear()
print('all-n classification',profiles,'polynomials',ex,flush=True)
