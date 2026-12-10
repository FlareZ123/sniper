// Exact bounded-tail root exclusion using the one-crossing theorem.
// Build: g++ -O3 -std=c++17 -fopenmp check_one_crossing_census_agent2.cpp -lgmpxx -lgmp -o census
// Run: ./census 61 70 80 6 [threads]; verify cutoff separately with Python.
// Fixed-width intermediates are bounded for C<=80 and E<=400.
#include <gmpxx.h>
#include <omp.h>
#include <algorithm>
#include <atomic>
#include <cassert>
#include <cstdlib>
#include <climits>
#include <iostream>
#include <mutex>
#include <vector>
static_assert(LONG_MAX >= 9223372036854775807L, "64-bit long required");
using Z=mpz_class; using Q=mpq_class; using std::vector;
struct Tail { int C,par; vector<int> ls; vector<long> s; Q K,ell2,J; };
struct Stats { long long cases=0, signs=0, fallback=0, gaps=0, exact=0, no_root=0, brackets=0, collisions=0, far=0; };
Z pow2(unsigned n){ Z z=1; z<<=n; return z; }
int parity(const Z& z){return mpz_odd_p(z.get_mpz_t());}
Z floorq(const Q& q){Z z; mpz_fdiv_q(z.get_mpz_t(),q.get_num_mpz_t(),q.get_den_mpz_t());return z;}
void add_stats(Stats& a,const Stats& b){a.cases+=b.cases;a.signs+=b.signs;a.fallback+=b.fallback;a.gaps+=b.gaps;a.exact+=b.exact;a.no_root+=b.no_root;a.brackets+=b.brackets;a.collisions+=b.collisions;a.far+=b.far;}
Tail make_tail(const vector<int>& ls){
 Tail t{0,0,ls,{1},Q(2),Q(-9),Q(12)};
 for(int l:ls){
  int sig=l%2?1:-1; t.C+=l;t.par^=(l%2==0);
  int n=t.s.size(); t.s.resize(n+l,0);
  for(int i=n-1;i>=0;i--)t.s[i+l]+=sig*t.s[i];
  Z p=pow2(l),d=p+sig;
  Q K=Q(l)*(Q(p/2)-sig)/d;
  Q w1=Q(3,2)*K;
  Q w2=(Q(9*l*(l-1))/4)*(Q(p/4)+sig)/d;
  t.K+=K;t.ell2+=w2-w1*w1;
  Q z=Q(sig,p);
  t.J+=(Q(3*l*l)/4)*z*(Q(3*l)*z-3*l+z+1)/((1+z)*(1+z)*(1+z));
 }
 assert((int)t.s.size()==t.C+1); return t;
}
void partitions(int n,int lo,vector<int>& ls,vector<Tail>& tails){
 if(n==0){tails.push_back(make_tail(ls));return;}
 for(int l=lo;l<=n;l++){ls.push_back(l);partitions(n-l,l,ls,tails);ls.pop_back();}
}
vector<long> coeffs(const Tail& t,int e){
 vector<long> a(e+t.C+4,0);
 for(int i=0;i<=t.C;i++)if(t.s[i]){
  a[i]+=t.s[i];a[i+1]-=t.s[i];a[i+2]-=2*t.s[i];a[i+e]-=t.s[i];a[i+e+3]-=t.s[i];
 }
 assert(a.front()==1 && a.back()!=0);return a;
}
// Signed numerator after clearing the common positive beta denominator.
int exact_sign(const Z& L,int D,const vector<long>& a){
 Z acc=L+D,prod=1,b=2*L+D,w;
 for(int r=1;r<(int)a.size();r++){
  acc*=b-r+1;prod*=L+r;
  if(a[r]){w=L+D-2*r;w*=a[r];acc+=w*prod;}
 }
 return sgn(acc);
}
// Fixed-point interval for R_r, with exact floor/ceiling, and a certified
// long-gap jump using the second-order product expansion with error 2D^6/L^3.
int sign_at(const Z& L,int D,const vector<long>& a,Stats& st){
 st.signs++;
 int R=a.size()-1;
 if(L<8L*D*D){st.exact++;return exact_sign(L,D,a);}
 unsigned bits=3*mpz_sizeinbase(L.get_mpz_t(),2)+64;
 Z scale=pow2(bits),lo=scale,hi=scale,sl=(L+D)*scale,sh=sl;
 Z twice=2*L,base=twice+D+1,tmp,den,w;
 Z L2=L*L,den0=4*L2*L,err=8*Z(D)*D*D*D*D*D;
 int r=0;
 for(int target=1;target<=R;target++)if(a[target]){
  int k=target-r;
  if(k>=8){
   // A=sum a_i, B=sum (-d_i a_i)+sum_{i<j} a_i a_j,
   // a_i=3i-D-1, d_i=D+1-i. These power sums fit signed long.
   long si=(long)k*(r+1+target)/2;
   auto sq=[](long n){return n*(n+1)*(2*n+1)/6;};
   long si2=sq(target)-sq(r),d=D+1;
   long A=3*si-d*k, A2=9*si2-6*d*si+d*d*k;
   long B=3*si2-4*d*si+d*d*k+(A*A-A2)/2;
   Z numer=den0+2*A*L2+B*L;
   assert(numer>err);
   den=den0<<k;
   tmp=lo*(numer-err);mpz_fdiv_q(lo.get_mpz_t(),tmp.get_mpz_t(),den.get_mpz_t());
   tmp=hi*(numer+err);mpz_cdiv_q(hi.get_mpz_t(),tmp.get_mpz_t(),den.get_mpz_t());
   st.gaps++;
  }else{
   for(int i=r+1;i<=target;i++){
    den=base-i;
    tmp=lo*(L+i);mpz_fdiv_q(lo.get_mpz_t(),tmp.get_mpz_t(),den.get_mpz_t());
    tmp=hi*(L+i);mpz_cdiv_q(hi.get_mpz_t(),tmp.get_mpz_t(),den.get_mpz_t());
   }
  }
  r=target;w=(L+D-2*r)*a[r];
  if(w>=0){sl+=w*lo;sh+=w*hi;}else{sl+=w*hi;sh+=w*lo;}
 }
 if(sl>0)return 1;if(sh<0)return -1;
 st.fallback++;return exact_sign(L,D,a);
}
Q center(const Tail& t,int e){
 Q H=e+1+2*t.K;
 // A71's Q_W after cancellation of the K^2 terms using w2=(3K/2)^2+ell2.
 return Q(pow2(e+1),3)*H-(Q(e*e)/4)+(t.K+Q(3,4))*e-Q(2,3)*t.K+Q(8,27)*t.ell2-2+t.J/H;
}
// Only the parity compatible with odd total profile is admissible.
// Uniqueness and strict sign separation of the real root are the theorem.
Z bracket_tail(const Tail& t,int e,Stats& st){
 st.cases++;int D=e+t.C+4;auto a=coeffs(t,e);
 Z min=e+5;if(parity(min)!=t.par)min++;
 Z z=floorq(center(t,e));if(parity(z)!=t.par)z--;if(z<min)z=min;
 int s=sign_at(z,D,a,st);if(s==0){st.collisions++;return z;}
 Z lo,hi,step=2;
 if(s>0){lo=z;hi=z+2;int sh=sign_at(hi,D,a,st);
  if(sh==0){st.collisions++;return hi;}
  if(sh<0){st.brackets++;return 0;}
  st.far++;
  while(sh>0){lo=hi;step*=2;hi+=step;sh=sign_at(hi,D,a,st);if(sh==0){st.collisions++;return hi;}}
 }else{
  if(z==min){st.no_root++;return 0;}
  hi=z;lo=z-2;int sl=sign_at(lo,D,a,st);
  if(sl==0){st.collisions++;return lo;}
  if(sl>0){st.brackets++;return 0;}
  st.far++;
  while(sl<0){if(lo==min){st.no_root++;return 0;}hi=lo;step*=2;lo-=step;if(lo<min)lo=min;
   sl=sign_at(lo,D,a,st);if(sl==0){st.collisions++;return lo;}}
 }
 while(hi-lo>2){Z mid=(lo+hi)/2;if(parity(mid)!=t.par)mid--;assert(mid>lo && mid<hi);
  int sm=sign_at(mid,D,a,st);if(sm==0){st.collisions++;return mid;}if(sm>0)lo=mid;else hi=mid;
 }
 st.brackets++;return 0;
}
int main(int argc,char** argv){
 int Cmin=argc>1?atoi(argv[1]):0,Cmax=argc>2?atoi(argv[2]):20,E=argc>3?atoi(argv[3]):400,J=argc>4?atoi(argv[4]):14,threads=argc>5?atoi(argv[5]):4;
 assert(Cmin>=0 && Cmax>=Cmin && Cmax<=80 && E>=20 && E<=400 && E%2==0 && J>=0);
 omp_set_num_threads(threads);
 Stats all;long long nt=0;double start=omp_get_wtime();
 for(int C=Cmin;C<=Cmax;C++){
  vector<Tail> tails;vector<int> ls;partitions(C,2,ls,tails);Stats per;std::mutex lock;
  #pragma omp parallel for schedule(dynamic,1)
  for(size_t i=0;i<tails.size();i++){
   Stats st;for(int e=2;e<E;e+=2){Z hit=bracket_tail(tails[i],e,st);
    if(hit!=0){std::lock_guard<std::mutex> g(lock);std::cout<<"COLLISION e="<<e<<" L="<<hit<<" rho=";for(int l:tails[i].ls)std::cout<<l<<",";std::cout<<std::endl;}
   }
   std::lock_guard<std::mutex> g(lock);add_stats(per,st);
  }
  nt+=tails.size();add_stats(all,per);
  std::cout<<"C="<<C<<" tails="<<tails.size()<<" cases="<<per.cases<<" signs="<<per.signs<<" exact="<<per.exact<<" fallback="<<per.fallback<<" gaps="<<per.gaps<<" no_root="<<per.no_root<<" brackets="<<per.brackets<<" far="<<per.far<<" collisions="<<per.collisions<<" elapsed="<<omp_get_wtime()-start<<std::endl;
  assert(per.cases==per.no_root+per.brackets+per.collisions);
  if(per.collisions)return 1;
 }
 std::cout<<"PASS C="<<Cmin<<".."<<Cmax<<" E="<<E<<" J="<<J<<" tails="<<nt<<" cases="<<all.cases<<" signs="<<all.signs<<" exact="<<all.exact<<" fallback="<<all.fallback<<" gaps="<<all.gaps<<" no_root="<<all.no_root<<" brackets="<<all.brackets<<" far="<<all.far<<" elapsed="<<omp_get_wtime()-start<<std::endl;
}
