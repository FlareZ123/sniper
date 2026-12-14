#!/usr/bin/env python3
"""Exact continuous all-order physical equality-quotient certificate.

Standard-library-only replay, independently validates all 24 continuous chambers.
Core row/face decoding preserves the pinned source conventions of the earlier
order-30 checker; the new chamber and physicality proof is below.
"""
import argparse, hashlib, itertools, json, math, re
from fractions import Fraction
from pathlib import Path

ABC='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
MS=range(1,16)
U=32767
V=[(0,a) for a in MS]+[(1,a) for a in MS]+[(2,a,b) for a,b in itertools.combinations(MS,2)]
LEAVES=(41,44,46,48)
HIGH=(7,11,13,14,15)
FREE=((2,9,15),(2,10,15),(2,12,15))
SOURCE_SHA='b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14'
def req(q,msg):
    if not q:raise ValueError(msg)
def mask(f):return sum(1<<(a-1) for a in MS if f(a))
def bit(s,a):return (s>>(a-1))&1
S=[mask(lambda a:a&(1<<i)) for i in range(4)]
KNOWN=S+[U-(S[i]|S[j]) for i,j in itertools.combinations(range(4),2)]+[S[i]|(S[j]&S[k]) for i in range(4) for j,k in itertools.combinations([a for a in range(4) if a!=i],2)]+[mask(lambda a:a.bit_count()>=3)]
def n(v):return int(v[0]==0)
def m(v):return int(v[0]==1)
def nc(s,v):return bit(s,v[1]) if v[0]==0 else 0
def mc(s,v):return bit(s,v[1]) if v[0]==1 else 0
def cc(s,v):return bit(s,v[1])^bit(s,v[2]) if v[0]==2 else 0
def row(t,s):
    if t==0:return [2*(cc(s,v)-nc(s,v)) for v in V]
    if t==1:return [2*(cc(s,v)-mc(s,v)) for v in V]
    req(t==2,'row type')
    return [n(v)-2*nc(s,v) for v in V]
def tight(i):return [cc(S[i],v)-mc(S[i],v) for v in V]
def unit(k):return [int(j==k) for j in range(len(V))]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def add_rows(rows,terms):
    out=[0]*len(V)
    for j,w in terms:
        req(0<=j<len(rows) and isinstance(w,int),'term index/type')
        for k,x in enumerate(rows[j]):out[k]+=w*x
    return out
def parsed(source,duals):
    req(hashlib.sha256(source).hexdigest()==SOURCE_SHA,'wrong pinned original source')
    s=source.decode()
    cuts=json.loads(re.search(r'def cutDict : Array Nat := #(\[[^\n]+\])',s)[1])
    tree=json.loads(re.search(r'def preorder : List Int := (\[[^\n]+\])',s)[1])
    packed=re.findall(r'"([A-Za-z0-9+/]+)"',s.split('def packedRows : List String := [')[1].split('\n]')[0])
    it=iter(tree);paths={}
    def rec(path):
        q=next(it)
        if q<0:paths[-q-1]=path;return
        rec(path+[q]);rec(path+[U-q])
    rec([])
    req(next(it,None) is None,'unconsumed tree')
    data={a[0]:a for a in json.loads(duals)}
    return cuts,packed,paths,data
def face(leaf,p):
    cuts,packed,paths,data=p
    z=packed[leaf];a=[64*ABC.index(x)+ABC.index(y) for x,y in zip(z[::2],z[1::2])]
    den,B,*rest=a;z=rest[:4]
    req(den>0 and 5*B==4*den,'not an equality leaf')
    terms=[(t%3,cuts[t//3],w) for t,w in zip(rest[4::2],rest[5::2])]
    def adm(s):return 0<s<U and any(s&k==s for k in KNOWN+paths[leaf])
    req(all(w>0 and adm(s) for t,s,w in terms),'invalid inherited cut')
    tr=[tight(j) for j in range(4)]
    rr=[row(t,s) for t,s,w in terms]
    slack=[2*den*m(v)-B*n(v)-sum(w*r[k] for r,(t,s,w) in zip(rr,terms))+2*sum(w*r[k] for r,w in zip(tr,z)) for k,v in enumerate(V)]
    req(min(slack)>=0,'inherited certificate negative')
    E=tr+rr+[[5*m(v)-2*n(v) for v in V]]
    rawE=E[:]
    E += [unit(k) for k,x in enumerate(slack) if x>0]
    entry=data[leaf]
    req(entry[1]=='divisible' and len(entry)==4,'wrong inherited equality data')
    for j,(d,A,Q) in enumerate(entry[2:]):
        req(d>0 and all(w>0 and adm(s) for t,s,w in A),'bad inherited dual')
        target=[(1 if j==0 else -1)*(15*int(v==(0,1))-2*n(v)) for v in V]
        ar=[row(t,s) for t,s,w in A]
        extra=[d*target[k]-sum(w*r[k] for r,(t,s,w) in zip(ar,A))-sum(w*rawE[l][k] for l,w in Q) for k in range(len(V))]
        req(all(slack[k]>0 or x>=0 for k,x in enumerate(extra)),'inherited equality dual negative')
        E+=ar
        E += [unit(k) for k,x in enumerate(extra) if slack[k]==0 and x>0]
    return E
def targets():
    out=[]
    for a in MS:
        if a.bit_count()<=2:
            q=2 if a.bit_count()==1 else 1
            out.append((str(a),[15*int(v==(0,a))-q*n(v) for v in V]))
    out.append(('high',[15*int(v[0]==0 and v[1] in HIGH)-n(v) for v in V]))
    return out
def physical(leaf,high,p):
    sizes={a:(4 if a.bit_count()==1 else 2 if a.bit_count()==2 else 0) for a in MS}
    for a in high:sizes[a]+=1
    cells=[a for a in MS if sizes[a]]
    R=[]
    for bm in range(1,1<<len(cells)):
        chosen=[cells[j] for j in range(len(cells)) if bm>>j&1]
        if sum(sizes[a] for a in chosen)>15:continue
        s=sum(1<<(a-1) for a in chosen)
        R.extend([row(0,s),row(1,s)])
    E=face(leaf,p);b=[0]*len(E)
    for a in MS:E.append(unit(V.index((0,a))));b.append(sizes[a])
    for k,v in enumerate(V):
        if v[0]==1 and not sizes[v[1]] or v[0]==2 and (not sizes[v[1]] or not sizes[v[2]]):
            E.append(unit(k));b.append(0)
    return R,E,b,sizes
def rational_pack(A,E):
    aa=[Fraction(float(x)).limit_denominator(10000000) for x in A]
    ee=[Fraction(float(x)).limit_denominator(10000000) for x in E]
    d=math.lcm(*(x.denominator for x in aa+ee))
    return {'denominator':d,'inequalities':[[i,int(x*d)] for i,x in enumerate(aa) if x],'equalities':[[i,int(x*d)] for i,x in enumerate(ee) if x]}
def check_dual(cert,R,E,b,target=None,value=None):
    d=cert['denominator'];req(isinstance(d,int) and d>0,'dual denominator')
    req(all(w>0 for i,w in cert['inequalities']),'nonpositive inequality coefficient')
    a=add_rows(R,cert['inequalities']);e=add_rows(E,cert['equalities'])
    rhs=dot([w for i,w in cert['equalities']],[b[i] for i,w in cert['equalities']])
    if target is None:
        req(rhs>0 and all(x+y<=0 for x,y in zip(a,e)),'invalid infeasibility dual')
    else:
        req(rhs==d*value and all(d*t-x-y>=0 for t,x,y in zip(target,a,e)),'invalid bound dual')
    return rhs
def modrank(rows,prime=1000003):
    A=[[x%prime for x in row] for row in rows];rank=0
    for col in range(len(V)):
        k=next((k for k in range(rank,len(A)) if A[k][col]),None)
        if k is None:continue
        A[rank],A[k]=A[k],A[rank]
        inv=pow(A[rank][col],-1,prime)
        A[rank]=[(x*inv)%prime for x in A[rank]]
        for k in range(rank+1,len(A)):
            q=A[k][col]
            if q:A[k]=[(x-q*y)%prime for x,y in zip(A[k],A[rank])]
        rank+=1
        if rank==len(V):break
    return rank

# New all-order certificate begins here.  No numerical package is imported.
def general_equalities(leaf,p,empty_h=False):
    E=face(leaf,p);b=[0]*len(E)
    for a in MS:
        if a.bit_count()<=2:
            E.append(unit(V.index((0,a))));b.append(4 if a.bit_count()==1 else 2)
    E.append([int(v[0]==0 and v[1] in HIGH) for v in V]);b.append(2)
    if empty_h:
        # u_15=0 has already been proved by a separate exact bound.  An empty
        # actual cell has zero mass and zero incident intercell weight.
        for k,v in enumerate(V):
            if v[0] in (0,1) and v[1]==15 or v[0]==2 and 15 in v[1:]:
                E.append(unit(k));b.append(0)
    return E,b

def general_admissible(s,leaf,chamber,p):
    if not isinstance(s,int) or not 0<s<U:return False
    if any(s&k==s for k in KNOWN+p[2][leaf]):return True
    base=sum((4 if a.bit_count()==1 else 2 if a.bit_count()==2 else 0)
             for a in MS if bit(s,a))
    high=[a for a in HIGH if bit(s,a)]
    # The normalized high cardinalities have total two.  Every low-cell
    # cardinality is even, so base<=12 leaves enough room for every high cell.
    if base<=12:return True
    if base!=14:return False
    if not high:return True
    # Balanced: every high cell is at most one.  Heavy: its complement's
    # total high cardinality is at most one.  In each case size <=15 follows.
    return len(high)<=1 if chamber=='balanced' else chamber not in high

def general_inequality(desc,leaf,chamber,p):
    req(isinstance(desc,list) and len(desc)==2,'malformed row descriptor')
    t,a=desc
    if isinstance(t,int):
        req(t in (0,1,2) and general_admissible(a,leaf,chamber,p),'invalid cut for chamber')
        return row(t,a)
    req(t in ('heavy','light') and a in HIGH,'unknown cardinality descriptor')
    if t=='heavy':req(chamber==a,'wrong heavy-cell inequality')
    else:req(chamber=='balanced','light inequality outside balanced case')
    sign=1 if t=='heavy' else -1
    # N=30.  These are u_a>=1 and u_a<=1 in homogeneous coordinates.
    return [sign*(30*int(v==(0,a))-n(v)) for v in V]

def general_dual(cert,leaf,chamber,p,empty_h=False,target=None):
    E,b=general_equalities(leaf,p,empty_h)
    d=cert['denominator'];req(isinstance(d,int) and d>0,'bad denominator')
    acc=[0]*len(V)
    for desc,w in cert['inequalities']:
        req(isinstance(w,int) and w>0,'nonpositive inequality coefficient')
        r=general_inequality(desc,leaf,chamber,p)
        acc=[x+w*y for x,y in zip(acc,r)]
    e=add_rows(E,cert['equalities'])
    rhs=sum(w*b[j] for j,w in cert['equalities'])
    if target is None:
        req(all(x+y<=0 for x,y in zip(acc,e)) and rhs>0,'invalid infeasibility dual')
    else:
        req(all(d*t-x-y>=0 for t,x,y in zip(target,acc,e)) and rhs==0,'invalid zero bound')

def verify_general(data,p):
    req(data.get('version')==1 and data.get('normalization')==30,'certificate version/scale')
    req([c['leaf'] for c in data['shape']]==list(LEAVES),'shape leaf list')
    shape=0
    for item in data['shape']:
        E=face(item['leaf'],p);ts=targets()
        req(len(item['certificates'])==len(ts),'shape target count')
        for cert,(name,target) in zip(item['certificates'],ts):
            req(cert['target']==name,'shape target order')
            d=cert['denominator'];req(isinstance(d,int) and d>0,'shape denominator')
            req(add_rows(E,cert['equalities'])==[d*x for x in target],'shape identity')
            shape+=1
    expected=[(leaf,chamber) for leaf in LEAVES for chamber in ('balanced',)+HIGH]
    req([(c['leaf'],c['chamber']) for c in data['cases']]==expected,'continuous chamber coverage')
    counts={'excluded':0,'physical_empty_h':0,'canonical':0}
    for case in data['cases']:
        leaf,chamber=case['leaf'],case['chamber']
        if case['kind']=='excluded':
            general_dual(case['certificate'],leaf,chamber,p);counts['excluded']+=1
        elif case['kind']=='empty-h':
            req(chamber in HIGH and chamber!=15,'invalid empty-H case')
            target=[-int(v==(0,15)) for v in V]
            general_dual(case['zero_h'],leaf,chamber,p,target=target)
            general_dual(case['physical_exclusion'],leaf,chamber,p,empty_h=True)
            counts['physical_empty_h']+=1
        else:
            req(case['kind']=='canonical' and leaf==48 and chamber==15,'unexpected surviving chamber')
            target=[-int(v[0]==0 and v[1] in HIGH and v[1]!=15) for v in V]
            general_dual(case['zero_triples'],leaf,chamber,p,target=target)
            counts['canonical']+=1
    req(counts=={'excluded':19,'physical_empty_h':4,'canonical':1},'unexpected chamber totals')
    # In the survivor all triple cells have cardinality zero, hence zero mass
    # and zero incident weights.  All normalized sizes now equal the order-30
    # vector, independently of the actual order.  The exact same union-cut
    # model is therefore valid.  Replay only its six signed bounds and rank.
    case=data['quotient']
    req(case['leaf']==48 and case['high']==[15,15] and case['kind']=='quotient','quotient target')
    R,E,b,sizes=physical(48,(15,15),p)
    req([(tuple(c['variable']),c['sign']) for c in case['certificates']]==[(v,s) for v in FREE for s in (1,-1)],'quotient bound coverage')
    for cert in case['certificates']:
        v,sgn=tuple(cert['variable']),cert['sign']
        check_dual(cert['certificate'],R,E,b,[sgn*int(w==v) for w in V],2*sgn)
    req(case['uniqueness_prime']==1000003,'unexpected modular rank modulus')
    rank=modrank(E+[unit(V.index(v)) for v in FREE])
    req(rank==len(V),'quotient not unique over the reals')
    witness=[]
    for v in V:
        if v[0]==0:x=sizes[v[1]]
        elif v[0]==1:x=12*int(v[1]==15)
        else:
            a,c=v[1:]
            x=2*int((a.bit_count()==1 and c.bit_count()==2 and a&c==a) or (a.bit_count()==2 and c==15))
        witness.append(x)
    req(all(dot(e,witness)==z for e,z in zip(E,b)),'explicit quotient equality failure')
    req(all(dot(r,witness)>=0 for r in R),'explicit quotient inequality failure')
    req(all(witness[V.index(v)]==2 for v in FREE),'explicit free-coordinate failure')
    return dict(shape_identities=shape,continuous_chambers=24,new_integer_duals=28,
                signed_quotient_bounds=6,quotient_rank=rank,**counts)

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--source',type=Path,required=True)
    ap.add_argument('--prior-duals',type=Path,required=True)
    ap.add_argument('--certificate',type=Path,required=True)
    a=ap.parse_args();source=a.source.read_bytes();prior=a.prior_duals.read_bytes()
    p=parsed(source,prior);data=json.loads(a.certificate.read_text())
    req(data['source_sha256']==hashlib.sha256(source).hexdigest(),'source pin mismatch')
    req(data['prior_duals_sha256']==hashlib.sha256(prior).hexdigest(),'prior dual pin mismatch')
    print('PASS',json.dumps(verify_general(data,p),sort_keys=True))
if __name__=='__main__':main()
