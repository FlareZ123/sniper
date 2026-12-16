// Independent targeted exact cover of C5 x P5 into seven ordinary alliances.
// g++ -O3 -std=c++17 cylinder25-count-agent25.cpp -o /tmp/cyl25 && /tmp/cyl25
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <algorithm>
using U=uint32_t;using I=uint64_t;
const int m=5,n=5,N=m*n;const U full=(1u<<N)-1, B=((1u<<m)-1)|(((1u<<m)-1)<<((n-1)*m));
U adj[N]; int need[N]; std::vector<U> cs[N]; std::vector<uint8_t> good(size_t(full)+1);std::unordered_map<uint64_t,std::pair<I,I>> memo;
int pc(U x){return __builtin_popcount(x);}int ctz(U x){return __builtin_ctz(x);}
bool feasible(U s){for(U a=s;a;a&=a-1){int v=ctz(a);if(pc(adj[v]&s)<need[v])return false;}return true;}
std::pair<I,I> count(U s,int k){if(!s)return {k==0,0};if(k<=0||pc(s)<2*k||4*k>pc(s)+2*(pc(s&B)/2)||!feasible(s))return {0,0};uint64_t key=uint64_t(s)|(uint64_t(k)<<N);auto it=memo.find(key);if(it!=memo.end())return it->second;int j=-1,slack=10;for(U a=s;a;a&=a-1){int v=ctz(a),d=pc(adj[v]&s)-need[v];if(d<slack){j=v;slack=d;}}
 std::pair<I,I> ans{0,0};int maxsize=pc(s)-2*(k-1);auto tryc=[&](U c){if(pc(c)>maxsize)return;auto q=count(s^c,k-1);ans.first+=q.first;bool f=false;for(int y=1;y<n;y+=2)if(((c>>(y*m))&((1u<<m)-1))==((1u<<m)-1))f=true;ans.second+=f?q.first:q.second;};
 U bit=1u<<j, rest=s^bit;if(pc(rest)<22 && (1u<<pc(rest))<cs[j].size()*2){for(U t=rest;;t=(t-1)&rest){U c=t|bit;if(good[c])tryc(c);if(!t)break;}}else for(U c:cs[j]){if(pc(c)>maxsize)break;if((s&c)==c)tryc(c);}memo[key]=ans;return ans;}
int main(){for(int y=0;y<n;++y)for(int x=0;x<m;++x){int v=y*m+x;adj[v]=(1u<<(y*m+(x+1)%m))|(1u<<(y*m+(x+m-1)%m));if(y)adj[v]|=1u<<(v-m);if(y+1<n)adj[v]|=1u<<(v+m);need[v]=pc(adj[v])/2;}
 // A class of size 2 or 3 must be wholly on a boundary: C5 x P5 is triangle-free, and a three-vertex path cannot have an interior leaf or an interior center joined to two boundary vertices. Thus 4k <= |s| + 2 floor(|s intersect B|/2) is necessary.
 size_t countsets=0;for(U s=1;s<=full;++s){if(!feasible(s))continue;U seen=0,todo=s&-s;while(todo){U bit=todo&-todo;todo^=bit;seen|=bit;todo|=adj[ctz(bit)]&s&~seen;}if(seen!=s)continue;good[s]=1;++countsets;for(U a=s;a;a&=a-1)cs[ctz(a)].push_back(s);}for(auto& c:cs)std::sort(c.begin(),c.end(),[](U a,U b){return pc(a)<pc(b);});std::cerr<<"connected classes "<<countsets<<"\n";auto q=count(full,7);std::cout<<q.first<<" "<<q.second<<" states "<<memo.size()<<"\n";assert(q.first==1325&&q.second==1200);}
