#!/usr/bin/env python3
"""Exact 2-interior primitive for a rigid pendant leaf at a degree-two
core vertex in the odd normalized C8 model.  Also prepare the independent
A20 tuple verifier with a small, separately derived literal primitive."""
from pathlib import Path
from itertools import product
import argparse

def primitives():
    # ordered types (genuine, passive sign or -1, color difference).
    types = [(1,-1,1)] + [(0,s,c) for s,c in product(range(2),repeat=2)]
    for (g0,s0,c0),(g1,s1,c1) in product(types,repeat=2):
        if not (g0 or g1): continue
        S=max(s0,0)^max(s1,0)
        # 0=u, 1=v (core relay), 2=w, 3=leaf.
        # Each of v,leaf has an odd nonloop degree, and exactly one has N.
        key=1+2+4*(1-g0)+8*(1-g1)+16*(c0^c1)+64*(g0 and g1)+128*2+512*S+1024*S
        for nv in range(2):
            rows=[0]*16
            edges=[(0,1,max(s0,0),g0),(1,2,max(s1,0),g1),(1,3,0,1)]
            for bits in product(range(2),repeat=3):
                W=[0,4*nv,0,4*(1-nv)]
                for (u,v,s,_),z in zip(edges,bits):
                    W[u]+=1+2*z; W[v]+=1+2*(z^s)
                rv=(W[1]-1)//2%4; rl=(W[3]-1)//2%4
                if rv==rl: continue
                x=(W[0]-1)//2%4; y=(W[2]-1)//2%4
                for a,b in product(range(4),repeat=2):
                    if (g0 and a==rv) or (g1 and b==rv): continue
                    rows[4*a+b]|=1<<(4*x+y)
            yield key,tuple(rows)

def write(path):
    raw=list(primitives())
    assert len(raw)==18, len(raw)
    masks=sorted(set(raw))
    # With one genuine comparison, one of the two consecutive relay
    # residues always avoids it. Thus the two leaf loop patterns coincide.
    assert len(masks)==10, len(masks)
    Path(path).write_text(''.join(f'T {k} '+ ' '.join(map(str,rows))+'\n' for k,rows in masks))
    print(f'{len(masks)} exact relay primitives')

# Independent verifier implementation: derive both core relay bits equal by
# canceling the genuine leaf comparison; its two possible final residues
# are consecutive. Enumerate those possibilities, not the physical bit words.
INDEPENDENT=r"""
vector<Frag> relay_primitives() {
 assert(pi==1);
 vector<EdgeType> ts{{1,1,-1}};
 for(int c=0;c<2;c++)for(int s=0;s<2;s++)ts.push_back({c,0,s});
 vector<Frag> result;
 for(auto a:ts)for(auto b:ts)if(a.g||b.g)for(int nv=0;nv<2;nv++){
  int S=max(a.s,0)^max(b.s,0);
  Meta k{1,1,!a.g,!b.g,a.c^b.c,0,a.g&&b.g,2,S,S,0};
  Bits r;
  for(int z=0;z<2;z++){
   int u=z^max(a.s,0),w=z^max(b.s,0);
   for(int t=0;t<2;t++){
    int rv=(1+2*z+t+2*nv)%4;
    for(int A=0;A<4;A++)for(int B=0;B<4;B++)
     if((!a.g||A!=rv)&&(!b.g||B!=rv))r.add(id(A,B,u,w));
   }
  }
  result.push_back({k,r});
 }
 assert(result.size()==18);
 return result;
}
"""
def prepare(src,out):
    s=Path(src).read_text()
    marker='int main(int argc,char**argv)'
    assert s.count(marker)==1
    s=s.replace(marker, INDEPENDENT+'\n'+marker)
    # This separate verifier always uses the ordinary grammar + rigid relay.
    marker=' vector<Frag> extra;if(argc==5)'
    start=s.index(marker)
    stop=s.index('\n for(auto p:ps)cover',start)
    s=s[:start]+''' assert(argc==4&&pi==1&&mode==1);
 auto extra=relay_primitives();
 ps.insert(ps.end(),extra.begin(),extra.end());'''+s[stop:]
    Path(out).write_text(s)

if __name__=='__main__':
    a=argparse.ArgumentParser()
    a.add_argument('--masks',required=True)
    a.add_argument('--verifier-source',required=True)
    a.add_argument('--verifier-output',required=True)
    v=a.parse_args();write(v.masks);prepare(v.verifier_source,v.verifier_output)
