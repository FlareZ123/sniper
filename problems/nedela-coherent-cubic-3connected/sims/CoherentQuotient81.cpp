// Exact finite-state certificate for coherent partitions of 3-sums of K4,
// K3,3, cube and Wagner graphs. C++17; no random search or input.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <utility>
#include <vector>
#include <algorithm>
using namespace std;
using Mask = uint64_t;
using Key = pair<Mask,Mask>; // stable (including coherent), coherent
struct State { array<int,3> lab; int closed, surplus, blocks; };
vector<State> states;
int ids[4][4][4][2][2];
int findroot(int* p,int u){while(p[u]!=u)u=p[u];return u;}
int id(array<int,3> a,int closed,int surplus){int m[3]={-1,-1,-1},next=0;for(int& x:a)if(x>=0){if(m[x]<0)m[x]=next++;x=m[x];}int i=ids[a[0]+1][a[1]+1][a[2]+1][closed][surplus];assert(i>=0);return i;}
void init(){for(int a=-1;a<=0;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=2;c++){
 array<int,3> x{a,b,c};int next=0;bool ok=true;for(int j:x)if(j>=0){if(j>next)ok=false;if(j==next)next++;}if(!ok)continue;
 for(int l=0;l<=1;l++)for(int k=0;k<=1;k++){ids[a+1][b+1][c+1][l][k]=int(states.size());states.push_back({x,l,k,next});}}
 assert(states.size()==60);
}
// gluing two abstract states along corresponding ports
int glueState(int i,int j){auto a=states[i],b=states[j];int k=a.surplus+b.surplus,c=a.closed+b.closed;if(k>1||c>2)return 0;int n=a.blocks+b.blocks,p[6];iota(p,p+n,0);
 for(int s=0;s<3;s++){int u=a.lab[s],v=b.lab[s];if(u<0&&v<0){if(++k>1)return 0;}else if(u>=0&&v>=0){u=findroot(p,u);v=findroot(p,v+a.blocks);if(u==v)return 0;p[u]=v;}}
 for(int u=0;u<n;u++)c+=(p[u]==u);
 if(c==1)return 2;
 if(c==2&&k==0)return 1;
 return 0;
}
Key contribution[60];
Key key(Mask a){Key out{};for(;a;a&=a-1){auto z=contribution[__builtin_ctzll(a)];out.first|=z.first;out.second|=z.second;}return out;}
int glue(Mask a,Mask b){int ans=0;for(;a;a&=a-1)for(Mask v=b;v;v&=v-1){ans=max(ans,glueState(__builtin_ctzll(a),__builtin_ctzll(v)));if(ans==2)return 2;}return ans;}
Mask permute(Mask a,array<int,3> p){Mask out=0;for(;a;a&=a-1){auto s=states[__builtin_ctzll(a)];out|=Mask(1)<<id({s.lab[p[0]],s.lab[p[1]],s.lab[p[2]]},s.closed,s.surplus);}return out;}
// These are abstract representatives, not asserted to be full physical
// signatures. Their context keys, not individual states, are the invariant.
const vector<Mask> reps={
 0x1000000001ULL,0x101001002ULL,0x1002002001ULL,0x2001001002ULL,
 0x2002001ULL,0x2100000002ULL,0x2001000002ULL,0x2000001002ULL,
 0x2ULL,0x200000000ULL,0x2000000ULL,0x2000ULL,0x2002000ULL,
 0x0ULL,0x2000000002ULL
};
struct Edge{int a,p,b,q;};
struct Atom{int n;vector<Edge> edges;array<pair<int,int>,3> ports;string name;};
Atom makeAtom(int n,vector<pair<int,int>> e,int r,string name){vector<vector<int>> adj(n);for(auto[u,v]:e){adj[u].push_back(v);adj[v].push_back(u);}for(auto& x:adj){assert(x.size()==3);sort(x.begin(),x.end());}vector<int> mp(n);for(int i=0,k=0;i<n;i++)if(i!=r)mp[i]=k++;
 Atom A{n-1,{}, {},name};for(auto[u,v]:e){if(u==r||v==r)continue;A.edges.push_back({mp[u],int(find(adj[u].begin(),adj[u].end(),v)-adj[u].begin()),mp[v],int(find(adj[v].begin(),adj[v].end(),u)-adj[v].begin())});}for(int i=0;i<3;i++){int u=adj[r][i];A.ports[i]={mp[u],int(find(adj[u].begin(),adj[u].end(),r)-adj[u].begin())};}return A;}
vector<Atom> atoms(){vector<Atom> out;vector<pair<int,int>> e;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)e.emplace_back(i,j);out.push_back(makeAtom(4,e,0,"K4"));e.clear();
 for(int i=0;i<3;i++)for(int j=3;j<6;j++)e.emplace_back(i,j);out.push_back(makeAtom(6,e,0,"K33"));e.clear();
 for(int i=0;i<8;i++)for(int j=0;j<3;j++)if(i<(i^(1<<j)))e.emplace_back(i,i^(1<<j));out.push_back(makeAtom(8,e,0,"cube"));e.clear();
 for(int i=0;i<8;i++)e.emplace_back(i,(i+1)%8);for(int i=0;i<4;i++)e.emplace_back(i,i+4);out.push_back(makeAtom(8,e,0,"Wagner"));return out;}
Mask combine(const Atom&A,const vector<int>& is){int ds[24],cnt=0,cl=0,k=0,lab[7][3];assert(A.n<=7);
 for(int i=0;i<A.n;i++){const auto&s=states[is[i]];cl+=s.closed;k+=s.surplus;if(cl>1||k>1)return 0;for(int j=0;j<3;j++)lab[i][j]=(s.lab[j]<0?-1:cnt+s.lab[j]);for(int j=0;j<s.blocks;j++)ds[cnt+j]=cnt+j;cnt+=s.blocks;}
 for(auto e:A.edges){int a=lab[e.a][e.p],b=lab[e.b][e.q];if(a<0&&b<0){if(++k>1)return 0;}else if(a>=0&&b>=0){a=findroot(ds,a);b=findroot(ds,b);if(a==b)return 0;ds[a]=b;}}
 array<int,3> out;int used[24]={};for(int i=0;i<3;i++){auto[u,p]=A.ports[i];out[i]=lab[u][p];if(out[i]>=0){out[i]=findroot(ds,out[i]);used[out[i]]=1;}}
 for(int i=0;i<cnt;i++)if(ds[i]==i&&!used[i])if(++cl>1)return 0;
 int remap[24];fill(remap,remap+cnt,-1);int next=0;for(int&x:out)if(x>=0){if(remap[x]<0)remap[x]=next++;x=remap[x];}
 return Mask(1)<<id(out,cl,k);
}
Mask compose(const Atom&A,const vector<Mask>& in){vector<int> is(A.n);Mask out=0;auto go=[&](auto&& self,int i,int cl,int k)->void{if(i==A.n){out|=combine(A,is);return;}for(Mask u=in[i];u;u&=u-1){int s=__builtin_ctzll(u);if(cl+states[s].closed>1||k+states[s].surplus>1)continue;is[i]=s;self(self,i+1,cl+states[s].closed,k+states[s].surplus);}};go(go,0,0,0);return out;}
int main(){init();for(int i=0;i<60;i++)for(int j=0;j<60;j++){int g=glueState(i,j);if(g)contribution[i].first|=Mask(1)<<j;if(g==2)contribution[i].second|=Mask(1)<<j;}
 set<Key> keys;for(Mask a:reps)keys.insert(key(a));assert(keys.size()==15);assert(keys.count(Key{}));
 Mask base=(Mask(1)<<id({-1,-1,-1},0,0))|(Mask(1)<<id({0,0,0},0,0));assert(keys.count(key(base)));
 for(Mask a:reps){array<int,3> p{0,1,2};do{assert(keys.count(key(permute(a,p))));}while(next_permutation(p.begin(),p.end()));for(Mask b:reps)assert(glue(a,b)!=1);}
 cout<<"15 distinct keys; base, 90 port permutations, 225 gluing pairs passed\n";
 Mask k0=0;for(int i=0;i<60;i++)if(states[i].surplus==0)k0|=Mask(1)<<i;
 uint64_t expected[4]={1664,155648,13107200,13107200};int ai=0;
 for(auto A:atoms()){vector<Mask> in(A.n);uint64_t tests=0;auto go=[&](auto&& self,int i,int forced)->void{if(i==A.n){++tests;auto k=key(compose(A,in));if(!keys.count(k)){cerr<<"NEW KEY "<<A.name<<" "<<hex<<k.first<<" "<<k.second<<dec<<"\n";abort();}return;}for(Mask a:reps){if(!a)continue;int f=forced+((a&k0)==0);if(f>1)continue;in[i]=a;self(self,i+1,f);}};go(go,0,0);assert(tests==expected[ai++]);cout<<A.name<<" "<<tests<<" nontrivial tuples passed\n"<<flush;}
 cout<<"CERTIFIED\n";
}
