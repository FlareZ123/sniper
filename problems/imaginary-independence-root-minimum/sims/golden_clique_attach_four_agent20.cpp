// Exact consistent-membership support oracle and bounded atom enumeration.
// Input rows: r L0 L1 L2 L3 m; m=0 only computes minimum, m>0 lists eligible residues.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <tuple>
#include <string>
using namespace std; using I=__int128_t; using V=array<I,4>;
I plusI(I a,I b){I z; if(__builtin_add_overflow(a,b,&z))abort();return z;}
I timesI(I a,I b){I z; if(__builtin_mul_overflow(a,b,&z))abort();return z;}
I negI(I a){return timesI(a,-1);}
I pow5[51];V F[6][51];I f[6][51],mn[6][51][51];
int r,p,ds[5];vector<vector<int>>sh[6];vector<int>cl;
int pop[32],tmp[5][32],u[32];I best;int bestp;vector<int>bestcl,bestu;
uint64_t nodes=0,leaves=0,profiles=0;bool got,en=false;I T,cap;V ordinary[6][51];
map<pair<int,array<long long,4>>,vector<int>>atoms;
V add(V v,V w){for(int i=0;i<4;i++)v[i]=plusI(v[i],w[i]);return v;}
V X(V v){return {negI(v[3]),v[0],plusI(v[1],timesI(-3,v[3])),v[2]};}
V mul(V v,V w){V z{};for(I a:w){for(int i=0;i<4;i++)z[i]=plusI(z[i],timesI(a,v[i]));v=X(v);}return z;}
I dot(V v,V w){I z=0;for(int i=0;i<4;i++)z=plusI(z,timesI(v[i],w[i]));return z;}
void print(I a){if(a<0){cout<<'-';a=negI(a);}if(a>=10)print(a/10);cout<<int(a%10);}
// u[mask] is the exact union of assigned missing-neighbor sets in mask.
// For a partially assigned clique, future sets can only enlarge that union,
// by at most the sum of their sizes. Every clique has union deficit >= its order.
bool bound(int k){
 I z=0;int done=(1<<k)-1;
 for(int c:cl){int j=__builtin_popcount((unsigned)c),a=u[c&done],b=a;
  for(int i=k;i<p;i++)if(c>>i&1){a=max(a,ds[i]);b+=ds[i];}
  a=max(a,j);b=min(b,r);if(a>b)return false;
  z=plusI(z,mn[j][a][b]);
 }
 if(en){
  if(plusI(z,timesI(T,p))>cap)return false;
  if(k==p){
   V v{};for(int c:cl)v=add(v,ordinary[__builtin_popcount((unsigned)c)][u[c]]);
   array<long long,4>vv{};for(int i=0;i<4;i++){vv[i]=(long long)v[i];assert(v[i]==vv[i]);}
   vector<int>data={int(cl.size())};for(int c:cl){data.push_back(c);data.push_back(u[c]);}
   for(int i=0;i<(1<<p);i++)data.push_back(pop[i]);
   atoms.try_emplace({p,vv},data);leaves++;return false;
  }
  return true;
 }
 if(got&&timesI(z,bestp)>=timesI(best,p))return false;
 if(k==p){got=true;best=z;bestp=p;bestcl=cl;bestu.assign(u,u+(1<<p));leaves++;return false;}
 return true;
}
void dfs(int k);
// Allocate the next missing-neighbor set among all current Venn regions.
void alloc(int k,int j,int rem,int avail){
 if(rem<0||rem>avail)return;
 if(j==(1<<k)){
  assert(rem==0);int n=1<<k;
  for(int m=0;m<n;m++){pop[m]=tmp[k][m]-tmp[k][m+n];pop[m+n]=tmp[k][m+n];}
  for(int m=1<<k;m<(1<<(k+1));m++){
   int z=0;for(int a=0;a<(1<<(k+1));a++)if(a&m)z+=pop[a];u[m]=z;
  }
  dfs(k+1);for(int m=0;m<n;m++)pop[m]=tmp[k][m];return;
 }
 int a=tmp[k][j];
 for(int c=max(0,rem-(avail-a));c<=min(rem,a);c++){
  tmp[k][j+(1<<k)]=c;alloc(k,j+1,rem-c,avail-a);
 }
}
void dfs(int k){nodes++;if(!bound(k))return;int n=1<<k;for(int j=0;j<n;j++)tmp[k][j]=pop[j];alloc(k,0,ds[k],r);}
void sizes(int i,int lo){
 if(i==p){for(auto &cs:sh[p]){cl=cs;profiles++;pop[0]=r;u[0]=0;dfs(0);}return;}
 for(int d=lo;d<=r;d++){ds[i]=d;sizes(i+1,d);}
}
int main(int argc,char**argv){
 int width=argc>1?stoi(argv[1]):4;assert(width==4||width==5);
 for(p=1;p<=width;p++){
  vector<pair<int,int>>edges;for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)edges.push_back({i,j});
  for(int b=0;b<(1<<edges.size());b++){
   int adj[5]={};for(int i=0;i<(int)edges.size();i++)if(b>>i&1){auto [a,c]=edges[i];adj[a]|=1<<c;adj[c]|=1<<a;}
   int s=1;while(true){int t=s;for(int i=0;i<p;i++)if(s>>i&1)t|=adj[i];if(s==t)break;s=t;}
   if(s!=(1<<p)-1)continue;
   vector<int>cs;for(int m=1;m<(1<<p);m++){
    bool ok=true;for(int i=0;i<p;i++)if(m>>i&1)ok&=((m^(1<<i))&~adj[i])==0;
    if(ok)cs.push_back(m);
   }
   sh[p].push_back(cs);
  }
 }
 long long l[4];int m;
 while(cin>>r>>l[0]>>l[1]>>l[2]>>l[3]>>m){
  assert(r>=4&&r<=38&&m>=0&&m<=38);
  V L={l[0],l[1],l[2],l[3]};pow5[0]=1;for(int d=1;d<=r;d++)pow5[d]=timesI(5,pow5[d-1]);
  V B={1,0,0,0};
  for(int d=1;d<=r;d++){
   B=mul(B,{4,-4,1,-1});V v=B;
   for(int j=1;j<=width;j++){v=X(v);for(int i=0;i<4;i++)F[j][d][i]=timesI(v[i],pow5[r-d]);f[j][d]=dot(L,F[j][d]);}
  }
  for(int j=1;j<=width;j++)for(int a=1;a<=r;a++){I z=f[j][a];for(int b=a;b<=r;b++){z=min(z,f[j][b]);mn[j][a][b]=z;}}
  en=false;got=false;nodes=leaves=profiles=0;for(p=1;p<=width;p++)sizes(0,1);assert(got);
  V v{};for(int c:bestcl)v=add(v,F[__builtin_popcount((unsigned)c)][bestu[c]]);
  cout<<bestp<<' ';print(best);for(I a:v){cout<<' ';print(a);}cout<<' '<<nodes<<' '<<leaves<<' '<<profiles<<' ';
  for(int c:bestcl)cout<<c<<':'<<bestu[c]<<',';cout<<endl;
  if(m>0){
   assert(best<0);T=plusI(negI(best),bestp-1)/bestp;cap=plusI(timesI(m,T),negI(timesI(L[0],pow5[r])));
   cout<<"SLACK ";print(T);cout<<' ';if(cap<0){cout<<"negative\n";continue;}print(cap);cout<<endl;
   V Y={1,0,0,0};for(int k=0;k<r;k++){int d=r-k;V v=Y;for(int j=1;j<=width;j++){v=X(v);ordinary[j][d]=v;}Y=add(Y,X(Y));}
   en=true;atoms.clear();nodes=leaves=profiles=0;for(p=1;p<=width;p++)sizes(0,1);
   cout<<"ATOMS "<<atoms.size()<<' '<<nodes<<' '<<leaves<<' '<<profiles<<endl;
   for(auto &[key,data]:atoms){auto [p,v]=key;cout<<p;for(auto a:v)cout<<' '<<a;for(int a:data)cout<<' '<<a;cout<<'\n';}
   cout<<"END"<<endl;
  }
 }
}
