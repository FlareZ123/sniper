#!/usr/bin/env python3
"""Derive two reciprocal-external proof constructors from the pinned bi-good engine."""
from pathlib import Path
import hashlib

SOURCE=Path('bigood42-nobuf.cpp')

def git_blob(data):
    return hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()

base=SOURCE.read_bytes()
assert git_blob(base)=='20c64a176173d24c9bfc6ce81846217bce38d14d'
s=base.decode()
a,b=s.index('bool reverse_j('),s.index('bool checks(')
common='''bool reverse_j(const Root&r,const World&wx,const World&wy){
 M Xi=r.x[1],Yi=r.y[1],AI=mk({G,H}),L=mk({D,E,F,T});
 for(M q:pairs(Xi))for(M p:pairs(Yi)){
  int a=low(q),b=low(q^bit(a));M ra=row_of(r.y,a),rb=row_of(r.y,b);
  if(ra==rb||ra==Yi||rb==Yi)continue;
  M line=p|(ra^bit(a))|(rb^bit(b));M forbid=AI|q;if(q!=AI)forbid|=Xi;
  World x=wx,y=wy;if(!add(y,{line,forbid}))continue;if(!sync(x,y))continue;
  // If a is the outsider of Y_j on K_i and K_j, the reverse arc is internal.
  if(p==mk({F,T}))continue;
  // K_j pairs Y_j at {a,z}; reverse arc j->i is external. Let w be reverse free in X_j.
  M w=Xi^q, Yw=row_of(r.y,low(w)), pw=Yw^w, z=p^bit(A);
'''
finish=''' }
 return false;
}
'''
cases={
 'bad':'''  {World yy=y;if(add(yy,{pw|z,w})&&viable(r,x,yy,q))return true;}
''',
 'dirty':'''  // Case 1: the reverse tail j is dirty. Its third label must be an eligible outsider on K_j.
  if(Yw!=ra&&Yw!=rb&&Yw!=Yi){World yy=y;if(add(yy,{p|pw,w})&&viable(r,x,yy,q))return true;}
''',
}
for kind,condition in cases.items():
    content=(s[:a]+common+condition+finish+s[b:]).replace('bigood42-nobuf-',kind+'42-')
    path=Path(kind+'42.cpp')
    path.write_text(content)
    print(path,git_blob(content.encode()))
