#include <array>
#include <vector>
#include <map>
#include <set>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <numeric>
#include <cstdint>
using namespace std;
using Vec=vector<int>;
const int R=32;
const int MOD=10039;
struct Poly{array<int,R+1> c{};int d=0;};
Poly one(){Poly p;p.c[0]=1;return p;}
Poly linear(Poly p,int v){p.d++;for(int j=min(p.d,R);j>0;--j)p.c[j]=(p.c[j]+(long long)v*p.c[j-1])%MOD;return p;}
Poly mul(const Poly&a,const Poly&b){Poly p;p.d=a.d+b.d;for(int j=0;j<=min(p.d,R);++j){long long x=0;for(int k=max(0,j-b.d);k<=min(j,a.d);++k)x+=(long long)a.c[k]*b.c[j-k];p.c[j]=x%MOD;}return p;}
int coeff(const Poly&a,const Poly&b){long long x=0;for(int j=max(0,R-b.d);j<=min(R,a.d);++j)x+=(long long)a.c[j]*b.c[R-j];return x%MOD;}
int power(int x,int a){long long ans=1;for(;a;a>>=1,x=(long long)x*x%MOD)if(a&1)ans=ans*x%MOD;return ans;}
int root(int d){for(int w=2;w<MOD;w++){if(power(w,d)!=1)continue;int i=1;while(i<d&&power(w,i)!=1)i++;if(i==d){int sum=0;for(int j=0;j<d;j++)sum=(sum+power(w,j))%MOD;assert(sum==0);return w;}}abort();}
bool signedZero(const Vec&n,const Vec&b){int m=n.size();vector<vector<long long>> dp(R+1,vector<long long>(m));dp[0][0]=1;int s=0;for(int i=0;i<m;i++)for(int j=0;j<n[i];j++){++s;int e=j<b[i]?-1:1;for(int k=min(R,s);k>0;k--)for(int y=0;y<m;y++)dp[k][y]+=e*dp[k-1][(y+m-i)%m];}assert(s==64);return all_of(dp[R].begin(),dp[R].end(),[](long long x){return x==0;});}
Poly cell(int n,int b,int x,int w){auto p=one();int v=power(w,x);for(int j=0;j<n;j++)p=linear(p,j<b?MOD-v:v);return p;}
struct Record{Vec b;Poly p;int sum=0;int x=0,y=0;};
vector<Record> combinations(const vector<vector<Record>>& opts,int from,int to){vector<Record> out;Record a;a.p=one();auto rec=[&](auto&&self,int i,Record a)->void{if(i==to){out.push_back(a);return;}for(auto&v:opts[i]){auto z=a;z.b.insert(z.b.end(),v.b.begin(),v.b.end());z.sum+=v.sum;z.x+=v.x;z.y+=v.y;z.p=mul(a.p,v.p);self(self,i+1,z);}};rec(rec,from,a);return out;}
int main(){assert(root(7)>0);Vec a3={22,21,21};map<int,vector<Vec>> rows;for(int x=0;x<=22;x++)for(int y=0;y<=21;y++)for(int z=0;z<=21;z++){int B=x+y+z;if(B>=32||B%2==0)continue;Vec v{x,y,z};if(signedZero(a3,v))rows[B].push_back(v);}int nrows=0;for(auto&x:rows)nrows+=x.second.size();cerr<<"row targets "<<nrows<<"\n";
Vec n0={7,2,2,3,2,3,3},n7=n0;for(auto&x:n7)x+=6;
int w=root(7);vector<vector<Record>> opts(7);for(int i=0;i<7;i++)for(int j=0;j<=n7[i];j++)opts[i].push_back({{j},cell(n7[i],j,i,w),j,0,0});auto left=combinations(opts,0,3),right=combinations(opts,3,7);set<Vec> columns;long long tests=0,modpass=0,exactpass=0;for(auto&a:left)for(auto&b:right){int B=a.sum+b.sum;if(!rows.count(B))continue;tests++;if(coeff(a.p,b.p))continue;modpass++;Vec v=a.b;v.insert(v.end(),b.b.begin(),b.b.end());if(!signedZero(n7,v))continue;exactpass++;Vec canon=v;for(int u:{2,4}){Vec t(7);for(int i=0;i<7;i++)t[u*i%7]=v[i];canon=min(canon,t);}columns.insert(canon);}cerr<<"columns "<<tests<<" "<<modpass<<" "<<exactpass<<" "<<columns.size()<<"\n";
w=root(21);Vec n21(21);for(int z=0;z<7;z++)for(int u=0;u<3;u++)n21[(7*u+3*z)%21]=u?3:n0[z];tests=modpass=exactpass=0;
for(auto&col:columns){int B=accumulate(col.begin(),col.end(),0);vector<vector<Record>> opts2(7);for(int z=0;z<7;z++)for(int a=0;a<=n0[z];a++)for(int b=0;b<=3;b++)for(int c=0;c<=3;c++){if(a+b+c!=col[z])continue;Poly p=one();for(int u=0;u<3;u++)p=mul(p,cell(u?3:n0[z],u==0?a:u==1?b:c,(7*u+3*z)%21,w));opts2[z].push_back({{a,b,c},p,a+b+c,a,b});}auto L=combinations(opts2,0,3),U=combinations(opts2,3,7);map<pair<int,int>,vector<Record>> bucket;for(auto&a:L)bucket[{a.x,a.y}].push_back(move(a));for(auto&b:U)for(auto&t:rows[B]){auto it=bucket.find({t[0]-b.x,t[1]-b.y});if(it==bucket.end())continue;for(auto&a:it->second){tests++;if(coeff(a.p,b.p))continue;modpass++;Vec v=a.b;v.insert(v.end(),b.b.begin(),b.b.end());Vec s(21);for(int z=0;z<7;z++)for(int u=0;u<3;u++)s[(7*u+3*z)%21]=v[z*3+u];if(!signedZero(n21,s))continue;exactpass++;for(int x:s)cout<<x<<' ';cout<<'\n';}}}
cerr<<"final "<<tests<<" "<<modpass<<" "<<exactpass<<"\n";
}
