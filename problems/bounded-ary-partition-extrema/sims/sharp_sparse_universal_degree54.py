from collections import Counter

def mul(A,B):
 C=Counter()
 for i,a in A.items():
  for j,b in B.items(): C[i+j]+=a*b
 return {i:a for i,a in C.items() if a}
def section(A,r,L):return {(i-r)//L:a for i,a in A.items() if i%L==r}

def main():
 for L in range(7,101):
  e=L*L
  U={0:1,L:1,e-2*L+1:1,e-L+1:1,e+1:1,e:-1,2*e-L:1,2*e:1}
  S=section(U,0,L);Q=mul(U,S);T=section(U,1,L)
  assert section(Q,0,L)=={0:1,3:1,L+1:2,2*L-1:1,2*L+2:1}
  R=mul(T,{0:1,1:-1,2:1});R2=Counter(R);R2.update(S)
  assert section(Q,1,L)=={i:a for i,a in R2.items() if a}
  assert section(Q,2,L)==T
  assert section(Q,L-1,L)=={i+1:a for i,a in S.items()}
  assert all(not section(Q,r,L) for r in range(3,L-1))
  p=mul(U,dict.fromkeys(range(L),1))
  assert all(a==1 for a in p.values()) and len(p)==6*L and max(p)==2*e+L-1
 print('PASS 94 c6 identities, binary masks, cone transitions')
if __name__=='__main__':main()
