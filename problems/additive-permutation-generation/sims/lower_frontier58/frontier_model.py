"""Necessary unbounded integer interval models for the three final residual cases.

The exact stage-0 assertion ordering is retained from the local frontier3.py.
The mathematical soundness of the constraints is explained in the linked
one-core, strengthened-residue, shortest-core and joint-opposite proofs.
"""
import pathlib,sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/"one_core58"))
from model import *
import itertools as it,json

def build_near(case,stage=0,ratio=True,force_t=None,den=6,num=1,choice=None):
 m=Model();A=m.assert_;df=m.df;V=m.var
 ks=case[:3];ms=case[3:6];mi=case[6];shape=tuple(k+v+1 for k,v in zip(ks,ms))
 t=V('t');c=V('c');r=df(add(mul(2,t),c),'r');s=df(add(t,mul(2,c)),'s');q=df(sub(t,c),'q');D=df(sub(mul(2,c),2),'D')
 A(ge(t,1000));A(ge(mul(6,c),add(t,12)));A(le(mul(3,c),t))
 if ratio:A(ge(mul(den,c),add(mul(num,t),2*den)));A(le(mul(den,c),add(mul(num,t),3*den-1)))
 if force_t:A(eq(t,force_t))
 d=V('d');A(ge(d,add(c,1)));A(le(mul(2,sub(d,1)),t))
 if min(ks[1:])==1:A(ge(d,add(c,1)))
 if sum(ms[1:])>0:A(ge(d,c))
 I=[];H=[];F=[];G=[];Ts=[]
 for i,k in enumerate(shape):
    li=V(f'l{i}');ui=V(f'u{i}');A(ge(li,neg(r)));A(le(ui,r));fix=[(neg(r),sub(li,1)),(add(ui,1),r)];g=[];bl=[];last=li
    for j in range(k-1):
      a=V(f'a{i}{j}');b=V(f'b{i}{j}');e=df(sub(b,a),f'e{i}{j}')
      A(le(last,a));A(ge(e,d));A(ge(e,1))
      if j<ks[i]:A(le(b,s));A(ge(e,add(D,1)))
      else:A(gt(b,s))
      g.append((a,b,e));fix.append((add(a,1),sub(b,1)));bl.append((last,a));last=b
    A(le(last,ui));bl.append((last,ui));I.append(bl);G.append(g);F.append(fix)
    hs=[]
    for j,(lo,hi) in enumerate(bl):
      h=V(f'hole{i}{j}');hs.append(h);A(ge(h,0));A(le(h,mx(0,sub(sub(hi,lo),1))))
    H.append(hs);T=df(add(*hs,*[m.length(v) for v in fix]),f'T{i}');Ts.append(T);A(le(T,t))
 x,p,e=G[0][ks[0]+mi];A(eq(e,d));A(gt(x,q));R=df(sub(r,p),'R');N=df(add(r,R,1),'N');A(ge(R,0));A(le(add(R,d),s))
 def maxholes(i,W):
    return df(add(*[m.length(m.intersect(f,W)) for f in F[i]],*[mn(h,m.length(m.intersect((add(L,1),sub(U,1)),W))) for (L,U),h in zip(I[i],H[i])]))
 def save(i,J,g):
    return df(add(*[m.length(m.intersect(m.intersect(f,shift(f,neg(g))),J)) for f in F[i]]))
 def minresidue(i,j,P,g,corecaps,cond='true',tag=''):
    R0=df(sub(r,P));J=(neg(r),R0);K=(neg(r),add(R0,g));L=df(add(r,R0,1));lhs=sub(sub(L,maxholes(i,J)),maxholes(j,K))
    cap=[]
    for k,(a,b,e) in enumerate(G[j][:ks[j]]):
      cv=V('cap'+tag+str(i)+str(k));cap.append(cv);A(ge(cv,0));A(le(cv,g));A(IMP(gt(b,add(R0,g)),eq(cv,0)))
      W=reflected((a,sub(b,1)),P)
      for f in F[i]:A(le(add(cv,mn(g,m.length(m.intersect(W,f)))),g))
    if corecaps:
      for k,(a,b,e) in enumerate(G[i][:ks[i]]):
       v=V('chg'+tag+str(i)+str(k));cap.append(v);A(ge(v,0));A(le(v,1));A(IMP(NOT(eq(e,g)),eq(v,0)))
    A(IMP(cond,le(lhs,add(*cap))))
    A(IMP(cond,le(add(L,save(i,J,g)),add(maxholes(i,J),maxholes(i,shift(J,g)),maxholes(j,J)))))
 for i,j in [(1,2),(2,1)]:
    minresidue(i,j,p,d,True,tag='min')
    for a,b,e in G[i][ks[i]:]:A(gt(a,add(R,d)))
 h=V('half');A(le(mul(2,h),d));A(le(d,add(mul(2,h),1)))
 for i,j in [(1,2),(2,1)]:
    J=(neg(r),sub(neg(h),1));W=reflected(J,p)
    A(le(add(m.length(J),save(i,J,d)),add(maxholes(i,J),maxholes(i,shift(J,d)),maxholes(j,W))))
 for i in range(3):
    others=[j for j in range(3) if j!=i]
    for k,(a,b,g) in enumerate(G[i][ks[i]:]):
      if i==0 and k==mi:continue
      cond=le(g,D);R0=df(sub(r,b));A(IMP(cond,gt(a,q)))
      for j in others:
       A(IMP(cond,le(add(R0,c,1),mul(ks[j],g))))
      if stage>=1:
       for j,l in [others,others[::-1]]:
        minresidue(j,l,b,g,False,cond=cond,tag=f'o{i}{k}')
 if max(ks)==2:
    gmin=V('emin');A(le(gmin,add(t,2)))
    A(le(mul(2,sub(gmin,1)),t))
    A(ge(gmin,add(D,1)));A(ge(gmin,d))
    glist=[(i,k,a,b,g) for i in range(3) for k,(a,b,g) in enumerate(G[i][:ks[i]])]
    for i,k,a,b,g in glist:
      A(ge(g,gmin));A(IMP(eq(g,gmin),lt(b,0)))
      if i!=0:A(gt(g,gmin))
      else:A(IMP(eq(g,gmin),le(a,sub(neg(s),1))))
    if choice is None:A(OR(*[eq(g,gmin) for i,k,a,b,g in glist]))
    else:
      i,k=choice;A(eq(G[i][k][2],gmin))
    for i,k,a,b,g in glist:
      if i!=0:continue
      if choice is not None and (i,k)!=choice:continue
      cond=eq(g,gmin);RH=df(add(r,a));J=(neg(RH),r);K=(sub(neg(RH),g),r)
      for j in range(3):
       if j==i or (i!=0 and j==0):continue
       l=3-i-j
       W=(sub(neg(RH),g),sub(r,g))
       A(IMP(cond,le(add(m.length(W),save(j,W,g)),add(maxholes(j,W),maxholes(j,shift(W,g)),maxholes(l,J)))))
       cap=[]
       for z,(u,v,gg) in enumerate(G[j]):
        cv=V(f'ncap{i}_{k}_{j}_{z}');cap.append(cv);A(ge(cv,0));A(le(cv,g));A(IMP(lt(u,K[0]),eq(cv,0)))
        W2=reflected((u,sub(v,1)),b)
        for f in F[l]:A(le(add(cv,mn(g,m.length(m.intersect(W2,f)))),g))
       for u,v,gg in G[l]:cap.append(m.length(m.intersect((sub(v,g),u),(J[0],sub(J[1],g)))))
       A(IMP(cond,le(m.length(J),add(maxholes(l,J),maxholes(j,K),*cap))))
 # The three final residual cases after joint opposite isolation.
 if ks==(1,1,1):
   for i in [1,2]:A(le(G[i][0][1],add(R,d)))
   A(le(add(R,c),d));A(IMP(le(d,D),le(add(R,c,1),d)))
   if ms[0]==2:
    A(eq(G[0][2][2],d));A(ge(G[0][1][2],add(D,1)));A(le(d,add(sub(t,mul(4,c)),5)))
 else:
   assert ks==(1,2,2) and ms==(1,0,0) and mi==0
   A(ge(d,mul(2,c)));A(le(mul(2,gmin),t))
   a,b,g=G[0][0];RH=df(add(r,a),'RH');II=(neg(RH),R)
   A(ge(RH,0));A(le(add(RH,c,1),mul(2,gmin)));A(le(add(R,c,1),mul(2,d)))
   A(ge(m.length(II),sub(s,gmin)))
   he=V('halfe');A(le(mul(2,he),gmin));A(le(gmin,add(mul(2,he),1)))
   Je=(add(sub(he,gmin),1),sub(r,gmin));Jd=(neg(r),sub(neg(h),1))
   for i,j in [(1,2),(2,1)]:
    A(ge(maxholes(i,II),sub(s,gmin)))
    A(le(add(*[sub(m.length(f),m.length(m.intersect(f,II))) for f in F[i]]),sub(gmin,mul(2,c))))
    A(le(G[i][-1][1],add(R,sub(gmin,mul(2,c)),1)))
    A(ge(G[i][0][0],sub(neg(RH),add(sub(gmin,mul(2,c)),1))))
    S=df(add(save(i,Jd,d),save(i,Je,gmin)))
    A(le(S,sub(gmin,mul(2,c))))
    A(ge(maxholes(j,II),add(sub(s,gmin),S)))
 # Boolean compatibility and all endpoint/full-block necessary sumset bounds.
 C={};eqs={}
 for i,k in enumerate(shape):
    for u,v in it.combinations(range(k),2):
      if v>u+1:eqs[i,u,v]=V(f'eq{i}_{u}_{v}','Bool')
 for pat in it.product(*[range(n) for n in shape]):C[pat]=V('ok'+'_'.join(map(str,pat)),'Bool')
 for i,k in enumerate(shape):
    others=[j for j in range(3) if j!=i]
    for jk in it.product(*[range(shape[j]) for j in others]):
      v=[0,0,0];v[others[0]],v[others[1]]=jk;vals=[]
      for z in range(k):v[i]=z;vals.append(C[tuple(v)])
      for u,v in it.combinations(range(k),2):
       if v==u+1:A(NOT(AND(vals[u],vals[v])))
       else:
        b=eqs[i,u,v];A(IMP(b,eq(vals[u],vals[v])));A(IMP(NOT(b),NOT(AND(vals[u],vals[v]))))
    for z in range(k):A(OR(*[ok for pat,ok in C.items() if pat[i]==z]))
    if stage>=2:
     for u,v,w in it.combinations(range(k),3):
      e1=eqs.get((i,u,v),'false');e2=eqs.get((i,v,w),'false');e3=eqs.get((i,u,w),'false')
      A(IMP(AND(e1,e2),e3));A(IMP(AND(e1,e3),e2));A(IMP(AND(e2,e3),e1))
 windows=[]
 for pat,ok in C.items():
    for i in range(3):
      j,k=[a for a in range(3) if a!=i];Bi=I[i][pat[i]];Bj=I[j][pat[j]];Bk=I[k][pat[k]]
      J=reflected((add(Bj[0],Bk[0]),add(Bj[1],Bk[1])),0)
      n=m.length(m.intersect(Bi,J));A(IMP(NOT(ok),le(n,add(*[H[z][pat[z]] for z in range(3)]))))
      for ai in dict.fromkeys(Bi):
        lo,hi,n=m.window(Bj,Bk,ai)
        A(IMP(NOT(ok),le(n,add(H[j][pat[j]],H[k][pat[k]]))))
        if stage>=1:
          c1=m.length(m.intersect((lo,hi),(add(Bj[0],1),sub(Bj[1],1))))
          c2=m.length(m.intersect(reflected((lo,hi),ai),(add(Bk[0],1),sub(Bk[1],1))))
          A(IMP(NOT(ok),le(n,add(mn(c1,H[j][pat[j]]),mn(c2,H[k][pat[k]])))))
        windows.append((ok,n,{(j,pat[j]):(lo,hi),(k,pat[k]):reflected((lo,hi),ai)}))
 if stage>=3:
   for w1,w2 in combinations(windows,2):
    ok1,n1,m1=w1;ok2,n2,m2=w2
    overlap=m1.keys()&m2.keys()
    if not overlap:continue
    counts=[]
    for z in sorted(m1.keys()|m2.keys()):
      h=H[z[0]][z[1]];counts.append(h)
      if z in overlap:counts.append(mn(h,m.length(m.intersect(m1[z],m2[z]))))
    A(IMP(AND(NOT(ok1),NOT(ok2)),le(add(n1,n2),add(*counts))))
 return m

CASES={
 "1111000":((1,1,1,1,0,0,0),None),
 "1112001":((1,1,1,2,0,0,1),None),
 "1221000x00":((1,2,2,1,0,0,0),(0,0)),
}
