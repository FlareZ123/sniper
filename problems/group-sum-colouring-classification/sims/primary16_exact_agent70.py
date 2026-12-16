"""Fixed primary order 16 exact cap certificates. C++17, numpy, sympy.
Run python primary16_exact_agent70.py 4 2 2 from the sims directory.
The proved mode is (4,2,2); other mode choices are exploratory until their
full exact identities pass. No numerical rank extrapolation is used.
"""
from primary8_cap_interpolation_agent70 import *
from primary8_exact_agent70 import decode as olddecode, encode, solve_relation,l1
BITS=352; BASE=1<<BITS; BOUND=342

def decode(v):return olddecode(v,BITS)
class General(Model):
 def __init__(self,mods,lines):
    self.mods=tuple(mods);card=int(np.prod(mods));self.card=card
    assert card==16 and all(m>=2 and not m&(m-1)for m in mods)
    def digits(x):
        ds=[]
        for m in mods:ds.append(x%m);x//=m
        return ds
    def index(ds):
        x=0
        for m,d in reversed(list(zip(mods,ds))):x=x*m+d%m
        return x
    add=[[index([d+e for d,e in zip(digits(x),digits(y))])for y in range(card)]for x in range(card)]
    sub=[[index([d-e for d,e in zip(digits(x),digits(y))])for y in range(card)]for x in range(card)]
    self.add=lambda x,y:add[x][y];self.sub=lambda x,y:sub[x][y]
    options=[[x for x in range(card)if self.mul(m,x)==0]for m in mods]
    auto=[]
    for gen in product(*options):
        f=[]
        for x in range(card):
            v=0
            for d,g in zip(digits(x),gen):v=self.add(v,self.mul(d,g))
            f.append(v)
        if len(set(f))==card:auto.append(tuple(f))
    self.auto=auto
    tab=[[min((f[x],f[y])for f in auto)for y in range(card)]for x in range(card)]
    canon=lambda x,y:tab[x][y]
    self.T=sorted({canon(x,y)for x,y in product(range(card),repeat=2)})
    self.TYPE={v:i for i,v in enumerate(self.T)}
    self.typ=lambda x,y:self.TYPE[canon(x,y)]
    self.terms=[];full=[]
    for l in lines:
        if l.startswith('CAP'):
            assert int(l.split()[1])==len(full);full.append({})
        else:
            k,c,d,x,b,n,v=map(int,l.split());full[-1][k,c,d,x,b,n]=v
    for D in full:
        for (k,c,d,x,b,n),v in D.items():
            for f in auto:assert D.get((k,c,d,f[x],f[b],n),0)==v
        self.terms.append([(k,c,d,self.typ(x,b),n,v)for (k,c,d,x,b,n),v in D.items()if (x,b)==canon(x,b)])
    self.attach_weights=[Counter(self.typ(e,x)for x in range(card))for _,e in self.T]
    self.pair_weights=[Counter((self.typ(u,x),self.typ(u,self.sub(b,x)))for x in range(card))for u,b in self.T]
    self.exterior_weights=[Counter(self.typ(self.add(e,b),b)for b in range(card))for _,e in self.T]
    self.subtypes=[self.typ(u,self.sub(u,e))for u,e in self.T]

def setup(m):
 assert all(P%d for d in range(2,isqrt(P)+1))
 sample=m.cols(SAMPLE,P);keys=sorted(set().union(*(set(w)for r,w in sample)));A=matrix(sample,keys);tar=m.target(P)
 sigs={};rowmap={}
 for i,k in enumerate(keys):rowmap[k]=sigs.setdefault(tuple(A[i]),k)
 classes=sorted(set(rowmap.values()));A=A[[keys.index(k)for k in classes],:]
 inds,_=independent_rows(A.T,P);reps=[sample[i][0]for i in inds];A=A[:,inds]
 perm=sorted(range(len(classes)),key=lambda i:(np.count_nonzero(A[i]),i))
 pinds,_=independent_rows(A[perm],P);inds=[perm[i]for i in pinds];assert len(inds)==len(reps)
 coef=matmul(A,inverse(A[inds],P),P);deps=[i for i in range(len(classes))if i not in set(inds)]
 targets=np.array([[tar.get(k,0)]for k in classes],dtype=np.int64)
 assert np.array_equal(matmul(coef,targets[inds],P),targets)
 assert set(tar)<=set(keys) and all(tar.get(k,0)==tar.get(rowmap[k],0)for k in keys)
 print('SETUP',m.mods,len(reps),len(keys),len(classes),len(deps),flush=True)
 if m.mods==(4,2,2):assert (len(sample),len(m.T),len(m.auto),len(reps),len(keys),len(classes),len(deps),max(map(size,reps)))==(1497,20,192,740,1590,776,36,39)
 return reps,keys,rowmap,classes,inds,A,coef,deps,tar

def packed(m,reps,keys,rowmap,classes,A):
 v=m.profiles(a,None)
 norms=[sum(sum(abs(int(c))for c in R(p).values())for p in v(i).values())for i in range(4)]
 assert len(m.T)<=46 and max(norms)<2**50
 # Conv <=736 product; combined integration <=1472 conv, repeat and subtract 2945, clamp double: <2^23.
 assert 2*2945*736<2**23 and 5*50+4*23==BOUND and BITS>BOUND+1
 cs=[];keyset=set(keys)
 for start in range(0,len(reps),100):
  for r,w in m.cols(BASE,None,reps[start:start+100]):
   assert set(w)<=keyset
   assert all(w.get(k,0)==w.get(rowmap[k],0)for k in keys)
   col=[w.get(k,0)for k in classes]
   assert all(evaluate(decode(v),SAMPLE,P)==int(x)for v,x in zip(col,A[:,len(cs)]))
   cs.append(col)
  print('exact packed columns',len(cs),'/',len(reps),flush=True)
 return cs

def relations(reps,classes,inds,A,coef,deps,tar,cs):
 rels=[]
 for i in deps:
  support=[inds[j]for j in np.flatnonzero(coef[i])]
  columns,_=independent_rows(A[support].T,P);assert len(columns)==len(support)
  B=[[decode(cs[col][j])for j in support]for col in columns];Y=[decode(cs[col][i])for col in columns]
  d,N=solve_relation(B,Y)
  assert evaluate(d,SAMPLE,P) and all(evaluate(n,SAMPLE,P)==int(coef[i,inds.index(j)])*evaluate(d,SAMPLE,P)%P for j,n in zip(support,N))
  assert d*tar.get(classes[i],0)==sum((n*tar.get(classes[j],0)for j,n in zip(support,N)),zero)
  rels.append((i,support,d,N))
  print('relation',len(rels),'/',len(deps),'support',len(support),'degree',max([d.degree()]+[n.degree()for n in N if n]),flush=True)
 L=max(l1(d)+sum(map(l1,N))for i,s,d,N in rels);bits=BOUND+L.bit_length()+2
 rr=[(i,s,encode(d,bits),[encode(n,bits)for n in N])for i,s,d,N in rels]
 use=set().union(*(set(s)|{i}for i,s,d,N in rr))
 for col in cs:
  v={j:encode(decode(col[j]),bits)for j in use}
  for i,s,d,N in rr:assert d*v[i]==sum(n*v[j]for j,n in zip(s,N)),(classes[i],s)
 print('PASS all exact row relations, full support, target, nested safety and sample rank',flush=True)
 return rels

def verify(mods):
 with tempfile.TemporaryDirectory()as d:
  exe=str(Path(d)/'cap');src=Path(__file__).with_name('primary16_cap_profiles_agent70.cpp')
  subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
  m=General(mods,subprocess.check_output([exe,*map(str,mods)],text=True).splitlines())
 reps,keys,rowmap,classes,inds,A,coef,deps,tar=setup(m)
 cs=packed(m,reps,keys,rowmap,classes,A)
 return relations(reps,classes,inds,A,coef,deps,tar,cs)
if __name__=='__main__':verify(tuple(map(int,sys.argv[1:])))
