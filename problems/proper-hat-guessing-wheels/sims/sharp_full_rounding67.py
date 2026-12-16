"""Full-color mechanical word bridges, with diagonal matched inside high windows."""
from math import gcd
from sharp_pair_rounding67 import clustered_phases,offsets_ok,conjugate,inverse,cols,complement,cap,_permutation,selected_templates,widths

def full_kind(s,w,d,D):
    m=2*s;q=2*m;t=q-1-d;delta=m*m-t*D;h=q-d
    if not (0<w<q and 0<d<q and 0<D<q and w*d<=m*m and delta>=0):return None
    if delta>=D:return 'slack'
    G=gcd(D,q);g=gcd(d,q);length=delta-G+2
    if s%G or g%G or length<g:return None
    if length>=d+g:return 'cluster'
    if offsets_ok(q,D,h,d,g,length,True):return 'cluster'
    return None

def full_forward(s,w,d,D,F,O,check=True):
    kind=full_kind(s,w,d,D);assert kind
    q=4*s;h=q-d;t=q-1-d;delta=4*s*s-t*D
    if kind=='slack':
        phase=[d*j%q for j in range(q)];positions=[(-i)%q for i in range(q)]
    else:
        G=gcd(D,q);g=gcd(d,q);length=delta-G+2
        phase,tau_of=clustered_phases(q,D,h,d);offsets={}
        for k in range(0,-length,-1):
            if phase[k%q]<h:offsets.setdefault(k%g,k)
            if len(offsets)==g:break
        assert len(offsets)==g
        used={};positions=[]
        for i in range(q):
            tau=tau_of(i);j=used.get(tau,0);used[tau]=j+1
            positions.append((tau+offsets[j])%q)
    assert sorted(positions)==list(range(q));order=[None]*q
    for i,x in enumerate(O[w]):order[positions[i]]=x
    A=[0]*q
    for i,x in enumerate(O[w]):
        A[x]=sum(1<<z for j,z in enumerate(order) if (d*i+phase[j])%q<h and j!=positions[i])
        assert (d*i+phase[positions[i]])%q<h
    p=_permutation(O[D],order)
    if check:
        assert all(v.bit_count()==t and not v>>i&1 for i,v in enumerate(A))
        assert all(v.bit_count()==t for v in cols(A))
        assert cap(F[w],complement(A))<=s
        DD=conjugate(F[D],p);assert max((a&b).bit_count() for a in A for b in DD)<=s
    return A,p

def full_reverse_ok(s,r,w,d):return full_kind(s,d,w,r)

def full_reverse(s,r,w,d,F,O,check=True):
    A,p=full_forward(s,d,w,r,F,O,check)
    p=inverse(p)
    return conjugate(cols(complement(A)),p),p

if __name__=='__main__':
    for s,w,d,D in [(33,76,57,58),(15,36,25,26),(6,14,10,11),(48,108,85,86)]:
        kind=full_kind(s,w,d,D)
        if not kind:continue
        F,O=selected_templates(4*s,[w,D]);full_forward(s,w,d,D,F,O);print('PASS',s,w,d,D,kind,flush=True)
