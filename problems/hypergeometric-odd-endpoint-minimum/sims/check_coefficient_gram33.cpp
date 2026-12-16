#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <chrono>
using Z=mpz_class; using P=std::vector<Z>;
P aff(const P& p,long a,long b){P q(p.size()+1);for(size_t i=0;i<p.size();i++){q[i]+=a*p[i];q[i+1]+=b*p[i];}return q;}
P mul(const P& p,const P& q){P r(p.size()+q.size()-1);for(size_t i=0;i<p.size();i++)for(size_t j=0;j<q.size();j++)mpz_addmul(r[i+j].get_mpz_t(),p[i].get_mpz_t(),q[j].get_mpz_t());return r;}
std::vector<P> coeff(int n){std::vector<P> p{{Z(1)}},h{{Z(1)}},c;Z bin=1;for(int i=0;i<n;i++){p.push_back(aff(p.back(),i-1,i-2));h.push_back(aff(h.back(),i+1,i+2));}for(int j=0;j<=n;j++){P z=mul(p[j],h[n-j]);for(auto& x:z)x*=bin;c.push_back(std::move(z));if(j<n){bin*=n-j;bin/=j+1;}}return c;}
// Signed base 2^(8*w) digits. Export each digit as w little-endian bytes;
// carry of -1 is propagated for negative coefficients. No unsigned wrap is ignored.
void pack(const std::vector<P>& c,int n,size_t w,bool reverse,Z& out){size_t L=2*n+1;std::vector<unsigned char> data(w*(L*(n-1)+n+1),0);Z B=Z(1)<<(8*w),x;long carry=0;for(int pos=0;pos<n;pos++){int j=reverse?n-pos:pos+1;for(size_t i=0;i<L && pos*L+i<L*(n-1)+n+1;i++){x=(i<c[j].size()?c[j][i]:Z(0))+carry;carry=x<0?-1:0;if(carry<0)x+=B;size_t count=0;mpz_export(data.data()+w*(pos*L+i),&count,-1,1,0,0,x.get_mpz_t());if(count>w)std::abort();}}mpz_import(out.get_mpz_t(),data.size(),-1,1,0,0,data.data());if(carry<0)out-=Z(1)<<(8*data.size());}
std::vector<P> corr(const std::vector<P>& c,int n){Z maxc=0;for(int j=1;j<=n;j++)for(auto x:c[j]){if(x<0)x=-x;if(x>maxc)maxc=x;}Z bound=maxc*maxc*(n+1)*(n+1);size_t bits=mpz_sizeinbase(bound.get_mpz_t(),2)+2,w=(bits+7)/8,L=2*n+1;Z X,Y;pack(c,n,w,false,X);pack(c,n,w,true,Y);Z prod=X*Y;
size_t digits=L*(2*n-1);Z mod=Z(1)<<(8*w*digits),B=Z(1)<<(8*w),half=B/2;prod%=mod;if(prod<0)prod+=mod;std::vector<unsigned char> buf(w*digits,0);size_t count=0;mpz_export(buf.data(),&count,-1,1,0,0,prod.get_mpz_t());if(count>buf.size())std::abort();
std::vector<P> b(n,P(L));Z d;long carry=0;for(size_t pos=0;pos<digits;pos++){mpz_import(d.get_mpz_t(),w,-1,1,0,0,buf.data()+w*pos);d+=carry;carry=d>=half?1:0;if(carry)d-=B;int k=int(pos/L)-(n-1);if(k>0&&k<n)b[k][pos%L]=-k*d;}
return b;}
std::vector<P> gram(const std::vector<P>& b,int n){int L=2*n+1,N=n-1;std::vector<P> d(N+1,P(L));P h(L);for(int k=N;k>=1;k--){for(int i=0;i<L;i++){d[k][i]=b[k][i]-2*h[i];h[i]=b[k][i]-h[i];}}return d;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):111;long long tests=0;for(int n=3;n<=maxn;n+=2){auto t=std::chrono::steady_clock::now();auto c=coeff(n);auto b=corr(c,n);if(n<=15){for(int k=1;k<n;k++){P s(2*n+1);for(int j=1;j<=n-k;j++){P p=mul(c[j],c[j+k]);for(size_t i=0;i<p.size();i++)s[i]-=k*p[i];}if(s!=b[k]){std::cerr<<"packing mismatch "<<n<<" "<<k<<"\n";return 1;}}}auto d=gram(b,n);if(std::none_of(d[2].begin(),d[2].end(),[](const Z& x){return x>0;})){std::cerr<<"zero first diagonal "<<n<<"\n";return 1;}for(int i=0;i<=2*n;i++){for(int k=2;k<n;k+=2){if(d[k][i]<0){std::cerr<<"negative diag "<<n<<" "<<k<<" "<<i<<"\n";return 1;}tests++;}for(int k=3;k<n-1;k+=2){if(d[k][i]*d[k][i]>d[k-1][i]*d[k+1][i]){std::cerr<<"bad local Gram "<<n<<" "<<k<<" "<<i<<"\n";return 1;}tests++;}}std::cout<<n<<" PASS; cumulative "<<tests<<" checks, "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<" s\n"<<std::flush;}}
