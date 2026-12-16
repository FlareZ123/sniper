#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr unsigned ALL=(1u<<17)-1;
int mod(int a){a%=17;return a<0?a+17:a;}
int inv(int a){for(int i=1;i<17;i++)if(mod(i*a)==1)return i;assert(false);return 0;}
unsigned rot(unsigned m,int k){return ((m<<k)|(m>>(17-k)))&ALL;}
int pwr[17][10],f[17],cap[17],R,tt,aa;
uint64_t nodes=0,leaves=0,cubic=0;
set<array<int,9>> records;
array<int,9> target;
bool graphs=false;
int interp(vector<int> t,vector<int> v,int x){
 int ans=0;for(int i=0;i<(int)t.size();i++){int c=v[i];for(int j=0;j<(int)t.size();j++)if(i!=j)c=mod(c*(x-t[j])*inv(mod(t[i]-t[j])));ans=mod(ans+c);}return ans;
}
void record(){
 ++leaves;int c=0;for(int x=0;x<17;x++)c+=x*x*f[x];if(mod(c))return;++cubic;
 int F[4][7]{};for(int s=1;s<=4;s++)for(int x=0;x<17;x++){int z=mod(f[x]-s*x);for(int e=4;e<=6;e++)F[s-1][e]+=pwr[z][e];}
 for(int s=0;s<4;s++)for(int e=4;e<=6;e++)F[s][e]=mod(F[s][e]*R);
 // Restore translations along the marked dirty-line kernel. Lower moments vanish.
 for(int u=0;u<17;u++){
   array<int,9> row{};int j=0;
   for(int e=4;e<=6;e++)for(int s=1;s<=e-2;s++){
     int d=mod((aa-s)*u),v=F[s-1][e];
     if(e==5)v+=5*d*F[s-1][4];
     if(e==6)v+=6*d*F[s-1][5]+15*d*d*F[s-1][4];
     row[j++]=mod(v);
   }
   if(graphs){
     if(row!=target)continue;
     array<int,17> g{};for(int x=0;x<17;x++)g[mod(x+u)]=mod(f[x]+aa*u);
     for(int y:g)cout<<y<<' ';cout<<'\n';
   }
   records.insert(row);
 }
}
void dfs(unsigned X,unsigned Y,unsigned Z,unsigned W){
 ++nodes;if(!X){record();return;}
 unsigned options=0;int x=-1,best=18;
 for(unsigned q=X;q;q&=q-1){int i=__builtin_ctz(q);unsigned k=Y&rot(Z,mod(-i))&rot(W,mod(aa*i));int n=__builtin_popcount(k);if(!n)return;if(n<best){best=n;options=k;x=i;if(n==1)break;}}
 for(unsigned k=options;k;k&=k-1){int y=__builtin_ctz(k),z=mod(x+y),w=mod(y-aa*x);f[x]=y;assert(cap[w]);--cap[w];dfs(X^(1u<<x),Y^(1u<<y),Z^(1u<<z),cap[w]?W:W^(1u<<w));++cap[w];}
}
int main(int argc,char**argv){
 assert(argc==3||argc==4);aa=atoi(argv[1]);tt=atoi(argv[2]);assert(aa==8||aa==11||aa==4);graphs=argc==4;
 bool A[17]{};for(int a:{0,1,4,5})A[a]=true;assert(!A[tt]);
 for(int z=0;z<17;z++){pwr[z][0]=1;for(int e=1;e<10;e++)pwr[z][e]=mod(z*pwr[z][e-1]);}
 R=1;for(int a:{0,1,4,5})R=mod(R*(tt-a));R=inv(R);
 if(graphs){
   assert(aa==11);target[0]=5;target[1]=1;
   int v5[3]={0,2,15};for(int j=0;j<3;j++)target[2+j]=interp({11,7},{0,v5[j]},tt);
   int v6[4]={0,16,2,11},w6[4]={0,1,15,6};for(int j=0;j<4;j++)target[5+j]=interp({7,10,12},{v6[j],w6[j],w6[j]},tt);
 }
 unsigned W=0;int sum=0,s0=-1;
 for(int s=0;s<17;s++){cap[s]=2-(s!=0)-A[mod(tt+s)]+(s==mod(3*tt+1))+(s==mod(12*tt+4))+(s==mod(15*tt+5));sum+=cap[s];if(cap[s])W|=1u<<s;if(cap[s]==1&&s0<0)s0=s;}
 assert(sum==17&&s0>=0);
 // The unique point on dirty fiber s0 can be translated to x=0.
 f[0]=s0;--cap[s0];dfs(ALL^1u,ALL^(1u<<s0),ALL^(1u<<s0),W^(1u<<s0));
 cerr<<"a "<<aa<<" t "<<tt<<" nodes "<<nodes<<" leaves "<<leaves<<" cubic "<<cubic<<" records "<<records.size()<<"\n";
 if(!graphs)for(auto row:records){for(int v:row)cout<<v<<' ';cout<<'\n';}
}
