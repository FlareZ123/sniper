#!/usr/bin/env python3
"""Exact standard-library replay of W5 state-correlation lower-bound duals.
All rows are reconstructed from mathematical tags; no LP solver is invoked.
"""
import collections,itertools,json,sys,gzip,base64,math
S=((1,0,0,0),(0,1,0,0),(0,0,0,1),(0,0,0,0),(0,0,1,0),(2,2,-2,1))
T=(0,1,3,4);O=7;U=6;Z=(0,0,0,0);Y=tuple(a-b for a,b in zip(S[2],S[5]));REL=(2,2,1,-2,-2,-1)
PERMS=tuple(p+(6,7) for p in itertools.permutations(range(6)) if tuple(REL[j] for j in p) in (REL,tuple(-v for v in REL)))
assert len(PERMS)==8 and tuple(sum(REL[j]*S[j][i] for j in range(6)) for i in range(4))==Z
add=lambda a,b:tuple(x+y for x,y in zip(a,b));sub=lambda a,b:tuple(x-y for x,y in zip(a,b));neg=lambda a:tuple(-x for x in a)
def v4(d):
 assert len(d)==4 and all(type(x)==int for x in d)
 return tuple(d)
def checkstate(s):assert type(s)==int and 0<=s<8
def checklabel(s):assert type(s)==int and 0<=s<6
def var(s,t,d):
 checkstate(s);checkstate(t);d=v4(d);opts=[]
 for p in PERMS:
  dd=tuple(sum(d[j]*(S[p[(0,1,4,2)[j]]][i]-S[p[3]][i]) for j in range(4)) for i in range(4));a,b=p[s],p[t]
  if dd>neg(dd):dd=neg(dd);a,b=b,a
  if dd==Z:a,b=min(a,b),max(a,b)
  opts.append((a,b,dd))
 return ('pair',)+min(opts)
def L(s,t,d):return [(var(s,t,d),1)]
def scale(v,m):return [(k,m*x) for k,x in v]
def beta(s,d):return [(s,1)]+scale(L(s,s,d),-1)
def ba(d):return [(var(s,O,d),1) for s in range(7)]
def gam(s,d):return L(s,O,d)+L(O,s,d)+[(s,-1)]+L(s,s,d)
def Bterms(j):
 assert j in T;y=Y if j in (3,4) else neg(Y);v=[]
 for s in T:
  if s==j:continue
  v += [(s,2)]+scale(L(s,O,sub(sub(S[j],S[s]),y)),-2)
  for t in T:
   if t!=j:v+=scale(L(s,t,add(sub(S[t],S[j]),y)),-1)
 return v

def clean(v):
 d=collections.Counter()
 for k,x in v:d[k]+=x
 return {k:x for k,x in d.items() if x}

def row(tag):
 if isinstance(tag,str):t=tag;z=[]
 else:t,*z=tag
 eq=False;b=0;v=[]
 if t=='a':v=[(i,1) for i in range(7)]+[(8,-1)];eq=True
 elif t=='empty':v=[(7,1),(8,-1)];b=-1;eq=True
 elif t=='rsym':s,=z;assert s in (1,3,4);v=[(s,1),(0,-1)];eq=True
 elif t=='rsym2':v=[(2,1),(5,-1)];eq=True
 elif t in ('row','col'):
  s,d=z;checkstate(s);d=v4(d);v=[(var(s,i,d) if t=='row' else var(i,s,d),1) for i in range(8)]+[(s,-1)];eq=True
 elif t=='zero':s,u=z;assert s!=u;v=L(s,u,Z);eq=True
 elif t=='forbidden':
  s,u,d=z;checkstate(s);checkstate(u);d=v4(d);assert d!=Z and ((s<6 and u!=O and add(S[s],d) in S) or (u<6 and s!=O and sub(S[u],d) in S));v=L(s,u,d);eq=True
 elif t=='mirror':
  s,u,d,dd=z;checklabel(s);checklabel(u);d=v4(d);dd=v4(dd);assert dd==sub(sub(S[u],S[s]),d);v=L(s,u,d)+scale(L(s,u,dd),-1);eq=True
 elif t=='gamma_nonneg':s,d=z;checklabel(s);v=scale(gam(s,v4(d)),-1)
 elif t=='gamma_le_h':s,d=z;checklabel(s);v=gam(s,v4(d))+[(s,-1)];b=-1
 elif t=='I':p,q=z;checklabel(p);checklabel(q);assert p!=q;v=ba(sub(S[p],S[q]))+[(p,-1),(q,-1)];b=-1
 elif t in ('reserve_q','reserve_p'):
  p,q,k=z;checklabel(p);checklabel(q);checklabel(k);assert p!=q;d=sub(S[p],S[q]);s=q if t=='reserve_q' else p;assert k!=s;dd=add(d,sub(S[k],S[q]) if t=='reserve_q' else sub(S[p],S[k]));v=L(s,s,dd)+scale(gam(s,d),-1)
 elif t in ('tri','triA'):
  if t=='tri':s,d,e,w=z;checklabel(s);f=lambda d:beta(s,d)
  else:d,e,w=z;f=ba
  d,e,w=map(v4,(d,e,w));assert w in (add(d,e),neg(add(d,e)));v=f(w)+scale(f(d)+f(e),-1)
 elif t=='robust':
  tt,j,k=z;tt=tuple(tt);assert len(tt)==4 and len(set(tt))==4 and j in tt[1:] and k in tt
  for s in tt:checklabel(s)
  p,q=[s for s in tt if s not in (tt[0],j)];h=sub(add(S[tt[0]],S[j]),add(S[p],S[q]));d=add(h,h);v=[(key,-w) for s in tt if s!=k for key,w in beta(s,d)];b=-1
 elif t=='exactB':j,=z;v=scale(Bterms(j),-1);b=-2
 elif t=='star_total':v=[(('star',i),1) for i in range(64)]+[(7,-1)];eq=True
 elif t=='star_1':i,=z;checklabel(i);v=[(('star',p),1) for p in range(64) if p>>i&1]+[(i,1),(8,-1)];eq=True
 elif t=='star_2':i,j=z;checklabel(i);checklabel(j);assert i!=j;v=[(('star',p),1) for p in range(64) if p>>i&1 and p>>j&1]+ba(sub(S[i],S[j]))+[(8,-1)];eq=True
 elif t=='knownA4':v=[(i,-1) for i in T];b=-10
 elif t=='knownA83':v=[(2,-3),(5,-3)];b=-10
 elif t=='enhanced':
  p,q=z;checklabel(p);checklabel(q);assert p!=q;d=sub(S[p],S[q]);v=sum((gam(s,d)+(beta(s,d) if s not in (p,q) else []) for s in range(6)),[])+scale(ba(d),-2)+[(p,1),(q,1)]
 elif t=='A49_27':v=[(i,-1) for i in T]+sum((scale(beta(s,Y),-1) for s in T),[]);b=-12
 elif t=='A49_exact':
  v=sum((Bterms(j) for j in T),[])+sum((scale(beta(s,Y),-4) for s in T),[])
  for p,q in ((0,5),(1,5),(2,3),(2,4)):v += [(p,-2),(q,-2)]+scale(ba(sub(S[p],S[q])),2)
  P=((0,3),(0,4),(1,3),(1,4),(2,5))
  for s in T:
   ds=[sub(S[p],S[q]) for p,q in P if s not in (p,q)];dd=tuple(sum(d[i] for d in ds) for i in range(4));v+=sum((scale(beta(s,d),-2) for d in ds),[])+scale(beta(s,dd),2)
  b=-8
 else:raise ValueError(('unknown row',tag))
 return clean(v),b,eq

def vertex(v):
 side,d=v;assert side in (0,1);return side,v4(d)
def localrow(cert):
 t=cert.get('type')
 if t=='triangle':
  s,t=cert['s'],cert['t'];checkstate(s);checkstate(t);d,e=v4(cert['d']),v4(cert['e']);assert d!=Z and e not in (Z,d);f=sub(e,d);sel=cert['choice'];assert len(sel)==8 and all(type(c)==bool for c in sel)
  v=L(s,t,d)
  for u,ch in enumerate(sel):v+=scale(L(s,u,e) if ch else L(t,u,f),-1)
  return clean(v),0,False
 if t=='settriangle':
  A,B=cert['A'],cert['B'];assert A and B and len(set(A))==len(A) and len(set(B))==len(B)
  for a in A+B:checkstate(a)
  d,e=v4(cert['d']),v4(cert['e']);assert d!=Z and e not in (Z,d);f=sub(e,d);sel=cert['choice'];assert len(sel)==8 and all(type(c)==bool for c in sel)
  v=sum((L(s,t,d) for s in A for t in B),[])
  for u,ch in enumerate(sel):v+=scale(sum((L(s,u,e) for s in A),[]) if ch else sum((L(t,u,f) for t in B),[]),-1)
  return clean(v),0,False
 # Arc-consistency certificates: every forbidden soft pair is paid for;
 # hard constraints are literal actual edges. All constraints are binary.
 anchors=[(vertex(v),s) for v,s in cert['anchor']];assert len(anchors) in (1,2)
 for v,s in anchors:checkstate(s)
 if len(anchors)==1:v=[(anchors[0][1],1)]
 else:
  (u,s),(w,t)=anchors;assert u[0]==w[0];d=sub(w[1],u[1]);assert d!=Z;v=L(s,t,d if u[0]==0 else neg(d))
 constraints=[];nodes={u for u,s in anchors}
 for uu,ww,s,t in cert['soft']:
  u,w=vertex(uu),vertex(ww);checkstate(s);checkstate(t);assert u[0]==w[0] and u!=w;d=sub(w[1],u[1]);v+=scale(L(s,t,d if u[0]==0 else neg(d)),-1);nodes.update((u,w));constraints.append((u,w,[255 ^ (1<<t) if i==s else 255 for i in range(8)]))
 for uu,ww,j in cert['hard']:
  u,w=vertex(uu),vertex(ww);checklabel(j);assert u[0]==0 and w[0]==1 and sub(u[1],w[1])==S[j];nodes.update((u,w));allow=[sum(1<<t for t in range(8) if ((s==t==j) or (s!=j and t!=j and (s==O or t==O)))) for s in range(8)];constraints.append((u,w,allow))
 dom={u:255 for u in nodes}
 for u,s in anchors:dom[u]&=1<<s
 while all(dom.values()):
  change=False
  for u,w,allow in constraints:
   a,b=dom[u],dom[w];aa=sum(1<<s for s in range(8) if a>>s&1 and allow[s]&b);bb=0
   for s in range(8):
    if aa>>s&1:bb|=allow[s]&b
   if (aa,bb)!=(a,b):dom[u]=aa;dom[w]=bb;change=True
   if not aa or not bb:break
  if not change:break
 assert not all(dom.values()),'local certificate did not propagate to contradiction'
 return clean(v),0,False

def verify(data,verbose=True):
 D=data['denom'];assert type(D)==int and D>0
 target_num,target_den=data['target'];assert type(target_num)==int and type(target_den)==int and target_den>0
 total=collections.Counter();rhs=0;counts=collections.Counter()
 for item in data['rows']:
  w=item['weight'];assert type(w)==int
  if 'local' in item:rr,b,eq=localrow(item['local']);typ=item['local'].get('type','arc')
  else:rr,b,eq=row(item['tag']);typ=item['tag'] if isinstance(item['tag'],str) else item['tag'][0]
  assert eq or w<=0,('wrong inequality sign',item)
  for k,v in rr.items():total[k]+=w*v
  rhs+=w*b;counts[typ]+=1
 # Every variable is nonnegative, at least 1 for label edge counts,
 # and at most a. Residual coefficient of a itself is also bounded by a.
 residual={k:-v for k,v in total.items()};residual[8]=residual.get(8,0)+D
 lower=rhs+sum(max(0,residual.get(s,0)) for s in range(6));upper=D-sum(min(0,v) for v in residual.values())
 assert upper>0
 # a >= lower/upper, hence N/delta=2a-1 >= (2 lower-upper)/upper.
 num=2*lower-upper;den=upper
 assert num*target_den>=target_num*den,(num,den,target_num,target_den)
 if verbose:print('EXACT PASS:',len(data['rows']),'rows, types',dict(counts),'N/delta >=',str(num)+'/'+str(den),'=',num/den,'target',target_num,target_den)
 return num,den

if __name__=='__main__':
 f=sys.argv[1]
 if f.endswith('.b64'):data=json.loads(gzip.decompress(base64.b64decode(open(f,'rb').read())))
 elif f.endswith('.gz'):data=json.load(gzip.open(f,'rt'))
 else:data=json.load(open(f))
 verify(data)
