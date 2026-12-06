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
int MOD=10039;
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
const long long N=1832624140942590534LL;
vector<long long> subsetDP(Vec n,int r,int mod=0){int m=n.size(),s=0;vector<vector<long long>> dp(r+1,vector<long long>(m));dp[0][0]=1;for(int i=0;i<m;i++)for(int j=0;j<n[i];j++){++s;for(int k=min(r,s);k>0;k--)for(int y=0;y<m;y++){dp[k][y]+=dp[k-1][(y+m-i)%m];if(mod)dp[k][y]%=mod;}}return dp[r];}
bool uniform(Vec n,int mod=0){auto d=subsetDP(n,32,mod);long long target=N/n.size();if(mod)target%=mod;return all_of(d.begin(),d.end(),[&](long long x){return x==target;});}
Vec affcanon(Vec n){int m=n.size();Vec best=n;for(int u=1;u<m;u++)for(int b=0;b<m;b++){Vec t(m);for(int i=0;i<m;i++)t[(u*i+b)%m]=n[i];best=min(best,t);}return best;}
void scalar(){int count=0;vector<Vec> valid;for(int a=0;a<=64;a++)for(int b=0;b<=a;b++){int c=64-a-b;if(c<0||c>b)continue;count++;Vec n{a,b,c};if(uniform(n))valid.push_back(n);}assert((count==374&&valid==vector<Vec>{{22,21,21}}));cout<<"C3 "<<count<<" -> "<<valid.size()<<'\n';
 int w=root(7);vector<vector<Poly>> F(7);for(int i=0;i<7;i++)for(int n=0;n<=64;n++)F[i].push_back(cell(n,0,i,w));long long tests=0,passed=0,exact=0;set<Vec> hits;
 for(int l=0;l<=9;l++)for(int h=10;h<=64;h++){int s=64-l-h;if(s<5*l||s>5*h)continue;vector<vector<Record>> opts(7);for(int i=2;i<7;i++)for(int n=l;n<=h&&n<=s-4*l;n++)opts[i].push_back({{n},F[i][n],n,0,0});auto L=combinations(opts,2,4),U=combinations(opts,4,7);map<int,vector<Record>> bucket;Poly fix=mul(F[0][l],F[1][h]);for(auto&a:L){a.p=mul(fix,a.p);bucket[a.sum].push_back(move(a));}for(auto&b:U){auto it=bucket.find(s-b.sum);if(it==bucket.end())continue;for(auto&a:it->second){tests++;if(coeff(a.p,b.p))continue;passed++;Vec v{l,h};v.insert(v.end(),a.b.begin(),a.b.end());v.insert(v.end(),b.b.begin(),b.b.end());if(uniform(v)){exact++;hits.insert(affcanon(v));}}}}
 set<Vec> expect{affcanon({10,9,9,9,9,9,9}),affcanon({13,8,8,9,8,9,9})};assert(hits==expect);cout<<"C7 "<<tests<<" -> "<<passed<<" -> "<<exact<<" -> "<<hits.size()<<'\n';}
int mod3(int x){x%=3;return x<0?x+3:x;}
Vec mul3(const vector<Vec>& A,const Vec& v){Vec w;for(auto&r:A){int s=0;for(int i=0;i<(int)v.size();i++)s+=r[i]*v[i];w.push_back(mod3(s));}return w;}
vector<Vec> ternary(int m){vector<Vec> a;Vec v(m);auto rec=[&](auto&&self,int i)->void{if(i==m){a.push_back(v);return;}for(int x=0;x<3;x++){v[i]=x;self(self,i+1);}};rec(rec,0);return a;}
void joint(Vec t){vector<Vec>D1(7,Vec(7)),E=D1;int D2[7][7][7]{};for(int i=0;i<7;i++){Vec n=t;n[i]--;auto b=subsetDP(n,31,3);for(int y=0;y<7;y++)D1[y][i]=b[(y+7-i)%7];for(int j=0;j<7;j++){n[j]--;auto c=subsetDP(n,30,3);for(int y=0;y<7;y++)D2[y][i][j]=c[(y+14-i-j)%7];n[j]++;}}for(int y=0;y<7;y++)for(int i=0;i<7;i++)E[y][i]=mod3(D1[y][i]-D2[y][i][i]);
 map<Vec,vector<Vec>> vb;auto ts=ternary(7);for(auto&v:ts)if(accumulate(v.begin(),v.end(),0)%3==0)vb[mul3(E,v)].push_back(v);
 int w=root(21);vector<vector<Record>> all(7);for(int z=0;z<7;z++)for(int a=0;a<=t[z];a++)for(int b=0;b<=t[z]-a;b++){int c=t[z]-a-b;Poly p=one();for(int u=0;u<3;u++)p=mul(p,cell(u==0?a:u==1?b:c,0,(7*u+3*z)%21,w));all[z].push_back({{a,b,c},p,t[z],a,b});}
 long long patterns=0,tests=0,passed=0,exact=0;set<Vec> hits;
 for(auto&u:ts){if(accumulate(u.begin(),u.end(),0)%3||mul3(D1,u)!=Vec(7))continue;Vec rhs(7);for(int y=0;y<7;y++){int s=0;for(int i=0;i<7;i++)for(int j=0;j<7;j++)s+=D2[y][i][j]*u[i]*u[j];rhs[y]=mod3(-s);}for(auto&v:vb[rhs]){vector<vector<Record>>opts(7);bool ok=true;for(int z=0;z<7;z++){int a=mod3(t[z]-v[z]),b=mod3(2*v[z]-u[z]),c=mod3(u[z]-v[z]);for(auto&p:all[z])if(p.b[0]%3==a&&p.b[1]%3==b&&p.b[2]%3==c)opts[z].push_back(p);if(opts[z].empty())ok=false;}if(!ok)continue;patterns++;auto L=combinations(opts,0,3),U=combinations(opts,3,7);map<pair<int,int>,vector<Record>>bucket;for(auto&a:L)if(a.x<=22&&a.y<=21)bucket[{a.x,a.y}].push_back(move(a));for(auto&b:U){auto it=bucket.find({22-b.x,21-b.y});if(it==bucket.end())continue;for(auto&a:it->second){tests++;if(coeff(a.p,b.p))continue;passed++;Vec s=a.b;s.insert(s.end(),b.b.begin(),b.b.end());Vec n(21);for(int z=0;z<7;z++)for(int j=0;j<3;j++)n[(7*j+3*z)%21]=s[3*z+j];if(uniform(n)){exact++;hits.insert(n);}}}}}
 Vec ex(21,3);if(t[0]==10)ex[0]=4;else{ex[0]=7;ex[3]=ex[6]=ex[12]=2;}assert(hits==set<Vec>{ex});cout<<"C21 "<<t[0]<<": "<<patterns<<" residue patterns, "<<tests<<" lifts -> "<<passed<<" -> "<<exact<<'\n';}
void nine(){MOD=1009;int w=root(9);vector<vector<Poly>>F(9);for(int i=0;i<9;i++)for(int n=0;n<=22;n++)F[i].push_back(cell(n,0,i,w));int cnt=0,good=0;long long tests=0,passed=0,exact=0;set<Vec>hits;Vec rows{22,21,21};vector<vector<Vec>> ds(3);for(int u=0;u<3;u++)for(int a=0;a<3;a++)for(int b=0;b<3;b++)ds[u].push_back({a,b,mod3(rows[u]-a-b)});
 for(auto&a:ds[0])for(auto&b:ds[1])for(auto&c:ds[2]){Vec d(9);for(int k=0;k<3;k++){d[3*k]=a[k];d[3*k+1]=b[k];d[3*k+2]=c[k];}Vec q(3),n=d;for(int u=0;u<3;u++){q[u]=(rows[u]-d[u]-d[u+3]-d[u+6])/3;n[u]+=3*q[u];}cnt++;if(!uniform(n,3))continue;good++;
 vector<vector<Record>> opt(3);for(int u=0;u<3;u++)for(int x=0;x<=q[u];x++)for(int y=0;y<=q[u]-x;y++){int A=d[u]+3*x,B=d[u+3]+3*y,C=d[u+6]+3*(q[u]-x-y);opt[u].push_back({{A,B,C},mul(mul(F[u][A],F[u+3][B]),F[u+6][C]),0,0,0});}
 for(auto&A:opt[0])for(auto&B:opt[1]){Poly P=mul(A.p,B.p);for(auto&C:opt[2]){tests++;if(coeff(P,C.p))continue;passed++;Vec nn(9);for(int k=0;k<3;k++){nn[3*k]=A.b[k];nn[3*k+1]=B.b[k];nn[3*k+2]=C.b[k];}if(uniform(nn)){exact++;hits.insert(nn);}}}}
 set<Vec> exp;for(int i:{0,3,6}){Vec n(9,7);n[i]=8;exp.insert(n);}assert(hits==exp);cout<<"C9 "<<cnt<<" -> "<<good<<" digit patterns; "<<tests<<" lifts -> "<<passed<<" -> "<<exact<<'\n';}
void signedNine(){int w=root(9);Vec n(9,7);n[0]=8;vector<Vec> R={{3,0,0},{7,0,0},{9,0,0},{3,7,7},{11,0,0},{7,7,7},{13,0,0},{3,14,14},{7,8,8},{8,7,8},{8,8,7},{9,7,7},{15,0,0},{11,8,8},{13,7,7},{19,0,0},{13,8,8},{15,7,7}};long long tests=0,par=0,passed=0,exact=0;set<Vec> rowHits;
 for(auto&r:R){vector<vector<Record>>opts(3);for(int u=0;u<3;u++)for(int a=0;a<=n[u];a++)for(int b=0;b<=7;b++){int c=r[u]-a-b;if(c<0||c>7)continue;auto p=mul(mul(cell(n[u],a,u,w),cell(7,b,u+3,w)),cell(7,c,u+6,w));opts[u].push_back({{a,b,c},p,0,0,0});}for(auto&a:opts[0])for(auto&b:opts[1]){Poly p=mul(a.p,b.p);for(auto&c:opts[2]){tests++;Vec v(9);for(int k=0;k<3;k++){v[3*k]=a.b[k];v[3*k+1]=b.b[k];v[3*k+2]=c.b[k];}if((v[3]+v[6])%2!=1||(v[1]+v[8])%2!=(v[4]+v[5])%2||(v[1]+v[8])%2!=(v[7]+v[2])%2)continue;par++;if(coeff(p,c.p))continue;passed++;if(signedZero(n,v)){exact++;rowHits.insert(r);for(int x:v)cout<<x<<' ';cout<<'\n';}}}}
 assert((rowHits==set<Vec>{{11,0,0}}));cout<<"signed C9 "<<tests<<" -> "<<par<<" parity -> "<<passed<<" -> "<<exact<<'\n';}
int main(){scalar();joint({10,9,9,9,9,9,9});joint({13,8,8,9,8,9,9});nine();signedNine();}
