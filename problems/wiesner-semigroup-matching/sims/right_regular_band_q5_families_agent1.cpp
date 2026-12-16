#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int Q=5,N=1<<Q;
vector<array<int,N>> perms;
unordered_set<Mask> seen;
uint64_t leaves=0,valid=0;
vector<Mask> reps;
Mask permute(Mask m,const array<int,N>&p){Mask t=0;while(m){int i=countr_zero(m);m&=m-1;t|=Mask(1)<<p[i];}return t;}
void handle(Mask m){++leaves;if(popcount(m)<8)return;array<int,Q> ts{};for(int i=0;i<Q;++i){Mask l=m;bool found=false;int t=0;while(l){int x=countr_zero(l);l&=l-1;if(!(x&(1<<i))){found=true;t|=x;}}if(!found)return;for(int j=0;j<i;++j)if(ts[j]==t)return;ts[i]=t;}++valid;if(seen.count(m))return;Mask c=m;for(auto&p:perms){Mask t=permute(m,p);seen.insert(t);c=min(c,t);}reps.push_back(c);}
// Numeric order suffices: x|y>=x,y, strictly if incomparable.
void dfs(int i,Mask m){if(i<0){handle(m);return;}dfs(i-1,m);Mask l=m;while(l){int y=countr_zero(l);l&=l-1;int z=y|i;if(!(m&(Mask(1)<<z)))return;}dfs(i-1,m|(Mask(1)<<i));}
int main(){array<int,Q> p={0,1,2,3,4};do{array<int,N> a{};for(int i=0;i<N;++i)for(int j=0;j<Q;++j)if(i&(1<<j))a[i]|=1<<p[j];perms.push_back(a);}while(next_permutation(p.begin(),p.end()));dfs(N-2,Mask(1)<<(N-1));sort(reps.begin(),reps.end());cerr<<"top families="<<leaves<<" valid="<<valid<<" orbits="<<reps.size()<<" covered="<<seen.size()<<'\n';for(Mask m:reps)cout<<m<<'\n';}
