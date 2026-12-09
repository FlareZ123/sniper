// Exact modular certificate for odd cyclic mixed-prime n=p*N, p in {5,7,11,13}, N<251.
// A positive 2-design necessarily has uniform singleton replication; test that identity
// modulo a fixed prime. A failed congruence is a proof of unequal exact replication.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using u32=uint32_t; using u64=uint64_t;
constexpr u32 P=1000000007;
u32 sub(u32 a,u32 b){return a>=b?a-b:a+P-b;}
u32 mul(u32 a,u32 b){return (u64)a*b%P;}
u32 powmod(u32 a,u32 b){u32 x=1;for(;b;b>>=1,a=mul(a,a))if(b&1)x=mul(x,a);return x;}
int least(int n){for(int d=2;d*d<=n;++d)if(n%d==0)return d;return n;}
int mu(int n){int s=1;for(int d=2;d*d<=n;++d)if(n%d==0){n/=d;s=-s;if(n%d==0)return 0;}return n>1?-s:s;}
vector<int> divisors(int n){vector<int>d;for(int j=1;j<=n;++j)if(n%j==0)d.push_back(j);return d;}
vector<u32> fact,ifact;
u32 C(int n,int k){if(k<0||k>n)return 0;return mul(fact[n],mul(ifact[k],ifact[n-k]));}
struct Stats{u64 orders=0,dirs=0,profiles=0,after1=0,after2=0,after3=0,after4=0,afterAll=0,afterPair=0;};
Stats run(int n){
 int K=(n-3)/2, v=n-2;
 auto ds=divisors(n);
 vector<vector<int>> ram(ds.size(),vector<int>(n));
 for(size_t j=0;j<ds.size();j++){
  int e=ds[j];for(int d:divisors(e)){int t=d*mu(e/d);if(t)for(int x=0;x<n;x+=d)ram[j][x]+=t;}
 }
 // Full subset counts from character orders. Then delete 0 in place.
 vector<u32> A((size_t)(K+1)*n); A[0]=1;
 u32 ni=powmod(n,P-2); vector<pair<size_t,u32>> terms;
 for(int k=1;k<=K;k++){
  terms.clear();for(size_t j=0;j<ds.size();j++){int e=ds[j];if(k%e==0)terms.emplace_back(j,mul(C(n/e,k/e),ni));}
  for(int x=0;x<n;x++){
   int64_t s=0;for(auto [j,b]:terms)s+=(int64_t)ram[j][x]*b;
   s%=P;if(s<0)s+=P;
   A[(size_t)k*n+x]=sub((u32)s,A[(size_t)(k-1)*n+x]);
  }
 }
 Stats S; S.orders=1;
 for(int a:ds)if(a<n){
  S.dirs++;
  vector<int> ys; for(int y=1;y<n&&ys.size()<4;y++)if(y!=a)ys.push_back(y);
  assert(ys.size()==4);
  vector<u32>B(n),Bn(n);B[0]=1;
  vector<u32> Ball((size_t)(K+1)*n);Ball[0]=1; vector<pair<int,int>> candidates;
  vector<vector<u32>> F(4,vector<u32>(n)),Fn(4,vector<u32>(n));for(auto&f:F)f[0]=1;
  vector<int> xa(n);vector<vector<int>> xy(4,vector<int>(n));
  for(int x=0;x<n;x++){xa[x]=(x-a+n)%n;for(int j=0;j<4;j++)xy[j][x]=(x-ys[j]+n)%n;}
  for(int k=1;k<=K;k++){
   auto row=A.data()+(size_t)k*n;
   for(int x=0;x<n;x++)Bn[x]=sub(row[x],B[xa[x]]);
   copy(Bn.begin(),Bn.end(),Ball.begin()+(size_t)k*n);
   if(k>=2){S.profiles+=n;
    for(int x=0;x<n;x++){
     u32 target=mul(k,Bn[x]);
     if(mul(v,F[0][xy[0][x]])!=target)continue;S.after1++;
     if(mul(v,F[1][xy[1][x]])!=target)continue;S.after2++;
     if(mul(v,F[2][xy[2][x]])!=target)continue;S.after3++;
     if(mul(v,F[3][xy[3][x]])!=target)continue;S.after4++;
     candidates.emplace_back(k,x);
    }
   }
   for(int j=0;j<4;j++)for(int x=0;x<n;x++)Fn[j][x]=sub(Bn[x],F[j][xy[j][x]]);
   B.swap(Bn);F.swap(Fn);
  }
  auto val=[&](int k,int x){return Ball[(size_t)k*n+x];};
  for(auto [k,x]:candidates){
   u32 target=mul(k,val(k,x));bool ok=true;
   for(int y=1;y<n&&ok;y++)if(y!=a){
    u32 count=0;int xx=x;
    for(int t=1;t<=k;t++){xx=xx>=y?xx-y:xx+n-y;u32 c=val(k-t,xx);count=(t&1)?sub(count,P-c):sub(count,c);}
    ok=mul(v,count)==target;
   }
   if(!ok)continue;S.afterAll++;
   u32 target2=mul(k-1,target);bool ok2=true;
   for(int y=1;y<n&&ok2;y++)if(y!=a)for(int z=y+1;z<n&&ok2;z++)if(z!=a){
    u32 count=0;int xx=x;
    for(int t=1;t<k;t++){xx=xx>=y?xx-y:xx+n-y;int xxx=xx;for(int u=1;u<=k-t;u++){xxx=xxx>=z?xxx-z:xxx+n-z;u32 c=val(k-t-u,xxx);count=((t+u)&1)?sub(count,c):sub(count,P-c);}}
    ok2=mul(mul(v,v-1),count)==target2;
   }
   if(ok2){S.afterPair++;cerr<<"SURVIVOR n="<<n<<" a="<<a<<" k="<<k<<" x="<<x<<"\n";}
  }
 }
 cout<<"n="<<n<<" directions="<<S.dirs<<" profiles="<<S.profiles<<" after="<<S.after1<<","<<S.after2<<","<<S.after3<<","<<S.after4<<","<<S.afterAll<<","<<S.afterPair<<endl;
 return S;
}
int main(){
 assert(least(P)==P); int L=13*251;fact.resize(L+1);ifact.resize(L+1);fact[0]=1;for(int i=1;i<=L;i++)fact[i]=mul(fact[i-1],i);ifact[L]=powmod(fact[L],P-2);for(int i=L;i>0;i--)ifact[i-1]=mul(ifact[i],i);
 Stats all;
 for(int p:{5,7,11,13})for(int N=p;N<251;N+=2){
  if(least(N)<p)continue;
  int m=N;while(m%p==0)m/=p;if(m==1)continue;
  auto s=run(p*N);all.orders+=s.orders;all.dirs+=s.dirs;all.profiles+=s.profiles;all.after1+=s.after1;all.after2+=s.after2;all.after3+=s.after3;all.after4+=s.after4;all.afterAll+=s.afterAll;all.afterPair+=s.afterPair;
 }
 cout<<"TOTAL orders="<<all.orders<<" directions="<<all.dirs<<" profiles="<<all.profiles<<" after="<<all.after1<<","<<all.after2<<","<<all.after3<<","<<all.after4<<","<<all.afterAll<<","<<all.afterPair<<endl;
 return all.afterPair!=0;
}
