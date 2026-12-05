#!/usr/bin/env python3
"""Generate the accelerated exact fixed-total support checker."""
from pathlib import Path
import sys
p=Path(sys.argv[1]);o=Path(sys.argv[2]);budget=int(sys.argv[3]) if len(sys.argv)>3 else 32768
assert 1<=budget<=1048576
s=p.read_text()
s=s.replace('#include <omp.h>','#include <omp.h>\n#include "axis.hpp"')
a=s.index('bool simple_support(');b=s.index('// With three coordinates',a)
s=s[:a]+'''// The row-wise absolute suprema sum to <2^60. For each shifted
// secant, |slope*(j-a)|<=2 sup|f_m|. The total residual and
// correction bound is <5*2^60, so signed 64-bit arithmetic is exact.
bool simple_support(Rows const&r,SmallBox const&x,RangeList const&rr,Stats&st){int b=1<<(x.r-1);LL ans=0;for(int m=0;m<b;m++){auto &f=r.F[m];LL q=LLONG_MIN;for(int j=rr.lo[m];j<=rr.hi[m];j++)q=max(q,f[j]);ans+=q;}if(ans<0){st.bulk++;return true;}
 LL bound=0;array<LL,K> coeff{};array<LL,B/2> slopes;for(int m=0;m<b;m++){auto &f=r.F[m];int a=rr.lo[m],c=rr.hi[m];LL slope=a==c?0:(f[c]-f[a])/(c-a);slopes[m]=slope;LL best=LLONG_MIN;for(int j=a;j<=c;j++)best=max(best,f[j]-slope*(j-a));bound+=best;for(int q=m;q;q&=q-1)coeff[__builtin_ctz(unsigned(q))]+=slope;}
 array<int,K> order; iota(order.begin(),order.end(),0);sort(order.begin(),order.begin()+x.r,[&](int i,int j){return coeff[i]>coeff[j];});int rem=x.N-accumulate(x.l.begin(),x.l.begin()+x.r,0);array<int,K> v=x.l;for(int q=0;q<x.r;q++){int i=order[q],take=min(rem,x.u[i]-x.l[i]);v[i]+=take;rem-=take;}assert(rem==0);array<int,B/2> sums;sums[0]=0;for(int m=1;m<b;m++)sums[m]=sums[m&(m-1)]+v[__builtin_ctz(unsigned(m))];for(int m=0;m<b;m++)bound+=slopes[m]*(sums[m]-rr.lo[m]);if(bound<0){st.affine++;return true;}return false;}
'''+s[b:]
s=s.replace('bool root=false){if(--budget<0)return false;auto rr=ranges(x);','bool root=false,RangeList const* known=nullptr){if(--budget<0)return false;auto rr=known?*known:ranges(x);')
s=s.replace('support(child,y,st,budget))','support(child,y,st,budget,false,&cr))')
s=s.replace('for(int t=a;t<=b;t++){y.N=x.N-t;', 'for(int h=0;h<=b-a;h++){int t=(a+b)/2+((h&1)?(h+1)/2:-h/2);assert(t>=a&&t<=b);y.N=x.N-t;')
s=s.replace('int budget=4096;','int budget='+str(budget)+';')
s=s.replace('vector<int> grid{0,2048,2560,2816,3072,3328,3584,3840,3926};auto cnt=compositions();','vector<int> gridbase{0,2048,2560,2816,3072,3328,3584,3840,3926};auto cnt=compositions();')
s=s.replace('Box x;x.N=N;bool ok=true;for(size_t j=1;j<grid.size();j++)','Box x;x.N=N;int d=p+N-6;vector<int> grid{LOW[d]};if(HIGH[d]>LOW[d]){for(int z:gridbase)if(LOW[d]<z&&z<HIGH[d])grid.push_back(z);grid.push_back(HIGH[d]);}bool ok=true;for(size_t j=1;j<grid.size();j++)')
assert 'gridbase' in s and 'known?*known' in s
o.write_text(s)
