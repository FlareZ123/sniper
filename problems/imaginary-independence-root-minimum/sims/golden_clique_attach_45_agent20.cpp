#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include <string>
#include <cassert>
using namespace std;
namespace prune {
void run(){int B,K,d,A,Q;int32_t cap;cin>>B>>K>>d>>A>>Q>>cap;assert(cap>=0&&cap<1000000000);struct Col{int z,h;int32_t s;};vector<Col>C(A);for(auto&c:C){cin>>c.z>>c.h>>c.s;assert(c.s>=0&&c.s<=cap&&c.z>=0&&c.h>=0);}struct Query{int z,h;int32_t s;};vector<Query>queries(Q);for(auto&x:queries)cin>>x.z>>x.h>>x.s;const int L=K+1;const int32_t INF=1000000000;vector<int32_t>dp((B+1)*L,INF),nd(dp.size());dp[0]=0;vector<Col>unique=C;sort(unique.begin(),unique.end(),[](auto a,auto b){return a.z!=b.z?a.z<b.z:a.h!=b.h?a.h<b.h:a.s<b.s;});unique.erase(std::unique(unique.begin(),unique.end(),[](auto a,auto b){return a.z==b.z&&a.h==b.h;}),unique.end());for(int k=0;k<d-1;k++){fill(nd.begin(),nd.end(),INF);for(auto [z,h,s]:unique){for(int j=z;j<=B;j++){auto*src=&dp[(j-z)*L];auto*dst=&nd[j*L+h];for(int i=0;i<L-h;i++)dst[i]=min(dst[i],src[i]+s);}}swap(dp,nd);}vector<bool>alive(A);for(int j=0;j<Q;j++){auto q=queries[j];int count=0;cout<<j;for(int i=0;i<A;i++){auto [z,h,s]=C[i];if(z<=q.z&&h<=q.h&&s+dp[(q.z-z)*L+q.h-h]<=q.s){alive[i]=true;count++;cout<<" "<<i;}}cout<<"\n";}}
}
namespace mitm {
using V=array<int,4>;struct Hash{size_t operator()(const V&v)const{uint64_t x=0x9e3779b97f4a7c15ULL;for(int a:v){x^=uint32_t(a)+0x9e3779b97f4a7c15ULL+(x<<6)+(x>>2);}return x;}};struct Atom{V v;int s,z;};int N,d,B,b;V target;vector<Atom>C;unordered_map<V,vector<int>,Hash>M;vector<int>stack1;uint64_t lcount=0,rcount=0;bool found=false;
void search(int remain,int i,V v,int s,int z,bool left){if(!remain){if(left){lcount++;M.try_emplace(v,stack1);}else{rcount++;V want;for(int j=0;j<4;j++)want[j]=target[j]-v[j];auto it=M.find(want);if(it!=M.end()){found=true;cout<<"WITNESS";for(int j:it->second)cout<<" "<<j;for(int j:stack1)cout<<" "<<j;cout<<"\n";}}return;}for(int k=i;k<N&&!found;k++){auto a=C[k];if(a.s>B-s||a.z>b-z)continue;V w;for(int j=0;j<4;j++)w[j]=v[j]+a.v[j];stack1.push_back(k);search(remain-1,k,w,s+a.s,z+a.z,left);stack1.pop_back();}}
void run(){cin>>N>>d>>B>>b;assert(N>=0&&d>=0&&d<=10&&B>=0&&B<1000000000&&b>=0);for(int&x:target)cin>>x;C.resize(N);for(auto&a:C){for(int&x:a.v){cin>>x;assert(x>-100000000&&x<100000000);}cin>>a.s>>a.z;assert(a.s>=0&&a.z>=0);}search(d/2,0,{},0,0,true);search(d-d/2,0,{},0,0,false);cout<<"COUNTS "<<lcount<<" "<<M.size()<<" "<<rcount<<" "<<found<<"\n";}
}
int main(int argc,char**argv){assert(argc==2);string mode=argv[1];if(mode=="prune")prune::run();else if(mode=="mitm")mitm::run();else return 1;}
