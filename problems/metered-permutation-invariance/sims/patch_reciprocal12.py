#!/usr/bin/env python3
"""Build the reciprocal and full-layer-only engines from the pinned A124 base."""
from pathlib import Path
import runpy
p=Path(__file__).parent
runpy.run_path(str(p/'patch_tail12.py'))
s=(p/'parking_tail_product_agent12.cpp').read_text()
h=(p/'parking_tail_product_agent12.hpp').read_text()
def repl(s,a,b):
    assert s.count(a)==1,(a,s.count(a))
    return s.replace(a,b)
h='namespace recip12 { extern int rounds; void build_tables(const vector<vector<uint32_t>>&); }\n'+h
h=repl(h,'vector<vector<V>>().swap(layers[p]);vector<Plan>().swap(plans[p]);','vector<vector<V>>().swap(layers[p]);if(!recip12::rounds)vector<Plan>().swap(plans[p]);')
h=repl(h,'vector<vector<uint32_t>> w(N);vector<vector<U>> raw(N);','vector<vector<uint32_t>> w(N),bestW;vector<vector<U>> raw(N);')
h=repl(h,'best=all;bestmin=lo;bestmax=hi;bestiter=step;','best=all;bestmin=lo;bestmax=hi;bestiter=step;if(recip12::rounds)bestW=w;')
h=repl(h,'double(dualbest.a)/dualbest.b);fflush(stdout);\n}', '''double(dualbest.a)/dualbest.b);fflush(stdout);
 if(recip12::rounds){vector<vector<U>>().swap(raw);vector<vector<uint32_t>>().swap(w);recip12::build_tables(bestW);for(int h=0;h<=min(G,t);h++){vector<U>().swap(words[h]);for(int d=0;d<2;d++)vector<TR>().swap(trans[h][d]);}vector<vector<Chain>>().swap(supports);}
}''')
(p/'parking_tail_product_recip12.hpp').write_text(h)
s=repl(s,'constexpr int J=19,Q=13107,BS=10,CAP=(2*Q-1)<<(BS+4),SENT=32767;','constexpr int J=19,Q=8191,BS=8,OCT=8,CAP=(2*Q-1)<<(BS+OCT-1),SENT=32767;')
s=repl(s,'while(e<4&&','while(e<OCT-1&&')
assert s.count('assert(c<=65534)')==2
s=s.replace('assert(c<=65534)','assert(c<unsigned(OCT*Q))')
s=repl(s,'# mode fullonly=1 shifted-grid=1','# mode fullonly=1 shifted-grid=1 octaves=8 Q=8191 BS=8')
s=repl(s,'#include "parking_tail_product_agent12.hpp"','#include "parking_tail_product_recip12.hpp"\n#include "parking_reciprocal_agent12.hpp"')
s=repl(s,'int main(int argc,char**argv)','#include "parking_reciprocal_transfer12.hpp"\nint main(int argc,char**argv)')
s=repl(s,'assert(tail12::iters>=0);puts(', 'assert(tail12::iters>=0);if(const char*x=getenv("RECIPROCAL_ROUNDS"))recip12::rounds=atoi(x);if(const char*x=getenv("RECIPROCAL_ANCHOR_EVERY"))recip12::anchorEvery=atoi(x);assert(recip12::rounds>=0&&recip12::anchorEvery>0&&(!recip12::rounds||tail12::seed>=0));puts(')
s=repl(s,'if(tail12::seed>=0)tail12::optimize();return 0;}','if(recip12::rounds)recip12::save_full();if(tail12::seed>=0)tail12::optimize();if(recip12::rounds)recip12::run();return 0;}')
(p/'parking_reciprocal12.cpp').write_text(s)
s=repl(s,'int n,t,L,G,K,O,sgn,H,B,QLOW,CHRONO;bool needrate;', 'int n,t,L,G,K,O,sgn,H,B,QLOW,CHRONO;bool onlyfull=false,needrate;')
s=repl(s,'layers[p][S].assign(P.cells,encode(sgn*CAP));all+=P.cells;', 'if(!onlyfull||p==t)layers[p][S].assign(P.cells,encode(sgn*CAP));all+=P.cells;')
s=repl(s,'cur[src.off[i]+a]=down(base);','if(!onlyfull)cur[src.off[i]+a]=down(base);')
s=repl(s,'for(int p=0;p<t;p++){\n#pragma omp parallel','for(int p=onlyfull?t-1:0;p<t;p++){\n#pragma omp parallel')
s=s[:s.index('int main(int argc,char**argv)')]+r'''int main(int argc,char**argv){
 assert(argc==8||argc==11);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);H=atoi(argv[7]);B=argc==11?atoi(argv[8]):0;QLOW=argc==11?atoi(argv[9]):0;CHRONO=argc==11?atoi(argv[10]):0;G=n-L;
 assert(0<=QLOW&&QLOW<=B&&B<=L&&0<=CHRONO&&CHRONO<=t);assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&H>=0&&abs(sgn)==1);
 onlyfull=true;prepare();if(const char*x=getenv("PRODUCT_SEED")){tail12::seed=atoi(x);assert(tail12::seed>=0&&tail12::seed<H&&G<=10);}if(const char*x=getenv("PRODUCT_ITERS"))tail12::iters=atoi(x);assert(tail12::iters>=0);
 if(const char*x=getenv("RECIPROCAL_ROUNDS"))recip12::rounds=atoi(x);if(const char*x=getenv("RECIPROCAL_ANCHOR_EVERY"))recip12::anchorEvery=atoi(x);assert(recip12::rounds>=0&&recip12::anchorEvery>0&&(!recip12::rounds||tail12::seed>=0));
 int first=max(0,24-t),every=1;if(const char*x=getenv("PREFIX_FIRST"))first=atoi(x);if(const char*x=getenv("PREFIX_EVERY"))every=atoi(x);assert(first>=0&&every>=1);
 recip12::wmin.assign(1<<t,tail12::WMAX);recip12::wmax=recip12::wmin;recip12::norm=tail12::WMAX;
 puts("# mode full-only-prefix=1 shifted-grid=1 octaves=8 Q=8191 BS=8");Rate rr;
 for(int h=0;h<=H;h++){
  int mn=recip12::minabs_layer(t),mx=recip12::maxabs_layer(t);printf("# full-only h=%d div=%d minabs=%d maxabs=%d rate=%lld/%lld approx=%.12f\n",h,h?divi:0,mn,mx,(long long)rr.a,(long long)rr.b,double(rr.a)/rr.b);fflush(stdout);
  size_t capcells=0,logical=0;for(auto&v:layers[t]){capcells+=v.capacity();logical+=v.size();}assert(capcells==logical);if(getenv("STORAGE_TRACE"))fprintf(stderr,"# storage h=%d full_logical=%zu capacity=%zu\n",h,logical,capcells);
  if((h>=first&&(h-first)%every==0)||h==H||h==tail12::seed){recip12::prefix_anchor(h);}
  if(h==H)break;tail12::extracting=false;if(h==tail12::seed)tail12::start();needrate=(h>=first&&(h-first)%every==0)||h==H-1||tail12::extracting;setdiv(max(I(1),(n*I(mx)+CAP-1)/CAP));rr=step();
 }
 if(recip12::rounds)recip12::save_full();if(tail12::seed>=0)tail12::optimize();if(recip12::rounds)recip12::run();return 0;
}
'''
(p/'parking_full_only12.cpp').write_text(s)
