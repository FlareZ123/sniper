#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
constexpr int P=11;using R=array<uint8_t,P+1>;int inv[P];int mod(int x){x%=P;return x<0?x+P:x;}
struct Basis{array<R,P> row{};unsigned mask=0;bool add(R x){for(int i=0;i<P;i++)if(x[i]){int c=x[i];if(mask>>i&1){for(int j=i;j<=P;j++)x[j]=mod(x[j]-c*row[i][j]);}else{int u=inv[c];for(int j=i;j<=P;j++)x[j]=mod(x[j]*u);row[i]=x;mask|=1u<<i;return true;}}return !x[P];}};
vector<R> eq[P];int best=0;int witness=0;long long nodes=0;
void dfs(int i,int n,int mask,Basis b){++nodes;if(n+P-i<=best)return;if(i==P){best=n;witness=mask;return;}Basis c=b;bool ok=true;for(auto&r:eq[i])if(!c.add(r)){ok=false;break;}if(ok)dfs(i+1,n+1,mask|(1<<i),c);dfs(i+1,n,mask,b);}
int main(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
for(int n=5;n<=P;n++)for(int r=2;r<=n/2;r++){int mx=-1,maskA=0,maskT=0,cn=0;long long total=0;
 for(int A=0;A<(1<<P);A++)if(__builtin_popcount((unsigned)A)==n){
 bool canonical=true;for(int u=1;u<P&&canonical;u++)for(int v=0;v<P&&canonical;v++){int B=0;for(int j=0;j<P;j++)if(A>>j&1)B|=1<<((u*j+v)%P);if(B<A)canonical=false;}if(!canonical)continue;++cn;
 int first[P],sum[P];fill(first,first+P,-1);for(auto &e:eq)e.clear();
 for(int B=A;B;B=(B-1)&A)if(__builtin_popcount((unsigned)B)==r){int s=0;for(int j=0;j<P;j++)if(B>>j&1)s+=j;int x=s%P;if(first[x]<0){first[x]=B;sum[x]=s;}else{R e{};for(int j=0;j<P;j++)e[j]=mod(((B>>j)&1)-((first[x]>>j)&1));e[P]=mod(-(s-sum[x])/P);eq[x].push_back(e);}}
 best=-1;nodes=0;dfs(0,0,0,Basis{});total+=nodes;if(best>mx){mx=best;maskA=A;maskT=witness;}
 }
 cout<<n<<" "<<r<<" maxT "<<mx<<" orbit "<<cn<<" nodes "<<total<<" A "<<maskA<<" T "<<maskT<<"\n";
}}
