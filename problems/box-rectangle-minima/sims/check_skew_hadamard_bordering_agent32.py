from math import comb
import itertools

def B(a,b):
 if a<=2 or b<=2:return 0
 k=(a+1)//2;alpha=(k-1)**2 if a%2 else k*(k-1);m=a*(a-1);q,R=divmod(alpha*b,m);L=m*comb(q,2)+q*R
 if b%2==0:return L
 D=(k-1)*(b-1)//2-(2*k-1)*q;t=max(0,-D,D-k)
 return L+((k-1)*t if a%2 else k*t+(k*t%2))
def count(A):
 b=len(A[0]);f=(1<<b)-1;rows=[sum(1<<j for j,x in enumerate(r) if x==1) for r in A]
 return sum(comb((r&s).bit_count(),2)+comb((f&~(r|s)).bit_count(),2) for r,s in itertools.combinations(rows,2))
def check(A):
 a,b=len(A),len(A[0]);v=count(A);assert v==max(B(a,b),B(b,a)),(a,b,v,B(a,b),B(b,a));return v
def circ(m,s):return [[1 if (s>>((j-i)%m))&1 else -1 for j in range(m)] for i in range(m)]
def pair(m,s,t):
 P,Q=circ(m,s),circ(m,t)
 return [P[i]+Q[i] for i in range(m)]+[[-Q[j][i] for j in range(m)]+[P[j][i] for j in range(m)] for i in range(m)]
def border(A,sgn,t=1):return [r+[s] for r,s in zip(A,sgn)]+[sgn+[t]]
def extend(A):return [r+[-sum(r)] for r in A]
# F_27=F_3[x]/(x^3-x-1)
def prime_core(p):
 squares={i*i%p for i in range(1,p)}
 return [[0 if i==j else 1 if (j-i)%p in squares else -1 for j in range(p)] for i in range(p)]
def core27():
 def vec(x):return [x//3**i%3 for i in range(3)]
 def enc(v):return sum(x%3*3**i for i,x in enumerate(v))
 def mul(x,y):
  a,b=vec(x),vec(y);v=[0]*5
  for i,j in itertools.product(range(3),repeat=2):v[i+j]+=a[i]*b[j]
  for i in (4,3):v[i-3]+=v[i];v[i-2]+=v[i]
  return enc(v[:3])
 squares={mul(i,i) for i in range(1,27)}
 assert len(squares)==13
 return [[0 if i==j else 1 if enc([y-x for x,y in zip(vec(i),vec(j))]) in squares else -1 for j in range(27)] for i in range(27)]
def skew(C):
 q=len(C);P=[[x+(i==j) for j,x in enumerate(r)] for i,r in enumerate(C)]
 return [P[i]+[-P[j][i] for j in range(q)] for i in range(q)]+[[-x for x in P[i]]+P[i] for i in range(q)]
def tensor(C):
 q=len(C);U=[[1-2*(i==j) for j in range(4)] for i in range(4)];V=[[1,1,-1,-1],[1,-1,1,-1],[-1,1,-1,1],[-1,-1,1,1]]
 A=[[U[i][j]*C[x][y]+V[i][j]*(x==y) for j in range(4) for y in range(q)] for i in range(4) for x in range(q)]
 return A,[1]*q+[-1]*(2*q)+[1]*q
PAIRS=[(16,943,11469),(22,22431,354739),(28,39710904,157526426),(32,3438629074,2298319495),(34,16025213472,13146018715),(38,102487036641,140364948939),(42,891215375322,4313593484472),(46,34105316435885,34155307637897),(50,756014656751693,222507196123369),(52,2012520191445613,4360139788913384)]
if __name__=='__main__':
 A=circ(50,455646371034966);print(50,check(A),check(A[:-1]))
 for m,s,t in PAIRS:
  A=pair(m,s,t);O=border(A,[1]*m+[-1]*m);print(2*m,check(A),check(A[:-1]),2*m+1,check(O),check(extend(O)))
 for q in (3,7,11,19,23,27,31,43,47,59):
  C=core27() if q==27 else prime_core(q);A=skew(C);T,s=tensor(C);O=border(T,s);print('skew',q,2*q,check(A),4*q,check(T),4*q+1,check(O),check(extend(O)))
