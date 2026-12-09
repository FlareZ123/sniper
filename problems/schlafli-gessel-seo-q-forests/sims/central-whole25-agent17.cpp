#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <gmpxx.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::int256_t;
#ifndef DEPTH
#define DEPTH 52
#endif
constexpr int H=DEPTH,L=H+18,R=16,M=L+30,N=3*L+22,C=16;
using I=int64_t;using Poly=array<I,H+1>;
const Poly zero{}; const Poly one=[](){Poly x{};x[0]=1;return x;}();
Poly add(Poly a,const Poly& b,int s=0,int z=1){for(int i=0;i+s<=H;i++)a[i+s]+=z*b[i];return a;}
Poly mul(const Poly&a,const Poly&b,int k=H){Poly c{};for(int i=0;i<=k;i++)if(a[i])for(int j=0;j+i<=k;j++)c[i+j]+=a[i]*b[j];return c;}
Poly G[N+1][N+1],cut[N+1][N+1][C+1],gr[N+1];
mpz_class profiles[L+7][L+1][L+1];bool ready[L+7][L+1][L+1];
void init(){for(int n=0;n<=N;n++){G[n][0]=G[n][n]=one;for(int k=1;k<n;k++)G[n][k]=add(G[n-1][k-1],G[n-1][k],k);}
 gr[0]=one;for(int j=1;j<=N;j++)gr[j]=add(gr[j-1],gr[j-1],j,-1);
 for(int l=0;l<=N;l++){cut[l][l][0]=one;for(int u=l+1;u<=N;u++){cut[l][u][0]=one;for(int c=1;c<=min(C,u-l);c++){auto x=add(cut[l][u-1][c-1],cut[l][u-1][c-1],u-1,-1);cut[l][u][c]=add(x,cut[l][u-1][c],c);}}}
}
const mpz_class& entry(int e,int a,int f){assert(e>=-6&&a>=0&&f>=0);e=min(e,L);a=min(a,L);f=min(f,L);int p=e+6;auto &out=profiles[p][a][f];if(ready[p][a][f])return out;ready[p][a][f]=true;
 int u=abs(e)+a+f,v=u+e,b=abs(e)+a,l0=min(b,v),h0=max(0,-e);assert(u<=N&&v>=0&&max(u,v)<=2*min(u,v));
 Poly rev{};
 for(int i=0;i*i<=H;i++)for(int j=0;j*j<=H;j++){
  int loss=i*i+abs(v-b)*i+j*j+abs(e)*j;if(loss>H)continue;int l=l0-i,h=h0+j,t=e+h,c=b-l;
  if(l<0||l>u||h<0||h>min(l,u-l)||t<0||t>l||c<0||c>u-l)continue;assert(c<=C);
  int k=H-loss;Poly x=mul(G[u][l],G[l][h],k);x=mul(x,G[u-l][h],k);x=mul(x,G[l][t],k);x=mul(x,gr[h],k);x=mul(x,cut[l][u][c],k);rev=add(rev,x,loss);
 }
 assert(rev[0]==1);array<uint64_t,2*(H+1)> pos{},neg{};for(int k=0;k<=H;k++){if(rev[k]>=0)pos[2*k]=rev[k];else neg[2*k]=-rev[k];}mpz_class n;mpz_import(out.get_mpz_t(),pos.size(),-1,8,0,0,pos.data());mpz_import(n.get_mpz_t(),neg.size(),-1,8,0,0,neg.data());out-=n;return out;
}
struct P{int e,a,f;bool valid()const{return a>=0&&f>=0&&(e>=0||a+f>=-e);}};
struct Pair {P a,b;bool valid()const{return a.valid()&&b.valid();}};
Pair entries(int p,int q,int d,int J,int K,int eps,int k,bool inv,bool upper){
 // In the upper coordinates J=t-z; in mixed coordinates J=t-u.
 if(upper) return {{d+(inv?q:0),K-k,J+k-(inv?q:0)},{d-p+(inv?0:q),K+2*p-eps+k,J+eps-k-(inv?0:q)}};
 if(inv) return {{d+q,K+2*min(0,d+q)-k,J+k-d-q},{d-p,K+2*min(p,d)-eps+k,J+eps-k-d}};
 return {{d,K+2*min(0,d)-k,J+k-d},{d+q-p,K+2*min(p,d+q)-eps+k,J+eps-k-d-q}};
}
int256_t pow5[H+1];uint64_t tests=0;int256_t minprefix=(int256_t(1)<<240),minlast=minprefix;double smallest=1e100;
mpz_class acc,prod,tmp;array<uint64_t,2*(H+1)> buf;
void term(const Pair& pp,int loss,int sign){assert(loss>=0&&loss<=H&&pp.valid());const auto &a=entry(pp.a.e,pp.a.a,pp.a.f),&b=entry(pp.b.e,pp.b.a,pp.b.f);mpz_mul(prod.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());mpz_mul_2exp(prod.get_mpz_t(),prod.get_mpz_t(),128*loss);if(sign==1)acc+=prod;else {mpz_mul_ui(prod.get_mpz_t(),prod.get_mpz_t(),-sign);acc-=prod;}}
bool cmp(int p,int q,int d,int J,int K,int eps,bool upper){
 int g=p*q,lambda=1<<max({2,p,q});
 int lo,hi,loi,hii;
 if(upper){lo=max(-J,eps-K-2*p);hi=min(K,J+eps-q);loi=max(q-J,eps-K-2*p);hii=min(K,J+eps);}
 else {lo=max(d-J,eps-K-2*min(p,d+q));hi=min(K+2*min(0,d),J+eps-d-q);loi=max(d+q-J,eps-K-2*min(p,d));hii=min(K+2*min(0,d+q),J+eps-d);}
 if(loi>hii)return true;
 // Check structural support independent of allocation at an arbitrary feasible inverted k.
 if(!entries(p,q,d,J,K,eps,loi,true,upper).valid())return true;
 assert(lo<=hi&&entries(p,q,d,J,K,eps,lo,false,upper).valid());
 int k0=clamp(0,lo,hi),m=k0*(k0-eps);assert(abs(k0)<=R&&m<=R*R);assert(R*(R-1)>H+m);
 acc=0;
 for(int k=max(lo,-R);k<=min(hi,R);k++){int loss=k*(k-eps)-m;if(loss<=H)term(entries(p,q,d,J,K,eps,k,false,upper),loss,1);}
 for(int k=max(loi,-R);k<=min(hii,R);k++){int loss=2*g+k*(k-eps)-m;assert(loss>=2*g);if(loss<=H)term(entries(p,q,d,J,K,eps,k,true,upper),loss,-lambda);}
 mpz_fdiv_r_2exp(tmp.get_mpz_t(),acc.get_mpz_t(),128*(H+1));buf.fill(0);size_t cnt=0;mpz_export(buf.data(),&cnt,-1,8,0,0,tmp.get_mpz_t());assert(cnt<=buf.size());
 int256_t pref=0;unsigned carry=0;for(int k=0;k<=H;k++){using U=unsigned __int128;U old=(U(buf[2*k+1])<<64)|buf[2*k];U dig=old+carry;carry=(dig<old)||(dig>>127);__int128 c=static_cast<__int128>(dig);pref=5*pref+(int256_t(c)<<k);if(pref<0){cerr<<"negative prefix "<<k<<" "<<pref<<"\n";return false;}minprefix=min(minprefix,pref);}
 minlast=min(minlast,pref);smallest=min(smallest,pref.convert_to<double>()/pow5[H].convert_to<double>());++tests;
 return 4*pref>pow5[H];
}
int main(int argc,char**argv){init();pow5[0]=1;for(int k=1;k<=H;k++)pow5[k]=5*pow5[k-1];int dstart=argc>=4?atoi(argv[3]):-1000,dend=argc>=5?atoi(argv[4]):1000;
 for(auto pq:{pair{1,1},pair{1,2},pair{2,1},pair{1,3},pair{3,1},pair{1,4},pair{4,1},pair{2,2},pair{1,5},pair{5,1},pair{1,6},pair{6,1},pair{2,3},pair{3,2}}){int p=pq.first,q=pq.second;if(argc>=3&&(p!=atoi(argv[1])||q!=atoi(argv[2])))continue;
 for(int d=max(1-q,dstart);d<=min(L+p,dend);d++){
  if(d<p&&d<=0&&d+q-p<=0&&(d<0||d+q-p<0))continue;
  bool upper=d>=p;
  int jmin=upper?q/2:d+q/2,kmin=upper?-p:-min(0,d)-min(p,d+q);
  for(int J=jmin;J<=M;J++)for(int K=kmin;K<=M;K++)for(int eps=0;eps<2;eps++){
   if(!cmp(p,q,d,J,K,eps,upper)){cerr<<"FAIL "<<p<<' '<<q<<" d,J,K,eps "<<d<<' '<<J<<' '<<K<<' '<<eps<<" minimum "<<smallest<<"\n";return 1;}}
  if(d%10==0)cout<<"progress "<<p<<' '<<q<<' '<<d<<" tested "<<tests<<" min "<<smallest<<"\n"<<flush;
 }
 cout<<"PASS "<<p<<' '<<q<<" tests "<<tests<<" min prefix "<<minprefix<<" min last "<<minlast<<" / "<<pow5[H]<<" ratio "<<smallest<<"\n"<<flush;
 }}
