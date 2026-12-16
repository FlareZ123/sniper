"""Exact R10 common-cap parameter section: five demands plus one cap.

The original augmented matrix has rank 15 and 20 columns, but restriction
to ten equal cap parameters gives a six-dimensional true-chamber problem.
All tangent cones still have five lattice generators.
"""
import argparse, itertools as it, math, os, pickle, time
from collections import defaultdict
from fractions import Fraction
from r10_chambers89 import Model, dot, vsum, rank
from r10_caps89 import CapModel, classify
from r10_poly89 import SCALE, exps, sub, subst, deriv
from r10_capbatchnp89 import FastCert, timed_traverse, CHECKCACHE

class UniformModel(Model):
    def __init__(self):
        caps, eps, permutations, orbit_size = classify(10)[0]
        assert orbit_size == 1
        self.full = full = CapModel(caps, eps, permutations)
        self.N = 6
        self.m = full.m
        self.trees = full.trees
        self.inv = full.inv
        self.nt = full.nt
        self.perms = full.perms
        self.perm_bits = full.perm_bits
        # Valid enclosing cone: b_i+k >= 0 and k >= 0.  Every row of A
        # has exactly one -1 entry, so it contains every common-cap fiber.
        self.forms = [tuple(int(i==j) for i in range(5))+(1,) for j in range(5)] + [(0,0,0,0,0,1)]
        self.forms_id = {f:i for i,f in enumerate(self.forms)}
        self.tf=[];self.treq=[]
        for inverse in full.inv:
            ids=[]
            for f in inverse:
                g=tuple(f[:5])+(sum(f[5:]),)
                assert any(g)
                if g not in self.forms_id:
                    self.forms_id[g]=len(self.forms);self.forms.append(g)
                ids.append(self.forms_id[g])
            # Several distinct fixed-bound coordinates become the SAME k.
            ids=tuple(sorted(set(ids)))
            self.tf.append(ids);self.treq.append(sum(1<<j for j in ids))
        self.nf=len(self.forms)
        print('UNIFORM MODEL','bases',self.nt,'forms',self.nf,'symmetries',len(self.perms),flush=True)

    def initial(self):
        for t in range(2, 6*self.nf+3):
            k=t**6
            demand=tuple(k+t**i for i in range(5))+(k,)
            dd=self.dots(demand)
            if all(dd):
                result=self.mask_from_dots(dd)
                assert result
                return result
        raise AssertionError('no generic common-cap interior')

    def chamber(self, mask):
        forms=list(range(6))+sorted(set(i for t in mask for i in self.tf[t])-set(range(6)))
        rays=[tuple(int(i==j) for i in range(5))+(0,) for j in range(5)]+[(-1,-1,-1,-1,-1,1)]
        active=[((1<<6)-1)^(1<<j) for j in range(6)]
        for k,i in enumerate(forms[6:],6):
            dd=[dot(self.forms[i],r) for r in rays]
            pos=[j for j,d in enumerate(dd) if d>0]
            neg=[j for j,d in enumerate(dd) if d<0]
            zero=[j for j,d in enumerate(dd) if d==0]
            assert pos
            nr=[];na=[];bit=1<<k
            for u in pos:
                for v in neg:
                    common=active[u]&active[v]
                    if common.bit_count()<4:continue
                    if any(j not in (u,v) and a&common==common for j,a in enumerate(active)):continue
                    r=tuple(-dd[v]*x+dd[u]*y for x,y in zip(rays[u],rays[v]))
                    g=math.gcd(*r);r=tuple(x//g for x in r)
                    nr.append(r);na.append(common|bit)
            for j in pos:nr.append(rays[j]);na.append(active[j])
            for j in zero:nr.append(rays[j]);na.append(active[j]|bit)
            assert nr and len(set(nr))==len(nr)
            rays,active=nr,na
        assert all(dot(self.forms[i],r)>=0 for i in forms for r in rays)
        return forms,rays,active

class UniformCert(FastCert):
    def __init__(self, m):
        self.m=m;self.n=6;self.den=1;self.Pcache={};self.ct=[]
        self.ncell=self.nsimplex=self.npsd=self.nwall=self.nmono=0
        self.start=time.time()
        full=m.full
        EXP=[e for d in range(6) for e in exps(6,d)]
        MUL=[math.factorial(sum(e))//math.prod(math.factorial(k) for k in e) for e in EXP]
        T0=full.trees[0];W=[0]*full.m
        for e,w in zip((i for i in range(full.m) if i not in T0),(1,3,9,27,81)):W[e]=w
        for T,inverse in zip(full.trees,full.inv):
            nonbasic=[i for i in range(full.m) if i not in T]
            Lfull=vsum([tuple(W[e]*x for x in f) for e,f in zip(T,inverse)],full.N)
            distances=[W[e]-dot(Lfull,full.A[e]) for e in nonbasic]
            assert len(distances)==5 and all(distances)
            L=tuple(Lfull[:5])+(sum(Lfull[5:]),)
            bern=[Fraction(1)]+[Fraction(0)]*5
            for d in distances:
                h=[Fraction(1),Fraction(-d,2),Fraction(d*d,12),Fraction(0),Fraction(-d**4,720),Fraction(0)]
                bern=[sum(bern[i]*h[k-i] for i in range(k+1)) for k in range(6)]
            q=[Fraction(-SCALE)*bern[5-k]/(math.prod(distances)*math.factorial(k)) for k in range(6)]
            p={e:q[sum(e)]*a*math.prod(x**k for x,k in zip(L,e))
               for a,e in zip(MUL,EXP) if all(x or not k for x,k in zip(L,e)) and q[sum(e)]}
            self.ct.append(p)
            self.den=math.lcm(self.den,*(x.denominator for x in p.values()))
        self.ct=[{e:int(x*self.den) for e,x in p.items() if x} for p in self.ct]
        print('UNIFORM CONTRIBUTIONS',len(self.ct),'terms',sum(map(len,self.ct)),'den',self.den,flush=True)

    def oncell(self, mask, forms, rays, active, neighbors):
        P=self.poly(mask)
        self.check_cone(P,forms,rays,active)
        for face,fi,qmask in neighbors:
            if not qmask:continue
            Q=self.poly(qmask);w=self.m.forms[fi];rr=[rays[i] for i in face]
            self.nwall+=1
            if P==Q:continue
            D=sub(P,Q)
            assert not subst(D,rr,self.n),('wall discontinuity',mask,qmask,face)
            k=next(i for i,v in enumerate(w) if v)
            gradient=subst(deriv(D,k),rr,self.n)
            assert all(c*w[k]<=0 for c in gradient.values()),('wall derivative',mask,qmask,face)
        self.ncell+=1
        print('UNIFORM CERT',self.ncell,'simplices',self.nsimplex,'PSD',self.npsd,'walls',self.nwall,'elapsed',round(time.time()-self.start,2),flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--seconds',type=int,default=300)
    parser.add_argument('--root',default='uniform_state')
    parser.add_argument('--geometry-only',action='store_true')
    args=parser.parse_args();os.makedirs(args.root,exist_ok=True)
    cache_path=f'{args.root}/model.pickle'
    if os.path.exists(cache_path):m=pickle.load(open(cache_path,'rb'))
    else:m=UniformModel();pickle.dump(m,open(cache_path,'wb'))
    if args.geometry_only:
        m.traverse(None,checkpoint=f'{args.root}/geometry.pickle')
    else:
        s=UniformCert(m)
        psdpath=f'{args.root}/psdcache.pickle'
        if os.path.exists(psdpath):CHECKCACHE.update(pickle.load(open(psdpath,'rb')))
        cntpath=f'{args.root}/counts.pickle'
        old=pickle.load(open(cntpath,'rb')) if os.path.exists(cntpath) else (0,0,0,0)
        seen,known,queue=timed_traverse(m,s,f'{args.root}/traversal.pickle',args.seconds)
        counts=tuple(x+y for x,y in zip(old,(s.ncell,s.nsimplex,s.npsd,s.nwall)))
        assert counts[0]==seen
        pickle.dump(counts,open(cntpath,'wb'));pickle.dump(CHECKCACHE,open(psdpath,'wb'))
        print('UNIFORM END',counts,'queue',queue,'cache',len(CHECKCACHE),flush=True)
