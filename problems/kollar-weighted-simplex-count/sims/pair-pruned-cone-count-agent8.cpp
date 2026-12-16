// Exact branch proof with disjoint incompatible-pair pruning.
// Compile with -DDIM=7; no floating-point feasibility decisions.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
#ifndef DIM
#define DIM 7
#endif
constexpr int D=DIM,MAX=(D<=6?1024:(D==7?4096:16384));
using Vec=array<long long,D>;using Bits=bitset<MAX>;
struct Plane{Vec h;int wm,wp;};vector<Plane> H;
struct Vertex{Vec x;Bits tight,pos,neg;};using Cone=vector<Vertex>;
long long dot(const Vec&a,const Vec&b){long long s=0;for(int i=0;i<D;i++)s+=a[i]*b[i];return s;}
Vec primitive(Vec x){long long g=0;for(auto a:x)g=gcd(g,a);assert(g>0);for(auto&a:x)a/=g;return x;}
Vertex vertex(Vec x,Bits tight){Vertex v{x,tight,{},{}};for(int h=0;h<(int)H.size();h++){long long t=dot(x,H[h].h);if(t>0)v.pos.set(h);if(t<0)v.neg.set(h);}return v;}
int base=0;map<Vec,pair<int,int>> planes;
void enumerate(Vec& a,int i,int left){
 if(i==D-1){a[i]=left;Vec v{};long long s=0;
 for(int j=D-1;j>=0;j--){s+=a[j];v[j]=s-(D-j);}
 if(*max_element(v.begin(),v.end())<=0){base++;return;}
 if(*min_element(v.begin(),v.end())>=0)return;
 v=primitive(v);bool neg=*find_if(v.begin(),v.end(),[](auto x){return x!=0;})<0;
 if(neg)for(auto& x:v)x=-x;auto &w=planes[v];if(neg)w.second++;else w.first++;return;}
 for(int k=0;k<=left;k++){a[i]=k;enumerate(a,i+1,left-k);}
}
struct Status{Bits p,n,mix;int lb;};
vector<Vec> oriented;vector<Bits> pairgraph;vector<int> order;
bool incompatible(const Vec&a,const Vec&b){
 // Both forms mixed. Existence of a positive lambda with a+lambda*b<=0.
 long long loN=0,loD=1,hiN=0,hiD=0;
 for(int k=0;k<D;k++){
  if(b[k]==0){if(a[k]>0)return false;}
  else if(b[k]>0){if(a[k]>=0)return false;if(!hiD||(__int128)(-a[k])*hiD<(__int128)hiN*b[k]){hiN=-a[k];hiD=b[k];}}
  else if(a[k]>0&&(__int128)a[k]*loD>(__int128)loN*(-b[k])){loN=a[k];loD=-b[k];}
 }
 return !hiD||(__int128)loN*hiD<=(__int128)hiN*loD;
}
void prep(){
 int n=H.size();oriented.resize(n);pairgraph.resize(n);order.resize(n);iota(order.begin(),order.end(),0);
 for(int i=0;i<n;i++){oriented[i]=H[i].h;if(H[i].wm<H[i].wp)for(auto& x:oriented[i])x=-x;}
 uint64_t edges=0;for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(incompatible(oriented[i],oriented[j])){pairgraph[i].set(j);pairgraph[j].set(i);edges++;}
 sort(order.begin(),order.end(),[](int a,int b){return pairgraph[a].count()<pairgraph[b].count();});
 cerr<<"pair edges "<<edges<<"\n";
}
int pairbound(Bits active){
 int gain=0;
 for(int i:order)if(active[i]){
  Bits cand=active&pairgraph[i];
  if(cand.any()){int j=cand._Find_first();gain+=min(abs(H[i].wm-H[i].wp),abs(H[j].wm-H[j].wp));active.reset(j);}
  active.reset(i);
 }
 return gain;
}
Status status(const Cone&c){Status s{};for(auto &v:c){s.p|=v.pos;s.n|=v.neg;}
 s.mix=s.p&s.n;s.lb=base;
 for(int h=0;h<(int)H.size();h++){bool p=s.p[h],n=s.n[h];assert(p||n);s.lb+=p?(n?min(H[h].wm,H[h].wp):H[h].wp):H[h].wm;}
 return s;
}
pair<Cone,Cone> split(const Cone& c,int h){
 Cone plus,minus;vector<pair<int,long long>> p,n;
 for(int i=0;i<(int)c.size();i++){auto v=c[i];auto t=dot(v.x,H[h].h);
 if(t>0){p.emplace_back(i,t);plus.push_back(v);}
 else if(t<0){n.emplace_back(i,t);minus.push_back(v);}
 else{v.tight.set(D+h);plus.push_back(v);minus.push_back(v);}}
 assert(!p.empty()&&!n.empty());
 for(auto [i,ti]:p)for(auto [j,tj]:n){
 auto common=c[i].tight&c[j].tight;bool edge=true;
 for(int k=0;k<(int)c.size();k++)if(k!=i&&k!=j&&(c[k].tight&common)==common){edge=false;break;}
 if(!edge)continue;Vec x{};
 for(int k=0;k<D;k++){__int128 z=(__int128)ti*c[j].x[k]-(__int128)tj*c[i].x[k];assert(z>=0&&z<INT64_MAX);x[k]=(long long)z;}
 x=primitive(x);common.set(D+h);auto v=vertex(x,common);assert(!v.pos[h]&&!v.neg[h]);plus.push_back(v);minus.push_back(v);}
 assert(plus.size()>=D&&minus.size()>=D);return {move(plus),move(minus)};
}
uint64_t nodes=0,leaves=0,pruned=0;int best=100000,target=176,maxdepth=0;
chrono::steady_clock::time_point start;
void search(Cone c,int depth){
 nodes++;maxdepth=max(maxdepth,depth);auto s=status(c);
 if(nodes%100000==0)cerr<<"nodes "<<nodes<<" pruned "<<pruned<<" best "<<best<<" depth "<<depth<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(s.lb>=target||s.lb+pairbound(s.mix)>=target){pruned++;return;}
 int hbest=-1;double score=-1;
 for(int h=0;h<(int)H.size();h++)if(s.mix[h]&&H[h].wm!=H[h].wp){
 int p=0,n=0;for(auto&v:c){p+=v.pos[h];n+=v.neg[h];}
 int exc=H[h].wm>H[h].wp?p:n,inc=H[h].wm>H[h].wp?n:p;
 double q=(double)inc/(exc+0.2)+0.01*(p+n);if(q>score){score=q;hbest=h;}}
 if(hbest<0){leaves++;if(s.lb<best){best=s.lb;cerr<<"UNPRUNED FINITE COUNT "<<best<<"\n";}return;}
 auto [p,n]=split(c,hbest);
 if(H[hbest].wm>H[hbest].wp){search(move(p),depth+1);search(move(n),depth+1);}
 else{search(move(n),depth+1);search(move(p),depth+1);}
}
int main(int argc,char**argv){
 int T=argc>1?atoi(argv[1]):D+1;target=argc>2?atoi(argv[2]):176;
 Vec a{};for(int k=0;k<=T;k++)enumerate(a,0,k);
 for(auto [h,w]:planes)if(w.first==w.second)base+=w.first;else H.push_back({h,w.first,w.second});
 assert(D+H.size()<MAX);cerr<<"D="<<D<<" T="<<T<<" base="<<base<<" H="<<H.size()<<" target="<<target<<"\n";
 Cone root;for(int i=0;i<D;i++){Vec e{};e[i]=1;Bits b;for(int j=0;j<D;j++)if(j!=i)b.set(j);root.push_back(vertex(e,b));}
 prep();cerr<<"root bound "<<status(root).lb+pairbound(status(root).mix)<<"\n";start=chrono::steady_clock::now();search(move(root),0);
 cout<<"nodes="<<nodes<<" pruned="<<pruned<<" leaves="<<leaves<<" min_unpruned="<<best<<" maxdepth="<<maxdepth<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 return leaves==0?0:1;
}
