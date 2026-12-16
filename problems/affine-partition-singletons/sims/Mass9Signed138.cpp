#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17,K=6,U=14;
int mod(int a){a%=P;return a<0?a+P:a;}
int inv(int a){for(int i=1;i<P;i++)if(mod(i*a)==1)return i;abort();}
int power(int x,int a){int r=1;while(a--)r=mod(r*x);return r;}
using Vec=array<int,P>;
int mom(const Vec&a,int j){int s=0;for(int x=0;x<P;x++)s+=power(x,j)*a[x];return mod(s);}
int deg,coef[P][P];Vec r;uint64_t prefixes,sols;
map<Vec,uint64_t> hist;set<Vec> centered;
void extend(int j,int pos,int neg){
 if(pos>17+K||neg>K)return;
 if(j==P){if(pos-neg!=17)return;Vec a=r;sort(a.begin(),a.end());hist[a]++;sols++;
  if(deg==6){int m10=mom(r,10),m11=mom(r,11);assert(m10);int t=mod(-m11*inv(mod(11*m10)));Vec b;for(int x=0;x<P;x++)b[mod(x+t)]=r[x];assert(mom(b,11)==0);centered.insert(b);}return;}
 int s=0;for(int i=0;i<=deg;i++)s+=coef[j][i]*r[i];s=mod(s);
 for(int x=s-P;x<=U;x+=P){if(x< -K)continue;r[j]=x;extend(j+1,pos+max(x,0),neg+max(-x,0));}
}
void dfs(int i,int pos,int neg){
 if(pos>17+K||neg>K)return;
 if(i>deg){prefixes++;extend(i,pos,neg);return;}
 for(int x=neg-K;x<=(i==0?-1:min(U,17+K-pos));x++){r[i]=x;dfs(i+1,pos+max(x,0),neg+max(-x,0));}
}
void census(int d){deg=d;prefixes=sols=0;hist.clear();for(int x=deg+1;x<P;x++)for(int i=0;i<=deg;i++){int v=1;for(int j=0;j<=deg;j++)if(i!=j)v=mod(v*(x-j)*inv(mod(i-j)));coef[x][i]=v;}dfs(0,0,0);
 cout<<"degree "<<deg<<" prefixes "<<prefixes<<" solutions "<<sols<<" hist "<<hist.size()<<"\n";
 for(auto &[h,c]:hist){int sq=0,n=0;for(int x:h){sq+=x*x;n+=max(-x,0);cout<<x<<",";}cout<<" neg="<<n<<" sq="<<sq<<" count="<<c<<"\n";}}
struct Prof{int rat12,rat14;};
vector<Prof> cat[P];int dirs[8],lead[8],c2[8][3],c4[8][5];const Prof* chosen[8];uint64_t nodes[9];
int interp(int j,int n){int v=0;for(int i=0;i<n;i++)v+=(n==3?c2[j][i]:c4[j][i])*(n==3?chosen[i]->rat12:chosen[i]->rat14);return mod(v);}
void couple(int i){nodes[i]++;if(i==8)return;for(auto&p:cat[lead[i]]){if(i>=3&&p.rat12!=interp(i,3))continue;if(i>=5&&p.rat14!=interp(i,5))continue;chosen[i]=&p;couple(i+1);}}
int lag(int n,int k,int i){int v=1;for(int h=0;h<n;h++)if(h!=i)v=mod(v*(dirs[k]-dirs[h])*inv(mod(dirs[i]-dirs[h])));return v;}
int main(){census(5);assert(prefixes==2171771&&sols==0);census(6);assert(prefixes==16329552&&sols==120&&hist.size()==3&&centered.size()==24);
 for(auto&a:centered){int m10=mom(a,10);assert(m10);cat[m10].push_back({mod(mom(a,12)*inv(m10)),mod(mom(a,14)*inv(m10))});}
 for(int mask=0;mask<(1<<17);mask++){if((mask&3)!=3||__builtin_popcount((unsigned)mask)!=9)continue;int j=0;for(int x=0;x<P;x++)if(!(mask&(1<<x)))dirs[j++]=x;assert(j==8);for(int k=3;k<8;k++)for(int i=0;i<3;i++)c2[k][i]=lag(3,k,i);for(int k=5;k<8;k++)for(int i=0;i<5;i++)c4[k][i]=lag(5,k,i);for(int scale:{1,3}){for(int k=0;k<8;k++){int v=scale;for(int x=0;x<P;x++)if(mask&(1<<x))v=mod(v*(dirs[k]-x));lead[k]=v;assert(v);}couple(0);}}
 cout<<"centered "<<centered.size()<<" coupling depths";for(auto n:nodes)cout<<" "<<n;cout<<"\n";assert(nodes[0]==12870&&nodes[8]==0);}
