#!/usr/bin/env python3
"""Generate a reproducible signed/mixed-order verifier from the pinned A4 source.

Only the quadrature enclosure is changed. All analytic root/interval routines,
partition logic and final integer decision remain exactly as reviewed.
"""
import argparse
import hashlib
from pathlib import Path

EXPECTED = '57dfb8a112173b4eb486e41e7659db693fc58655'


def replace_once(src, old, new):
    if src.count(old) != 1:
        raise ValueError(f'not exactly one occurrence of {old!r}')
    return src.replace(old, new, 1)


def generate(data):
    h = hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()
    if h != EXPECTED:
        raise ValueError(f'wrong input blob {h}, expected {EXPECTED}')
    src = data.decode('utf-8')
    src = replace_once(src, 'struct Der {array<double,3> c2,c4;bool ok;};',
                       'struct Der {array<I,3> c2,c4;bool ok;};')
    src = replace_once(src, 'out.c2[dim]=mag(c2);out.c4[dim]=mag(c4);',
                       'out.c2[dim]=c2;out.c4[dim]=c4;')
    start = src.index(' if(der.ok){I er2(0),er4(0);')
    end = src.index('\n b.low=max(0.,chosen.l);', start)
    block = r''' if(der.ok){
  // Signed Peano remainders: integral minus the chosen rule.
  // Midpoint and two-node Gauss have positive kernels; their normalized
  // masses are h^2/12 and h^4/180 for the second and fourth Taylor coefficients.
  I rem(0); bool usable=true; int order[3]={}; double score[3]={};
  int nodes=1;
  for(int j=0;j<3;j++){
   I h=I(b.hi[j])-I(b.lo[j]);
   I e2=sq(h)*der.c2[j]/I(12), e4=pow4(h)*der.c4[j]/I(180);
   if(!e2.finite()&&!e4.finite()){usable=false;break;}
   order[j]=e4.finite()&&(!e2.finite()||e4.width()<e2.width());
   I ej=order[j]?e4:e2;
   rem=rem+ej;score[j]=ej.width();nodes*=order[j]?2:1;
  }
  if(usable){
   rem=rem*vol;
   b.axis=max_element(score,score+3)-score;
   if(rem.finite()&&rem.width()<cr.width()){
    I mid[3],off[3];
    for(int j=0;j<3;j++){
     mid[j]=(I(b.lo[j])+I(b.hi[j]))/I(2);
     off[j]=(I(b.hi[j])-I(b.lo[j]))*I(0.28867513459481287,0.28867513459481292);
    }
    I q(0);
    for(int bits=0;bits<nodes;bits++){
     int k=bits;I a[3];
     for(int j=0;j<3;j++){
      if(order[j]){a[j]=mid[j]+I((k&1)?1:-1)*off[j];k>>=1;}
      else a[j]=mid[j];
     }
     q=q+evaluate(a[0],a[1],a[2]);
    }
    q=q*vol/I(nodes);
    I bound=q+rem;
    I both=inter(cr,bound);assert(both.l<=both.h);
    if(both.width()<chosen.width()){
     chosen=both;b.mode=nodes>1?2:1;
    }
   }
  }
 }'''
    return (src[:start] + block + src[end:]).encode('utf-8')


def main():
    p = argparse.ArgumentParser()
    p.add_argument('source', type=Path)
    p.add_argument('output', type=Path)
    a = p.parse_args()
    a.output.write_bytes(generate(a.source.read_bytes()))
    print('generated signed mixed-order verifier from exact blob', EXPECTED)


if __name__ == '__main__':
    main()
