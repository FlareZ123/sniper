#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using S=array<int,7>;
struct F {int m,Q,poly; vector<vector<int>> M; vector<int> inv;
 F(int m_,int p):m(m_),Q(1<<m),poly(p),M(Q,vector<int>(Q)),inv(Q){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&Q)x^=p;}M[a][b]=z;}for(int a=1;a<Q;a++){for(int b=1;b<Q;b++)if(M[a][b]==1){assert(!inv[a]);inv[a]=b;}assert(inv[a]);}}
 int v(int a,int b){return a*Q+b;}
 int sm(int a,int x){return v(M[a][x/Q],M[a][x%Q]);}
 int det(int x,int y){return M[x/Q][y%Q]^M[x%Q][y/Q];}
 vector<S> reps(){set<S> all;for(int a=1;a<Q;a++)for(int b=a+1;b<Q;b++)for(int c=b+1;c<Q;c++)if(c!=(a^b)){S s{a,b,c,a^b,a^c,b^c,a^b^c};sort(s.begin(),s.end());all.insert(s);}assert(all.size()==size_t((int64_t(Q-1)*(Q-2)*(Q-4))/168));vector<S> R;while(!all.empty()){S s=*all.begin();assert(s[0]==1);R.push_back(s);for(int a=1;a<Q;a++){S t;for(int i=0;i<7;i++)t[i]=M[a][s[i]];sort(t.begin(),t.end());all.erase(t);}}return R;}
 array<int,3> basis(S s){int a=s[1],b=0;for(int c:s)if(c!=1&&c!=a&&c!=(a^1)){b=c;break;}assert(b);return {1,a,b};}
};

struct Local {vector<int> L,G; array<vector<int>,64> vals; array<vector<uint8_t>,64> good; uint64_t count=0; uint64_t nodes[7]={};};
int main(){F f(6,0x43);auto R=f.reps();auto trace=[&](int a){int t=0;for(int j=0;j<6;j++){t^=a;a=f.M[a][a];}assert(t<2);return t;};assert(R.size()==23);uint64_t countAll=0,nonAll=0;
for(int ti=0;ti<23;ti++){auto T=R[ti];int pi=-1;uint64_t dual=0;for(int x=1;x<64;x++){bool ok=1;for(int y:T)if(trace(f.M[x][y]))ok=0;if(ok)dual|=1ull<<x;}assert(__builtin_popcountll(dual)==7);for(int i=0;i<23;i++)for(int s=1;s<64;s++){uint64_t m=0;for(int x:R[i])m|=1ull<<f.M[s][x];if(m==dual)pi=i;}assert(pi>=0);auto [one,a,b]=f.basis(T);auto [o,u,v]=f.basis(R[pi]);int X[8]={0,f.v(1,0),f.v(0,1),f.v(1,1),f.v(a,b),f.v(a^1,b),f.v(a,b^1),f.v(a^1,b^1)};int pv[8]={0,1,u,1^u,v,1^v,u^v,1^u^v};cout<<"T "<<ti<<" P "<<pi<<" ("<<a<<","<<b<<";"<<u<<","<<v<<")\n";
bool subfield=all_of(T.begin(),T.end(),[&](int z){int w=z;for(int i=0;i<3;i++)w=f.M[w][w];return w==z;});if(subfield){assert(ti==22&&pi==22);cout<<"subfield: analytic proof\n";continue;}vector<Local> loc(8);for(int x=1;x<=2;x++){auto& l=loc[x];int sh[8];for(int i=0;i<8;i++)sh[i]=f.det(X[x],X[i]);uint64_t bad[7]={};int c1[7],c2[7],n=0;bool seen[8]={};for(int i=1;i<8;i++)for(int j=i+1;j<8;j++){int w=(bool(i&1)&&bool(j&2))^(bool(i&2)&&bool(j&1));w|=2*((bool(i&1)&&bool(j&4))^(bool(i&4)&&bool(j&1)));w|=4*((bool(i&2)&&bool(j&4))^(bool(i&4)&&bool(j&2)));assert(w);if(seen[w])continue;seen[w]=1;c1[n]=(w&1?1:0)^(w&4?v:0);c2[n]=(w&2?1:0)^(w&4?u:0);for(int r:sh)for(int s:sh)bad[n]|=1ull<<(f.M[pv[i]][r]^f.M[pv[j]][s]);n++;}assert(n==7);for(int A=0;A<64;A++)for(int B=0;B<64;B++){bool ok=1;for(int i=0;i<7;i++)if((bad[i]>>(f.M[c1[i]][A]^f.M[c2[i]][B]))&1){ok=0;break;}if(ok)l.L.push_back(A*64+B);}set<int> G;for(int s:sh)for(int t:sh)for(int r:sh)G.insert(f.v(s^f.M[u][r],t^f.M[v][r]));l.G.assign(G.begin(),G.end());
for(int z=1;z<64;z++){l.good[z].resize(4096);for(int w:l.L){int y=f.sm(z,w);l.good[z][y]=1;l.vals[z].push_back(y);}}for(int w:l.L)for(int g:l.G)assert(l.good[1][w^g]);
// DFS normalized at z=1 by scalar gauge; exact additive maps.
array<int,64> tab{};array<int,6> cols{};uint64_t non=0;auto dfs=[&](auto&&self,int k)->void{l.nodes[k]++;if(k==6){l.count++;bool scalar=1;for(int i=1;i<6;i++)if(cols[i]!=f.sm(1<<i,cols[0]))scalar=0;if(!scalar)non++;return;}int b=1<<k;for(int v:l.vals[b]){if(!k){bool rep=1;for(int g:l.G)if((v^g)<v){rep=0;break;}if(!rep)continue;}bool ok=1;for(int r=1;r<b;r++)if(!l.good[b^r][v^tab[r]]){ok=0;break;}if(!ok)continue;for(int r=0;r<b;r++)tab[b^r]=v^tab[r];cols[k]=v;self(self,k+1);}};dfs(dfs,0);cout<<" x "<<x<<" L "<<l.L.size()<<" G "<<l.G.size()<<" normalized "<<l.count<<" non "<<non<<" nodes ";for(int k=1;k<=6;k++)cout<<l.nodes[k]<<",";cout<<endl;assert(!non);assert(l.count*l.G.size()==l.L.size());countAll+=l.count;nonAll+=non;
}
}cout<<"TOTAL normalized="<<countAll<<" non="<<nonAll<<"\n";assert(countAll==287&&!nonAll);}
