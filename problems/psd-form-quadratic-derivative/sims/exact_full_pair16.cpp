#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <cstdint>
#include <algorithm>
using Z=mpz_class;using I=int64_t;using U=uint64_t;
template<U P> U powmod(U a,U e){U z=1;for(;e;e>>=1,a=a*a%P)if(e&1)z=z*a%P;return z;}
template<U P> U mod(I x){I t=x%I(P);return U(t<0?t+P:t);}
template<U P> bool inverse(const std::vector<std::vector<I>>& a,std::vector<std::vector<U>>& inv){
 int n=a.size();std::vector<std::vector<U>> m(n,std::vector<U>(2*n));
 for(int i=0;i<n;++i){for(int j=0;j<n;++j)m[i][j]=mod<P>(a[i][j]);m[i][n+i]=1;}
 for(int k=0;k<n;++k){int p=k;while(p<n&&m[p][k]==0)++p;if(p==n)return false;std::swap(m[k],m[p]);U z=powmod<P>(m[k][k],P-2);
  for(int j=k;j<2*n;++j)m[k][j]=m[k][j]*z%P;
  for(int i=0;i<n;++i)if(i!=k&&m[i][k]){U q=m[i][k];m[i][k]=0;for(int j=k+1;j<2*n;++j)m[i][j]=(m[i][j]+P-q*m[k][j]%P)%P;}
 }
 inv.resize(n);for(int i=0;i<n;++i)inv[i].assign(m[i].begin()+n,m[i].end());return true;
}
bool reconstruct(const Z& mod,const Z& a,const Z& B,Z& num,Z& den){
 Z r=mod,s=a,t=0,u=1;while(s>B){Z q=r/s;Z nr=r-q*s;Z nt=t-q*u;r=s;s=nr;t=u;u=nt;}
 if(u==0||abs(u)>B)return false;Z g;mpz_gcd(g.get_mpz_t(),s.get_mpz_t(),u.get_mpz_t());if(g!=1)return false;
 if(u<0){s=-s;u=-u;}num=s;den=u;return true;
}
bool decode(const std::vector<Z>& x,const Z& M,const std::vector<std::vector<I>>& a,const std::vector<I>& b){
 int n=x.size();Z B=M/2;mpz_sqrt(B.get_mpz_t(),B.get_mpz_t());Z D=1;std::vector<Z> nums(n),dens(n);
 for(int i=0;i<n;++i){if(!reconstruct(M,x[i],B,nums[i],dens[i]))return false;mpz_lcm(D.get_mpz_t(),D.get_mpz_t(),dens[i].get_mpz_t());if(D>B)return false;}
 for(int i=0;i<n;++i)nums[i]*=D/dens[i];
 for(int i=0;i<n;++i){Z v=0;for(int j=0;j<n;++j)if(a[i][j])v+=Z(a[i][j])*nums[j];if(v!=D*b[i])return false;}
 std::cout<<D<<'\n';for(auto& x:nums)std::cout<<x<<'\n';return true;
}
template<U P> bool solve(const std::vector<std::vector<I>>& a,const std::vector<I>& b){
 int n=a.size();std::vector<std::vector<U>> inv;if(!inverse<P>(a,inv))return false;
 std::vector<I> r=b;std::vector<U> bm(n),d(n);std::vector<Z> x(n);Z M=1;
 // A coefficient and dimension bound implies every residual product fits int64.
 for(int it=1;it<=1200;++it){
  for(int i=0;i<n;++i)bm[i]=mod<P>(r[i]);
  for(int i=0;i<n;++i){U acc=0;for(int j=0;j<n;++j){acc+=inv[i][j]*bm[j];if((j&7)==7)acc%=P;}d[i]=acc%P;}
  for(int i=0;i<n;++i){I acc=r[i];for(int j=0;j<n;++j)acc-=a[i][j]*I(d[j]);if(acc%I(P))return false;r[i]=acc/I(P);}
  for(int i=0;i<n;++i)x[i]+=M*d[i];M*=P;
  if(it%10==0 && decode(x,M,a,b))return true;
 }
 return false;
}
int main(){int n;if(!(std::cin>>n)||n<1||n>1500)return 1;std::vector<std::vector<I>> a(n,std::vector<I>(n));std::vector<I> b(n);for(int i=0;i<n;++i){for(I& x:a[i]){if(!(std::cin>>x)||x< -1000000||x>1000000)return 2;}if(!(std::cin>>b[i])||b[i]<-1000000000000000LL||b[i]>1000000000000000LL)return 2;}if(solve<1000000007>(a,b)||solve<1000000009>(a,b)||solve<998244353>(a,b))return 0;return 3;}
