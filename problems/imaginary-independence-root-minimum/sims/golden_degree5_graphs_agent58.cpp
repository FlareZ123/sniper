#include <cstdint>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using A=array<int,10>;
int pc(int a){return __builtin_popcount((unsigned)a);}
A adj(int n,U z){A a{};int j=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,j++)if(z>>j&1){a[u]|=1<<v;a[v]|=1<<u;}return a;}
U code(int n,const A&a,const vector<int>&p){int j=0;U z=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,j++)if(a[p[u]]>>p[v]&1)z|=U(1)<<j;return z;}
U canon(int n,const A&a){vector<int>p(n);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int u,int v){return pc(a[u])!=pc(a[v])?pc(a[u])<pc(a[v]):u<v;});vector<pair<int,int>>gs;for(int i=0;i<n;){int j=i+1;while(j<n&&pc(a[p[j]])==pc(a[p[i]]))j++;gs.emplace_back(i,j);i=j;}U z=~U(0);auto rec=[&](auto&&self,int g)->void{if(g==(int)gs.size()){z=min(z,code(n,a,p));return;}auto[i,j]=gs[g];do{self(self,g+1);}while(next_permutation(p.begin()+i,p.begin()+j));};rec(rec,0);return z;}
int main(int argc,char**argv){assert(argc==2);int N=stoi(argv[1]);assert(N>=1&&N<=9);set<U>cur{0};for(int n=1;n<=N;n++){set<U>next;for(U e:cur){A a=adj(n-1,e);for(int mask=0;mask<(1<<(n-1));mask++){if(pc(mask)>5)continue;a[n-1]=mask;for(int u=0;u<n-1;u++){a[u]&=~(1<<(n-1));if(mask>>u&1)a[u]|=1<<(n-1);}int D=0;for(int u=0;u<n;u++)D=max(D,pc(a[u]));if(D>5)continue;next.insert(canon(n,a));}}cur=move(next);cerr<<n<<" graphs "<<cur.size()<<endl;}for(U z:cur)cout<<z<<'\n';}
