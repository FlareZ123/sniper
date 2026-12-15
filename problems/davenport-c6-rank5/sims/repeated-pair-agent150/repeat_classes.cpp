// Independent enumeration of projected zero-free seven-term sequences in F3^4.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
#include <vector>
using namespace std;constexpr int V=81;int A[V][V],neg[V],D[V][V];bool bad[V];using Triple=array<int,3>;using Seq=array<int,7>;
vector<array<int,V>> perms;set<Triple> seen;map<pair<int,int>,int> counts;
void prep(){for(int a=0;a<V;a++)for(int b=0;b<V;b++){int s=0,d=0;for(int p=1;p<V;p*=3){s+=p*((a/p+b/p)%3);d+=(a/p%3)*(b/p%3);}A[a][b]=s;D[a][b]=d%3;if(!s)neg[a]=b;}for(int a=0;a<V;a++){bad[a]=true;for(int p=1;p<V;p*=3)if(a/p%3==1)bad[a]=false;}array<int,4> p={1,3,9,27};do{array<int,V>f;for(int a=0;a<V;a++){int s=0,k=1;for(int v:p){s+=(a/k%3)*v;k*=3;}f[a]=s;}perms.push_back(f);}while(next_permutation(p.begin(),p.end()));assert(perms.size()==24);}
Seq seq(Triple e){return {1,3,9,27,e[0],e[1],e[2]};}
void mark(Triple e){auto s=seq(e);for(int m=0;m<128;m++)if(__builtin_popcount(unsigned(m))==4){array<int,V> inv;inv.fill(-1);array<int,V> v{};int n=1;inv[0]=0;bool ok=true;for(int i=0;i<7&&ok;i++)if(m>>i&1){for(int j=0;j<n;j++){int x=A[v[j]][s[i]],y=A[x][s[i]];if(inv[x]!=-1||inv[y]!=-1){ok=false;break;}v[j+n]=x;v[j+2*n]=y;inv[x]=j+n;inv[y]=j+2*n;}n*=3;}if(!ok)continue;assert(n==V);Triple t;int k=0;for(int i=0;i<7;i++)if(!(m>>i&1))t[k++]=inv[s[i]];for(auto&f:perms){Triple z={f[t[0]],f[t[1]],f[t[2]]};sort(z.begin(),z.end());seen.insert(z);}}assert(seen.count(e));}
int main(){prep();long long normalized=0,orbs=0,kept=0;for(int x=1;x<V;x++)for(int y=x;y<V;y++)for(int z=y;z<V;z++){Triple e{x,y,z};bool ok=true;for(int m=1;m<8;m++){int t=0;for(int i=0;i<3;i++)if(m>>i&1)t=A[t][e[i]];if(bad[t]){ok=false;break;}}if(!ok)continue;normalized++;if(seen.count(e))continue;mark(e);orbs++;auto s=seq(e);array<int,V> q{},t{};q[0]=1;for(int a:s){for(int i=0;i<V;i++)t[i]=(q[i]+3-q[A[i][neg[a]]])%3;q=t;}int l=0;for(int p=1;p<V;p*=3)l+=p*((q[p]+2)%3);assert(l);for(int i=0;i<V;i++)assert(q[i]==(1+D[l][i])%3);int outside=0;vector<int>B;for(int a:s)if(D[l][a])outside++;else B.push_back(a);int r=0;set<int> span{0};for(int b:B){auto t=span;for(int a:t)span.insert(A[a][b]),span.insert(A[a][neg[b]]);}for(int n=span.size();n>1;n/=3)r++;counts[{outside,r}]++;
 if(outside>=5&&r==7-outside){cout<<x<<' '<<y<<' '<<z<<" outside "<<outside<<" kernel_rank "<<r<<'\n';kept++;}}
 assert(normalized==(long long)seen.size());cout<<"TOTAL normalized "<<normalized<<" orbits "<<orbs<<" kept "<<kept<<'\n';for(auto&[p,c]:counts)cout<<"COUNT "<<p.first<<' '<<p.second<<' '<<c<<'\n';assert(kept==28);}
