#!/usr/bin/env python3
"""Patch the frozen A142 rank-eight cover with exact mixed-deletion cuts.

Usage: python3 mixed_cut24.py sharp_core_deletion142.cpp mixed_cover24.cpp
The output preserves the shape/order/quotient solver; only prepDel and the
handling of its two possible forbidden norm bits are extended.
"""
import sys
from pathlib import Path

PREP = r''' void prepDel(){
   U lvec[16]={};for(int c=1;c<16;c++)lvec[c]=lvec[c&(c-1)]^z[__builtin_ctz(c)];
   vector<vector<unsigned char>> a(16,vector<unsigned char>(sz));
   vector<unsigned char> mark(sz,0);
   for(U S=0;S<(1u<<n);S++){
     int h=__builtin_popcount(S);if(h>9)continue;
     Basis L;vector<int> coeff;
     for(int c=1;c<16;c++)if(!(lvec[c]&~S)&&L.solve(c)<0){L.add(c,0);coeff.push_back(c);}
     int d=L.r;if(h>2*d+1)continue;assert(h>=2*d);
     if(!d)continue;
     vector<int> touched;
     for(U w=S;;w=(w-1)&S){int q=qmap[w];
       if(q&&!mark[q]){
         mark[q]=1;touched.push_back(q);
         // W has ordered basis (Z coeff[0],...,Z coeff[d-1],w).
         // Encode upper-triangular entries, including the diagonal, as bits.
         int k=d+1;auto atom=[&](int v){U x=0;int b=0;for(int i=0;i<k;i++)for(int j=i;j<k;j++,b++)if((v>>i&1)&&(v>>j&1))x|=1u<<b;return x;};
         Basis diagSpan;
         for(U ss=S;ss;ss&=ss-1){int i=__builtin_ctz(ss),v=((w>>i)&1)<<d;for(int j=0;j<d;j++)v|=((lvec[coeff[j]]>>i)&1)<<j;diagSpan.add(atom(v),0);}
         // h=2d allows residual rank 0 or 1; h=2d+1 requires rank 0.
         vector<U> allowed{0};if(h==2*d)for(int v=1;v<(1<<k);v++)allowed.push_back(diagSpan.reduce(atom(v)));
         sort(allowed.begin(),allowed.end());allowed.erase(unique(allowed.begin(),allowed.end()),allowed.end());
         for(int l=1;l<16;l++){
           U target=0;int bit=0;
           for(int i=0;i<k;i++)for(int j=i;j<k;j++,bit++)if(j==d&&i<d&&__builtin_parity((unsigned)(l&coeff[i])))target|=1u<<bit;
           for(int norm=0;norm<2;norm++){
             U t=target^(norm?(1u<<(k*(k+1)/2-1)):0u);
             if(binary_search(allowed.begin(),allowed.end(),diagSpan.reduce(t)))a[l][q]|=1<<norm;
           }
         }
       }
       if(!w)break;
     }
     for(int q:touched)mark[q]=0;
   }
   for(int l=1;l<16;l++){a[l][0]=3;for(int j=0;j<sz;j++){if(a[l][j]==3)du[l].push_back(j);else if(a[l][j]==1)dz[l].push_back(j);else if(a[l][j]==2)dz1[l].push_back(j);}seen[l].resize(2,vector<unsigned char>(sz));}
 }
'''

def patch(source):
    start = source.index(' void prepDel(){')
    end = source.index(' bool add(', start)
    source = source[:start] + PREP + source[end:]
    old = 'vector<int> du[16],dz[16];'
    assert source.count(old) == 1
    source = source.replace(old, 'vector<int> du[16],dz[16],dz1[16];')
    old = 'for(int w:dz[l])if(require(l,x[l]^w,1<<(norm[l]^1)))return true;'
    assert source.count(old) == 1
    source = source.replace(old, old + 'for(int w:dz1[l])if(require(l,x[l]^w,1<<norm[l]))return true;')
    return source

if __name__ == '__main__':
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    Path(sys.argv[2]).write_text(patch(Path(sys.argv[1]).read_text()))
