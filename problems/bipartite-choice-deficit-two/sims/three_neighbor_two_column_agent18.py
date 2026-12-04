#!/usr/bin/env python3
"""Exact degree-four positivity certificates for the two-column reduction.
Fixed supports, rational elimination; no numerical optimizer or dependencies.
"""
import base64,zlib,math,itertools as it
from three_neighbor_one_column_agent18 import mul,add,solve
SUPPORT="eNrN13l01FWWB/C6977l935r7UuqslS2yr6RkLAJUaPYgAtidyuOTff0uMxMt22PyzC2M7KJSGQHCZuAAjECKiANSAuCgBIVGZRGARVRRFGjuKBsmRfsmemZM3NOn/lrTnLqnJdUVSrv3vf9vNvp+9Z+G7z+xS0s7W3HGdi/JE/FZI7DYAu2wmrciHdHvA1A91w9Bm4kbChvCkW4+So4TTm/uJqFCRAYAIQH3twgVLhJFcZcaXvH2Q2eu5ZKPWkugSv67BbsW/M3LxoLnbnO98bNsEx/rYd2nM377EKbwSZstf+I3+BtEK+/rXQ5SSMT8dAZOeQkHAAzLOVqql0IpdGvyG2FHHMCL3+BqsEuBK8MUoo4cL9dwPnQfKj2AL1atJFLBo4bBofQqvYHoliJXgsTpiHDnb434n3/vt6RwqCQATCNsUVg2P651PQZBPKO8SUwDLMPw3X+QTUtrKSfGyPgDv/FdcxQN/kBWRn2Qoi6tYmgBZzHWI3Fm86BDTWejG8X4QaVZxt/wOcDv1plPUtz+QhnF9+ee8o+4t+MYiHUZCO8zO9N/QT24DoQdr/LSI0w6RTykSxZrj8Pgf0Jc/skcj+m5OBKoYZROKubyaAX9sAmZMgJPYB5QDQchb8aHQ7+rDpmNqtwXqOS2J8x8Bj31Au+1fFHoWQkiehu9oVYjENvqfWmw4++hCzy84nws7jB8gNQsxT41ZauJHd+ifddESJW4XJ/gXR6BXlQGpJHWa3g3C06B00YzPaM3yOVstdZ45WZPzC+t2C1/wTOyRTcAMifsnRHGJBDsJ7Rr1RBhf/ekuk0H7KYYNB4+yYSNzp+2MLD0Vc5UADhGY5R4TeBGQiOEogIUuo9wOehVtSLEHCTwIgMGFHSn0Qh+kO6rByko9QrvmfDx+EpXA2D3afZbBxD5yHyIbSygWsg8gwM6xctNth9fxVnMR6vvdrNtwyIjTABKkjJ/GhWJFDY2A/keZQRCr+HZwmSIsySW9CYAF+714b30bWvGO/L2cZIPsn/qdxt932Xv2v6D6oWeJUr507A6+dQFTULGyjGUpejRBiuJJ+Ivx7JmkyXwIXHdcMtBT/YB/XqUcBeTpzABCQ0unGwcWuD3x+SrnvhJwyZdGFAy2/gx/rXLv20TNehuj+g06AYY2habJdvQrziObBxmTBmcPgYlsPQNRCYhHV8BbwKzJkGd9ztF4zQYfKXKcvIBskEWmCO0t2ZJchfmUgY/by50InGNCKPPcJmsboge1Ly1tANb9tbvdH8/fQD9DWam9kKSaBAXPhHqIuGXg8GRBOmDUNjFTxjcrEUJ0MfsCK67KFko2FUgirWf3gVubkGZJUCKUGbucte4EVddK2MeMTqXV1lN8shXe0wefAVYJmbqxtaH8VVcEPPKslsJsHnE77n5cPYRc/RkYoP3Z7VFL3adGF1lW+HMQ5arGZnwMg7IW5BDRQvwHjoQ8oLbNTpkbgRw+71hRDkhQh2al7M6OSLoGit3uY1eJRtFYvNWR6nP3hyCr8fy3C+PM3v2A6PUdkM+Dt1CGkb7eNnqFsaFRPwBt8p2olZLYPyi/uU5Fij8yuUCzXEuHMaHGc6wVcYYjyYl4Aix4Yhl/Gvwg8BZj5GgevwFMFGpFG79RNStJ6WsmnwKHueaJFptvPFrF0cl/PZDKRjqIpwVAY/xzam2tgOolaZGembJaO3hEZUIAtm58dyCrzsBsv9HgLW44JQKMrLK7YkuA8CPBCbiq2YmYYzcToe5mwrtbEu9THwPWYGj0DN1yTyPtD9OA3FNiPzCMGHiJwHPQ7/Ql0oimbRvV4b3cTn0oPwGHsYy0f71plL8U5rPJ6AVeBNAjoOfQcOog30Gc7DQ9BOgcQAPBLXgQrpGRI+NcyWw47Z8qR1VTuuxXZmWgWpbUI/5q4RSZb/BXi88gjllFflzQdzBeaWF5bNA3cVwliAY1Sc3fgRJZvK3qYbrWTRO9RLQlCmmEOwGgYYgG6CXAHrwHN7cxE27/Z1yENUT8lb92BJL4zesQZawXsTqk/CsM2Q7gNVRZ+g4JhO7LGc8WiPZ+h+BxSucGvgc8zGLyBEH+e5dkiewwfwdX+dXfYsJBIlX0J8Glwf8oM5l64qNsD6jmIc2si8Uywg9St3J3p8EAxvDKyn/gky5bNQlUBbPQ6u05cF7vRtoXN8Nwzfh7/8h8dwHjwK1FR0u8CnIDUUrZVccPGuObDKmQND8p0XYeiDIulY52EqvkNerpgkBsk29iJkhZyxollNxB3mVJzONorJAga+CDD4PMVWwq9PgbsZfnEcojiPRmBI8ziTbgIVskQrSaArBneQVycqYQFkJ/w1Wlr3UhSezxfyPeDFOO3lL5HO6CcJRJbpfFS3Bndnz3TSvmVeO1ynOumyc/QNQDMUC/MUZMZkwnPkIrRWYHiqkbsG9wdnOmNj4d2BUgj4Dgc5GyvaWZuOJ4gSV6EVJUfKD0Yv9z3hQaM+DPYI1ReNyl2I12Qdws1kBZ2wijtlFv74dJiCHm7IWObnoZfUFK31bOBQiriX654A+o5nAJ5j+uFR4jSZf8CeZdWT9fG9zHeGbVVbwRk2CVDq+pmdpF9w1zkYnucZfBEy9vND0F9K2u4/bekPHjkpO+kttPaVPaNfDjthwCl5kkemUDKpxkBIwly0JopOmgKh/QxIAH3Akr6jwdP8om9kmlIMVGoTHC7ej8a40rWsPbgf11WaYU8j28GbfBM8v7CuQIw0WeUwHZfjdtqPiqBCXQKjareEFmsutso2+Dp7QrgNDpoiMxewW5bII+ymBgDjEHsIl4ujbBMDUcL6+uZ71pUQbso1STjoXNJGgiIdFHgHG363EFcG22CfdRAjc1yrGw4ap3Kxw8108/cZPG1EOmkcWE9rc9yAbQf8AGwXjPYdDDf36rleVV5M70FDmpL5mVHQMktvHu/zN946D34cSTwhmteA2oLRY1Ycbs9UPsw344ko4TaxNxjnYqOMh/CIGK93R0UI+r9Lw1VRL3K5vBwwPz97HHGTq2RKIiN+TSbHPwXdlYIqWTKym1WFYYsELI8oayzGYx4vGe17QN8itotxWu/ysTCsDc/AeXc54CdiNx5gUwS7RUbibDW8zn+P0j1gPYxYeM6yjqr7pb2ERSP2TpYVJAc/BSuNYJIl1BbC3qrCMzzpXp5+iFCnbyI76TbHYp5hfIpMAZQrtGzaSkOGrWZB6mQQSQbRkLsBS5LKOKQZK5b/5PvUfQN/+z22ssMwE2qmw2S4OwW0GW8BSwSuy+nztJM3h3fgKZE+ICjqfCOewcLzDnvXSjIwE/NwqZtQ8TFM2WZwE+uVBqdutH9YDmIn1XOIVd4MdNknum9NI4dUBC73N4DzHVbpwGxonMpCF2/oyTybA9O1Q5XlJTC6B4IBGR/t2x0ePsVchceA/Hv5QeBGATsUKH/fFhEcb62Iec54pwx2cPUZOy6HmGUrJVOP4ajIHxnkEeTic7o7jArTSANT5rBCyFlMwLTxwVqB8LO6PpPJcNKVIdpMv2NpVrOP5QIPxDawGpFO2Jzr77d0Fa3sFFd/BBS9AwFH3eUby88aC8U7+BJbAoXA8p6ARfxHtMwp7mMsD30BqySfkP24/wQzXsMX8J+Na6VtcjB5nGx6iJklVhZFq7YRM7MtyDWi8ahK96UTPfe/23gZguHIguXkNpdyP/ersdToNpv1Od2Unch2pb5f7AR3EGFArde6RHtxd7Qu3wz8CKZSr2lklPE3dQTnoZyN/D3oP4bwcefaEmcjvqHDszB8RNhPYaRLfCzXidqF+CYrHIO1h90n2EIXPuW1o6W/iAC+IM9VlSE0vKpA2F8o3kMK8DKnuaYgckg3R++oP2AuYEHgDFIrmYhG5BnKicdQgLQUgtgFI6IvAcvkqdG+tsRk5XbABpxM4Svpr6kL+CBnqn+J6D1J8Kz4FjUbEvdk7ktMMl6xqXjgd3buEjOWlfxIch6agxO5yt6ArKAJxrFxekrI0bOCpSEuLGkA5eSaNUC26F9dkJpE/paAM/COScQClx5g+axxO6tih1g9GTZLuWCF4TCUkJVSZ2BYwrzLt9GaZVy1RIJw1ukQpnq1CHey3C67tDGn1MLjoktsVK5Mh8OgT99UzCZhB7rEHPkZjU1s0Ld7tpo1P4JAOsXjmI9fUqFSxfFqm7w0o27MS6UwWsfT1WQXd0Cc/smNosKgKa0ZtAJESif7GSq36qQO35dgyEdwo7rHt9U+AduJdeFZgKX6bB7l48yb8ysK88UbhDth8HIW4SK1D3Lt9fxtPQ8tYSE8B66X+Jam4Qw2Hl8261eIlXaOkZHfs1FuqjcB7STdKBWpigTJkGe9hPp9e+dUWOiFCjZDxpTXABTkn9cDB8xmEH6ZvGzLjPbMiQL0wDpkB1zq81X5FnrGcXgG1mCZtklkDiF6MT0WYkBaNtSnCxvzn8/67Xo86/+AdQc6LfGa5udDAXtKDCOpxwxN7SzVfAKTqCM6dOlNO2rVExrhVWIdW4N7SnSJdNutw149vt6zAD/Ss2xFkCbSBNhKJDwvQER+kIqVFA76KanGjQVvIqzXlnXwtxIr0GxnK/GsBw/VWKEgD/sOhLLboZ/35k+flXwZpwWMTUY+DgTtt4FX+o4q4wanyAzlBXKeRB75+f3wGhTdm8kz5G/n2Emxn7dbXe672UNO87TDOFre12bKYmdNq4c+D5k1hCJNETMCHTgLX6ZOVD23hwJ1W+2LoSXwbajHvkecA1YnTQwpbV+3LDW+4a/RlS06RMb9J33wfzM3Fv5L0R1j/C/m1lwwN/Jn5Ob8AG4b/XdvH6vS2B5l2trXmLWema6Htp3W0F5g9ne73Iu3QbruYi3sRLgGsTp0q9dQ5VXd3m3fVwmfiFA7bMGzVnolWOxhvkLfaeGwSG8yj0nLfEoWX7dfNLMcThAJfUV/q8+3GSTB4XrC/IrQSvyJEm5pRBc/2Y/nI+3A73hjJevrjWG9yovTD0uK1IPEMYjFnHmReI+yXWINlU+G/N1wAuEfoX6+05s9DrPISZ/XPcsu2um9qomNrDKfBG2sSgvca6WNQKs7F/suYeU8632mxHz0G1zBC9S7LmgqC69NnwZ/fvnAEjPo6EMvLmFODiW1sU5O1DDcDnZA81q1UBMIZhBRP8d9BS6RnlajXAbAGO17jE911qqLa2YDWm/AGqof5kbNsKp52rlCrWNufgceZLOM5bBCydNOkfOvVh6odpwjH5EJPRwVOJA3jwW9jA3qjjYA6Nkyto36ZqVVwaV0xftQNYJk7CI9uPbxIAdLTsMdvL5oLCvbqzOihrUyE/ItxYIGaPuHiCNQZviVIUf7FkQeZGuNyxZD6El8i5YB1n7i+cuMdTDTiX2p8kAaZf1a6mZFMZ6aC1Vv8NViqRk1Qntl7Vp8gJerLzEA52gaFHlaoNTll1aYcUMBg1g/J09kf4FUNsg1BPP81L9Oc5QbjSuVv4DlJgWrOcmOsRrP5llaXYi800NtCFrxRxSAu3wP8lneO7Rdd8ZTgAiD4Hs6id4Z+9f+Ege6yQvnmEF4U/g5w2QX5K2QJ8UyOUcuES9Gv+VzdX+eg97PsBAkyTQExuF+FsnOQHRQQSEyU8/FWeFQfVWK0gy7wcKZ4EBYIy2l6GB1bTqNFoAqPEE1g/URo5fhJncnDIH//5yFLmjWW/5Js1F/CWZtOsi1Zl9DAZg6HYKU/oGzi6rt4J9hVlxNQlzA7EH4E2ZcTNODyPL/8GyA1Pq/rDfqmPbs1j959tX/yBnsgM9ZVo9mieC/a2ar/6LZ69nFUCzf4m6qHn+ALHzBsawsrZjUiDkXDKu9QNhiBsacHwDLMTN/zte/AYnQk40="

def full_poly(regime,pure,eq=0):
 # regime 0: a dangerous, b,c small; 1: a dangerous, b large not dangerous;
 # regime 2: a,b dangerous. pure=0,1: u_b=0/v_b=0; 2,3: u_c=0/v_c=0.
 # u always full sum1. eq 0=only pure, 1=both col full.
 d=7-(eq!=0);V=[{(i,):1} for i in range(d)];one={():1};A=V[:3];j=1+pure//2
 if pure%2==0:
  U=[None]*3;idx=[i for i in range(3) if i!=j];U[j]={};U[idx[0]]=V[3];U[idx[1]]=add(one,V[3],-1);W=V[4:]
  if eq:W+=[add(add(one,W[0],-1),W[1],-1)]
 else:
  U=V[3:5]+[add(add(one,V[3],-1),V[4],-1)];W=[None]*3;idx=[i for i in range(3) if i!=j];W[j]={};W[idx[0]]=V[5];W[idx[1]]=add(one,V[5],-1) if eq else V[6]
 S=[add(U[i],W[i]) for i in range(3)];R=[add(add(one,A[i],-1),S[i],-1) for i in range(3)]
 t=add(add(A[0],A[1]),A[2]);z=add(add(W[0],W[1]),W[2])
 F=A+U+W+R+[add(one,z,-1),add(one,t,-1),add({():-1},A[0],3),add(one,A[0],-2),add({():-1},S[0],2),add(one,A[2],-3)]
 if regime==0:F.append(add(one,A[1],-3))
 else:
  F.append(add({():-1},A[1],3));F.append(add({():-1},S[1],2) if regime==2 else add(one,S[1],-2))
 F=[f for f in F if f]
 G=[None]*3
 for i in range(3):
  if i==0 or (i==1 and regime):G[i]=add(add(add({():6},A[i],-18),mul(A[i],A[i]),18),S[i],-3)
  else:G[i]=add(add({},A[i],6),mul(add({():3},A[i],-18),S[i]))
 p={}
 for i,j in it.combinations(range(3),2):
  k=3-i-j;B=mul(A[i],A[j]);coef=6 if (0 in [i,j] or (regime==2 and 1 in [i,j])) else 5
  p=add(p,mul(add(mul(U[i],W[j]),mul(U[j],W[i])),G[k]));p=add(p,mul(mul(U[k],W[k]),B),coef)
 return F,p,A,U,W,d

def full_build(regime,mask):
 F,p,A,U,W,d=full_poly(regime,mask,1);n=len(F);one={():1};fs=A+U+W;S=[]
 for i in range(9):
  f=add(one,fs[i],-2);S.append(mul(f,f))
 for i,j in it.combinations(range(9),2):
  for f in [add(fs[i],fs[j],-1),add(add(one,fs[i],-1),fs[j],-1)]:S.append(mul(f,f))
 for X in [U,W]:
  for i,j in it.combinations(range(3),2):
   for f in [add(add(A[i],A[j]),add(X[i],X[j]),-1),add(add(A[i],X[j]),add(A[j],X[i]),-1),add(add(one,A[i],-2),A[j],-1),add(add(one,A[j],-2),A[i],-1)]:S.append(mul(f,f))
 for i,j in it.combinations(range(3),2):
  for f in [add(add(U[i],W[i]),add(U[j],W[j]),-1),add(add(U[i],W[j]),add(U[j],W[i]),-1)]:S.append(mul(f,f))
 return F,S,p

def endpoint_poly(regime,code,cend=None):
 # scaled coordinates 2a,2u,2v. code in base 3, 0=zero,1=row cap,2=half cap.
 two={():2};one={():1};V=[{(i,):1} for i in range(5 if cend is None else 4)]
 if cend is None:A=V[:3];U=V[3:]+[{():2,(3,):-1,(4,):-1}]
 else:A=V[:2]+[add(add(two,V[0],-1),V[1],-1) if cend else {}];U=V[2:]+[{():2,(2,):-1,(3,):-1}]
 kinds=[code//(3**i)%3 for i in range(3)]
 W=[{} if k==0 else add(add(two,A[i],-1),U[i],-1) if k==1 else add(one,U[i],-1) for i,k in enumerate(kinds)]
 S=[add(U[i],W[i]) for i in range(3)];R=[add(add(two,A[i],-1),S[i],-1) for i in range(3)]
 t=add(add(A[0],A[1]),A[2]);z=add(add(W[0],W[1]),W[2])
 F=A+U+W+R+[add(two,z,-1),add(two,t,-1),add({():-2},A[0],3),add(one,A[0],-1),add({():-1},S[0]),add(two,A[2],-3)]
 if regime==0:F.append(add(two,A[1],-3))
 else:
  F.append(add({():-2},A[1],3));F.append(add({():-1},S[1]) if regime==2 else add(one,S[1],-1))
 FF=[];seen=set()
 for f in F:
  if not f:continue
  gcd=math.gcd(*f.values());f={m:v//gcd for m,v in f.items()};k=tuple(sorted(f.items()))
  if k not in seen:seen.add(k);FF.append(f)
 F=FF
 G=[None]*3
 for i in range(3):
  if i==0 or (i==1 and regime):G[i]=add(add(add({():4},A[i],-6),mul(A[i],A[i]),3),S[i],-1)
  else:G[i]=add(add({},A[i],2),mul(add({():1},A[i],-3),S[i]))
 p={}
 for i,j in it.combinations(range(3),2):
  k=3-i-j;B=mul(A[i],A[j]);coef=6 if (0 in [i,j] or (regime==2 and 1 in [i,j])) else 5
  p=add(p,mul(add(mul(U[i],W[j]),mul(U[j],W[i])),G[k]),6);p=add(p,mul(mul(U[k],W[k]),B),coef)
 return F,p,A,U,W,S

def squares(F,A,U,W,S,mode):
 two={():2};one={():1};fs=A+U+W;L=[]
 for i in range(9):
  f=add(one,fs[i],-1);L.append(mul(f,f))
 for i,j in it.combinations(range(9),2):
  for f in [add(fs[i],fs[j],-1),add(add(two,fs[i],-1),fs[j],-1)]:L.append(mul(f,f))
 if mode:
  for i,j in it.combinations(range(len(F)),2):
   f=add(F[i],F[j],-1);L.append(mul(f,f))
 for X in [U,W]:
  for i,j in it.combinations(range(3),2):
   for f in [add(add(A[i],A[j]),add(X[i],X[j]),-1),add(add(A[i],X[j]),add(A[j],X[i]),-1),add(add(two,A[i],-2),A[j],-1),add(add(two,A[j],-2),A[i],-1)]:L.append(mul(f,f))
 for i,j in it.combinations(range(3),2):
  for f in [add(S[i],S[j],-1),add(add(U[i],W[j]),add(U[j],W[i]),-1)]:L.append(mul(f,f))
 return L

def sequences(n,d):
 def rec(seq,start):
  yield seq
  if len(seq)<d:
   for i in range(start,n):yield from rec(seq+(i,),i)
 return list(rec((),0))

def cases():
 for r,j in [(0,0),(1,0),(1,2),(2,0),(2,2)]:yield ('full',r,j)
 for r in range(3):
  for code in range(27):
   k=[code//3**i%3 for i in range(3)]
   if k[2]==2 or (r==0 and (k[1]==2 or k[1]>k[2])):continue
   if (r,code)==(2,13):continue
   if (r,code)==(2,4):yield ('cend',2,0);yield ('cend',2,1)
   else:yield ('endpoint',r,code)

def check():
 raw=zlib.decompress(base64.b64decode(SUPPORT));off=0;counts=[]
 for kind,r,j in cases():
  if kind=='full':F,S,target=full_build(r,j)
  else:
   F,target,A,U,W,T=endpoint_poly(r,4 if kind=='cend' else j,j if kind=='cend' else None);S=squares(F,A,U,W,T,0)
  count=int.from_bytes(raw[off:off+2],'little');off+=2;counts.append(count)
  if count==0:
   assert not target,(kind,r,j,target)
   print('ZERO',kind,r,j,flush=True);continue
  seq4=sequences(len(F),4);seq2=sequences(len(F),2);cols=[];prev=-1
  for _ in range(count):
   delta=0;shift=0
   while True:
    b=raw[off];off+=1;delta|=(b&127)<<shift
    if b<128:break
    shift+=7
   idx=prev+delta;prev=idx
   if idx<len(seq4):p={():1};seq=seq4[idx]
   else:
    q,rem=divmod(idx-len(seq4),len(seq2));p=S[q];seq=seq2[rem]
   for i in seq:p=mul(p,F[i])
   cols.append(p)
  x=solve(cols,target);out={}
  for q,p in zip(x,cols):
   assert q>=0,(kind,r,j,q)
   out=add(out,p,q)
  assert out==target,(kind,r,j)
  print('PASS',kind,r,j,count,flush=True)
 assert off==len(raw) and len(counts)==50 and counts.count(0)==3 and sum(counts)==4379
 print('ALL PASS:',len(counts),'cases;',sum(counts),'terms')
if __name__=='__main__':check()
