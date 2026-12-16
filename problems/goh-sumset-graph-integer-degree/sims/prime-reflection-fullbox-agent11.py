# exact integer outward box proof for full C-C and d<=43c/100.
from collections import Counter
import sys
Q=2**30
P=int(sys.argv[1]) if len(sys.argv)>1 else 1000
E=(Q+P-1)//P
cnt=Counter()
stack=[(0,Q,0,Q,0,Q)]
while stack:
 c,C,d,D,u,U=stack.pop();cnt['nodes']+=1
 d=max(d,3*Q//35)
 c=max(c,100*d//43)
 D=min(D,(43*C+99)//100,U)
 u=max(u,d)
 U=min(U,Q-12*Q//35,Q-c+E-6*Q//70)
 if c>C or d>D or u>U:cnt['linear']+=1;continue
 s=Q-u
 if 70*D*(s-c+E)<6*s*Q:cnt['ratio']+=1;continue
 if 12*U<min(12*Q,15*c-12*E)-16*(C-d):cnt['pollard']+=1;continue
 a=max(0,2*d-U)
 if C*C<a*Q:cnt['full_support']+=1;continue
 if a>C-d:cnt['mixed']+=1;continue
 upper=C*C*C-a*c*(Q-C)
 base=c**4
 gap=max(0,c*d*Q-U*C*C)
 den=U*(Q-u)
 if (upper*Q-base)*den<gap*gap:cnt['energy']+=1;continue
 widths=[C-c,D-d,U-u]
 j=max(range(3),key=widths.__getitem__)
 if widths[j]<=1:
  print('UNRESOLVED',c,C,d,D,u,U);sys.exit(1)
 a0=[c,C,d,D,u,U];a1=a0.copy();mid=(a0[2*j]+a0[2*j+1])//2
 a0[2*j+1]=mid;a1[2*j]=mid
 stack.append(tuple(a0));stack.append(tuple(a1))
print('PASS',P,dict(cnt))
