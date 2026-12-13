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
using namespace std;
constexpr int M=473550,D=4*M, V=105,G=71;
struct H {array<int,V> lo{},hi{};array<int,G> ag{};array<unsigned char,11> ch{};int ul=0,uh=410;};
vector<H> tab[11],lefts,rights;
vector<int> groups[G];int baseSum[G];int order[G];
int fl(int x){return x>=0?x/D:-((-x+D-1)/D);}
int ce(int x){return -fl(-x);}
void gen(int a,int end,H h,vector<H>&out){if(a==end){out.push_back(h);return;}for(int k=0;k<(int)tab[a].size();++k){auto&t=tab[a][k];H v=h;v.ch[a]=k;v.ul=max(v.ul,t.ul);v.uh=min(v.uh,t.uh);if(v.ul>v.uh)continue;for(int i=0;i<V;++i){v.lo[i]+=t.lo[i];v.hi[i]+=t.hi[i];}for(int i=0;i<G;++i)v.ag[i]+=t.ag[i];gen(a+1,end,v,out);}}
struct B {array<int,V> l,h;array<int,G> t;};
bool groupcheck(const H&a,const H&b,int g){int sl=0,sh=0;for(int i:groups[g]){int l=ce(a.lo[i]+b.lo[i]),h=fl(a.hi[i]+b.hi[i]);if(l>h)return false;sl+=l;sh+=h;}int v=a.ag[g]+b.ag[g]-baseSum[g];assert(v%4==0);int t=v/4;return sl<=t&&t<=sh;}
bool bounds(const H&a,const H&b,B&v){if(a.ul>b.uh||b.ul>a.uh)return false;for(int g:order)if(!groupcheck(a,b,g))return false;for(int i=0;i<V;++i){v.l[i]=ce(a.lo[i]+b.lo[i]);v.h[i]=fl(a.hi[i]+b.hi[i]);if(v.l[i]>v.h[i])return false;}for(int g=0;g<G;++g)v.t[g]=(a.ag[g]+b.ag[g]-baseSum[g])/4;return true;}
bool propagate(B&v){bool changed=true;while(changed){changed=false;for(int g:order){int l=0,h=0,t=v.t[g];for(int i:groups[g]){l+=v.l[i];h+=v.h[i];}if(l>t||h<t)return false;for(int i:groups[g]){int a=max(v.l[i],t-h+v.h[i]),b=min(v.h[i],t-l+v.l[i]);if(a>b)return false;if(a!=v.l[i]||b!=v.h[i]){changed=true;v.l[i]=a;v.h[i]=b;}}}}return true;}
uint64_t nodes=0;
uint64_t solutions(B v,const H&a,const H&b,ofstream&out){if(!propagate(v))return 0;int j=-1;for(int i=0;i<V;++i)if(v.l[i]<v.h[i]&&(j<0||v.h[i]-v.l[i]<v.h[j]-v.l[j]))j=i;if(j<0){for(int i=0;i<11;++i)out<<(int)(a.ch[i]+b.ch[i])<<' ';for(int x:v.l)out<<x<<' ';out<<'\n';return 1;}uint64_t n=0;for(int k=v.l[j];k<=v.h[j];++k){B z=v;z.l[j]=z.h[j]=k;n+=solutions(z,a,b,out);}return n;}
int main(int argc,char**argv){assert(argc>=3);ifstream f(argv[1]);assert(f);int m;f>>m;assert(f&&m==M);for(int a=0;a<11;++a){int n;f>>n;assert(f&&n>0&&n<256);tab[a].resize(n);for(H&t:tab[a]){f>>t.ul>>t.uh;for(int&x:t.lo)f>>x;for(int&x:t.hi)f>>x;for(int&x:t.ag)f>>x;assert(f&&0<=t.ul&&t.ul<=t.uh&&t.uh<=410);for(int i=0;i<105;i++)assert(-4*M<=t.lo[i]&&t.lo[i]<=t.hi[i]&&t.hi[i]<=4*M);for(int x:t.ag)assert(-28<=x&&x<=28);}}int g=0;for(int p:{3,5,7}){int d=105/p;for(int i=0;i<d;++i){for(int j=i;j<105;j+=d){groups[g].push_back(j);baseSum[g]+=(j%2)*2-1;}++g;}}assert(g==G);iota(order,order+G,0);
 int split=5;H a;for(int i=0;i<V;++i)a.lo[i]=a.hi[i]=-M*((i%2)*2-1);gen(0,split,a,lefts);gen(split,11,H{},rights);cerr<<"halves "<<lefts.size()<<" "<<rights.size()<<" product "<<uint64_t(lefts.size())*rights.size()<<"\n";
 assert(!lefts.empty()&&!rights.empty());mt19937 rng(44);array<int,G> fail{};for(int q=0;q<10000;++q){auto&a=lefts[rng()%lefts.size()];auto&b=rights[rng()%rights.size()];for(int g=0;g<G;++g)if(!groupcheck(a,b,g))++fail[g];}sort(order,order+G,[&](int a,int b){return fail[a]>fail[b];});cerr<<"best cuts "<<order[0]<<" "<<fail[order[0]]<<" /10000\n";
 uint64_t passed=0,exact=0,combos=0;auto t0=chrono::steady_clock::now();int start=argc>3?stoi(argv[3]):0,end=argc>4?min((int)lefts.size(),stoi(argv[4])):lefts.size();
 #pragma omp parallel num_threads(4) reduction(+:passed,exact,combos)
 {ofstream out(string(argv[2])+"-"+to_string(start)+"-"+to_string(omp_get_thread_num())+".txt");assert(out);
 #pragma omp for schedule(dynamic,4)
 for(int i=start;i<end;++i){auto&a=lefts[i];for(auto&b:rights){++combos;B v;if(bounds(a,b,v)){++passed;exact+=solutions(v,a,b,out);}}}out.flush();assert(out);}
 cerr<<"tested "<<combos<<" interval-survivors "<<passed<<" exact "<<exact<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
}
