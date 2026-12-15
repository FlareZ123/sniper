// Independent finite cross-cutoff certificate: logarithmic-derivative
// alphabet recurrence, binomial projective transform, exact dyadic signs.
#include <gmpxx.h>
#include <algorithm>
#include <chrono>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using V=std::vector<Z>;
struct Row {int n,k; V f,a,p;};
struct Br {Z lo,hi;};
const unsigned bits=192;
const Z grid=Z(1)<<bits;
unsigned long long signs=0;
void req(bool p,const char* s){if(!p)throw std::runtime_error(s);}
int mu(int n){int s=1;for(int p=2;p*p<=n;++p)if(n%p==0){n/=p;s=-s;if(n%p==0)return 0;}return n>1?-s:s;}
int sg(const Z& z){return mpz_sgn(z.get_mpz_t());}
std::vector<std::vector<Row>> generate(int N){
  std::vector<std::vector<Row>> rows(N+1);
  for(int n=3;n<=N;++n)for(int k=3;k<=std::min(n,n/2+1+(n==3));++k)rows[n].push_back({n,k,V(n+1),{}, {}});
  for(int q=1;q<=N+1;++q){
    V powers(N+1),primitive(N+1),logder(N+1),f(N+1);powers[0]=1;
    for(int i=1;i<=N;++i)powers[i]=powers[i-1]*q;
    for(int j=1;j<=N;++j)for(int d=1;d<=j;++d)if(j%d==0)primitive[j]+=mu(d)*powers[j/d];
    // logder[i] is sum_{j|i,j>=k} j*M_j(q), updated by descending k.
    for(int k=N;k>=3;--k){
      for(int i=k;i<=N;i+=k)logder[i]+=primitive[k];
      if(k>N/2+1)continue;
      std::fill(f.begin(),f.end(),0);f[0]=1;
      for(int n=k;n<=N;++n){
        Z z=logder[n];
        for(int i=k;i<=n-k;++i)if(logder[i]!=0&&f[n-i]!=0)mpz_addmul(z.get_mpz_t(),logder[i].get_mpz_t(),f[n-i].get_mpz_t());
        req(mpz_divisible_ui_p(z.get_mpz_t(),n),"alphabet division");
        mpz_divexact_ui(f[n].get_mpz_t(),z.get_mpz_t(),n);
        req(f[n]>=0,"negative alphabet count");
        if(q<=n+1 && k-3<(int)rows[n].size())rows[n][k-3].f[q-1]=f[n];
      }
    }
  }
  unsigned long long cells=0;
  for(int n=3;n<=N;++n)for(auto &r:rows[n]){
    V choose(n+1),D(n+1);choose[0]=1;
    for(int j=1;j<=n;++j){choose[j]=choose[j-1]*(n+2-j)/j;if(j&1){} }
    for(int j=0;j<=n;++j){for(int i=0;i<=j;++i){if(i&1)mpz_submul(D[j].get_mpz_t(),choose[i].get_mpz_t(),r.f[j-i].get_mpz_t());else mpz_addmul(D[j].get_mpz_t(),choose[i].get_mpz_t(),r.f[j-i].get_mpz_t());}req(D[j]>=0,"negative descent coefficient");++cells;}
    req(D[0]==0&&D[n-1]==0&&D[n]==0&&D[1]>0&&D[n-2]>0,"degree/endpoint mismatch");
    r.a=V(D.begin()+1,D.begin()+n-1);
    // Q(y)=y^d P((y-1)/y), coefficient of y^{d-j} is
    // (-1)^j sum_{i>=j} a_i C(i,j), by direct binomial expansion.
    int d=n-3;r.p=V(d+1);
    for(int i=0;i<=d;++i){Z c=1;for(int j=0;j<=i;++j){if(j&1)mpz_submul(r.p[d-j].get_mpz_t(),r.a[i].get_mpz_t(),c.get_mpz_t());else mpz_addmul(r.p[d-j].get_mpz_t(),r.a[i].get_mpz_t(),c.get_mpz_t());if(j<i)c=c*(i-j)/(j+1);}}
  }
  std::cerr<<"independent logarithmic recurrence: "<<cells<<" exact coefficients\n";
  // Ordinary one-line descents, literal cycle cutoff, exhaustive small oracle.
  for(int n=3;n<=std::min(8,N);++n){
    std::vector<int> s(n);std::iota(s.begin(),s.end(),0);
    std::vector<V> counts(n+1,V(n-2));
    do {int md=n,des=0;std::vector<bool> vis(n);for(int i=0;i<n;++i){if(i&&s[i-1]>s[i])++des;if(!vis[i]){int l=0,j=i;do{vis[j]=true;++l;j=s[j];}while(j!=i);md=std::min(md,l);}}if(md>=3){req(des>=1&&des<=n-2,"literal descent degree");for(int k=3;k<=md;++k)++counts[k][des-1];}}while(std::next_permutation(s.begin(),s.end()));
    for(int k=3;k<=n;++k){int rep=std::min(k,rows[n].back().k);req(counts[k]==rows[n][rep-3].a,"literal permutation mismatch");}
  }
  std::cerr<<"literal permutation oracle through n=8: PASS\n";
  return rows;
}
int eval(const Row& r,const Z& y){
  ++signs; if(y==0)return sg(r.p[0]);
  unsigned shift=std::min<unsigned>(bits,mpz_scan1(y.get_mpz_t(),0)), den=bits-shift;
  Z z=y>>shift, v=r.p.back(), term;
  for(int i=(int)r.p.size()-2,j=1;i>=0;--i,++j){v*=z;mpz_mul_2exp(term.get_mpz_t(),r.p[i].get_mpz_t(),den*j);v+=term;}
  return sg(v);
}
Z inside(const Z& a,const Z& b){Z w=b-a;req(w>1,"dyadic grid exhausted");unsigned k=mpz_sizeinbase(w.get_mpz_t(),2);k=k>2?k-2:0;Z t=((a+b)>> (k+1))<<k;if(t<=a)t+=(Z(1)<<k);if(t>=b)t=(a+b)/2;req(a<t&&t<b,"bad dyadic point");return t;}
Br bracket(const Row& r,Z a,Z b){int l=eval(r,a),u=eval(r,b);req(l*u==-1,"reference endpoints do not alternate");while(true){Z edge=std::min(a,Z(grid-b));if(edge>0&&(b-a)*(8192*r.n)<=edge)return{a,b};Z c=inside(a,b);int t=eval(r,c);if(t==0){Z h=std::min(Z(c-a),Z(b-c))/2;if(h<1)h=1;while(h>1&&h*(32768*r.n)>std::min(c,Z(grid-c)))h/=2;Z x=c-h,y=c+h;req(a<=x&&y<=b&&eval(r,x)*eval(r,y)==-1,"exact reference root bracket");return{x,y};}if(t==l)a=c;else{req(t==u,"bad root sign");b=c;}}}
std::vector<Br> base(const Row& r){std::vector<Br> a;Z l=0;int t=eval(r,l);for(int j=1;j<=256;++j){Z h=grid*j/256;int s=eval(r,h);if(!s)continue;if(t*s==-1)a.push_back(bracket(r,l,h));l=h;t=s;}req(a.size()==r.a.size()-1,"base root count");return a;}
std::vector<Br> next(const Row& r,const std::vector<Br>& old){std::vector<Br> a;Z l=0;for(auto& x:old){a.push_back(bracket(r,l,x.lo));l=x.hi;}a.push_back(bracket(r,l,grid));req(a.size()==r.a.size()-1,"next root count");return a;}
int parity(int d){return d&1?-1:1;}
bool good(const std::vector<Row>& f,const std::vector<Row>& g,int i,const Z& z){int d=f[0].n-3;for(auto& r:f)if(eval(r,z)!=parity(d-(i+1)/2))return false;for(auto& r:g)if(eval(r,z)!=parity(d-i/2))return false;return true;}
int main(int argc,char**argv){try{int N=argc>1?std::stoi(argv[1]):128;req(N>=8&&N<=128,"range 8..128");auto rows=generate(N);
  req(rows[3][0].a==V{2}&&rows[4][0].a==V{3,3}&&rows[5][0].a==V{6,12,6}&&rows[6][0].a==V{12,68,68,12}&&rows[6][1].a==V{9,53,47,11},"small cases");
  auto a=base(rows[6].back());unsigned long long pairs=0;int transitions=0;
  for(int n=6;n<N;++n){auto b=next(rows[n+1].back(),a);int d=n-3;req((int)a.size()==d&&(int)b.size()==d+1,"reference degree");Z prev=0;
    for(auto& r:rows[n])req(eval(r,0)==parity(d)&&eval(r,grid)==1,"f endpoint signs");for(auto& r:rows[n+1])req(eval(r,0)==parity(d+1)&&eval(r,grid)==1,"g endpoint signs");
    for(int i=0;i<2*d;++i){Z lo=i%2?a[i/2].hi:b[i/2].hi,hi=i%2?b[i/2+1].lo:a[i/2].lo;req(lo<hi,"reference overlap");Z z=inside(lo,hi);if(!good(rows[n],rows[n+1],i,z)){bool pass=false;for(int j=1;j<128&&!pass;++j){Z zz=lo+(hi-lo)*j/128;if(lo<zz&&zz<hi&&good(rows[n],rows[n+1],i,zz)){z=zz;pass=true;}}req(pass,"missing common separator");}req(prev<z&&z<grid,"separator order");prev=z;}
    a=std::move(b);pairs+=(unsigned long long)(n-2)*(n-1);++transitions;if(n%10==0||n==N-1)std::cerr<<"PASS through transition "<<n<<" signs="<<signs<<"\n";
  }
  std::cout<<"PASS independent cross-cutoff certificate: transitions="<<transitions<<" pairs="<<pairs<<" exact signs="<<signs<<"\n";
}catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
