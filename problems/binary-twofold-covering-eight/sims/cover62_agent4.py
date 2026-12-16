#!/usr/bin/env python3
"""Exact Walsh/radial and anchored class-distance exclusions for M=62.
Agent 4, 2026-12-12. Requires class_distance_agent49.py at Git blob
1d6f51457a7e3de362c8fb9304a2ee21c7dcf857 next to this file.
Discovery uses scipy/numpy/sympy; replay uses the standard library only.
"""
from class_distance_agent49 import *
import json, os, time
from math import lcm
def cases():
    for h,(Q,ns,s,T,feas) in enumerate(histograms(62)):
        if Q<110:continue
        for out in product(*(range(n+1) if j<4 else range(1) for j,n in enumerate(ns,1))):
            tau=sum(j*n for j,n in enumerate(out,1))
            ws=[w for w,t in feas if t==tau and t>0]
            if ws:yield h,ns,out,ws,Q,tau


def n_even(w,k):
    return sum(comb(w,j)*comb(9-w,k-j) for j in range(0,min(w,k)+1,2) if 0<=k-j<=9-w)


def spectrum_vectors(N,k):
    types=list(N); pos=[i for i in types if i[1]]
    lam=(-1)**k*(9-2*k)
    for vals in product(*(range(-N[i],N[i]+1,2) for i in pos)):
        # global sign quotient; if all zero, handle f/u zero classes uniquely
        if next((a for a in vals if a),0)<0:continue
        zhat=sum(i[1]*a for i,a in zip(pos,vals))
        if zhat%lam:continue
        fhat=zhat//lam
        if fhat%2:continue
        if k==1:
            # Refined coordinate parity incidence: see proof.
            if abs(fhat)>4:continue
            if any(62+3*sign*fhat > sum((3 if i[1]==1 else 2 if i[1]==2 else 7 if i[1]==3 else 4)*(N[i]-sign*a) for i,a in zip(pos,vals)) for sign in (-1,1)):continue
        # All character-wise selected vertices need an odd witness.
        same= (9+lam)//2; cross=9-same
        if any(62+sign*fhat > sum(min(2+i[1],same)*(N[i]+sign*a)+min(2+i[1],cross)*(N[i]-sign*a) for i,a in zip(pos,vals) if i[1]%2) for sign in (-1,1)):continue
        fs=fhat-sum(a for i,a in zip(pos,vals) if i[0])
        us=-fhat-sum(a for i,a in zip(pos,vals) if not i[0])
        if abs(fs)>N.get((1,0),0) or (fs-N.get((1,0),0))%2:continue
        if abs(us)>N.get((0,0),0) or (us-N.get((0,0),0))%2:continue
        v=dict(zip(pos,vals));v[(1,0)]=fs;v[(0,0)]=us
        yield tuple(v[i] for i in types),fhat


def add_spectra(lp,N,ws,ks=(1,2)):
    types=list(N); pairs=list(combinations_with_replacement(range(len(types)),2))
    lp.row([(('xor',w),1) for w in ws],1,label='xor_mass')
    def A(d,i,j):return ('A',d,*sorted((i,j)))
    for k in ks:
        vs=[]; parity=[]; moments=[[] for _ in pairs]
        for a,fhat in spectrum_vectors(N,k):
            key=('spec',k,a);vs.append((key,1))
            if fhat%4==2:parity.append((key,1))
            for row,(i,j) in zip(moments,pairs):
                c=a[i]*a[j]
                if c:row.append((key,-c))
        lp.row(vs,comb(9,k),label=('spec_mass',k))
        lp.row(parity+[(('xor',w),-n_even(w,k)) for w in ws],0,label=('spec_parity',k))
        for row,(i,j) in zip(moments,pairs):
            lp.row([(A(d,types[i],types[j]),dualK(k,d)) for d in range(5)]+row,0,label=('spec_moment',k,types[i],types[j]))
    return lp


def build_case(ns,out,ws,Q,tau,ks,profiles):
    lp,N=build_lp(62,ns,tuple(a-b for a,b in zip(ns,out)),ws,profiles=profiles,square_consistency=profiles)
    add_spectra(lp,N,ws,ks)
    # explicit two moment identities, to avoid relying on derivation from other rows
    E=46; M=62
    types=list(N)
    def f_energy(k):
        return [(('A',d,*sorted((i,j))),dualK(k,d)*(1 if i==j else 2)) for d in range(5) for i,j in combinations_with_replacement(types,2) if i[0] and j[0]]
    lp.row(f_energy(1)+f_energy(2),8*Q-3*M*M+440*M-16384-16*tau,label='energy_sum')
    s=ns[0]+ns[2];T=3*ns[0]+5*ns[2]
    lp.row([(a,3*b) for a,b in f_energy(1)],6*Q-464-2*T+2*s-12*tau,True,label='energy_bound')
    return lp,N


V=[comb(9,d) for d in range(5)]
# r[d][j] counts neighbors in layer j of a vertex in layer d.
R=[[0]*5 for _ in range(5)]
for d in range(5):
    if d:R[d][d-1]=d
    R[d][min(d+1,4)]=9-d
B=[[sum(R[d][j] for j in range(5) if mask>>j&1) for d in range(5)] for mask in range(32)]

@lru_cache(None)
def bounded_compositions(total,caps):
    if len(caps)==1:return ((total,),) if 0<=total<=caps[0] else ()
    return tuple((i,)+t for i in range(max(0,total-sum(caps[1:])),min(total,caps[0])+1) for t in bounded_compositions(total-i,caps[1:]))

@lru_cache(None)
def radial_profiles(ns,f,z):
    # root's class z, f; ns global histogram n1..n4.
    # m_d selected in folded layers 0..4, and e_d excess mass.
    # m1=2+z (root coverage); m0=f. enumerate m2,m3, m4 from total.
    M=62
    n=(256-sum(ns),)+ns
    remaining=list(n);remaining[z]-=1
    assert remaining[z]>=0
    rows=[]
    for a in range(min(V[2],M-f-(2+z))+1):
      for b in range(min(V[3],M-f-(2+z)-a)+1):
        c=M-f-(2+z)-a-b
        if not 0<=c<=V[4]:continue
        m=(f,2+z,a,b,c)
        e=tuple(sum(R[j][d]*m[j] for j in range(5))-2*V[d] for d in range(5))
        if e[0]!=z or min(e)<0:continue
        # old localized parity, cheap prune
        if any(sum(m[j] for j in range(5) if mask>>j&1)>sum(min(3,B[mask][d])*e[d] for d in range(5)) for mask in range(1,32)):continue
        # exact layer distribution of high residues, then derive n1 and n0.
        for p4 in bounded_compositions(remaining[4],tuple(e[d]//4 for d in range(1,5))):
          e3=tuple(e[d+1]-4*p4[d] for d in range(4))
          for p3 in bounded_compositions(remaining[3],tuple(v//3 for v in e3)):
            e2=tuple(v-3*t for v,t in zip(e3,p3))
            for p2 in bounded_compositions(remaining[2],tuple(v//2 for v in e2)):
                p1=tuple(v-2*t for v,t in zip(e2,p2))
                if sum(p1)!=remaining[1]:continue
                p0=tuple(V[d+1]-p1[d]-p2[d]-p3[d]-p4[d] for d in range(4))
                if min(p0)<0:continue
                zz=tuple((int(z==j),)+p for j,p in enumerate((p0,p1,p2,p3,p4)))
                h=tuple(zz[1][d]+zz[3][d] for d in range(5))
                if any((sum(R[j][d]*h[j] for j in range(5))-m[d])%2 for d in range(5)):continue
                if any(sum(m[j] for j in range(5) if mask>>j&1)>sum(min(3,B[mask][d])*zz[1][d]+min(5,B[mask][d])*zz[3][d] for d in range(5)) for mask in range(1,32)):continue
                rows.append((m,zz))
    return tuple(rows)


def add_radial(lp,N,ns,root_min=3):
    types=list(N)
    def A(d,i,j):return ('A',d,*sorted((i,j)))
    for i in types:
        f,z=i
        if z<root_min:continue
        rows=radial_profiles(ns,f,z)
        lp.row([(('rad',i,r),1) for r in range(len(rows))],N[i],label=('radmass',i))
        for d in range(1,5):
            lp.row([(('rad',i,r),m[d]) for r,(m,zz) in enumerate(rows)]+[(A(d,i,j),-1) for j in types if j[0]],0,label=('radselected',i,d))
            for j in range(5):
                lp.row([(('rad',i,r),zz[j][d]) for r,(m,zz) in enumerate(rows)]+[(A(d,i,k),-1) for k in types if k[1]==j],0,label=('radexcess',i,d,j))
    return lp


def add_local_squares(lp,N):
    types=list(N);F=[i for i in types if i[0]];U=[i for i in types if not i[0]]
    HF=[i for i in F if i[1]%2];LF=[i for i in F if i[1]%2==0]
    def A(d,i,j):return ('A',d,*sorted((i,j)))
    rows=defaultdict(list)
    for key in lp.names:
        if key[0]!='p':continue
        _,i,fc,uc=key
        if not i[0]:continue
        n=dict(zip(F+U,fc+uc));a=sum(n[j] for j in HF);b=sum(n[j] for j in LF)
        H=sum(n[j]*max(0,b-1-j[1]) for j in HF)
        L=sum(n[j]*max(0,a-1-j[1]) for j in LF)
        rows[i].append((key,max(H,L)))
    for i in F:
        terms=rows[i]+[(A(2,i,j),-1) for j in U if j[1]]+[(A(3,i,j),-2) for j in U if j[1]%2]
        lp.row(terms,0,True,label=('local_mixed_witness',i))
    return lp
MASK=511
VTX=tuple(x for x in range(512) if x.bit_count()<=4)

def canon(x):return x if x.bit_count()<=4 else x^MASK

def fd(x,y):return canon(x^y).bit_count()

@lru_cache(None)
def geom(delta,chosen=()):
    root=(1<<delta)-1
    blocks=defaultdict(int)
    for i in range(9):
        pat=tuple((a>>i)&1 for a in (root,)+tuple(chosen))
        blocks[pat]|=1<<i
    masks=tuple(v for k,v in sorted(blocks.items()))
    def orb(x):return tuple((x&a).bit_count() for a in masks)
    groups=defaultdict(list)
    for x in VTX:groups[orb(x)].append(x)
    groups=dict(sorted(groups.items()))
    O=list(groups);dist={};shell={};forced={}
    for o,xs in groups.items():
        x=xs[0];dist[o]=(fd(x,0),fd(x,root))
        # A chosen subset specifies precisely which of the nine neighbors of
        # the corresponding fixed root are selected.
        bits=[]
        for h,a in zip((0,root),chosen):
            if fd(x,h)==1:bits.append(int(bool(canon(x^h)&a)))
        if bits:
            if len(set(bits))>1:forced[o]=-1
            else:forced[o]=bits[0]
        for d in range(1,5):
            c=Counter(orb(y) for y in VTX if fd(x,y)==d)
            for p,k in c.items():shell[d,o,p]=k
            assert sum(c.values())==comb(9,d)
            assert all(Counter(orb(y) for y in VTX if fd(z,y)==d)==c for z in xs)
    return O,{o:len(xs) for o,xs in groups.items()},dist,shell,forced,{o:xs[0] for o,xs in groups.items()}


def add_two_root(lp,N,delta,flow_dist=(1,),chosen=(),labels=False):
    types=list(N); F=[i for i in types if i[0]];U=[i for i in types if not i[0]]
    H=(0,1);assert N[H]==2 and all(not i[1] or i==H for i in U)
    HF=[i for i in F if i[1]%2];LF=[i for i in F if i[1]%2==0]
    O,S,dist,shell,forced,reps=geom(delta,chosen)
    def A(d,i,j):return ('A',d,*sorted((i,j)))
    def C(o,i):return ('orbcount',o,i)
    def E(d,o,i,p,j):return ('orbflow',d,*sorted(((o,i),(p,j))))
    allowed={o:([H] if 0 in dist[o] else [i for i in types if i!=H]) for o in O}
    for o in O:
        if o in forced:allowed[o]=[i for i in allowed[o] if i[0]==forced[o]]
    for o in O:lp.row([(C(o,i),1) for i in allowed[o]],S[o],label=('orbit_mass',o))
    for i in types:lp.row([(C(o,i),1) for o in O if i in allowed[o]],N[i],label=('orbit_type',i))
    P=defaultdict(list)
    for key in list(lp.names):
        if key[0]!='p':continue
        _,i,fc,uc=key;n=dict(zip(F+U,fc+uc))
        a=sum(n[j] for j in HF);b=sum(n[j] for j in LF)
        deficit=max(sum(n[j]*max(0,b-1-j[1]) for j in HF),sum(n[j]*max(0,a-1-j[1]) for j in LF)) if i[0] else 0
        terms=[]
        for o in O:
            if i not in allowed[o] or n[H]!=dist[o].count(1):continue
            if deficit>dist[o].count(2)+2*dist[o].count(3):continue
            if labels and i[0]:
                availH=tuple(sorted((1+j[1] for j in HF for _ in range(n[j])),reverse=True))
                availL=tuple(sorted((1+j[1] for j in LF for _ in range(n[j])),reverse=True))
                x=reps[o];diffs=tuple(sorted((canon(x),canon(x^((1<<delta)-1)))))
                if not any(all(u<=v for u,v in zip(reqH,availH)) and all(u<=v for u,v in zip(reqL,availL)) for reqH,reqL in label_requirements(diffs,a,b)):continue
            q=('orbprof',o,key);P[o,i].append((q,n));terms.append((q,1))
        lp.row(terms+[(key,-1)],0,label=('orbit_profile_split',key))
    for o in O:
      for i in allowed[o]:
        pp=P[o,i];lp.row([(q,1) for q,n in pp]+[(C(o,i),-1)],0,label=('orbit_profile_count',o,i))
        for j in types:
            lp.row([(q,n[j]) for q,n in pp]+[(E(1,o,i,p,j),-1) for p in O if shell.get((1,o,p),0) and j in allowed[p]],0,label=('orbit_profile_neighbors',o,i,j))
    for d in flow_dist:
      for o in O:
       for i in allowed[o]:
        for p in O:
          c=shell.get((d,o,p),0)
          if c:lp.row([(E(d,o,i,p,j),1) for j in allowed[p]]+[(C(o,i),-c)],0,label=('orbit_flow_degree',d,o,i,p))
      for i,j in combinations_with_replacement(types,2):
        lp.row([(E(d,o,i,p,j),1) for o in O if i in allowed[o] for p in O if j in allowed[p] and shell.get((d,o,p),0)]+[(A(d,i,j),-1)],0,label=('orbit_flow_global',d,i,j))
    # Every distance row to the two marked vertices is now exact, even when
    # no full flow refinement for this distance is requested.
    for d in range(1,5):
      for i in types:
        lp.row([(C(o,i),dist[o].count(d)) for o in O if i in allowed[o]]+[(A(d,H,i),-1)],0,label=('orbit_two_root_distance',d,i))
    # Orbit-wise Gf, and exact odd-witness capacity inequalities for subsets of
    # a single orbit. Use row profile data to enforce the exact same constraints
    # as global class-distance, but with fixed local adjacency to both roots.
    for o in O:
        lp.row([(C(o,i),i[1]) for i in allowed[o]]+[(C(p,j),-shell.get((1,p,o),0)) for p in O for j in allowed[p] if j[0]],-2*S[o],label=('orbit_Gf',o))
    return lp


@lru_cache(None)
def label_requirements(diffs,a,b):
    # The only potentially absent selected mixed-pair edges are the one
    # pair of a distance-two outside defect, or one of the three pairs of
    # the generator triple of a distance-three outside odd defect.
    forbidden=0; exc=[0]*9
    for d in diffs:
        k=d.bit_count()
        if k==1:forbidden|=d
        if k in (2,3):
            for i in range(9):
                if d>>i&1:exc[i]|=d^(1<<i)
    labels=[i for i in range(9) if not forbidden>>i&1]
    result=set()
    for hs in combinations(labels,a):
      H=sum(1<<j for j in hs); rest=[j for j in labels if not H>>j&1]
      for ls in combinations(rest,b):
        L=sum(1<<j for j in ls)
        rh=tuple(sorted((b-(exc[j]&L).bit_count() for j in hs),reverse=True))
        rl=tuple(sorted((a-(exc[j]&H).bit_count() for j in ls),reverse=True))
        result.add((rh,rl))
    # Keep only componentwise minimal requirements (optional, exact).
    return tuple(sorted(x for x in result if not any(y!=x and all(u<=v for u,v in zip(y[0]+y[1],x[0]+x[1])) for y in result)))
def solve(lp,method='highs-ds',presolve=True,seconds=15):
 import numpy as np, scipy.optimize as so
 A,b=lp.matrix(lp.eq);C,d=lp.matrix(lp.ub)
 return so.linprog(np.zeros(len(lp.names)),A_ub=C,b_ub=d,A_eq=A,b_eq=b,bounds=(0,None),method=method,options={'time_limit':seconds,'presolve':presolve})

# Sparse dual: remove nearly redundant row types by finding a short certificate
# via HiGHS dual and exact rational reconstruction. Each returned certificate
# is verified on ALL variables in the original full exact LP.
def discover(lp,seed=0):
 import numpy as np, scipy.optimize as so, scipy.sparse as sp, scipy.linalg as la, sympy as sy
 from fractions import Fraction
 A,b=lp.matrix(lp.eq);C,d=lp.matrix(lp.ub);n=len(b)
 M=sp.hstack([A.T,-A.T,C.T],format='csr');cost=np.concatenate([b,-b,d]);
 weights=np.ones(len(cost)) if seed==0 else np.random.default_rng(seed).integers(1,5,len(cost)).astype(float)
 rr=so.linprog(weights,A_ub=-M,b_ub=np.zeros(M.shape[0]),A_eq=cost.reshape(1,-1),b_eq=[-1],bounds=(0,None),method='highs-ds',options={'time_limit':15})
 if rr.status:return None
 for tol in (1e-8,1e-10,1e-12):
    ix=np.flatnonzero(rr.x>tol)
    def checked(v):
        L=lcm(*(int(x.denominator) for x in v));z=[0]*len(cost)
        for i,a in zip(ix,v):z[i]=int(a*L)
        a=[z[i]-z[i+n] for i in range(n)]+z[2*n:];g=reduce(gcd,a);a=[x//g for x in a] if g else a
        cert=[[i,x] for i,x in enumerate(a) if x]
        try:verify_certificate(lp,cert);return cert
        except AssertionError:return None
    for den in (100,10000,1000000,100000000):
        r=checked([Fraction(float(rr.x[i])).limit_denominator(den) for i in ix])
        if r:return r
    for tt in (1e-7,1e-6,1e-5,1e-8):
        tight=np.flatnonzero(np.abs(rr.ineqlin.residual)<tt)
        a=np.vstack([cost[ix],M[tight,:][:,ix].toarray()]);bb=np.zeros(a.shape[0],dtype=int);bb[0]=-1
        _,R,piv=la.qr(a.T,pivoting=True,mode='economic'); rank=int(np.sum(np.abs(np.diag(R))>1e-7))
        if rank<len(ix):continue
        sel=piv[:rank]
        try:
            # DomainMatrix exact fraction-free solve (much faster than matrix inverse)
            mat=sy.polys.matrices.DomainMatrix.from_Matrix(sy.Matrix(a[sel,:].astype(np.int64)))
            rhs=sy.polys.matrices.DomainMatrix.from_Matrix(sy.Matrix(bb[sel]))
            num,den=mat.solve_den(rhs,method='rref');sol=[Fraction(int(x),int(den)) for x in num.to_Matrix()]
        except Exception:continue
        if any(x<0 for x in sol):continue
        r=checked(sol)
        if r:return r
 return None



SURVIVORS = [6, 10, 18, 22, 30, 34, 82, 101, 106, 117, 122, 135, 144, 147, 150, 156, 159, 162, 185, 188, 192, 197, 199, 207]
STRONG = [46, 72, 74, 103, 119, 146, 167, 168, 190]
PAIRS = [(6, 1), (6, 2), (18, 1), (18, 2), (30, 1), (30, 2), (30, 4), (101, 1), (117, 1), (117, 2), (144, 1), (156, 1), (156, 2), (156, 4), (185, 1), (185, 2)]


def make(t,variant,delta=None):
 h,ns,out,ws,Q,tau=list(cases())[t]
 if variant==0:return build_case(ns,out,ws,Q,tau,(),True)
 if variant in (2,3):
  lp,N=build_case(ns,out,ws,Q,tau,(1,2),True)
  add_radial(lp,N,ns,4)
  if variant==3:
   add_local_squares(lp,N)
   add_two_root(lp,N,delta,(1,2),labels=True)
  return lp,N
 raise ValueError(variant)


def obligations():
 assert len(list(cases()))==228
 for t in range(228):
  if t not in SURVIVORS:yield 'global',str(t),t,2 if t in STRONG else 0,None
 for t,d in PAIRS:yield 'pairs',f'{t}:{d}',t,3,d


def main():
 import argparse
 p=argparse.ArgumentParser();g=p.add_mutually_exclusive_group(required=True);g.add_argument('--write');g.add_argument('--verify');p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=1000000);args=p.parse_args()
 path=args.write or args.verify
 data=json.load(open(path)) if os.path.exists(path) else {'global':{},'pairs':{}}
 if args.verify:
  assert set(data)=={'global','pairs'}
  assert all(set(data[k])=={key for kind,key,*_ in obligations() if kind==k} for k in data)
 for kind,key,t,v,d in obligations():
  if not args.start<=t<args.end:continue
  begin=time.monotonic();lp,N=make(t,v,d)
  if key in data[kind]:
   cert=data[kind][key]['cert'] if kind=='global' else data[kind][key]
   if kind=='global':assert data[kind][key]['variant']==v
  else:
   if args.verify:raise AssertionError(key)
   for seed in range(8):
    cert=discover(lp,seed)
    if cert:break
   if not cert:raise RuntimeError('No exact certificate reconstructed for '+key)
   data[kind][key]={'variant':v,'cert':cert} if kind=='global' else cert
   with open(path+'.tmp','w') as stream:json.dump(data,stream,separators=(',',':'),sort_keys=True)
   os.replace(path+'.tmp',path)
  print('PASS',kind,key,verify_certificate(lp,cert),round(time.monotonic()-begin,3),flush=True)
 if args.start==0 and args.end>=228:
  assert all(set(data[k])=={key for kind,key,*_ in obligations() if kind==k} for k in data)
  print('PASS',len(data['global']),'global allocations and',len(data['pairs']),'two-root branches; survivors',SURVIVORS)

if __name__=='__main__':main()
