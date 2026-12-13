#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <cstdint>
using namespace std;
using I=int64_t; using W=__int128_t; using U=__uint128_t;
const I P=1000000007;
I mod(W x){x%=P;return x<0?x+P:x;}
I power(I a,I b){I r=1;for(;b;b>>=1,a=mod(W(a)*a))if(b&1)r=mod(W(r)*a);return r;}
// Standard rational reconstruction. Verify congruence and size before use.
bool reconstruct(const mpz_class& x,const mpz_class& m,const mpz_class& bound,mpq_class& result){
 mpz_class a=m,b=x,u=0,v=1;
 while(b>bound){if(b==0)return false;mpz_class q=a/b,r=a-q*b,w=u-q*v;a=b;b=r;u=v;v=w;}
 if(v==0||abs(v)>bound)return false;if(v<0){v=-v;b=-b;}
 mpz_class g;mpz_gcd(g.get_mpz_t(),b.get_mpz_t(),v.get_mpz_t());if(g!=1)return false;
 if((x*v-b)%m!=0)return false;
 result=mpq_class(b,v);return true;
}
int main(int argc,char**argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int n,m;if(!(cin>>n>>m)||n<1||m<n)return 1;
 vector<int> p(n),index(m,-1),perm(n);for(int i=0;i<n;++i){cin>>p[i];if(p[i]<0||p[i]>=m||index[p[i]]>=0)return 1;index[p[i]]=i;perm[i]=i;}
 vector<vector<pair<int,I>>> rows(n),sq(n);vector<vector<I>> L(n,vector<I>(n));
 for(int j=0;j<n;++j){int k;cin>>k;for(int a=0;a<k;++a){int i;I c;cin>>i>>c;if(i<0||i>=m)return 1;rows[j].push_back({i,c});if(index[i]>=0){sq[index[i]].push_back({j,c});L[index[i]][j]=mod(c);}}}
 vector<I> inv(n);
 for(int i=0;i<n;++i){int t=i;while(t<n&&!L[t][i])++t;if(t==n){cerr<<"singular modular pivot "<<i<<'\n';return 2;}swap(L[i],L[t]);swap(perm[i],perm[t]);inv[i]=power(L[i][i],P-2);
  for(int j=i+1;j<n;++j){I c=L[j][i]=mod(W(L[j][i])*inv[i]);if(c)for(int k=i+1;k<n;++k)L[j][k]=mod(W(L[j][k])-W(c)*L[i][k]);}}
 cerr<<"LU complete "<<n<<" x "<<n<<'\n';
 vector<I> r(n),d(n);if(index[m-1]<0)return 1;r[index[m-1]]=1;
 vector<mpz_class> residues(n);mpz_class modulus=1;
 int maxsteps=argc>1?stoi(argv[1]):3000;
 for(int step=1;step<=maxsteps;++step){
  for(int i=0;i<n;++i){W s=r[perm[i]];for(int j=0;j<i;++j)s-=W(L[i][j])*d[j];d[i]=mod(s);}
  for(int i=n-1;i>=0;--i){W s=d[i];for(int j=i+1;j<n;++j)s-=W(L[i][j])*d[j];d[i]=mod(W(mod(s))*inv[i]);}
  for(int i=0;i<n;++i){W s=r[i];for(auto [j,c]:sq[i])s-=W(c)*d[j];if(s%P){cerr<<"bad residual\n";return 3;}s/=P;if(s<INT64_MIN||s>INT64_MAX){cerr<<"overflow\n";return 3;}r[i]=I(s);}
  for(int i=0;i<n;++i)mpz_addmul_ui(residues[i].get_mpz_t(),modulus.get_mpz_t(),d[i]);modulus*=P;
  if(step%10!=0)continue;
  mpz_class bound;mpz_class half=modulus/2;mpz_sqrt(bound.get_mpz_t(),half.get_mpz_t());
  vector<mpq_class> v(n);bool ready=true;for(int i=0;i<n;++i)if(!reconstruct(residues[i],modulus,bound,v[i])){ready=false;break;}
  if(step%50==0)cerr<<"lift "<<step<<" modulus bits "<<mpz_sizeinbase(modulus.get_mpz_t(),2)<<" reconstruct "<<ready<<'\n';
  if(!ready)continue;
  mpz_class den=1;for(auto& x:v)mpz_lcm(den.get_mpz_t(),den.get_mpz_t(),x.get_den_mpz_t());
  vector<mpz_class> num(n),sums(m);for(int i=0;i<n;++i){num[i]=v[i].get_num()*(den/v[i].get_den());for(auto [j,c]:rows[i])sums[j]+=num[i]*mpz_class(long(c));}
  bool full=true,square=true;for(int i=0;i<m;++i){mpz_class target=(i==m-1?den:mpz_class(0));if(sums[i]!=target){full=false;if(index[i]>=0)square=false;}}
  if(!square)continue;
  if(!full){cerr<<"exact square solution but not full span\n";return 4;}
  cerr<<"VERIFIED full exact identity at lift "<<step<<", denominator bits "<<mpz_sizeinbase(den.get_mpz_t(),2)<<'\n';cout<<den<<'\n';for(auto& a:num)cout<<a<<'\n';return 0;
 }
 cerr<<"no certificate within lift limit\n";return 5;
}
