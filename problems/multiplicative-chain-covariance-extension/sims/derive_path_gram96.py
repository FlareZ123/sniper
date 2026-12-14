"""Build the elementary weighted-path SOS; discovery/generation only."""
from fractions import Fraction as R
from math import lcm
from pathlib import Path
import json

base=Path(__file__).parent
data=json.loads((base/'comparable-finite-weight-certificate96.json').read_text())
pts=[(i+j-2,j,v)for i,row in enumerate(data['weight_rows'])for j,v in enumerate(row)if v]
A=max(a for a,b,v in pts);B=max(b for a,b,v in pts);n=A+B+1
boundary=[(a,0)for a in range(A+1)]+[(0,b)for b in range(1,B+1)];ix={p:i for i,p in enumerate(boundary)}
vec={}
for a in range(A+1):
 for b in range(B+1):
  if a==0 or b==0:vec[a,b]=[R(ix[a,b]==k)for k in range(n)]
  else:vec[a,b]=[-vec[a-1,b][k]/4-vec[a,b-1][k]/4-vec[a-1,b-1][k]for k in range(n)]
Rmat=[[R(0)for _ in range(n)]for _ in range(n)];Rmat[0][0]=1;r=-R(1,4)
for a in range(1,A+1):
 Rmat[a][0]=r**a
 for k in range(1,a+1):Rmat[a][k]=r**(a-k)
for b in range(1,B+1):
 Rmat[A+b][0]=r**b
 for k in range(1,b+1):Rmat[A+b][A+k]=r**(b-k)
rows=[]
for a,b,v in pts:
 w=[v*sum((vec[a,b][j]*Rmat[j][k]for j in range(n)),R(0))for k in range(n)]
 row=[w[0]-w[1]]+[w[k]-w[k+1]for k in range(1,A)]+[w[A]]
 row+=[w[0]+w[A+1]]+[w[A+k]+w[A+k+1]for k in range(1,B)]+[w[A+B]]
 rows.append(row)
den=lcm(*(v.denominator for row in rows for v in row));forms=[[int(row[k]*den)for row in rows]for k in range(A+B+2)]
weights=[3]*(A+1)+[5]*(B+1);scale=8*den*den
assert all(sum(forms[k][i]for k in range(A+1))==sum((-1)**k*forms[A+1+k][i]for k in range(B+1))for i in range(len(pts)))
record={'format':'comparable-96-path-sos-v1','coefficient':'1/3',
 'point_normalization':'p^(i+j-2)*q^j at nonzero frozen weight positions',
 'points':[[a,b]for a,b,v in pts],'boundary_dimensions':[A,B],
 'common_form_denominator':den,'scale':scale,'positive_square_weights':weights,
 'integer_forms':forms,'exact_trace':-10*scale,
 'source_weight_data_sha256':'75c2c1412e709af85238558fa71ba3d69e5a7eed09076b686d06bc9702bf0e6d'}
(base/'comparable-96-path-sos96.json').write_text(json.dumps(record,separators=(',',':'))+'\n')
print({'squares':len(forms),'den':den,'scale':scale,'data_bytes':(base/'comparable-96-path-sos96.json').stat().st_size,'largest_form_coefficient_digits':max(len(str(abs(v)))for f in forms for v in f)})
