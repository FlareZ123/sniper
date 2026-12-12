#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
struct Solver{
 int k,L,mul; int plus[64][64],neg[64],ord[64],cap[64]; U bit[64];
 vector<int> seed,choices; unordered_set<string> memo; vector<int> witness; long long seeds=0,nodes=0; bool open=false; long long maxnodes=100000000;
 Solver(int K,int N,int M):k(K),L(N),mul(M){for(int x=0;x<64;x++){bit[x]=1ull<<x;neg[x]=(8-x%8)%8+8*((8-x/8)%8);ord[x]=1;for(int y=0;y<64;y++)plus[x][y]=(x%8+y%8)%8+8*((x/8+y/8)%8);cap[x]=(x==neg[x]?mul:2*mul);}for(int x=0;x<64;x++){int y=x;while(y){y=plus[y][y];ord[x]*=2;}}}
 U shift(U a,int x){U b=0;while(a){int y=__builtin_ctzll(a);a&=a-1;b|=bit[plus[x][y]];}return b;}
 bool zsf(U a,int x){return !(a&bit[neg[x]]);}
 int sizebound(const array<int,64>&u){int total=0;for(int x=1;x<64;x++)if(x<=neg[x])total+=min(cap[x],u[x]+(x==neg[x]?0:u[neg[x]]));return total;}
 bool find(const array<int,64>&u,int d,U a,int i,vector<int>&w,array<int,64>&counts){if(d==k+1)return true;for(int j=i;j<(int)choices.size();j++){int x=choices[j];if(counts[x]>=u[x]||counts[x]+(x==neg[x]?0:counts[neg[x]])>=cap[x]||!zsf(a,x))continue;w.push_back(x);counts[x]++;if(find(u,d+1,a|shift(a,x),j,w,counts))return true;counts[x]--;w.pop_back();}return false;}
 bool branch(array<int,64> u,array<int,64> lower){
 int forced=0;for(int x:choices)forced+=lower[x];if(forced>L)return false;
 for(int x:choices){int y=neg[x];if(x!=y)u[x]=min(u[x],cap[x]-lower[y]);if(u[x]<lower[x])return false;}
 if(sizebound(u)<L)return false;
 string key;key.reserve(choices.size());for(int x:choices)key.push_back(char(5*u[x]+lower[x]));if(memo.count(key))return false;
 if(++nodes>maxnodes){open=true;return true;}vector<int>w;array<int,64>cnt{};
 if(find(lower,0,1,0,w,cnt))return false;w.clear();cnt.fill(0);
 if(!find(u,0,1,0,w,cnt)){cout<<"OPEN pool ";for(int x:choices)if(u[x])cout<<x<<":"<<u[x]<<" ";cout<<" seed ";for(int x:seed)cout<<x<<" ";cout<<endl;return true;}
 vector<int> xs;for(int x:w)if(std::find(xs.begin(),xs.end(),x)==xs.end())xs.push_back(x);
 sort(xs.begin(),xs.end(),[&](int a,int b){return u[a]-cnt[a]>u[b]-cnt[b];});
 for(int x:xs){int old=u[x],v=cnt[x]-1;if(v>=lower[x]){u[x]=v;if(branch(u,lower))return true;u[x]=old;}lower[x]=max(lower[x],cnt[x]);}
 memo.insert(key);return false;
 }
 bool test(U a){seeds++;array<int,64>u{},lower{};for(int x:seed)lower[x]++;for(int x=1;x<64;x++)if((a&bit[neg[x]])!=0)u[x]=cap[x];else u[x]=lower[x]; // only negative nonempty subset sums or already selected seed occurrences
 if(sizebound(u)<L)return false;choices.clear();memo.clear();for(int x=1;x<64;x++)if(u[x])choices.push_back(x);
 // Order high-order elements first, then larger capacities, to find small blocking witnesses.
 sort(choices.begin(),choices.end(),[&](int a,int b){return ord[a]!=ord[b]?ord[a]>ord[b]:u[a]>u[b];});
 return branch(u,lower);
 }
 bool walk(int lim,int last,U a){if(test(a))return true;if((int)seed.size()==k)return false;for(int x=last;x<64;x++){if(ord[x]>lim||!zsf(a,x))continue;int n=count(seed.begin(),seed.end(),x),p=x==neg[x]?0:count(seed.begin(),seed.end(),neg[x]);if(n+p>=cap[x])continue;seed.push_back(x);if(walk(lim,x,a|shift(a,x)))return true;seed.pop_back();}return false;}
 bool solve(){for(int o:{2,4,8}){int x=8/o;seed={x};if(walk(o,1,1|bit[x]))return true;}return false;}
};
int main(int argc,char**argv){assert(argc==4);Solver s(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]));bool b=s.solve();cout<<"k "<<s.k<<" L "<<s.L<<" multiplicity "<<s.mul<<" seeds "<<s.seeds<<" nodes "<<s.nodes<<" "<<(b?"OPEN":"CLOSED")<<endl;return b;}
