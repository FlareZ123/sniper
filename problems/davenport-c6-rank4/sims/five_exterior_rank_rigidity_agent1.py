#!/usr/bin/env python3
"""Eliminate the unique five-exterior mass-five scalar pattern over F5.

This completes the scalar census in five_exterior_rank_agent1.py.
Two exact shared-row-space tests force all exterior fibres constant.
A final full-polynomial test excludes all 156 possible H row spaces.
All initial H-labels are arbitrary. No original Davenport count changes.

Run: python3 five_exterior_rank_rigidity_agent1.py
Optional: --report PATH --certificates PATH
Requires Python 3 and a C++17 compiler; uses exact arithmetic only.
"""
from itertools import combinations, combinations_with_replacement, product
from pathlib import Path
import argparse, hashlib, json, re, subprocess, tempfile, time

E=(4,5,6,7,8)
U=tuple(range(9,16))
GROUPS={
 'initial':((0,1,1),(1,2,3),(2,2,3),(3,4,4),(3,4,3),(4,4,1)),
 'split5':((0,1,1),(1,2,1),(1,2,2),(2,2,3),(3,4,7),(4,4,1)),
 'constant':((0,1,1),(1,2,3),(2,2,3),(3,4,7),(4,4,1))}

def parity(x):return x.bit_count()&1

def monomials(n,d):
 return [z for k in range(d%2,d+1,2) for z in combinations_with_replacement(range(n),k)]

def profiles():
 """The eight literal interior profiles; no assumed classification."""
 ans={}
 for q in product(range(2),repeat=7):
  r=sum(q)
  if r>4:continue
  degrees={}
  for w in range(16):
   gap=sum((1-2*k)*parity(w&g) for g,k in zip(U,q))
   if gap<0:break
   u=sum(parity(w&g)<<i for i,g in enumerate(E))
   d=4-r-gap
   if d%2!=(r+parity(u))%2:d-=1
   if d>=0:degrees[u]=max(degrees.get(u,-1),d)
  else:ans.setdefault(tuple(sorted(degrees.items())),q)
 ps=[(q,dict(key)) for key,q in ans.items()]
 assert len(ps)==8 and sorted(sum(q) for q,d in ps)==[0,1,1,1,1,1,1,1]
 return ps

def points(groups):
 """All scalar-zero count slices. The first singleton has scalar one."""
 assert groups[0]==(0,1,1)
 out=[]
 for counts in product(*(range(n+1) for i,t,n in groups)):
  if sum(t*k for (i,t,n),k in zip(groups,counts))%5:continue
  e=0
  for (i,t,n),k in zip(groups,counts):e^=(k%2)<<i
  z=tuple((k-3*n)%5 for (i,t,n),k in zip(groups[1:],counts[1:]))
  endpoint=1 if all(k==0 for k in counts) else -1 if all(k==n for k,(i,t,n) in zip(counts,groups)) else 0
  out.append((counts,e,z,endpoint))
 return out

def equations(pts,degrees,r,W=None):
 """Free count polynomials, or actual H-polynomials in coordinates W*x."""
 dimension=len(pts[0][2]) if W is None else len(W)
 cols=[(u,z) for u,d in degrees.items() for z in monomials(dimension,d)]
 rr=[]
 for counts,e,z,endpoint in pts:
  v=z if W is None else tuple(sum(a*b for a,b in zip(row,z))%5 for row in W)
  row=[]
  for u,mon in cols:
   a=(-1)**parity(u&e)
   for j in mon:a=a*v[j]%5
   row.append(a%5)
  row.append((endpoint if r%2 else abs(endpoint))%5)
  rr.append((counts,row))
 return cols,rr

def project_linear(rr,cols,degrees):
 """Eliminate every nuisance coefficient; retain only max-degree-one modes."""
 linear=[j for j,(u,z) in enumerate(cols) if degrees[u]==1]
 rest=[j for j in range(len(cols)) if j not in linear]
 order=rest+linear;basis={};constraints=[]
 for point,row0 in rr:
  row=[row0[j] for j in order]+[row0[-1]]
  for i in range(len(rest)):
   x=row[i]
   if not x:continue
   if i not in basis:
    inverse=pow(x,-1,5);basis[i]=[a*inverse%5 for a in row];break
   b=basis[i];row=[(a-x*z)%5 for a,z in zip(row,b)]
  else:constraints.append(row[len(rest):])
 # A second exact reduction removes redundant projected equations.
 basis={}
 for row in constraints:
  for i in range(len(linear)):
   x=row[i]
   if not x:continue
   if i not in basis:
    inverse=pow(x,-1,5);basis[i]=[a*inverse%5 for a in row];break
   b=basis[i];row=[(a-x*z)%5 for a,z in zip(row,b)]
  else:assert row[-1]==0
 return [cols[j] for j in linear],[basis[i] for i in sorted(basis)]

def systems(name):
 pts=points(GROUPS[name]);packet=[]
 for q,degrees in profiles():
  cols,rr=equations(pts,degrees,sum(q));ll,cons=project_linear(rr,cols,degrees)
  modes=sorted(set(u for u,z in ll));axes=len(GROUPS[name])-1
  assert ll==[(u,(j,)) for u in modes for j in range(axes)]
  packet.append({'Q':[g for g,v in zip(U,q) if v],'modes':modes,
                 'axes':axes,'constraints':cons,'full_matrix':[len(rr),len(cols)]})
 return packet

def expected_spaces(name):
 if name=='initial':
  return {((1,0,0,0,a),(0,1,0,0,b),(0,0,1,1,c)) for a,b,c in product(range(5),repeat=3)}
 assert name=='split5'
 return {((1,1,0,0,a),(0,0,1,0,b),(0,0,0,1,c)) for a,b,c in product(range(5),repeat=3)}

def check_linear_stage(exe,name):
 packet=systems(name);lines=[str(len(packet))]
 for s in packet:
  lines.append(f"{len(s['modes'])} {len(s['constraints'])}")
  lines.extend(' '.join(map(str,row)) for row in s['constraints'])
 source='\n'.join(lines)+'\n'
 result=subprocess.run([str(exe)],input=source,text=True,capture_output=True,check=True)
 spaces=set();counts={};tested=None
 for line in result.stdout.splitlines():
  if line.startswith('survivor '):
   a=list(map(int,re.findall(r'\d+',line)));assert len(a)==16
   spaces.add(tuple(tuple(a[1+5*i:6+5*i]) for i in range(3)))
  elif line.startswith('tested '):
   a=line.split();tested=(int(a[1]),int(a[3]))
  elif line.startswith('Q '):
   a=line.split();counts[int(a[1])]=int(a[3])
  else:raise AssertionError(('unexpected output',line))
 assert tested==(20306,125)
 assert len(spaces)==125 and spaces==expected_spaces(name)
 assert sum(counts.values())==20181
 return {'stage':name,'row_spaces':20306,'survivors':125,
         'rejected_by_profile':counts,'projected_constraint_counts':[len(s['constraints']) for s in packet],
         'input_sha256':hashlib.sha256(source.encode()).hexdigest()}

def row_spaces(n,k):
 """Each k-dimensional subspace appears once, in reduced row-echelon form."""
 for pivots in combinations(range(n),k):
  free=[(i,j) for i in range(k) for j in range(pivots[i]+1,n) if j not in pivots]
  for values in product(range(5),repeat=len(free)):
   W=[[int(j==pivots[i]) for j in range(n)] for i in range(k)]
   for (i,j),a in zip(free,values):W[i][j]=a
   yield W

def contradiction(rr):
 """Return a literal exact dual row combination equal to (0,...,0,1)."""
 basis={};n=len(rr[0][1])-1
 for index,(point,row0) in enumerate(rr):
  row=row0[:];certificate={index:1}
  for i in range(n):
   x=row[i]
   if not x:continue
   if i not in basis:
    inverse=pow(x,-1,5);row=[a*inverse%5 for a in row]
    certificate={j:a*inverse%5 for j,a in certificate.items()}
    basis[i]=(row,certificate);break
   b,bc=basis[i];row=[(a-x*z)%5 for a,z in zip(row,b)]
   for j,a in bc.items():certificate[j]=(certificate.get(j,0)-x*a)%5
   certificate={j:a for j,a in certificate.items() if a}
  else:
   if row[-1]:
    inverse=pow(row[-1],-1,5)
    certificate={j:a*inverse%5 for j,a in certificate.items()}
    check=[sum(a*rr[j][1][i] for j,a in certificate.items())%5 for i in range(n+1)]
    assert check==[0]*n+[1]
    return certificate
 return None

def constant_terminal():
 pts=points(GROUPS['constant']);ps=profiles();certificates=[];counts={};tested=0
 for W in row_spaces(4,3):
  tested+=1
  for q,degrees in ps:
   cols,rr=equations(pts,degrees,sum(q),W);certificate=contradiction(rr)
   if certificate is not None:
    Q=[g for g,x in zip(U,q) if x];key=','.join(map(str,Q));counts[key]=counts.get(key,0)+1
    certificates.append({'W':W,'Q':Q,'weights':sorted(certificate.items())});break
  else:raise AssertionError(('unexcluded constant H row space',W))
 assert tested==156 and counts=={'':150,'15':5,'14':1}
 data=json.dumps(certificates,separators=(',',':'))
 return {'row_spaces':156,'survivors':0,'rejected_by_profile':counts,
         'dual_certificates':len(certificates),'certificate_sha256':hashlib.sha256(data.encode()).hexdigest()},certificates

def main():
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--report',type=Path);parser.add_argument('--certificates',type=Path)
 args=parser.parse_args();started=time.monotonic();here=Path(__file__).resolve().parent
 # Independent echelon-cell count for the two Grassmannian sizes.
 for n,expected in ((5,20306),(4,156)):
  count=sum(5**sum(j>pivots[i] and j not in pivots for i in range(3) for j in range(n)) for pivots in combinations(range(n),3))
  assert count==expected
 with tempfile.TemporaryDirectory(prefix='five_exterior_rank_',dir=Path.cwd()) as temp:
  exe=Path(temp)/'low_rank'
  subprocess.run(['g++','-O3','-std=c++17','-Wall','-Wextra','-Werror',str(here/'five_exterior_low_rank_agent1.cpp'),'-o',str(exe)],check=True)
  stages=[check_linear_stage(exe,name) for name in ('initial','split5')]
 terminal,certificates=constant_terminal()
 report={'date_utc':'2026-12-14','result':'unique scalar pattern excluded; exactly five exterior types require mass at least six',
         'linear_stages':stages,'constant_terminal':terminal,'seconds':round(time.monotonic()-started,3),
         'source_sha256':{name:hashlib.sha256((here/name).read_bytes()).hexdigest() for name in
                          ('five_exterior_rank_rigidity_agent1.py','five_exterior_low_rank_agent1.cpp')},
         'scope':'Author-level exact computational theorem in the family-B model; no original Davenport solution count change.'}
 if args.report:args.report.write_text(json.dumps(report,indent=2)+'\n')
 if args.certificates:args.certificates.write_text(json.dumps(certificates,separators=(',',':'))+'\n')
 print(json.dumps(report,indent=2))

if __name__=='__main__':main()
