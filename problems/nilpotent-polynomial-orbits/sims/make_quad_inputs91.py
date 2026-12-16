from quad_integral91 import certificate
from math import gcd,isqrt
import sys
for n in map(int,sys.argv[1:]):
 D,X,c=certificate(n);g=gcd(D,*c[:-1]);M=D//g;L=min(X,max(16,10*isqrt(M)))
 with open(f'n{n}.in','w') as f:print(n,D,X-1,L,file=f);print(*c[::-1],file=f)
 print(n,D,g,M,X,L)
