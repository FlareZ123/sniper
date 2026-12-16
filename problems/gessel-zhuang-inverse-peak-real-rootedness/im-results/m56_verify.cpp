// Exact finite certification for GZ conditional rows of weighted sizes m=5,6.
// g++ -O3 -fopenmp m56_verify.cpp -lgmpxx -lgmp -o m56_verify
// OMP_NUM_THREADS=5 ./m56_verify 599
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <omp.h>
using Z=mpz_class; using P=std::vector<Z>;
static void req(bool b,const char* s){if(!b)throw std::runtime_error(s);}
static long C(int n,int k){if(k<0||k>n)return 0;long v=1;for(int i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
static void trim(P& p){while(p.size()>1&&p.back()==0)p.pop_back();}
static void add(P& p,const P& q,long c){if(p.size()<q.size())p.resize(q.size());for(size_t i=0;i<q.size();i++)p[i]+=c*q[i];trim(p);}
static std::vector<P> weighted(int m,bool L,int N){
 std::vector<P> W(1,P{1});
 for(int n=1;n<=N;n++){
  P p(n/2+1);
  if(n<=m&&n%2==0){int h=n/2;long c=L?((h%2?-1:1)*C(m/2,h)):C(m,n);for(int k=0;k<=h;k++)p[k]+=c*(k%2?-1:1)*C(h,k);}
  for(int j=1;j<=m&&j<=n;j++){
   long c=(j%2?1:-1)*C(m,j);
   for(int k=0;k<=j/2;k++){
    long a=c*(k%2?-1:1)*C(j/2,k);
    for(size_t i=0;i<W[n-j].size();i++)p[i+k]+=a*W[n-j][i];
   }
  }
  trim(p);for(auto& x:p)req(x>=0,"weighted negativity"); W.push_back(std::move(p));
 }
 return W;
}
struct Row{int m,n;bool L;std::string tag;P p;};
static void emit(std::vector<Row>& out,int m,int n,bool L,const char* tag,P p,long divisor){
 trim(p);req(p.back()>0,"zero row");for(auto& x:p){req(x>=0&&mpz_divisible_ui_p(x.get_mpz_t(),divisor),"coefficient or division failure");x/=divisor;}
 out.push_back({m,n,L,tag,std::move(p)});
}
static std::vector<Row> rows(int N){
 std::vector<Row> out;
 for(bool L:{false,true}){
  std::array<std::vector<P>,7> w;for(int m=2;m<=6;m++)w[m]=weighted(m,L,N);
  for(int n=4;n<=N;n++){
   auto W=[&](int m)->const P&{return w[m][n];};
   P p=W(5);add(p,W(3),1-2*n);add(p,P{2L*n*n-2*n-2},1);emit(out,5,n,L,"L2",std::move(p),16);
   if(n>=5){p=W(5);add(p,W(4),-2);add(p,W(3),5-2*n);add(p,W(2),4*n-8);add(p,P{2L*n*n-10*n+10},1);emit(out,5,n,L,"U5",std::move(p),16);
    p=W(6);add(p,W(4),2-2*n);add(p,W(2),2L*n*n-4*n-1);emit(out,6,n,L,"P2",std::move(p),32);
   }
   if(n>=6){p=W(6);add(p,W(5),-2);add(p,W(4),6-2*n);add(p,W(3),4*n-10);add(p,W(2),2L*n*n-12*n+15);add(p,P{-4L*n*n+20*n-20},1);emit(out,6,n,L,"U6",std::move(p),32);
    if(!L){p=W(5);add(p,W(4),-4);add(p,W(3),13-2*n);add(p,W(2),8*n-32);add(p,P{2L*n*n-26*n+66},1);emit(out,5,n,L,"G5",std::move(p),8);}
   }
   if(n>=7&&!L){p=W(6);add(p,W(5),-4);add(p,W(4),14-2*n);add(p,W(3),8*n-36);add(p,W(2),2L*n*n-28*n+79);add(p,P{-8L*n*n+72*n-152},1);emit(out,6,n,L,"G6",std::move(p),16);}
  }
 }
 return out;
}
// Floating point only proposes positive dyadic abscissae, never signs.
// After exact ordering, integer Horner at -a/2^b returns the exact sign.
struct Dyad{unsigned long a; unsigned b;};
static Dyad dyad(long double v){int e;long double f=frexpl(v,&e);req(v>0&&std::isfinite(v),"nonpositive proposal");unsigned long a=(unsigned long)ldexpl(f,28);int b=28-e;req(a>0&&b>=-20&&b<2048,"bad proposal");if(b<0){a<<=-b;b=0;}while(b>0&&!(a&1UL)){a>>=1;--b;}return {a,(unsigned)b};}
static bool less(Dyad a,Dyad b){Z x=a.a,y=b.a;return (x<<b.b)<(y<<a.b);}
static int esign(const P& p,Dyad t){Z v=p.back(),q;unsigned long b=0;for(int i=int(p.size())-2;i>=0;i--){b+=t.b;mpz_mul_ui(v.get_mpz_t(),v.get_mpz_t(),t.a);mpz_neg(v.get_mpz_t(),v.get_mpz_t());mpz_mul_2exp(q.get_mpz_t(),p[i].get_mpz_t(),b);v+=q;}return mpz_sgn(v.get_mpz_t());}
static int samples(const P& p,int m,int n,bool L){
 const long double pi=acosl(-1.0L),a=pi/m,b=(m-1)/2;
 auto phase=[&](long double r){long double th=atan2l(2*r*sinl(a),1-r*r);long double del=(L&&m%2)?atan2l(r*sinl(a),1-r*cosl(a)):atan2l(r*r*sinl(2*a),1-r*r*cosl(2*a));return n*th+(L?-b*a:a)+del;};
 int last=1,changes=0;Dyad prev{0,0};
 for(int j=1; L?2*j<n:2*j<n+1; j++){
  long double lo=0,hi=1;for(int s=0;s<48;s++){long double mid=(lo+hi)/2;if(phase(mid)<j*pi)lo=mid;else hi=mid;}
  long double r=(lo+hi)/2,u=powl(r,m),v=4*u/((1-u)*(1-u));Dyad t=dyad(v);req(less(prev,t),"proposal order");prev=t;
  int s=esign(p,t);if(s){changes+=(s!=last);last=s;}
 }
 changes+=(last!=((p.size()%2)?1:-1));return changes;
}
// Exact Descartes fallback on the positive half-line, with projective bisection.
static int var(const P& p){int v=0,last=0;for(auto& x:p){int s=mpz_sgn(x.get_mpz_t());if(s){v+=(last&&s!=last);last=s;}}return v;}
static void red(P& p){unsigned long b=~0UL;for(auto& x:p)if(x!=0)b=std::min(b,mpz_scan1(x.get_mpz_t(),0));if(b&&b!=~0UL)for(auto& x:p)mpz_tdiv_q_2exp(x.get_mpz_t(),x.get_mpz_t(),b);}
static P shift2(P p){int d=int(p.size())-1;for(int k=d-1;k>=0;k--)for(int j=k;j<d;j++)p[j]+=p[j+1];for(int j=1;j<=d;j++)mpz_mul_2exp(p[j].get_mpz_t(),p[j].get_mpz_t(),j);return p;}
static int fallback(P p){for(size_t i=1;i<p.size();i+=2)p[i]=-p[i];Z g=0;for(auto& x:p)mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),x.get_mpz_t());for(auto& x:p)x/=g;std::vector<std::pair<P,int>> s;s.emplace_back(std::move(p),0);int roots=0,splits=0;
 while(!s.empty()){auto [q,d]=std::move(s.back());s.pop_back();int v=var(q);if(!v)continue;if(v==1){roots++;continue;}req(++splits<500000&&d<2048,"unresolved Descartes");P r=shift2(q);int k=0;while(k+1<(int)r.size()&&r[k]==0)k++;req(k<=1,"repeated midpoint");roots+=k;r.erase(r.begin(),r.begin()+k);std::reverse(q.begin(),q.end());P l=shift2(std::move(q));std::reverse(l.begin(),l.end());trim(l);trim(r);red(l);red(r);s.emplace_back(std::move(l),d+1);s.emplace_back(std::move(r),d+1);}
 return roots;
}
int main(int argc,char** argv){int N=argc>1?std::stoi(argv[1]):599;auto v=rows(N);long roots=0,count=0,fb=0,maxzP=0,maxzL=0,fail=0;double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:roots,count,fb,fail) reduction(max:maxzP,maxzL)
 for(size_t i=0;i<v.size();i++){
  auto& r=v[i];try{P p=r.p;long z=0;while(p.size()>1&&p.front()==0){p.erase(p.begin());z++;}if(r.L){req(z>=1,"missing left zero");maxzL=std::max(maxzL,z);}else maxzP=std::max(maxzP,z);int d=int(p.size())-1;int k=samples(p,r.m,r.n,r.L);if(k!=d){++fb;k=fallback(p);}req(k==d,"root count");roots+=k;count++;
  }catch(const std::exception& e){
   #pragma omp critical
   std::cerr<<"FAIL "<<r.tag<<" "<<r.n<<" "<<r.L<<" "<<e.what()<<"\n";fail++;
  }
  if(i%500==0){
   #pragma omp critical
   std::cerr<<"processed index "<<i<<"/"<<v.size()<<" seconds="<<omp_get_wtime()-start<<"\n";
  }
 }
 std::cout<<"N="<<N<<" rows="<<count<<" negative_simple_roots="<<roots<<" fallback="<<fb<<" max_zero_P="<<maxzP<<" max_zero_L="<<maxzL<<" failures="<<fail<<" seconds="<<omp_get_wtime()-start<<"\n";return fail!=0;
}
