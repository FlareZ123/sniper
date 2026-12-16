#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
#include <chrono>
#include <numeric>
#include <omp.h>
#include <cstdlib>
using namespace std;
constexpr int V=1155,G=886,K=13;
int64_t D;
struct H {array<int,V> lo{},hi{};array<int16_t,G> ag{};array<unsigned char,K> ch{};};
vector<H> tab[K],lefts,rights;
vector<int> groups[G];int order[G];int splitorder[K];
int fl(int64_t x){return x>=0?x/D:-((-x+D-1)/D);}
int ce(int64_t x){return -fl(-x);}
void gen(int a,int end,H h,vector<H>&out){if(a==end){out.push_back(h);return;}int s=splitorder[a];for(int k=0;k<(int)tab[s].size();++k){auto&t=tab[s][k];H v=h;v.ch[s]=k;for(int i=0;i<V;++i){v.lo[i]+=t.lo[i];v.hi[i]+=t.hi[i];}for(int i=0;i<G;++i)v.ag[i]+=t.ag[i];gen(a+1,end,v,out);}}
struct B {array<int,V> l,h;array<int,G> t;};
bool groupcheck(const H&a,const H&b,int g){int sl=0,sh=0;for(int i:groups[g]){int l=ce(int64_t(a.lo[i])+b.lo[i]),h=fl(int64_t(a.hi[i])+b.hi[i]);if(l>h)return false;sl+=l;sh+=h;}int t=a.ag[g]+b.ag[g];return sl<=t&&t<=sh;}
bool bounds(const H&a,const H&b,B&v){for(int g:order)if(!groupcheck(a,b,g))return false;for(int i=0;i<V;++i){v.l[i]=ce(int64_t(a.lo[i])+b.lo[i]);v.h[i]=fl(int64_t(a.hi[i])+b.hi[i]);if(v.l[i]>v.h[i])return false;}for(int g=0;g<G;++g)v.t[g]=a.ag[g]+b.ag[g];return true;}
bool propagate(B&v){bool changed=true;while(changed){changed=false;for(int g:order){int l=0,h=0,t=v.t[g];for(int i:groups[g]){l+=v.l[i];h+=v.h[i];}if(l>t||h<t)return false;for(int i:groups[g]){int a=max(v.l[i],t-h+v.h[i]),b=min(v.h[i],t-l+v.l[i]);if(a>b)return false;if(a!=v.l[i]||b!=v.h[i]){changed=true;v.l[i]=a;v.h[i]=b;}}}}return true;}
int main(int argc,char**argv){assert(argc>=3);ifstream f(argv[1]);assert(f);f>>D;assert(D>0&&D*15<INT32_MAX);H init;for(int i=0;i<V;i++){int x;f>>x;assert(0<=x&&x<D);init.lo[i]=init.hi[i]=-x;}for(int i=0;i<G;i++){int x;f>>x;assert(abs(x)<1000);init.ag[i]=x;}for(int a=0;a<K;++a){int n;f>>n;assert(f&&n>0&&n<256);tab[a].resize(n);for(H&t:tab[a]){int b;f>>b;for(int&x:t.lo)f>>x;for(int&x:t.hi)f>>x;for(int i=0;i<G;i++){int x;f>>x;assert(abs(x)<1000);t.ag[i]=x;}for(int i=0;i<V;++i)assert(-D<=t.lo[i]&&t.lo[i]<=t.hi[i]&&t.hi[i]<=D);}}assert(f);
 int g=0;for(int p:{3,5,7,11}){int d=V/p;for(int i=0;i<d;++i){for(int j=i;j<V;j+=d)groups[g].push_back(j);++g;}}assert(g==G);iota(order,order+G,0);
 // choose split with balanced product, enumerate each assignment exactly once
 uint64_t all=1;for(int i=0;i<K;i++)all*=tab[i].size();uint64_t best=UINT64_MAX;int mask=0;for(int m=1;m<(1<<K)-1;m++){uint64_t l=1;for(int i=0;i<K;i++)if(m>>i&1)l*=tab[i].size();uint64_t w=max(l,all/l);if(w<best){best=w;mask=m;}}int split=0;for(int i=0;i<K;i++)if(mask>>i&1)splitorder[split++]=i;int end=split;for(int i=0;i<K;i++)if(!(mask>>i&1))splitorder[end++]=i;assert(end==K);
 gen(0,split,init,lefts);gen(split,K,H{},rights);cerr<<"halves "<<lefts.size()<<" "<<rights.size()<<" product "<<all<<"\n";assert(uint64_t(lefts.size())*rights.size()==all);
 mt19937 rng(17);array<int,G> fail{};for(int q=0;q<20000;++q){auto&a=lefts[rng()%lefts.size()];auto&b=rights[rng()%rights.size()];for(int g=0;g<G;++g)if(!groupcheck(a,b,g))++fail[g];}sort(order,order+G,[&](int a,int b){return fail[a]>fail[b];});cerr<<"best cuts "<<order[0]<<" "<<fail[order[0]]<<" /20000\n";
 uint64_t passed=0,exact=0,combos=0;auto t0=chrono::steady_clock::now();int start=argc>3?stoi(argv[3]):0,endidx=argc>4?min((int)lefts.size(),stoi(argv[4])):lefts.size();
 #pragma omp parallel num_threads(4) reduction(+:passed,exact,combos)
 {ofstream out(string(argv[2])+"-"+to_string(start)+"-"+to_string(omp_get_thread_num())+".txt");assert(out);
 #pragma omp for schedule(dynamic,4)
 for(int i=start;i<endidx;++i){auto&a=lefts[i];for(auto&b:rights){++combos;B v;if(bounds(a,b,v)){++passed;if(propagate(v)){++exact;for(int j=0;j<K;j++)out<<(int)(a.ch[j]+b.ch[j])<<' ';out<<'\n';}}}}out.flush();assert(out);}
 cerr<<"tested "<<combos<<" interval-survivors "<<passed<<" propagated-survivors "<<exact<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
}
