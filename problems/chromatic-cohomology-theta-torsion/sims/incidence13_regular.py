"""Incidence 13 regular-action extension. Uses incidence12_regular.py.
Exact new closed-link census, noncommutative presentation reduction,
order-eight models and integral unit pivots; standard library only.
"""
import incidence12_regular as b
from collections import Counter, defaultdict
from itertools import product, permutations, combinations

def enumerate13():
    D=13; T=list(combinations(range(D),3));index={t:i for i,t in enumerate(T)}
    E=list(combinations(range(D),2));ei={e:i for i,e in enumerate(E)}
    TE=[tuple(ei[e] for e in combinations(t,2)) for t in T]; choices={}
    for n in range(3,D+1):
        choices[n,None]=[j for j,t in enumerate(T) if tuple(v for v in t if v>=n)==tuple(range(n,n+sum(v>=n for v in t)))]
        for e,(a,b) in enumerate(E):
            if b<n: choices[n,e]=[index[tuple(sorted((a,b,c)))] for c in range(min(n+1,D)) if c!=a and c!=b]
    dv=[0]*D;de=[0]*len(E);seen=set();found=[];sel=[index[(0,1,2)]]
    for v in (0,1,2):dv[v]=1
    for e in TE[sel[0]]:de[e]=1
    def rec(mask,n,k):
        if mask in seen:return
        seen.add(mask)
        bad=next((e for e,x in enumerate(de) if x==1),None)
        if bad is None:found.append(tuple(sorted(T[j] for j in sel)))
        if k==D or sum(max(0,3-dv[v]) for v in range(n))>3*(D-k):return
        for j in choices[n,bad]:
            bit=1<<j
            if mask&bit:continue
            t=T[j]
            for v in t:dv[v]+=1
            for e in TE[j]:de[e]+=1
            sel.append(j);rec(mask|bit,max(n,t[-1]+1),k+1);sel.pop()
            for v in t:dv[v]-=1
            for e in TE[j]:de[e]-=1
    rec(1<<sel[0],3,1)
    return found,len(seen)

def census13():
    raw,visited=enumerate13()
    assert visited==6654332
    assert Counter(map(len,raw))=={4:1,6:3,7:5,8:34,9:66,10:481,11:1747,12:10134,13:47595}
    buckets=defaultdict(list);types=[]
    for T in raw:
        A=b.info(T);E,col,_=A
        s=(len(T),len(col),tuple(sorted(E.values())),tuple(sorted(col.values())))
        if any(b.iso_info(A,B) for B in buckets[s]):continue
        buckets[s].append(A);types.append(T)
    assert Counter(map(len,types))=={4:1,6:1,7:1,8:6,9:3,10:21,11:25,12:137,13:257}
    branch=[T for T in types if len(T)==13 and max(b.info(T)[0].values())>2]
    assert len(branch)==257
    stats=Counter();data=[];n=0
    for T in branch:
        s,p=b.local_patterns(T);stats.update(s);data.extend(p);n+=bool(p)
    assert stats=={'nodes':785,'inverse':290,'patterns':29} and n==6
    print('new closed link types',len(branch),'coherent patterns',stats,flush=True)
    return data

def model(g,r):
 if len(g)==1:
  x=g[0]
  n=next(n for n in (2,4,8) if b.cyclic_power(x,n) in r)
  return 'C'+str(n),n,lambda a,b:(a+b)%n,{x:1}
 if len(g)==3:
  assert all(b.cyclic_power(x,2) in r for x in g)
  for x,y in combinations(g,2):assert b.canon((-y,-x,y,x)) in r
  return 'C2^3',8,lambda a,b:a^b,{x:1<<i for i,x in enumerate(g)}
 assert len(g)==2
 for x,y in permutations(g):
  if b.cyclic_power(x,4) not in r:continue
  for s,e in product((0,1),(-1,1)):
   if b.canon((-y,-y)+(x,)*(2*s)) not in r:continue
   if b.canon((-y,-x,y,e*x)) not in r:continue
   def mul(a,b,e=e,s=s):
    i,j=a%4,a//4;k,l=b%4,b//4
    return (i+e**j*k+2*s*j*l)%4+4*((j+l)%2)
   return {(0,-1):'D8',(0,1):'C4xC2',(1,-1):'Q8',(1,1):'C4xC2'}[(s,e)],8,mul,{x:1,y:4}
 raise AssertionError((g,r))

def check(D):
    stats=Counter();forms=defaultdict(list)
    for i,(T,I,R) in enumerate(D):
        assert len(T)==13 and len(I)==7
        g,r,L,h=b.simplify(I,R)
        name,n,mul,gen=model(g,r)
        m={a:b.evaluate(w,n,mul,gen) for a,w in L.items()}
        if n<8 or any(b.evaluate(w,n,mul,gen)!=0 for w in r) or set(m.values())!=set(range(1,n)) or len(m)!=n-1:
            stats['impossible']+=1;continue
        assert n==8 and len(m)==7
        tt=tuple(sorted({tuple(sorted(mul(h,v) for v in (0,)+tuple(m[a] for a in t))) for t in T for h in range(n)}))
        assert len(tt)==26 and {tuple(v for v in t if v) for t in tt if 0 in t}=={tuple(sorted(m[a] for a in t)) for t in T}
        rank,piv=b.unit_pivot(b.matrix(tt));assert rank==25
        stats[name]+=1;forms[tt].append(i)
    assert stats=={'C4xC2':11,'D8':9,'Q8':3,'C8':2,'impossible':2,'C2^3':2}
    assert len(forms)==17
    print('new patterns',stats,'distinct labeled boundaries',len(forms),flush=True)
    return forms

def info(T):
 return (Counter(e for t in T for e in combinations(t,2)),Counter(e for t in T for e in combinations(t,3)),set(T))
def iso(T,U):
 A,B,C=info(T);D,E,F=info(U);p={};
 def rec(i,left):
  if i==8:return tuple(p[j] for j in range(8))
  for v in left:
   if any(A[j,i]!=D[tuple(sorted((p[j],v)))] for j in range(i)):continue
   if any(B[j,k,i]!=E[tuple(sorted((p[j],p[k],v)))] for j,k in combinations(range(i),2)):continue
   if any(((j,k,l,i) in C)!=(tuple(sorted((p[j],p[k],p[l],v))) in F) for j,k,l in combinations(range(i),3)):continue
   p[i]=v
   r=rec(i+1,left-{v})
   if r is not None:return r
   del p[i]
  return None
 return rec(0,set(range(8)))
def classes(F):
    B=[]
    for T in F:
        for j,R in enumerate(B):
            p=iso(T,R)
            if p is not None:break
        else:
            j=len(B);B.append(T);p=tuple(range(8))
        assert sorted(p)==list(range(8))
        assert {tuple(sorted(p[v] for v in t)) for t in T}==set(B[j])
    assert len(B)==7
    return B

if __name__=='__main__':
    F=check(census13());B=classes(F)
    for i,T in enumerate(B):print('class',i,T)
    print('PASS: all new realizable regular branched incidence-13 cores have torsion-free H2.')
