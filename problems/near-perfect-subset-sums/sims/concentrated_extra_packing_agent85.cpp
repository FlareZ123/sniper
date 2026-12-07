// Exact finite packing tests for the concentrated/reflected marginal theorems.
// Agent85. C++17 and Boost.Multiprecision. Keep assertions enabled.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using V=vector<int>;

int mod(long long a,int p){a%=p;return int(a<0?a+p:a);}
int power(int a,int n,int p){int r=1;for(;n;n/=2,a=mod(1LL*a*a,p))if(n%2)r=mod(1LL*r*a,p);return r;}
long long binom(int n,int k){long long z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
V primes(int n){vector<bool>s(n+1,true);s[0]=s[1]=false;for(int i=2;i*i<=n;i++)if(s[i])for(int j=i*i;j<=n;j+=i)s[j]=false;V out;for(int i=2;i<=n;i++)if(s[i])out.push_back(i);return out;}
int valuation(int m,int r,int q){int a=0,b=m-r;while(m){m/=q;r/=q;b/=q;a+=m-r-b;}return a;}
vector<pair<int,int>> primary(int m,int p,const V& ps){vector<pair<int,int>>out;for(int q:ps){if(q>m)break;int a=valuation(m,m/2,q);if(a&&q!=p)out.push_back({q,a});}return out;}
void trim(V& a){while(!a.empty()&&!a.back())a.pop_back();}
V rem(V a,const V& b,int q){assert(!b.empty());int inv=power(b.back(),q-2,q);while(a.size()>=b.size()){int s=int(a.size()-b.size()),f=mod(1LL*a.back()*inv,q);for(int i=0;i<int(b.size());i++)a[s+i]=mod(a[s+i]-1LL*f*b[i],q);trim(a);}return a;}
bool common(V a,V b,int q){for(int& x:a)x=mod(x,q);for(int& x:b)x=mod(x,q);trim(a);trim(b);while(!b.empty()){V c=rem(a,b,q);a=move(b);b=move(c);}return a.size()>1;}
V discrete_log(int p){V log(p,-1);for(int g=2;g<p;g++){fill(log.begin(),log.end(),-1);int x=1,i=0;for(;i<p-1&&log[x]<0;i++,x=mod(1LL*x*g,p))log[x]=i;if(i==p-1)return log;}throw runtime_error("no primitive root");}
cpp_int bound_equal(int p,int c,int j,const V& ps){int h=(p-1)/2;V log=discrete_log(p),P(h,0),Q(h+1,0);Q[0]=Q[h]=1;for(int k=0;k<=(j-1)/2;k++){int a=log[power(j-2*k,p-2,p)],v=int(binom(j,k));if(k%2)v=-v;if(a>=h)a-=h,v=-v;P[a]+=v;}cpp_int B=1;long long lam=binom(c-1,(c-1)/2);for(auto [q,a]:primary(c*p+j,p,ps))if(lam%q==0||common(P,Q,q))for(int t=0;t<a;t++)B*=q;return B;}
int rank_mod(vector<V> a,int q,int n){int m=a.size();for(V& row:a)for(int& x:row)x=mod(x,q);int i=0;for(int j=0;j<n&&i<m;j++){int t=i;while(t<m&&!a[t][j])t++;if(t==m)continue;swap(a[t],a[i]);int u=power(a[i][j],q-2,q);for(int k=j;k<n;k++)a[i][k]=mod(1LL*a[i][k]*u,q);for(t=i+1;t<m;t++)if(a[t][j]){int z=a[t][j];for(int k=j;k<n;k++)a[t][k]=mod(a[t][k]-1LL*z*a[i][k],q);}i++;}return i;}
pair<int,cpp_int> bound_reflected(int p,const V& E,const V& ps){int h=(p-1)/2,j=E.size(),r=(p+j)/2;V X;for(int x=1;x<=h;x++)if(find(E.begin(),E.end(),x)==E.end()&&find(E.begin(),E.end(),p-x)==E.end())X.push_back(x);int L=X.size();vector<V> R(h,V(L));int M=1<<j;for(int mask=0;mask<M;mask++){int t=0,k=0;for(int i=0;i<j;i++)if(mask>>i&1)t+=E[i],k++;int s=k%2?-1:1;for(int i=0;i<L;i++){int y=mod(1LL*(r-k)*X[i]+t,p);if(y&&y<=h)R[y-1][i]+=s;}}cpp_int B=1;for(auto [q,a]:primary(p+j,p,ps))if(rank_mod(R,q,L)<L)for(int t=0;t<a;t++)B*=q;return {L,B};}
int main(int argc,char**argv){string mode=argc>1?argv[1]:"equal";int limit=argc>2?stoi(argv[2]):1000,j=argc>3?stoi(argv[3]):5,c=argc>4?stoi(argv[4]):1;assert(limit>=7&&limit<=100000&&j>0&&j<=25&&j%2&&c>0&&c<=25&&c%2);V ps=primes(c*limit+j);int tested=0,passed=0,failed=0;for(int p:ps){if(p>limit)break;if(p<=max(c,j)||p==2)continue;if(mode=="equal"){int h=(p-1)/2;cpp_int B=bound_equal(p,c,j,ps);tested++;if(p*B<(cpp_int(1)<<h))passed++;else{failed++;cout<<"FAIL p="<<p<<" B="<<B<<" h="<<h<<'\n';}}else if(mode=="reflection"){assert(j==5&&c==1);vector<V> cases={{0,0,0,0,0},{0,0,0,1,p-1}};for(int b=1;b<=(p-1)/2;b++)cases.push_back({0,1,p-1,b,p-b});bool all=true;for(const V& E:cases){auto [L,B]=bound_reflected(p,E,ps);tested++;if(p*B<(cpp_int(1)<<L))passed++;else{failed++;all=false;cout<<"FAIL p="<<p<<" E=";for(int x:E)cout<<x<<',';cout<<" B="<<B<<" L="<<L<<'\n';}}if(all)cout<<"ALL_REFLECTED p="<<p<<" cases="<<cases.size()<<'\n';}else throw runtime_error("unknown mode");}cout<<mode<<" c="<<c<<" j="<<j<<" limit="<<limit<<" tested="<<tested<<" passed="<<passed<<" failed="<<failed<<'\n';}
