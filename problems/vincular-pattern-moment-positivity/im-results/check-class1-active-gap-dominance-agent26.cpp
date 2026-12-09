// Exact Class 1 shifted Hankel dominance certificates on active gaps 2..n.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Z=mpz_class;
struct Masks { vector<unsigned> masks; vector<pair<int,int>> ops; };
int bitlen(const Z& z){return mpz_sizeinbase(z.get_mpz_t(),2);}
void combinations(int L,int r,int start,unsigned mask, vector<unsigned>& out){
 if(!r){out.push_back(mask);return;}
 for(int j=start;j<=L-r;++j) combinations(L,r-1,j+1,mask|(1u<<j),out);
}
vector<Masks> build(int L){
 vector<Masks> groups(L+1);
 for(int r=1;r<=L;++r){
  auto& g=groups[r]; combinations(L,r,0,0,g.masks);
  vector<int> ix(1u<<L,-1);
  for(int i=0;i<(int)g.masks.size();++i) ix[g.masks[i]]=i;
  for(int j=0;j<r;++j) for(int i=(int)g.masks.size()-1;i>=0;--i){
   unsigned m=g.masks[i], t=m; for(int a=0;a<j;++a)t&=t-1;
   int pos=__builtin_ctz(t);
   if(pos+1<L && !(m&(1u<<(pos+1)))){
    unsigned nn=m^(1u<<pos)^(1u<<(pos+1)); assert(ix[nn]>i);
    g.ops.emplace_back(i,ix[nn]);
   }
  }
 }
 return groups;
}
vector<Z> powers_of(const Z& q,int M){vector<Z> p(M+1);p[0]=1;for(int j=1;j<=M;++j)p[j]=p[j-1]*q;return p;}
vector<Z> Qs(int n,const vector<Z>& p){
 int L=n-1; vector<Z> Q(1u<<L);
 for(unsigned mask=0;mask<Q.size();++mask){
  vector<Z> v(1,Z(1));
  for(int j=2;j<=n;++j){
   Z sum=0; for(auto& x:v)sum+=x;
   vector<Z> next(j);
   // Gap j-1 is active iff j>=3 and its bit (j-3) is set.
   if(j>=3 && (mask&(1u<<(j-3)))){
    Z val=0;for(int h=0;h<(int)v.size();++h) val+=v[h]*p[h];
    fill(next.begin(),next.end(),val);
   }else{
    for(int k=0;k<j;++k){next[k]=sum;if(k<(int)v.size())sum+=v[k]*(p[k]-1);}
   }
   v.swap(next);
  }
  Z val=0;
  for(int h=0;h<n;++h){if(mask&(1u<<(n-2)))val+=v[h]*p[h];else val+=v[h];}
  Q[mask]=std::move(val);
 }
 return Q;
}
long long check(int n,int rlo=1,int rhi=20,int slo=1,int shi=20){
 assert(n>=2 && n<=20); int L=n-1;
 Z fact=1;for(int j=2;j<=n;++j)fact*=j;
 auto groups=build(L);vector<int> sw(1u<<L);
 for(unsigned m=1;m<sw.size();++m){int p=__builtin_ctz(m);sw[m]=sw[m&(m-1)]+p+2;}
 long long total=0;
 for(int r=max(1,rlo);r<=min(L,rhi);++r) for(int s=max(r,slo);s<=min(L,shi);++s){
  auto& R=groups[r];auto& S=groups[s];size_t nr=R.masks.size(),ns=S.masks.size();
  int degree=max(n*(n-1), (n-1)*(n-2)/2+n*(n-1)/2+r*(2*n-r+1)/2);
  Z pairs=Z((unsigned long)nr)*Z((unsigned long)ns);
  int b=2*bitlen(fact)+degree+bitlen(pairs)+3;
  Z B=Z(1)<<b, q=B+1;
  auto pw=powers_of(q,n*(n+1)/2);
  auto Q=Qs(n,pw);
  Z high=0;for(int d=0;d<=degree;++d)mpz_setbit(high.get_mpz_t(),(unsigned long)b*d+b-1);
  vector<Z> qr(nr),qs(ns);for(size_t i=0;i<nr;++i)qr[i]=Q[R.masks[i]];for(size_t j=0;j<ns;++j)qs[j]=Q[S.masks[j]];
  for(auto [i,j]:R.ops)qr[i]+=qr[j];for(auto [i,j]:S.ops)qs[i]+=qs[j];
  vector<Z> K(nr*ns);
  for(size_t i=0;i<nr;++i)for(size_t j=0;j<ns;++j){unsigned u=R.masks[i],v=S.masks[j];K[i*ns+j]=Q[u|v]*pw[sw[u&v]];}
  for(auto [i,k]:R.ops)for(size_t j=0;j<ns;++j)K[i*ns+j]+=K[k*ns+j];
  // Transform and check one row at a time; K becomes unneeded immediately.
  Z value, bits;
  for(size_t i=0;i<nr;++i){
   for(auto [j,k]:S.ops)K[i*ns+j]+=K[i*ns+k];
   for(size_t j=0;j<ns;++j){
    value=Q[0]*K[i*ns+j];mpz_submul(value.get_mpz_t(),qr[i].get_mpz_t(),qs[j].get_mpz_t());
    mpz_and(bits.get_mpz_t(),value.get_mpz_t(),high.get_mpz_t());
    if(value<0 || bits!=0){cerr<<"FAIL "<<n<<" "<<r<<" "<<s<<" "<<R.masks[i]<<" "<<S.masks[j]<<"\n";exit(1);}
   }
  }
  total+=nr*ns;
 }
 cout<<"PASS "<<n<<" rows "<<rlo<<".."<<rhi<<" columns "<<slo<<".."<<shi<<" count "<<total<<"\n"<<flush;return total;
}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):10,start=argc>2?stoi(argv[2]):2;long long t=0;int rlo=argc>3?stoi(argv[3]):1,rhi=argc>4?stoi(argv[4]):20,slo=argc>5?stoi(argv[5]):1,shi=argc>6?stoi(argv[6]):20;for(int n=start;n<=N;++n)t+=check(n,rlo,rhi,slo,shi);cout<<"TOTAL "<<t<<"\n";}
