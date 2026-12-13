// Exact common-attachment two-arm residue sums, all prefix subsets.
// Include the exact primitive-lift scalar data from progression30.cpp.
#define main progression30_main
#include "progression30.cpp"
#undef main
#include <functional>
#include <memory>
using V=std::vector<Z>;
struct Ring {
 R r;int D;V pol,one;std::vector<V> X;std::map<int,V> inverses;
 Ring(int A):r(A),D(r.hs*r.ph),pol(D+1),one(D),X(r.K,V(D)){
  P cp=cyclopoly(r.hc);for(int i=0;i<=r.ph;i++)pol[i*r.hs]=normmod(cp[i]*r.powers[mod(r.ph-i,r.t)],r.N);
  assert(pol[D]==1);one[0]=1;X[0]=one;
  for(int e=1;e<r.K;e++){
   V p(D);Z top=X[e-1][D-1];for(int j=1;j<D;j++)p[j]=X[e-1][j-1];
   for(int j=0;j<D;j++)p[j]=normmod(p[j]-top*pol[j],r.N);X[e]=std::move(p);
  }
  assert(X[M]==scalar(2));assert(product(X.back(),X[1])==one);
 }
 V scalar(int z){V a(D);a[0]=normmod(Z(z),r.N);return a;}
 V product(const V&a,const V&b){
  if(D==1)return V{mul(a[0],b[0],r.N)};
  V v(2*D-1);for(int i=0;i<D;i++)if(a[i]!=0)for(int j=0;j<D;j++)if(b[j]!=0)v[i+j]+=a[i]*b[j];
  for(int k=2*D-2;k>=D;k--){Z c=normmod(v[k],r.N);if(c!=0)for(int j=0;j<D;j++)if(pol[j]!=0)v[k-D+j]-=c*pol[j];}
  v.resize(D);for(Z&c:v)c=normmod(c,r.N);return v;
 }
 V subtract(const V&a,const V&b){V c(D);for(int j=0;j<D;j++)c[j]=normmod(a[j]-b[j],r.N);return c;}
 V binom(int e){return subtract(one,X[mod(e,r.K)]);}
 V inverse(int e){
  e=mod(e,r.K);assert(e);if(inverses.count(e))return inverses[e];
  if(D==1){V v{inv(binom(e)[0],r.N)};assert(product(v,binom(e))==one);return inverses[e]=v;}
  int g=std::gcd(r.hs,e),d=r.hc/std::gcd(r.hc,e),p=phi(d),step=r.hs/g;
  P cp=cyclopoly(d);Z eval=0;V out(D),sum(D);
  // P_e(Y)=c_e^phi(d)*Phi_d(Y^step/c_e), with P_e(X^e)=0.
  for(int j=0;j<=p;j++){
   Z coef=normmod(cp[j]*r.powers[mod((long)(e/g)*(p-j),r.t)],r.N);
   eval+=coef;for(int k=0;k<D;k++)out[k]+=coef*sum[k];
   for(int m=0;m<step;m++)for(int k=0;k<D;k++)sum[k]=normmod(sum[k]+X[mod((long)e*(j*step+m),r.K)][k],r.N);
  }
  Z ie=inv(normmod(eval,r.N),r.N);for(Z&z:out)z=normmod(z*ie,r.N);
  assert(product(out,binom(e))==one);return inverses[e]=out;
 }
};
uint64_t mix(uint64_t z){z^=z>>30;z*=0xbf58476d1ce4e5b9ULL;z^=z>>27;z*=0x94d049bb133111ebULL;return z^(z>>31);}
uint64_t fingerprint(const V&v){uint64_t x=0x9e3779b97f4a7c15ULL;for(const Z&z:v)x=mix(x^mpz_get_ui(z.get_mpz_t()));return x;}
struct Record{uint64_t hash,code;};
struct Table{
 std::vector<Record> tab;size_t mask;
 Table(size_t n){size_t cap=1;while(cap<2*n)cap<<=1;tab.resize(cap);mask=cap-1;}
 void insert(uint64_t h,uint64_t code){assert(code);size_t i=h&mask;while(tab[i].code)i=(i+1)&mask;tab[i]={h,code};}
 template<class F> void query(uint64_t h,F f){size_t i=h&mask;while(tab[i].code){if(tab[i].hash==h)f(tab[i].code);i=(i+1)&mask;}}
};
struct Profile {V T;std::vector<V> rat;};
void scan(int A){
 assert(9<=A&&A<=24);Ring ring(A);int n=A-1;uint64_t S=uint64_t(1)<<n;uint64_t low=S-1;
 std::vector<Profile> p(122);std::vector<int> weights;for(int w=1;w<=121;w++)if(w!=120){
  weights.push_back(w);p[w].T=ring.product(ring.product(ring.X[mod(-M-w,ring.r.K)],ring.binom(-A)),ring.inverse(-M-w-A));
  p[w].rat.resize(n);for(int j=0;j<n;j++){int s=j+1;p[w].rat[j]=ring.product(ring.binom(M-s),ring.inverse(-s-w));}
 }
 auto evaluate=[&](int w,uint64_t mask){V h=p[w].T;for(int j=0;j<n;j++)if((mask>>j)&1)h=ring.product(h,p[w].rat[j]);return h;};
 auto enumerate=[&](int w,auto&& emit){
  auto rec=[&](auto&&self,int j,uint64_t mask,const V& h)->void{
   if(j==n){emit(mask,h);return;}self(self,j+1,mask,h);V next=ring.product(h,p[w].rat[j]);self(self,j+1,mask|(uint64_t(1)<<j),next);
  };rec(rec,0,0,p[w].T);
 };
 Table table(61*S);uint64_t stored=0,queries=0,hashhits=0,exact=0;V two=ring.scalar(2);
 for(int w:weights)if(w<=60||w==121){enumerate(w,[&](uint64_t mask,const V&h){table.insert(fingerprint(h),(uint64_t(w)<<n)|mask);stored++;});}
 assert(stored==61*S);
 for(int w:weights){enumerate(w,[&](uint64_t mask,const V& h){queries++;V target=ring.subtract(two,h);table.query(fingerprint(target),[&](uint64_t code){
  int u=code>>n;uint64_t shape=code&low;if(u!=121&&w!=121&&u+w>120)return;hashhits++;
  if(evaluate(u,shape)==target){exact++;std::cout<<"H "<<A<<' '<<u<<' '<<shape<<' '<<w<<' '<<mask<<'\n';}
 });});}
 assert(queries==120*S);std::cout<<"D "<<A<<' '<<stored<<' '<<queries<<' '<<hashhits<<' '<<exact<<'\n'<<std::flush;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):9,hi=argc>2?atoi(argv[2]):20;for(int A=lo;A<=hi;A++)scan(A);}
