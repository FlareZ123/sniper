// Exact necessary character gate for selected A240 high-support cores.
// Sorted left keys contain all admissible halves. Bloom filters only reject
// when a required bit is absent. Any raw key equality retains the target.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint64_t;
U mod;int A,cap,k,a,b,lim;std::vector<U> targets,logs,L;std::vector<int> ss,ps;
std::vector<U> bloom;std::vector<size_t>B;constexpr unsigned SHIFT=44,BUCKETS=1<<18;
uint64_t rights,hits;std::vector<U> matches;
U add(U x,U y){U z=x+y;return z>=mod?z-mod:z;}
U sub(U x,U y){return x>=y?x-y:mod-(y-x);}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
int mins(int i,int n){return i+n>(int)ss.size()?1000000:ps[i+n]-ps[i];}
void left(int i,int rem,int sum,U key){
 if(sum+mins(i,rem+b)>lim)return;
 if(!rem){L.push_back(key);return;}
 for(int j=i;j<(int)ss.size()&&sum+mins(j,rem+b)<=lim;++j)left(j+1,rem-1,sum+ss[j],add(key,logs[ss[j]]));
}
void right(int i,int rem,int sum,U key){
 if(sum+mins(i,rem)+ps[a]>lim)return;
 if(!rem){
  ++rights;
  for(size_t j=0;j<targets.size();++j){U x=sub(targets[j],key);U h=mix(x);U mask=(1ULL<<(h&63))|(1ULL<<((h>>6)&63));if((bloom[(h>>12)&(bloom.size()-1)]&mask)!=mask)continue;size_t z=x>>SHIFT;assert(z<BUCKETS);
  if(std::binary_search(L.begin()+B[z],L.begin()+B[z+1],x)){++hits;++matches[j];}}
  return;
 }
 for(int j=i;j<(int)ss.size()&&sum+mins(j,rem)+ps[a]<=lim;++j)right(j+1,rem-1,sum+ss[j],add(key,logs[ss[j]]));
}
int main(int argc,char**argv){
 int nt;std::cin>>mod>>nt>>A;assert(mod==4266187969066276661ULL&&A==240&&nt>0);targets.resize(nt);logs.resize(A);for(U&t:targets){std::cin>>t;assert(t<mod);}for(int s=1;s<A;++s){std::cin>>logs[s];assert(logs[s]<mod);if(s%11)ss.push_back(s);else assert(!logs[s]);}assert(std::cin&&ss.size()==218);
 ps.push_back(0);for(int s:ss)ps.push_back(ps.back()+s);
 assert(argc==4);cap=std::stoi(argv[1]);int lo=std::stoi(argv[2]),hi=std::stoi(argv[3]);assert(7<=lo&&lo<=hi&&hi<218&&121*(hi+1)+ps[hi+1]>cap);
 for(k=lo;k<=hi;++k){a=k/2;b=k-a;lim=cap-121*k;L.clear();left(0,a,0,0);std::sort(L.begin(),L.end());B.assign(BUCKETS+1,0);for(U x:L)++B[1+(x>>SHIFT)];for(int j=1;j<=BUCKETS;++j)B[j]+=B[j-1];assert(B.back()==L.size());
 size_t n=1;while(n*64<12*L.size())n*=2;bloom.assign(n,0);for(U x:L){U h=mix(x);bloom[(h>>12)&(n-1)]|=(1ULL<<(h&63))|(1ULL<<((h>>6)&63));}
 rights=hits=0;matches.assign(nt,0);right(a,b,0,0);std::cout<<"cap="<<cap<<" k="<<k<<" lim="<<lim<<" left="<<L.size()<<" right="<<rights<<" raw_hits="<<hits<<" targets";for(size_t j=0;j<targets.size();++j)std::cout<<' '<<targets[j]<<':'<<matches[j];std::cout<<std::endl;
 }
}
