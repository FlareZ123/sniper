from fractions import Fraction as F

def ratios(k,limit):
 a=[[int(i==j) for j in range(k)] for i in range(k)]
 b=[[int(i==j) for j in range(5)] for i in range(5)]
 def step(M):
  n=len(M)
  return [[(row[j-1] if j else 0)+(row[j+1] if j+1<n else 0) for j in range(n)] for row in M]
 out=[F(1)]
 for L in range(1,limit+1):
  a,b=step(a),step(b)
  out.append(max(F(a[i][j],b[i][j]) for i in range(k) for j in range(k) if b[i][j]))
 assert all(x>=y for x,y in zip(out,out[1:]))
 return out
# C4 >= (H4-H_(4-w))/w, w in {1,2}; ratio over legal endpoint labels.
LIMIT=100
RR={w:ratios(5-w,LIMIT) for w in [1,2]}
free={w:max(i for i,r in enumerate(RR[w]) if r==1) for w in RR}
assert free=={1:6,2:4}
# D_w[c][E]: maximum ratio product with c segments sharing E excess length.
D={}
for w,r in RR.items():
 q=free[w];m=LIMIT-q
 d=[[F(1)]+[F(0)]*m]
 for c in range(1,44):
  d.append([max(d[-1][e-x]*r[q+x] for x in range(e+1)) for e in range(m+1)])
 D[w]=d
best=[]
for b in range(1,22):
 Gamma=F(48,49)*F(10,9)**b;c=2*b+1
 cand=[]
 for w in [1,2]:
  if Gamma<=w*w:continue
  q=free[w]
  for E,R in enumerate(D[w][c]):
   if (1-R)**2*Gamma>=w*w:
    cand.append((c*(q+4)+E+1,w,E));break
 assert cand,(b,)
 best.append(min(cand));print(b,best[-1],flush=True)
assert [x[0] for x in best]==[82,94,110,128,146,164,182,200,218,236,254,272,290,264,272,284,296,310,326,340,354]
assert max(x[0] for x in best)==354
print('PASS universal cutoff 354')
