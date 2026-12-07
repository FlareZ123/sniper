#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int P=11;
using Vec=vector<int>;using Mat=vector<Vec>;using Exp=array<int,4>;using Perm=array<int,11>;
int mod(int x){x%=P;return x<0?x+P:x;}
int inv(int x){for(int y=1;y<P;y++)if(mod(x*y)==1)return y;abort();}
int powm(int a,int k){int r=1;while(k--)r=mod(r*a);return r;}
int fac(int a){int r=1;while(a)r*=a--;return r;}
struct RR{Mat a;Vec piv;};
RR rr(Mat a,int cols=-1){if(cols<0)cols=a[0].size();int i=0;Vec piv;for(int j=0;j<cols&&i<(int)a.size();j++){
 int k=i;while(k<(int)a.size()&&!a[k][j])k++;if(k==(int)a.size())continue;swap(a[k],a[i]);int u=inv(a[i][j]);for(int l=j;l<cols;l++)a[i][l]=mod(a[i][l]*u);
 for(k=0;k<(int)a.size();k++)if(k!=i&&a[k][j]){u=a[k][j];for(int l=j;l<cols;l++)a[k][l]=mod(a[k][l]-u*a[i][l]);}piv.push_back(j);i++;}return {a,piv};}
Mat nullspace(const RR&r,int n){Mat b;int k=0;for(int j=0;j<n;j++){if(k<(int)r.piv.size()&&r.piv[k]==j){k++;continue;}Vec v(n);v[j]=1;for(int l=0;l<(int)r.piv.size();l++)v[r.piv[l]]=mod(-r.a[l][j]);b.push_back(v);}return b;}
Mat tr(const Mat&a){Mat b(a[0].size(),Vec(a.size()));for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)a[i].size();j++)b[j][i]=a[i][j];return b;}
vector<Exp> mon[6];map<Exp,int> idx[6];
Vec power(Exp a,int d){Vec r;for(auto e:mon[d]){int c=fac(d),prod=1;for(int j=0;j<4;j++){c/=fac(e[j]);prod=mod(prod*powm(a[j],e[j]));}r.push_back(mod(c*prod));}return r;}
Vec mulvar(const Vec&v,int d,int j){Vec w(mon[d+1].size());for(int i=0;i<(int)v.size();i++){auto e=mon[d][i];e[j]++;w[idx[d+1][e]]=v[i];}return w;}
int maxagreement(const Perm&s){int r=0;for(int a=0;a<11;a++)for(int b=0;b<11;b++)for(int c=0;c<11;c++)for(int d=0;d<11;d++){
 if(mod(a*d-b*c)==0)continue;int cnt=0;for(int t=0;t<11;t++)if(mod((a*t+b)-(c*t+d)*s[t])==0)cnt++;r=max(r,cnt);}return r;}
array<int,4> check(const Perm&s){Mat M3,M4,M2a,M3a;for(int t=0;t<11;t++){Exp a={1,t,s[t],mod(t*s[t])};auto c=power(a,3),b=power(a,2),z=power(a,1);M3.push_back(c);for(int j=0;j<4;j++){M4.push_back(mulvar(c,3,j));M3a.push_back(mulvar(b,2,j));M2a.push_back(mulvar(z,1,j));}}
 auto r3=rr(M3),r4=rr(tr(M4));int n3=r3.piv.size(),n4=r4.piv.size();if(n3!=11||n4!=34)return {n3,n4,-1,-1};Mat M5;for(auto v:M4)for(int j=0;j<4;j++)M5.push_back(mulvar(v,4,j));assert(rr(M5).piv.size()==56);auto N3=nullspace(r3,20),N4=nullspace(r4,44);Mat A,B;for(auto v:N4){for(auto w:N3){Vec row(11);for(int i=0;i<11;i++)for(int j=0;j<4;j++)for(int k=0;k<20;k++)row[i]=mod(row[i]+v[i*4+j]*M3a[i*4+j][k]*w[k]);A.push_back(row);}for(int k=0;k<10;k++){Vec row(11);for(int i=0;i<11;i++)for(int j=0;j<4;j++)row[i]=mod(row[i]+v[i*4+j]*M2a[i*4+j][k]);B.push_back(row);}}
 return {n3,n4,11-(int)rr(A).piv.size(),11-(int)rr(B).piv.size()};}
int main(){for(int d=0;d<=5;d++)for(int a=0;a<=d;a++)for(int b=0;b<=d-a;b++)for(int c=0;c<=d-a-b;c++){Exp e={a,b,c,d-a-b-c};idx[d][e]=mon[d].size();mon[d].push_back(e);}Perm s; iota(s.begin(),s.end(),0);set<Perm> seen;map<array<int,4>,int> counts;int reps=0;do{if(seen.count(s))continue;reps++;for(int a=1;a<11;a++)for(int b=0;b<11;b++){Perm z;int base=s[b],scale=inv(mod(s[mod(a+b)]-base));for(int t=0;t<11;t++)z[t]=mod((s[mod(a*t+b)]-base)*scale);seen.insert(z);}auto q=check(s);counts[q]++;if(q!=array<int,4>{11,34,4,0}){cout<<"EX ";for(int x:s)cout<<x<<",";for(int x:q)cout<<" "<<x;cout<<" max "<<maxagreement(s)<<"\n";}}while(next_permutation(s.begin()+2,s.end()));cerr<<"reps="<<reps<<" seen="<<seen.size()<<"\n";for(auto [k,v]:counts){for(int x:k)cerr<<x<<" ";cerr<<": "<<v<<"\n";}return 0;}
