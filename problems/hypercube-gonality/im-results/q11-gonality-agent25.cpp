// Exact Q11 certificate. Build: g++ -O3 -std=c++17 q11-gonality-agent25.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int n=11,N=1<<n,d=N/2-1;
using P=array<int,n+1>;
int binom[n+1][n+1],M,last;
int C(int a,int b){return a>=0&&a<=n&&b>=0&&b<=a?binom[a][b]:0;}
// KK k-fold lower shadow, using the binomial expansion of m.
int sh(int m,int a,int k){
 if(!m)return 0;if(!k)return m;if(a<k)return 0;if(a==k)return 1;
 int b=a;while(b<n&&C(b+1,a)<=m)++b;
 return C(b,a-k)+sh(m-C(b,a),a-1,k);
}
vector<vector<vector<int>>> KK(n+1);
vector<vector<int>> nu(n+1);
P caps{};
uint64_t total=0,cheap=0,checked=0,rawfail=0,rankrefine=0,fail=0;
void init(){
 for(int a=0;a<=n;++a){binom[a][0]=binom[a][a]=1;for(int b=1;b<a;++b)binom[a][b]=binom[a-1][b-1]+binom[a-1][b];}
 for(int a=0;a<=n;++a){KK[a].resize(3);for(int k=0;k<=2;++k){KK[a][k].resize(C(n,a)+1);for(int m=0;m<=C(n,a);++m)KK[a][k][m]=sh(m,a,k);}}
 for(int i=0;i<n;++i){int a=n-i;nu[i].resize(C(n,i)+1);int v=0;for(int m=0;m<=C(n,i);++m){while(v<C(n-1,a)&&v+1+KK[a][1][v+1]<=m)++v;nu[i][m]=v;}}
 nu[n]={0,1};
 // Edge upper bound E and full-span connected edge upper bound F.
 vector<int>E={0,0},F={-1,0};
 for(int j=1;j<=n;++j){int half=1<<(j-1);vector<int>ee(2*half+1),ff(2*half+1,-1);
  for(int s=1;s<=2*half;++s)ee[s]=ee[s-1]+__builtin_popcount(s-1);
  for(int a=0;a<=half;++a)for(int b=0;b<=a;++b)assert(E[a]+E[b]+b<=ee[a+b]);
  for(int v=1;v<=half;++v)if(F[v]>=0)for(int u=1;u<=v;++u){int s=v+u;ff[s]=max(ff[s],min(ee[s],F[v]+E[u]+u));}
  E.swap(ee);F.swap(ff);
 }
 int t=0;M=0;for(int s=0;s<=N/2;++s)if(n*s-2*E[s]<=d)t=s;
 for(int s=1;s<=t;++s)if(F[s]>=0&&n*s-2*F[s]<=d)M=s;
 last=0;while((1<<(last+1))<=M)++last;
 assert(t==341&&3*t<N&&M==339&&last==8);
 // The floor-capacity packing inequalities for consecutive shell pairs.
 for(int j=1;j<n-1;j+=2){int a=C(n,j)/(j+1),b=C(n,j+1)/(j+2);
  for(int x=0;x<=a;++x){int y=(C(n,j+1)-KK[n-j][1][(j+1)*x])/(j+2);assert(x*b+y*a<=a*b);}
 }
 assert(C(n,1)/2==5&&C(n,2)/3==18);
 assert(nu[3][45]==9&&nu[4][36]==8);
 cout<<"t="<<t<<" M="<<M<<" last="<<last<<'\n';
}
int cut(const P&f){int z=0;for(int i=0;i<=last;++i)z+=(n-2*i)*f[i];return z;}
template<class Fun>void walk(P&f,int a,int left,Fun &fun){
 if(a>last){fun(f);return;}
 int hi=min({left,C(n,a),f[a-1]*(n-a+1)/a});
 while(hi&&KK[a][1][hi]>f[a-1])--hi;
 for(int m=0;m<=hi;++m){f[a]=m;walk(f,a+1,left-m,fun);}f[a]=0;
}
P layer(const P&s,int h,int k){
 P l{};for(int z=0;z<=n;++z){if(z<=k+1){l[z]=C(n,z);continue;}int i=z-k;l[z]=KK[n-i][k][s[i]];}
 int z=k+2;if(h){int delta=n-1-h,m=s[2];int non=min(n*C(delta,z-1)/z,(C(n,2)-m)*C(delta-1,z-2)/C(z,2));l[z]=max(l[z],C(n,z)-non);}return l;
}
bool pass(const P&s,int r,int h){
 // Twice the paired-shell constants: M_1=5, M_2=55/2.
 for(int k=1;k<=2;++k){P l=layer(s,h,k);int sum=0;for(int z=0;z<=n;++z){sum+=l[z];if(2*(sum-caps[z])>=(k==1?10:55)*r)return true;}}return false;
}
bool passes_all_ranks(const P&s,int r){
 if(r<=0||pass(s,r,0))return true;
 // Within a fixed ceiling-log bucket, all neighborhood lower bounds are identical;
 // proving the largest allowed rank suffices for every smaller rank in that bucket.
 for(int h=0;(h?(1<<(h-1)):0)<r;++h)if(!pass(s,min(r,1<<h),h))return false;
 return true;
}
int main(){
 init();P f{};f[0]=1;f[1]=n;
 auto witness=[&](const P&b){++total;if(cut(b)>d)return;++cheap;int sum=0;for(int z=0;z<=n;++z){sum+=b[z];caps[z]=max(caps[z],sum);}};
 walk(f,2,M-n-1,witness);
 assert(total==72051203&&cheap==8281644);
 const P expected={1,12,67,176,219,290,324,333,334,334,334,334};assert(caps==expected);
 auto support=[&](const P&s){
  int r=0;for(int i=0;i<=last;++i)r+=nu[i][s[i]];
  int degreecap=1<<(2*s[2]/n);r=min(r,degreecap);++checked;
  if(passes_all_ranks(s,r))return;
  ++rawfail;
  // Joint grade-3/grade-4 nullity refinement, proved in the manuscript.
  if(s[3]==45&&s[4]==36){int sum=0;for(int i=0;i<=last;++i)sum+=nu[i][s[i]];r=min(degreecap,sum-1);++rankrefine;}
  if(!passes_all_ranks(s,r)){++fail;cerr<<"failed support:";for(int x:s)cerr<<' '<<x;cerr<<" rank "<<r<<'\n';}
 };
 walk(f,2,M-n-1,support);
 assert(checked==total&&rawfail==9&&rankrefine==9&&fail==0);
 cout<<"profiles="<<total<<" cheap="<<cheap<<"\ncapacities:";for(int x:caps)cout<<' '<<x;
 cout<<"\nchecked="<<checked<<" rawfail="<<rawfail<<" rankrefine="<<rankrefine<<" finalfail="<<fail<<'\n';
}
