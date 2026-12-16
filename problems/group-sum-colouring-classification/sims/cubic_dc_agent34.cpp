#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
using key=pair<int,vector<int>>;
const int N=24;
struct Mat { ll a[2*N][N]{}; int n,m; };
vector<int> pp(int n){vector<int> out; for(int p=2;p*p<=n;p++){int z=1;while(n%p==0){z*=p;n/=p;}if(z>1)out.push_back(z);}if(n>1)out.push_back(n);return out;}
ll minusprod(ll a,ll b,ll c){__int128 v=(__int128)a-(__int128)b*c;assert(v>=-((__int128)1<<62)&&v<((__int128)1<<62));return (ll)v;}
key diag(Mat A){int i=0;vector<int> ts;
 while(i<A.n && i<A.m){int x=-1,y=-1;ll best=0;for(int u=i;u<A.n;u++)for(int v=i;v<A.m;v++)if(A.a[u][v]&&(!best||abs(A.a[u][v])<best)){best=abs(A.a[u][v]);x=u;y=v;if(best==1)goto found;}found:if(x==-1)break;
  if(x!=i)for(int j=i;j<A.m;j++)swap(A.a[x][j],A.a[i][j]);
  if(y!=i)for(int j=i;j<A.n;j++)swap(A.a[j][y],A.a[j][i]);
  while(1){bool again=false;
   for(int u=i+1;u<A.n;u++)if(A.a[u][i]){ll q=A.a[u][i]/A.a[i][i];for(int j=i;j<A.m;j++)A.a[u][j]=minusprod(A.a[u][j],q,A.a[i][j]);if(A.a[u][i]){for(int j=i;j<A.m;j++)swap(A.a[u][j],A.a[i][j]);again=true;break;}}
   if(again)continue;
   for(int v=i+1;v<A.m;v++)if(A.a[i][v]){ll q=A.a[i][v]/A.a[i][i];for(int j=i;j<A.n;j++)A.a[j][v]=minusprod(A.a[j][v],q,A.a[j][i]);if(A.a[i][v]){for(int j=i;j<A.n;j++)swap(A.a[j][v],A.a[j][i]);again=true;break;}}
   if(!again)break;
  }
  ll d=abs(A.a[i][i]);assert(d>0&&d<=1000000000);if(d>1){auto z=pp(d);ts.insert(ts.end(),z.begin(),z.end());}i++;
 }
 sort(ts.begin(),ts.end());return {A.m-i,ts};
}
using row=array<ll,N>;
struct Sys {vector<row> a;int m;};
map<key,ll> out;
uint64_t nodes=0,leaves=0,terminalsubsets=0;
bool normalize(Sys &A){for(auto &r:A.a){int i=0;while(i<A.m&&r[i]==0)i++;if(i==A.m)return false;if(r[i]<0)for(int j=i;j<A.m;j++)r[j]=-r[j];}sort(A.a.begin(),A.a.end());A.a.erase(unique(A.a.begin(),A.a.end()),A.a.end());return true;}
void rec(Sys A,ll sign){nodes++;if(A.a.empty()){out[{A.m,{}}]+=sign;leaves++;return;}if(!normalize(A))return;int n=A.a.size();int idx=-1,pivot=-1;int sparsity=100;
 for(int i=0;i<n;i++){int j0=-1,k=0;for(int j=0;j<A.m;j++)if(A.a[i][j]){k++;if(abs(A.a[i][j])==1)j0=j;}
  if(j0!=-1&&k<sparsity){idx=i;pivot=j0;sparsity=k;if(k==1)break;}}
 if(idx==-1){
  for(int i=0;i<n;i++){ll g=0;for(int j=0;j<A.m;j++)g=gcd(g,A.a[i][j]);if(g==1){idx=i;break;}}
 }
 if(idx==-1){assert(n<63);for(uint64_t s=0;s<(1ULL<<n);s++){Mat B{};B.m=A.m;uint64_t t=s;while(t){int j=__builtin_ctzll(t);copy(A.a[j].begin(),A.a[j].end(),B.a[B.n++]);t&=t-1;}out[diag(B)]+=(__builtin_popcountll(s)%2?-sign:sign);terminalsubsets++;}return;}
 Sys D=A;D.a.erase(D.a.begin()+idx);rec(move(D),sign);
 if(pivot==-1){pivot=0;while(!A.a[idx][pivot])pivot++;while(abs(A.a[idx][pivot])!=1){int j=0;while(j<A.m&&(j==pivot||!A.a[idx][j]))j++;assert(j<A.m);ll q=A.a[idx][j]/A.a[idx][pivot];for(auto &r:A.a)r[j]=minusprod(r[j],q,r[pivot]);if(A.a[idx][j])pivot=j;}}
 ll d=A.a[idx][pivot];assert(abs(d)==1);row r0=A.a[idx];A.a.erase(A.a.begin()+idx);for(auto &r:A.a){ll q=r[pivot]/d;for(int j=0;j<A.m;j++)if(j!=pivot)r[j]=minusprod(r[j],q,r0[j]);for(int j=pivot;j+1<A.m;j++)r[j]=r[j+1];r[A.m-1]=0;}A.m--;rec(move(A),-sign);
}
int main(){int n,m;cin>>n>>m;assert(m<=N&&2*m<63);vector<pair<int,int>> es(m);for(auto &[a,b]:es)cin>>a>>b;vector<row> rows(2*m);for(int i=0;i<m;i++)rows[i][i]=1;for(int i=0;i<m;i++){auto [a,b]=es[i];for(int j=0;j<m;j++){auto [u,v]=es[j];rows[m+i][j]=(u==a||v==a)-(u==b||v==b);}}
 rec({rows,m},1);cerr<<"nodes "<<nodes<<" leaves "<<leaves<<" terminalsubsets "<<terminalsubsets<<"\n";
 for(auto &[k,c]:out)if(c){cout<<k.first;for(auto t:k.second)cout<<","<<t;cout<<" "<<c<<"\n";}
}
