#!/usr/bin/env python3
"""Check finite structural premises and positive recurrence (not the all-order proof)."""
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("review",Path(__file__).with_name("vesti-review-agent43.py"))
review=module_from_spec(spec);spec.loader.exec_module(review)
def lcp(a,b):
    n=0
    while n<min(len(a),len(b)) and a[n]==b[n]: n+=1
    return n
def split(w,vlen,corelen):
    x=w[:vlen]; a=w[vlen]; y=w[vlen+1:vlen+corelen+1]; b=w[vlen+corelen+1]; z=w[vlen+3*corelen+4:]
    assert w==x+a+y+b+y[::-1]+a+y+b+z
    return x,a,y,b,z
def advance(Y,Q,vlY,vlQ,sl,A,B):
    x,a,Q1,b,z=split(Y,vlY,len(Q)); assert Q1==Q
    v,c,S,d,u=split(Q,vlQ,sl)
    assert all(t not in Q for t in (a,b)) and all(t not in S for t in (c,d))
    assert len({a,b,c,d,A,B})==6 and all(t not in Y for t in (A,B))
    assert b not in x+z and a not in z and d not in x+v+u
    pos=[i for i,t in enumerate(z) if t==d]
    assert len(pos)==2 and z[pos[0]:pos[1]+1]==d+S[::-1]+c+S+d
    p=lcp(S,v[::-1]); P=S[:p]
    alpha=(v[::-1]+a)[p]; beta=(S+d)[p]; assert alpha!=beta
    G=S[::-1]+c+v[::-1]+a+x[::-1]
    F=(v[::-1]+a+x[::-1])[p+1:]
    H=P[::-1]+c+S+d+G
    assert Y[::-1].endswith(beta+H)
    U=Y[::-1][:-(len(H)+1)]
    V=F+A+G[::-1]+d+G
    assert V.endswith(alpha+H) and G.endswith(F) and H.endswith(G) and d not in G+F
    L=alpha+P[::-1]+c+S+d+S[::-1]+c+P+alpha
    E=A+Y+B+Y[::-1]+A+Y+B
    S0=alpha+H+E+U
    assert S0.startswith(L) and S0.find(L,1)==-1
    out=V+E+U
    assert len(out)==4*len(Y)+2*len(x)+2*(len(v)-p)+5
    assert len(V)==3*len(x)+2*len(v)+2*len(S)+(len(v)-p)+6
    return out,len(V),p
def main():
    W=review.decode(); Z=review.extend15(W)
    _,_,Y,_,_=split(W,1698,2721)
    _,_,s,_,_=split(Y,392,629)
    assert (len(s),len(Y),len(W),len(Z))==(629,2721,11767,50873)
    print("seed lengths",len(s),len(Y),len(W),len(Z))
    print("p17",lcp(Y,W[:1698][::-1]),"D17",1698-lcp(Y,W[:1698][::-1]))
    assert lcp(Y,W[:1698][::-1])==820
    Q,lower,vlQ,vll,sl=Z,W,7344,1698,len(Y)
    for n in (17,19):
        R,vl,p=advance(Q,lower,vlQ,vll,sl,chr(0x100+n),chr(0x200+n))
        print(n,len(R),vl,p,"D",vll-p)
        assert len(R)=={17:219941,19:950881}[n]
        sl=len(lower);lower,Q=Q,R; vll,vlQ=vlQ,vl
    w,v,u,cuts=review.source_words(19)
    for n in (13,15,17,19):
        print("original",n,len(w[n]),len(v[n]),cuts[n])
    assert [len(w[n]) for n in (13,15,17,19)]==[11765,50865,219909,950753]
    # Pure integer diagnostic through arbitrary larger sizes; proof is by
    # positive recurrence, not a finite scan.
    dV={9:0,11:0,13:0};dL={9:0,11:0,13:2};dD={15:0,17:0}
    for n in range(15,102,2):
        if n>=19:dD[n]=2*dV[n-6]+2*dD[n-4]
        dV[n]=3*dV[n-2]+2*dV[n-4]+2*dL[n-6]+dD[n]
        dL[n]=4*dL[n-2]+2*dV[n-2]+2*dD[n]
        assert dD[n]>=0 and dV[n]>=0 and dL[n]>=2**(n-12)
    print("PASS: seed/invariant/recurrence diagnostics")
if __name__=="__main__":main()
