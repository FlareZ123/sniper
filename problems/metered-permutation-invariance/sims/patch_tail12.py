#!/usr/bin/env python3
"""Generate the instrumented engine from the exact pinned A124 base."""
from pathlib import Path
import hashlib
p=Path(__file__).parent
raw=(p/'parking_chrono_agent124.cpp').read_bytes()
assert hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest()=='868e01d9c3825f3d0ae8648e2a48e2708ef34eaf'
s=raw.decode()
def replace(a,b):
 global s
 assert s.count(a)==1,(a,s.count(a));s=s.replace(a,b)
replace('struct Scratch{vector<V> f,l,oldf,oldl;};','#include "parking_tail_product_agent12.hpp"\nstruct Scratch{vector<V> f,l,oldf,oldl;};')
replace('bool full=p==t-1;\n V*of=', 'bool full=p==t-1;\n tail12::Collector cf,cl;bool collect=full&&tail12::extracting;if(collect){if(h<G)cf.init(h+1);if(b<L)cl.init(h);}\n V*of=')
replace('if(needrate)rr.add(val,decode(fold[q]));V a=down(val);','if(needrate)rr.add(val,decode(fold[q]));if(collect)cf.add(z-G*f,w[k],f,decode(fold[q]));V a=down(val);')
replace('if(needrate)rr.add(vv,decode(old[j][q]));V &v=', 'if(needrate)rr.add(vv,decode(old[j][q]));if(collect)cl.add(z-G*f+r.gaps[j]*d,w[k]+(j+1==k?d:0),f,decode(old[j][q]));V &v=')
replace('}if(full){far.swap(scratch.f);','}if(collect){if(h<G)cf.finish(rot(S));if(b<L)cl.finish(rot(T));}if(full){far.swap(scratch.f);')
replace('prepare();puts("# mode fullonly=1 shifted-grid=1");Rate rr;', 'prepare();if(const char* x=getenv("PRODUCT_SEED")){tail12::seed=atoi(x);assert(tail12::seed>=0&&tail12::seed+t<=H&&G<=10);}if(const char*x=getenv("PRODUCT_ITERS"))tail12::iters=atoi(x);assert(tail12::iters>=0);puts("# mode fullonly=1 shifted-grid=1");Rate rr;')
replace('needrate=h>=15&&(h%5==0||h==H-1);setdiv', 'tail12::extracting=false;if(h==tail12::seed)tail12::start();needrate=(h>=15&&(h%5==0||h==H-1))||tail12::extracting;setdiv')
replace('rr=step();}return 0;}','rr=step();}if(tail12::seed>=0)tail12::optimize();return 0;}')
# Preserve the exact logical size on every full-layer swap. std::vector::assign
# alone retains capacity; swapping that capacity into another mask spreads it
# across subsequent chronological rotations. Pool only exact-sized buffers.
replace('struct Scratch{vector<V> f,l,oldf,oldl;};', '''struct Scratch{
 vector<V> f,l,oldf,oldl;map<size_t,vector<V>> pool;size_t spare=0;
 void give(vector<V>&v){size_t c=v.capacity();if(c&&v.size()==c&&c<=size_t(16)*1024*1024-spare&&!pool.count(c)){pool[c].swap(v);spare+=c;}else vector<V>().swap(v);}
 void reset(vector<V>&v,size_t cells){if(v.capacity()!=cells){give(v);auto it=pool.find(cells);if(it!=pool.end()){v.swap(it->second);spare-=cells;pool.erase(it);}else vector<V>(cells,SENT).swap(v);}v.assign(cells,SENT);assert(v.capacity()==cells);}
};''')
replace('scratch.f.assign(oldf->cells,SENT);','scratch.reset(scratch.f,oldf->cells);')
replace('scratch.l.assign(oldl->cells,SENT);','scratch.reset(scratch.l,oldl->cells);')
replace('assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));printf(', 'size_t capcells=0,logical=0;for(int p=0;p<=t;p++)for(auto&v:layers[p]){capcells+=v.capacity();logical+=v.size();}assert(capcells==logical);if(getenv("STORAGE_TRACE"))fprintf(stderr,"# storage h=%d logical=%zu capacity=%zu\\n",h,logical,capcells);assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));printf(')
(p/'parking_tail_product_agent12.cpp').write_text(s)
