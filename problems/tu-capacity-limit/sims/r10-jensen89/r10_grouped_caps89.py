"""Exact R10 parameter sections with specified groups of equal cap widths."""
import argparse, math, os, pickle, time
from fractions import Fraction
from r10_chambers89 import A, Model, dot, vsum, rank
from r10_caps89 import CapModel, classify
from r10_uniform89 import UniformCert
from r10_poly89 import SCALE, exps, sub, subst, deriv

def grouped_walls(s,P,rays,neighbors):
    """The same exact wall criterion, with span tests before cone tests."""
    for face,fi,qmask in neighbors:
        if not qmask:continue
        Q=s.poly(qmask);w=s.m.forms[fi];rr=[rays[i] for i in face]
        s.nwall+=1
        if P==Q:continue
        basis=[]
        for r in rr:
            if rank(basis+[r])>len(basis):basis.append(r)
            if len(basis)==s.n-1:break
        assert len(basis)==s.n-1
        D=sub(P,Q)
        # A rank-(n-1) subset spans the entire facet hyperplane. Therefore
        # zero substitution here is equivalent to zero on all facet rays.
        assert not subst(D,basis,s.n),('wall discontinuity',qmask,face)
        k=next(i for i,v in enumerate(w) if v)
        derivative=deriv(D,k)
        gradient=subst(derivative,basis,s.n)
        if not gradient:continue
        if set(gradient)=={0}:
            assert gradient[0]*w[k]<=0,('constant wall derivative',qmask,face)
            continue
        if len(rr)!=len(basis):gradient=subst(derivative,rr,s.n)
        assert all(c*w[k]<=0 for c in gradient.values()),('wall derivative',qmask,face)

class GroupedModel(Model):
    def __init__(self, groups):
        self.groups=tuple(groups)
        self.ng=max(groups)+1
        assert len(groups)==10 and set(groups)==set(range(self.ng))
        caps,eps,perms,orbit_size=classify(10)[0]
        allowed=[]
        for perm in perms:
            induced={}
            for i in range(10):
                target=perm[i]%10
                if self.groups[i] in induced and induced[self.groups[i]]!=self.groups[target]:break
                induced[self.groups[i]]=self.groups[target]
            else:
                assert set(induced.values())==set(range(self.ng))
                allowed.append(perm)
        self.full=full=CapModel(caps,eps,allowed)
        self.N=5+self.ng;self.m=full.m;self.trees=full.trees;self.inv=full.inv
        self.nt=full.nt;self.perms=full.perms;self.perm_bits=full.perm_bits
        self.forms=[]
        for i in range(5):
            self.forms.append(tuple(int(j==i) for j in range(5))+
                              tuple(int(g==self.groups[5+i]) for g in range(self.ng)))
        self.forms += [tuple([0]*5)+tuple(int(g==j) for g in range(self.ng)) for j in range(self.ng)]
        self.forms_id={f:i for i,f in enumerate(self.forms)};self.tf=[];self.treq=[]
        for inverse in self.inv:
            ids=[]
            for f in inverse:
                q=self.project(f)
                assert any(q)
                if q not in self.forms_id:self.forms_id[q]=len(self.forms);self.forms.append(q)
                ids.append(self.forms_id[q])
            ids=tuple(sorted(set(ids)));self.tf.append(ids);self.treq.append(sum(1<<i for i in ids))
        self.nf=len(self.forms)
        print('GROUPED MODEL','groups',self.groups,'dim',self.N,'bases',self.nt,'forms',self.nf,'symmetries',len(self.perms),flush=True)

    def project(self,f):
        return tuple(f[:5])+tuple(sum(f[5+i] for i in range(10) if self.groups[i]==g) for g in range(self.ng))

    def initial(self):
        for t in range(2,(6+self.ng)*self.nf+3):
            widths=[2*t**(6+g) for g in range(self.ng)]
            b=tuple(sum(A[j][i]*(widths[self.groups[j]]//2) for j in range(10))+t**i for i in range(5))
            dd=self.dots(b+tuple(widths))
            if all(dd):
                mask=self.mask_from_dots(dd);assert mask
                return mask
        raise AssertionError('no generic grouped-cap interior')

    def chamber(self,mask):
        N=self.N
        forms=list(range(N))+sorted(set(i for t in mask for i in self.tf[t])-set(range(N)))
        rays=[tuple(int(i==j) for i in range(5))+tuple([0]*self.ng) for j in range(5)]
        rays += [tuple(-int(self.groups[5+i]==g) for i in range(5))+
                 tuple(int(g==j) for j in range(self.ng)) for g in range(self.ng)]
        active=[((1<<N)-1)^(1<<j) for j in range(N)]
        for k,i in enumerate(forms[N:],N):
            dd=[dot(self.forms[i],r) for r in rays]
            pos=[j for j,d in enumerate(dd) if d>0];neg=[j for j,d in enumerate(dd) if d<0];zero=[j for j,d in enumerate(dd) if d==0]
            assert pos
            nr=[];na=[];bit=1<<k
            for u in pos:
                for v in neg:
                    common=active[u]&active[v]
                    if common.bit_count()<N-2:continue
                    if any(j not in (u,v) and a&common==common for j,a in enumerate(active)):continue
                    r=tuple(-dd[v]*x+dd[u]*y for x,y in zip(rays[u],rays[v]));g=math.gcd(*r)
                    nr.append(tuple(x//g for x in r));na.append(common|bit)
            for j in pos:nr.append(rays[j]);na.append(active[j])
            for j in zero:nr.append(rays[j]);na.append(active[j]|bit)
            assert nr and len(set(nr))==len(nr)
            rays,active=nr,na
        assert all(dot(self.forms[i],r)>=0 for i in forms for r in rays)
        return forms,rays,active

class GroupedCert(UniformCert):
    """The unchanged five-generator Brion expansion, projected to groups."""
    def __init__(self,m):
        self.m=m;self.n=m.N;self.den=1;self.Pcache={};self.ct=[]
        self.ncell=self.nsimplex=self.npsd=self.nwall=self.nmono=0
        self.start=time.time();full=m.full
        EXP=[e for d in range(6) for e in exps(self.n,d)]
        MUL=[math.factorial(sum(e))//math.prod(math.factorial(k) for k in e) for e in EXP]
        T0=full.trees[0];W=[0]*full.m
        for e,w in zip((i for i in range(full.m) if i not in T0),(1,3,9,27,81)):W[e]=w
        for T,inverse in zip(full.trees,full.inv):
            nonbasic=[i for i in range(full.m) if i not in T]
            Lfull=vsum([tuple(W[e]*x for x in f) for e,f in zip(T,inverse)],full.N)
            distances=[W[e]-dot(Lfull,full.A[e]) for e in nonbasic]
            assert len(distances)==5 and all(distances)
            L=m.project(Lfull)
            bern=[Fraction(1)]+[Fraction(0)]*5
            for d in distances:
                h=[Fraction(1),Fraction(-d,2),Fraction(d*d,12),Fraction(0),Fraction(-d**4,720),Fraction(0)]
                bern=[sum(bern[i]*h[k-i] for i in range(k+1)) for k in range(6)]
            q=[Fraction(-SCALE)*bern[5-k]/(math.prod(distances)*math.factorial(k)) for k in range(6)]
            p={e:q[sum(e)]*a*math.prod(x**k for x,k in zip(L,e))
               for a,e in zip(MUL,EXP) if all(x or not k for x,k in zip(L,e)) and q[sum(e)]}
            self.ct.append(p);self.den=math.lcm(self.den,*(x.denominator for x in p.values()))
        self.ct=[{e:int(x*self.den) for e,x in p.items() if x} for p in self.ct]
        print('GROUPED CONTRIBUTIONS',len(self.ct),'terms',sum(map(len,self.ct)),'den',self.den,flush=True)

    def oncell(self,mask,forms,rays,active,neighbors):
        P=self.poly(mask)
        self.check_cone(P,forms,rays,active)
        grouped_walls(self,P,rays,neighbors)
        self.ncell+=1
        print('GROUPED CERT',self.ncell,'simplices',self.nsimplex,'PSD',self.npsd,
              'walls',self.nwall,'elapsed',round(time.time()-self.start,2),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',default='nine_plus_one_state')
    p.add_argument('--cells',type=int,default=500);p.add_argument('--all',action='store_true')
    a=p.parse_args();os.makedirs(a.root,exist_ok=True)
    path=f'{a.root}/model.pickle'
    if os.path.exists(path):m=pickle.load(open(path,'rb'))
    else:m=GroupedModel((1,0,0,0,0,0,0,0,0,0));pickle.dump(m,open(path,'wb'))
    m.traverse(None if a.all else a.cells,checkpoint=f'{a.root}/geometry.pickle')
