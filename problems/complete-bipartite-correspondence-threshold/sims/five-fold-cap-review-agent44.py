"""Independent exact Agent44 review of t=184 certificate and t=185 point cap.
Standard library only. Permutations composed left after right; orbit indices
ordered by their least pair in lexicographic one-line permutation ordering.
"""
from itertools import permutations, combinations
from fractions import Fraction
P=list(permutations(range(5))); N=len(P); G=N*N; ix={p:i for i,p in enumerate(P)}
M=[[ix[tuple(p[q[j]] for j in range(5))] for q in P] for p in P]
I=[r.index(0) for r in M]
def mul(x,y):
 a,b=divmod(x,N);c,d=divmod(y,N);return M[a][c]*N+M[b][d]
def inv(x):
 a,b=divmod(x,N);return I[a]*N+I[b]
def swap(x):
 a,b=divmod(x,N);return b*N+a
def anchor(x):
 a,b=divmod(x,N);return I[a]*N+M[I[a]][b]
B=[]
for triple in combinations(range(5),3):
 tail=sorted(set(range(5))-set(triple)); z=list(range(5)); z[tail[0]],z[tail[1]]=z[tail[1]],z[tail[0]];z=ix[tuple(z)]
 for eps in (1,2):
  u=list(range(5))
  for j in range(3):u[triple[j]]=triple[(j+eps)%3]
  u=ix[tuple(u)];v=I[u]
  B.extend(a*N+b for a in (u,M[u][z]) for b in (v,M[v][z]))
B=sorted(set(B));assert len(B)==80
adj=[]
for j in range(4):
 p=list(range(5));p[j],p[j+1]=p[j+1],p[j];g=ix[tuple(p)];adj.append(g*N+g)
def conj(g,x):return mul(mul(g,x),inv(g))
def orbits(with_inverse=False,with_anchor=False):
 O=[];oi=[-1]*G
 for x in range(G):
  if oi[x]>=0:continue
  q=[x];oi[x]=len(O)
  for y in q:
   Z=[swap(y)]+[conj(g,y) for g in adj]
   if with_inverse:Z.append(inv(y))
   if with_anchor:Z.append(anchor(y))
   for z in Z:
    if oi[z]<0:oi[z]=len(O);q.append(z)
    else:assert oi[z]==len(O)
  O.append(sorted(q))
 return O,oi,[len(o) for o in O]
def row(d,oi,K,two=False):
 out=[0]*K
 for b in B:
  x=mul(inv(b),d)
  if two:
   for c in B:out[oi[mul(x,c)]]+=1
  else:out[oi[x]]+=1
 return out
# Independent acceptance of Agent43's pinned t=184 dual.
O,oi,s=orbits(with_inverse=True);K=len(s);assert K==93
T=[row(o[0],oi,K,True) for o in O]
L=sorted(set(tuple(row(d,oi,K)) for o in O for d in (o[0],inv(o[0]))));assert len(L)==96
w={1:2646,2:8454,3:148,6:8993,7:866,8:2272,9:6375,12:19946,13:15180,16:2157,17:296,18:3354,19:2436,20:8733,21:11494,23:5022,24:4553,26:6645,27:2134,28:21104,29:29253,30:3239,32:4116,34:5417,37:12035,38:21166,40:8387,41:14164,42:12548,43:8624,44:18152,45:4514,53:2070,54:5454,55:8871,59:1153,61:13742,64:2817,65:11658,67:9722,69:6454,71:23167,72:4829,73:3312,74:7073,75:11542,79:1418,80:2086,81:3190,83:2339,86:5157,87:11310,88:10108,89:1446}
z={0:10304,3:95147,4:42395,6:87750,44:180959,67:173489,85:174293,87:186693}
W=[sum(v*T[i][j] for i,v in w.items())+sum(v*L[i][j] for i,v in z.items()) for j in range(K)]
assert min(w.values())>=0 and min(z.values())>=0
mx=max(Fraction(W[j],s[j]) for j in range(1,K));t=184
gap=sum(w.values())*(160*t-14400)+sum(z.values())*t-W[0]*t-mx*(t*t-t)
assert (sum(w.values()),sum(z.values()),W[0],mx,gap)==(423341,951030,62189,Fraction(1939413,10),Fraction(1019652,5))
print('ACCEPT t=184 dual, exact gap',gap)
# New pointwise cap, valid for every point via right translations.
assert set(map(anchor,B))==set(B)==set(map(inv,B))
O,oi,s=orbits(with_anchor=True);K=len(s);assert K==44
L=[row(o[0],oi,K) for o in O]; assert all(sum(r)==80 for r in L)
# Every row must be constant under point stabilizer orbit averaging.
assert all(row(d,oi,K)==L[j] for j,o in enumerate(O) for d in o)
w=[0,0,16870295,9463168,0,77154,15337106,13266233,7058883,18998014,10148175,12039534,2720486,26036132,28159477,0,7171486,6256921,4675725,0,396434,12182789,4942316,0,3298675,13154975,2366740,4921774,2904941,0,0,0,2044063,0,0,887910,5510562,0,50292,3964978,0,2850032,0,0]
Q=10**6;lam=1332668;t=185
res=[Q*L[0][j]+sum(w[i]*L[i][j] for i in range(K))-lam*s[j] for j in range(K)]
upper=lam*t-sum(w)+sum(max(0,v) for v in res)
assert min(w)>=0 and max(res)<=0 and upper==8788310 and upper<9*Q
print('t=185: n(p) <=',Fraction(upper,Q),'< 9; integer cap 8, e(p) <= 7')
