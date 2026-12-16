// A2: deficit five, four odd extra labels. Sorted O split and exact pair lookup.
#define main low_odd_main
#include "central39_c73_deficit5_even_agent2.cpp"
#undef main
#ifdef __AVX512F__
#include <immintrin.h>
#endif
struct OddPair{int a,b;array<U,4> masks;Logs l;};
struct Result4{U sign=0,prefix=0,root1=0,root2=0,all=0,exact=0;void add(const Result4&c){sign+=c.sign;prefix+=c.prefix;root1+=c.root1;root2+=c.root2;all+=c.all;exact+=c.exact;}};
struct Search4 {
 D d;Search s;vector<OddPair> pairs;array<vector<U>,4> masks;array<int,P+1>start{};
 array<array<uint16_t,10>,P> tw{};
 Search4(D dd):d(dd),s(dd){for(int a:s.labels)for(int b:s.labels)if(a<b){OddPair p{a,b,{},s.add(s.single[a],s.single[b])};for(int j=0;j<4;j++){p.masks[j]=s.masks[j][a]^s.masks[j][b];masks[j].push_back(p.masks[j]);}pairs.push_back(p);}assert(pairs.size()==choose(68,2));int i=0;for(int a=0;a<=P;a++){while(i<(int)pairs.size()&&pairs[i].a<a)i++;start[a]=i;}tw=s.twice;}
 void pair(const OddPair&o,const OddPair&p,int x,int a,int b,const Logs&l,Result4&ct)const{
  if(!s.allowed[a]||!s.allowed[b])return;assert(x<=a&&a<=b);ct.root1++;
  int z=0;for(int i=5;i<10;i++)z^=gf.ex[l[i]+tw[a][i]+tw[b][i]];if(z)return;ct.root2++;
  E e{o.a,o.b,p.a,p.b,x,x,a,a,b,b};assert(s.rootpass(e,0)&&s.rootpass(e,1));for(int k=2;k<8;k++)if(!s.rootpass(e,k))return;ct.all++;bool ok=exact(d,e);ct.exact+=ok;sort(e.begin(),e.end());
  #pragma omp critical
  {cerr<<(ok?"UNIFORM":"ALLROOTS")<<" D";for(int x:d)cerr<<' '<<x;cerr<<" E";for(int x:e)cerr<<' '<<x;cerr<<'\n';}
 }
 void solve(const OddPair&o,const OddPair&p,Result4&ct)const{ct.sign++;Logs l0=s.add(s.add(s.base,o.l),p.l);for(int x:s.labels){ct.prefix++;Logs l=s.add(l0,tw[x]);uint32_t z=0;for(int i=0;i<5;i++)z^=s.pack[i][l[i]];int A=z&511,B=z>>9&511,C=z>>18;if(C){int an=pt.div[(C<<9)|A],bn=pt.div[(C<<9)|B],key=(bn<<9)|an;for(uint32_t j=pt.off[key];j<pt.off[key+1];j++){int a=pt.flat[j]>>7,b=pt.flat[j]&127;if(a<x)break;pair(o,p,x,a,b,l,ct);}}else if(B){int ss=pt.div[(B<<9)|A];for(uint16_t ab:pt.noC[ss]){int a=ab>>7,b=ab&127;if(a<x)break;pair(o,p,x,a,b,l,ct);}}else if(!A){for(int a:s.labels)if(a>=x)for(int b:s.labels)if(b>=a)pair(o,p,x,a,b,l,ct);}}}
 Result4 run()const{Result4 ct;U total=0;for(const auto&o:pairs){int l=start[o.b+1],n=pairs.size();total+=n-l;array<U,4> m;for(int j=0;j<4;j++)m[j]=s.consts[j]^o.masks[j];
#ifdef __AVX512F__
 __m512i v[4];for(int j=0;j<4;j++)v[j]=_mm512_set1_epi64(m[j]);auto all=_mm512_set1_epi64(ALL);for(;l+8<=n;l+=8){auto z=_mm512_setzero_si512();for(int j=0;j<4;j++)z=_mm512_or_si512(z,_mm512_xor_si512(v[j],_mm512_loadu_si512(masks[j].data()+l)));unsigned pass=_mm512_cmpeq_epi64_mask(z,all);for(;pass;pass&=pass-1)solve(o,pairs[l+__builtin_ctz(pass)],ct);}
#endif
 for(;l<n;l++){U z=0;for(int j=0;j<4;j++)z|=m[j]^masks[j][l];if(z==ALL)solve(o,pairs[l],ct);}}
 assert(total==choose(68,4));return ct;}
};
int main(int argc,char**argv){auto ds=shapes();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ds.size();assert(0<=lo&&lo<=hi&&hi<=(int)ds.size());
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=lo;i<hi;i++){auto t0=chrono::steady_clock::now();Search4 s(ds[i]);auto c=s.run();double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();
  #pragma omp critical
  {cout<<i;for(int x:ds[i])cout<<' '<<x;cout<<" sign "<<c.sign<<" prefixes "<<c.prefix<<" root1 "<<c.root1<<" root2 "<<c.root2<<" all "<<c.all<<" exact "<<c.exact<<" sec "<<sec<<endl;}
 }
}
