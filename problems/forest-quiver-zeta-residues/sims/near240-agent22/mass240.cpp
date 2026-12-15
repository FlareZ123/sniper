#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint64_t;
U mod;int A,cap,k,a,b,lim;std::vector<U> targets,logs;std::vector<int> ss,ps;
struct Left{U key,code;int sum,last;};
struct Rec{U key;uint32_t idx;uint16_t tid;};
std::vector<Left> L;std::vector<Rec> T;std::vector<uint32_t> B;
constexpr int SHIFT=44,BUCKETS=1<<18;
uint64_t rights,hits;
U add(U x,U y){U z=x+y;return z>=mod?z-mod:z;}
U sub(U x,U y){return x>=y?x-y:mod-(y-x);}
int mins(int i,int n){return i+n>(int)ss.size()?1000000:ps[i+n]-ps[i];}
void left(int i,int rem,int sum,U key,U code){
 if(sum+mins(i,rem+b)>lim)return;
 if(!rem){L.push_back({key,code,sum,i-1});return;}
 for(int j=i;j<(int)ss.size()&&sum+mins(j,rem+b)<=lim;++j)left(j+1,rem-1,sum+ss[j],add(key,logs[ss[j]]),(code<<8)|ss[j]);
}
void right(int i,int rem,int sum,U key,U code,int first){
 if(sum+mins(i,rem)+ps[a]>lim)return;
 if(!rem){
  ++rights;size_t z=key>>SHIFT;assert(z<BUCKETS);
  auto it=std::lower_bound(T.begin()+B[z],T.begin()+B[z+1],key,[](const Rec&r,U k){return r.key<k;});
  for(;it!=T.begin()+B[z+1]&&it->key==key;++it){auto &l=L[it->idx];if(l.last>=first||l.sum+sum>lim)continue;++hits;std::cout<<"MATCH "<<k<<" target "<<targets[it->tid]<<" sum "<<sum+l.sum<<" left "<<l.code<<" right "<<code<<'\n';}
  return;
 }
 for(int j=i;j<(int)ss.size()&&sum+mins(j,rem)+ps[a]<=lim;++j)right(j+1,rem-1,sum+ss[j],add(key,logs[ss[j]]),(code<<8)|ss[j],first<0?j:first);
}
int main(int argc,char**argv){
 int nt;std::cin>>mod>>nt>>A;assert(mod==4266187969066276661ULL&&A==240);targets.resize(nt);logs.resize(A);for(U&t:targets)std::cin>>t;
 for(int s=1;s<A;++s){std::cin>>logs[s];assert(logs[s]<mod);if(s%11)ss.push_back(s);else assert(!logs[s]);}assert(std::cin&&ss.size()==218&&nt==83);
 ps.push_back(0);for(int s:ss)ps.push_back(ps.back()+s);
 cap=argc>1?std::stoi(argv[1]):1300;assert(cap==1300&&11*121+ps[11]>cap);
 int lo=argc>2?std::stoi(argv[2]):7,hi=argc>3?std::stoi(argv[3]):10;assert(7<=lo&&lo<=hi&&hi<=10);
 for(k=lo;k<=hi;++k){a=k/2;b=k-a;lim=cap-121*k;L.clear();T.clear();left(0,a,0,0,0);assert(L.size()*targets.size()<UINT32_MAX);
  T.reserve(L.size()*targets.size());for(uint32_t i=0;i<L.size();++i)for(uint16_t j=0;j<targets.size();++j)T.push_back({sub(targets[j],L[i].key),i,j});
  std::sort(T.begin(),T.end(),[](const Rec&l,const Rec&r){return l.key<r.key;});B.assign(BUCKETS+1,0);for(auto&r:T)++B[1+(r.key>>SHIFT)];for(int j=1;j<=BUCKETS;++j)B[j]+=B[j-1];assert(B.back()==T.size());
  rights=hits=0;right(a,b,0,0,0,-1);std::cout<<"k="<<k<<" lim="<<lim<<" left="<<L.size()<<" table="<<T.size()<<" right="<<rights<<" hits="<<hits<<std::endl;
 }
}
