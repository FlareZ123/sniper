#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <vector>
using namespace std;
constexpr int W=4;
struct Mask {uint64_t w[W]{};bool has(int i)const{return w[i>>6]>>(i&63)&1;}void put(int i){w[i>>6]|=1ull<<(i&63);}int size()const{int s=0;for(auto u:w)s+=__builtin_popcountll(u);return s;}bool operator==(const Mask&z)const{for(int j=0;j<W;++j)if(w[j]!=z.w[j])return false;return true;}};
struct Hit{double cost;Mask supp;};
extern "C" int sp_hyper(int n,int ns,const int*ini,const int*tr,int nf,const int*F,int nv,const int*V,const double*x,const uint64_t*yes,const uint64_t*no,int tries,int maxout,uint64_t*out){
 assert(ns<=256&&nv<=256);vector<int> words(F,F+nf);words.insert(words.end(),V,V+nv);int nw=words.size();vector<double> cost(nw);for(int i=0;i<nv;++i)cost[nf+i]=max(0.,1.-x[i]);Mask Y,N;for(int j=0;j<W;++j)Y.w[j]=yes[j],N.w[j]=no[j];vector<Hit> hits;
 vector<int> seeds(nv);for(int i=0;i<nv;++i)seeds[i]=i;sort(seeds.begin(),seeds.end(),[&](int a,int b){return x[a]>x[b];});
 auto insert=[&](Mask z,double c){if(c>=1-1e-8||z.size()==0)return;for(auto &h:hits)if(h.supp==z)return;hits.push_back({c,z});};
 for(int run=-1;run<min(nv,tries);++run){int seed=run<0?-1:seeds[run];if(seed>=0&&x[seed]<.15)break;Mask seedmask;double seedcost=0;if(seed>=0){seedmask.put(seed);seedcost=cost[nf+seed];}
  vector<double>d(ns,1.);vector<Mask> path(ns);vector<char> done(ns,0);
  auto relax=[&](int s,Mask z,double c){if(s==-1||c>=1-1e-8)return;if(s==-2||N.has(s)){insert(z,c);return;}if(c<d[s]-1e-10||(abs(c-d[s])<1e-10&&z.size()<path[s].size()))d[s]=c,path[s]=z;};
  for(int s=0;s<ns;++s)if(Y.has(s))relax(s,seedmask,seedcost);
  for(int i=0;i<nw;++i){Mask z=seedmask;double c=seedcost;if(i>=nf&&!z.has(i-nf)){z.put(i-nf);c+=cost[i];}if(c>=1-1e-8)continue;for(int j=0;j<i;++j){int s=ini[words[i]*n+words[j]];if(s==-1)continue;Mask zz=z;double cc=c;if(j>=nf&&!zz.has(j-nf)){zz.put(j-nf);cc+=cost[j];}relax(s,zz,cc);}}
  for(int k=0;k<ns;++k){int s=-1;double best=1-1e-8;for(int j=0;j<ns;++j)if(!done[j]&&d[j]<best){best=d[j];s=j;}if(s<0)break;done[s]=1;
   for(int i=0;i<nw;++i){int t=tr[s*n+words[i]];if(t==-1)continue;Mask z=path[s];double c=d[s];if(i>=nf&&!z.has(i-nf)){z.put(i-nf);c+=cost[i];}relax(t,z,c);}}
 }
 sort(hits.begin(),hits.end(),[](auto&a,auto&b){if(abs(a.cost-b.cost)>1e-10)return a.cost<b.cost;return a.supp.size()<b.supp.size();});int k=min(maxout,(int)hits.size());for(int i=0;i<k;++i)for(int j=0;j<W;++j)out[i*W+j]=hits[i].supp.w[j];return k;
}
