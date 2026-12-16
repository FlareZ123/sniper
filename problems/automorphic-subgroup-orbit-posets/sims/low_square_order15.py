#!/usr/bin/env python3
"""Prime-independent cover graph for p^2-marked quotient pairs.

Classical labels: ('P',t,l) is (R_t,p^(t-l)R_t), l=0,1,2;
('T',t,w) is the cyclic p^2-marked bipicket on R_t + R_w.
The cover algorithm uses exact coordinate dimensions, not a prime parameter.
Independent diagnostic code below enumerates literal marked subgroups and
quotient cosets for p=2,3 without using the derived height formulas.
"""
from collections import Counter
from itertools import product
from math import prod
import json,random,time,sys,hashlib


def canonical(objects):
    return tuple(sorted(objects))


def coordinate_data(objects):
    lengths=[]; marked_socle=0; pmark=0; second=[]; blocks=[]
    for obj in objects:
        k=len(lengths)
        if obj[0]=='P':
            _,t,l=obj
            assert 0<=l<=min(2,t)
            lengths.append(t)
            if l:marked_socle|=1<<k
            if l==2:
                pmark|=1<<k;second.append((k,t-2,t-1))
            blocks.append((obj,(k,)))
        else:
            _,t,w=obj
            assert 1<=w<=t-2
            lengths += [t,w]
            marked_socle|=1<<k;pmark|=1<<k
            second.append((k,w-1,t-1))
            blocks.append((obj,(k,k+1)))
    return lengths,marked_socle,pmark,second,blocks


def rank_coordinate_plus(coords,vectors):
    """Rank over EVERY field: a coordinate subspace plus <=2 binary vectors."""
    residual={v & ~coords for v in vectors if v & ~coords}
    assert len(residual)<=2
    # Distinct nonzero {0,1}-vectors are independent in every characteristic.
    return coords.bit_count()+len(residual)


def cspace(mask,filtration,v):
    """L intersect (F_i+<v>), where L and F_i are coordinate spaces."""
    coords=mask&filtration
    low=v & ~filtration
    extra=low if not (low & ~mask) else 0
    return coords,extra


def quotient_invariants(objects,v):
    lengths,S,R,second,blocks=coordinate_data(objects)
    n=len(lengths);bound=max(lengths,default=0)
    assert v and not v>>n
    # The canonical representative has at most one chosen atom per summand.
    assert all(sum((v>>k)&1 for k in inds)<=1 for _,inds in blocks)
    inS=not(v&~S);inR=not(v&~R)
    fils=[sum(1<<k for k,t in enumerate(lengths) if t>i) for i in range(bound+1)]
    ambient=Counter(lengths)
    ell=min(t for k,t in enumerate(lengths) if(v>>k)&1)
    ambient[ell]-=1
    if ell>1:ambient[ell-1]+=1
    ambient=+ambient
    u=[];AA=[];BB=[]
    selected_heights=[h for k,h,_ in second if (v>>k)&1]
    lowheight=min(selected_heights) if inR else None
    for i,fil in enumerate(fils):
        cs,extra=cspace(S,fil,v)
        u.append(rank_coordinate_plus(cs,[extra])-int(inS)+int(inR and i<=lowheight))
        base=sum(1<<k for k,h,_ in second if h>=i)
        blocked=False;z=0
        for obj,inds in blocks:
            if obj[0]=='P':
                _,t,l=obj
                if l==0 and (v>>inds[0])&1 and t<=i:blocked=True
            else:
                _,t,w=obj;k,kf=inds
                if (v>>kf)&1:
                    if i>=t-1:blocked=True
                    if w<=i<=t-2:z|=1<<k
        if blocked:z=0
        # If v lies in pM no selected short bipicket coordinate can occur.
        assert not(inR and z)
        AA.append((base,z))
        BB.append(cspace(R,fil,v))
    ww=[]
    for ai,az in AA:
        row=[]
        av=[az]+([v] if inR else [])
        ra=rank_coordinate_plus(ai,av)
        for bj,bz in BB:
            rb=rank_coordinate_plus(bj,[bz])
            rc=rank_coordinate_plus(ai|bj,av+[bz])
            row.append(ra+rb-rc-int(inR))
        ww.append(row)
    return ambient,u,ww


def recover(ambient,u,ww):
    bound=len(u)-1
    out=[];used=Counter()
    for h in range(bound):
        for k in range(bound):
            count=ww[h][k]-ww[h+1][k]-ww[h][k+1]+ww[h+1][k+1]
            assert count>=0,(h,k,count,ww)
            if not count:continue
            assert k>=h+1,(h,k,count)
            if k==h+1:
                out += [('P',k+1,2)]*count
                used[k+1]+=count
            else:
                out += [('T',k+1,h+1)]*count
                used[k+1]+=count;used[h+1]+=count
    for k in range(bound):
        count=(u[k]-ww[0][k])-(u[k+1]-ww[0][k+1])
        assert count>=0,(k,count,u,ww)
        out += [('P',k+1,1)]*count;used[k+1]+=count
    for t,count in ambient.items():
        count-=used[t]
        assert count>=0,(t,count,ambient,used)
        out += [('P',t,0)]*count
    assert all(used[t]<=ambient[t] for t in used)
    return canonical(out)


def cover_objects(objects):
    lengths,_,_,_,blocks=coordinate_data(objects)
    choices=[[0]+[1<<k for k in inds] for _,inds in blocks]
    covers=set()
    for opts in product(*choices):
        v=sum(opts)
        if not v:continue
        cover=recover(*quotient_invariants(objects,v))
        assert sum(sum(x[1:] if x[0]=='T' else x[1:2]) for x in objects)-1==sum(sum(x[1:] if x[0]=='T' else x[1:2]) for x in cover)
        covers.add(cover)
    return covers


def ambient_to_pair(a,primitive_label,primitives):
    out=[];d=a-2
    for idx in primitive_label:
        typ=primitives[idx][0];name=typ[0];u=typ[1]
        if name=='P':
            t=a-u
            if t:out.append(('P',t,max(t-d,0)))
        elif name=='Q':
            t=2-u
            if t:out.append(('P',t,t))
        elif name=='A':out.append(('T',a+1-u,1))
        elif name=='B':out.append(('P',a+2-u,2))
        elif name=='C':out.append(('P',a+1-u,1))
        elif name=='F':out.append(('T',a+1-u,a+1-typ[2]))
        else:raise ValueError(typ)
    return canonical(out)


def cover_graph(a,r,s):
    from low_square_check15 import labels
    ps,ls=labels(a,r,s)
    pairlabels=[ambient_to_pair(a,l,ps) for l in ls]
    lookup={label:i for i,label in enumerate(pairlabels)}
    assert len(lookup)==len(ls)
    ed=set()
    for i,label in enumerate(pairlabels):
        for q in cover_objects(label):
            assert q in lookup,(label,q,'capacity escape')
            ed.add((i,lookup[q]))
    return ps,ls,pairlabels,ed


def literal_invariants(objects,v,p):
    lengths,S,R,second,blocks=coordinate_data(objects)
    n=len(lengths);bound=max(lengths)
    mods=[p**t for t in lengths]
    vv=tuple(p**(t-1) if(v>>k)&1 else 0 for k,t in enumerate(lengths))
    def add(x,y):return tuple((a+b)%m for a,b,m in zip(x,y,mods))
    def mul(c,x):return tuple(c*a%m for a,m in zip(x,mods))
    zero=(0,)*n;K={mul(c,vv) for c in range(p)}
    def canon(x):return min(add(x,k) for k in K)
    M={zero}
    for obj,inds in blocks:
        if obj[0]=='P':
            _,t,l=obj
            if l==0:continue
            gen=[0]*n;gen[inds[0]]=p**(t-l);order=p**l
        else:
            _,t,w=obj
            gen=[0]*n;gen[inds[0]]=p**(t-2);gen[inds[1]]=p**(w-1);order=p*p
        cyc=[mul(c,gen) for c in range(order)]
        M={add(x,y) for x in M for y in cyc}
    def inheight(x,i):return all(z%(p**min(i,t))==0 for z,t in zip(x,lengths))
    def qheight(x,i):return any(inheight(add(x,k),i) for k in K)
    Mp={canon(mul(p,x)) for x in M}
    Ms={canon(x) for x in M if mul(p,x) in K}
    def logp(x):
        n=0
        while x>1:
            assert x%p==0;x//=p;n+=1
        return n
    u=[logp(sum(qheight(x,i) for x in Ms)) for i in range(bound+1)]
    AA=[{canon(mul(p,x)) for x in M if qheight(x,i)} for i in range(bound+1)]
    ww=[[logp(sum(qheight(x,j) for x in AA[i])) for j in range(bound+1)] for i in range(bound+1)]
    # Independent count of each p^i E quotient image; this uses coordinate
    # cardinalities and literal K containment, not the min-length update rule.
    lensizes=[]
    for i in range(bound+1):
        sz=prod(p**max(t-i,0) for t in lengths)
        intersection=sum(inheight(k,i) for k in K)
        lensizes.append(logp(sz//intersection))
    layers=[lensizes[i]-lensizes[i+1] for i in range(bound)]
    ambient=Counter({i+1:layers[i]-(layers[i+1] if i+1<bound else 0) for i in range(bound)})
    return +ambient,u,ww


def diagnostic(trials=400):
    started=time.monotonic();rng=random.Random(1502142026)
    choices=[('P',t,l) for t in range(1,7) for l in range(min(t,2)+1)]
    choices += [('T',t,w) for t in range(3,7) for w in range(1,t-1)]
    count=0;labels_checked=set()
    for trial in range(trials):
        obs=canonical(rng.choices(choices,k=rng.randrange(1,5)))
        # Keep the independent literal marked subgroup enumeration bounded.
        marklen=sum(o[2] if o[0]=='P' else 2 for o in obs)
        p=2 if trial%2==0 else 3
        if marklen>6:p=2
        _,_,_,_,blocks=coordinate_data(obs)
        v=sum(rng.choice([0]+[1<<k for k in inds]) for _,inds in blocks)
        if not v:v=1
        fast=quotient_invariants(obs,v)
        literal=literal_invariants(obs,v,p)
        assert fast==literal,(obs,v,p,fast,literal)
        lab=recover(*fast);labels_checked.add(lab);count+=1
    graphs=[]
    for a,r,s in [(3,2,2),(4,2,2),(5,2,1),(5,2,2),(6,3,2),(8,3,3)]:
        _,ls,_,ed=cover_graph(a,r,s)
        graphs.append({'a':a,'r':r,'s':s,'orbits':len(ls),'covers':len(ed)})
    print(json.dumps({'literal_quotient_checks':count,'primes':[2,3],
                      'normal_forms_checked':len(labels_checked),'cover_graphs':graphs,
                      'result':'PASS','seconds':round(time.monotonic()-started,3)},indent=2))


def compare_ambient_covers(paths):
    """Compare exact edges through canonical ambient labels, never counts alone."""
    out=[];cache={}
    for path in paths:
        with open(path,encoding='utf-8') as stream:data=json.load(stream)
        params=tuple(data[k] for k in ('a','r','s'))
        if params not in cache:cache[params]=cover_graph(*params)
        ps,ls,_,predicted=cache[params]
        actual_labels=[canonical(tuple(t) for t in label) for label in data['labels']]
        predicted_labels=[canonical(ps[k][0] for k in label) for label in ls]
        index={label:i for i,label in enumerate(predicted_labels)}
        assert len(index)==len(predicted_labels)==len(set(actual_labels))
        assert set(actual_labels)==set(predicted_labels)
        actual={(index[actual_labels[i]],index[actual_labels[j]]) for i,j in data['cover_edges']}
        assert len(actual)==data['cover_count']
        assert actual==predicted,(params,data['p'],sorted(actual-predicted),sorted(predicted-actual))
        serial=json.dumps(sorted(data['cover_edges']),separators=(',',':'))
        digest=hashlib.sha256(serial.encode()).hexdigest()
        assert digest==data['cover_sha256']
        out.append({'p':data['p'],'a':params[0],'r':params[1],'s':params[2],
                    'labels':len(ls),'literal_covers':len(actual),'integer_formula_covers':len(predicted),
                    'verified_literal_cover_sha256':digest,
                    'canonical_label_edge_equality':'PASS'})
    print(json.dumps({'ambient_cover_comparisons':out,'result':'PASS'},indent=2))


if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--ambient-covers':
        compare_ambient_covers(sys.argv[2:])
    else:diagnostic(int(sys.argv[1]) if len(sys.argv)>1 else 400)
