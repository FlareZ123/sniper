// Independent exact verification of the finite Eulerian-interlacing bridge.
// Direct primitive-word inversion and product convolution, not log-derivatives.
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using Z=mpz_class;
using Poly=std::vector<Z>;
struct Br { Z lo,hi; };
static constexpr unsigned BITS=224;
const Z G=Z(1)<<BITS;
uint64_t evals=0;
void check(bool p,const char* s){if(!p)throw std::runtime_error(s);}
int Kmax(int n){return std::min(n,std::max(3,n/2+1));}
// x=-t/(1-t), t=-x/(1-x): increasing x orders roots from 0 to -infinity.
// (1-x)^d P(-x/(1-x)) = sum_j (-x)^j sum_i<=j p_i C(d-i,j-i).
Poly project(const Poly& p){
 int d=(int)p.size()-1;Poly a(d+1);
 for(int i=0;i<=d;i++){
  Z b=1;
  for(int j=i;j<=d;j++){
   if(j%2)a[j]-=p[i]*b;else a[j]+=p[i]*b;
   if(j<d)b=b*(d-j)/(j-i+1);
  }
 }
 return a;
}
int sign_at(const Poly& a,const Z& point){
 ++evals;
 check(point>=0&&point<=G,"outside projective interval");
 if(point==0)return sgn(a.front());
 if(point==G){Z s=0;for(auto& x:a)s+=x;return sgn(s);}
 unsigned cancel=std::min<unsigned>(BITS,mpz_scan1(point.get_mpz_t(),0));
 unsigned e=BITS-cancel;Z z=point>>cancel,v=a.back(),c;
 for(int i=(int)a.size()-2,j=1;i>=0;i--,j++){
  v*=z;mpz_mul_2exp(c.get_mpz_t(),a[i].get_mpz_t(),e*j);v+=c;
 }
 return sgn(v);
}
Br bisect(const Poly& a,Z l,Z r){
 int sl=sign_at(a,l),sr=sign_at(a,r);
 check(l<r&&sl*sr==-1,"reference missing sign change");
 while(true){
  Z edge=std::min(l,Z(G-r));
  if(edge>0&&(r-l)*(32768*a.size())<=edge)break;
  Z x=(l+r)/2;check(l<x&&x<r,"grid precision exhausted");
  int s=sign_at(a,x);
  if(s==0){
   Z h=std::min(Z(x-l),Z(r-x))/2;
   Z edge_x=std::min(x,Z(G-x));
   while(h>1&&h*(131072*a.size())>edge_x)h/=2;
   if(h==0)h=1;
   l=x-h;r=x+h;
   check(sign_at(a,l)*sign_at(a,r)==-1,"exact-root bracket failure");
   break;
  }
  if(s==sl)l=x;else{check(s==sr,"invalid sign");r=x;}
 }
 return {l,r};
}
std::vector<Br> roots(const Poly& a,const std::vector<Br>& old){
 std::vector<Br> out;Z l=0;
 for(auto& b:old){out.push_back(bisect(a,l,b.lo));l=b.hi;}
 out.push_back(bisect(a,l,G));
 check(out.size()+1==a.size(),"reference degree exhaustion");
 for(size_t i=0;i<out.size();i++){
  check(0<=out[i].lo&&out[i].lo<out[i].hi&&out[i].hi<=G,"bad interval");
  if(i)check(out[i-1].hi<out[i].lo,"reference intervals overlap");
 }
 return out;
}
std::vector<std::vector<Poly>> direct_product(int N){
 std::vector<std::vector<Poly>> rows(N+1);
 for(int n=3;n<=N;n++)rows[n].assign(Kmax(n)-2,Poly(n+1));
 for(int q=1;q<=N+1;q++){
  Poly prim(N+1),f(N+1);f[0]=1;Z power=1;
  for(int j=1;j<=N;j++){
   power*=q;prim[j]=power;
   for(int d=1;d<j;d++)if(j%d==0)prim[j]-=prim[d];
   check(prim[j]>=0&&mpz_divisible_ui_p(prim[j].get_mpz_t(),j),"primitive necklace divisibility");
  }
  for(int k=N;k>=3;k--){
   Z M=prim[k]/k;
   if(M!=0){
    const Poly old=f;Z mult=1;
    for(int r=1;r*k<=N;r++){
     Z top=mult*(M+r-1);check(mpz_divisible_ui_p(top.get_mpz_t(),r),"multiset division");mult=top/r;
     for(int n=r*k;n<=N;n++)if(old[n-r*k]!=0)mpz_addmul(f[n].get_mpz_t(),old[n-r*k].get_mpz_t(),mult.get_mpz_t());
    }
   }
   for(int n=k;n<=N;n++)if(k<=Kmax(n)&&q<=n+1)rows[n][k-3][q-1]=f[n];
  }
 }
 // Solve the triangular color-count system independently of the numerator transform.
 for(int n=3;n<=N;n++){
  Poly bin(n+1);bin[0]=1;
  for(int j=1;j<=n;j++)bin[j]=bin[j-1]*(n+j)/j;
  for(auto& f:rows[n]){
   Poly d(n+1);
   for(int j=0;j<=n;j++){
    d[j]=f[j];for(int i=0;i<j;i++)mpz_submul(d[j].get_mpz_t(),d[i].get_mpz_t(),bin[j-i].get_mpz_t());
    check(d[j]>=0,"negative descent coefficient");
   }
   check(d[0]==0&&d[n-1]==0&&d[n]==0&&d[1]>0&&d[n-2]>0,"degree or extreme coefficients");
   f=Poly(d.begin()+1,d.begin()+n-1);
  }
 }
 // Literal permutations, with a different cycle walk: inspect length from each vertex.
 for(int n=3;n<=std::min(N,9);n++){
  std::vector<int> p(n);std::iota(p.begin(),p.end(),0);
  std::vector<Poly> d(n+1,Poly(n-2));
  do{
   int shortest=n,des=0;
   for(int i=0;i<n;i++){
    if(i>0&&p[i-1]>p[i])des++;
    int len=1,j=p[i];while(j!=i){j=p[j];++len;}
    shortest=std::min(shortest,len);
   }
   if(shortest>=3){check(des>=1&&des<=n-2,"literal degree");for(int k=3;k<=shortest;k++)d[k][des-1]++;}
  }while(std::next_permutation(p.begin(),p.end()));
  for(int k=3;k<=n;k++)check(d[k]==rows[n][std::min(k,Kmax(n))-3],"literal coefficient mismatch");
 }
 return rows;
}
int main(int argc,char** argv){try{
 int N=argc>1?std::stoi(argv[1]):128, low=argc>2?std::stoi(argv[2]):3;check(N>=5&&N<=128&&low>=3&&low<=N,"range 3..128");
 auto rows=direct_product(N);check(rows[3][0]==Poly{2}&&rows[4][0]==Poly{3,3}&&rows[5][0]==Poly{6,12,6},"small literal rows");
 std::cerr<<"PASS direct product and triangular descent inversion; literal permutations n<=9\n";
 Poly A{1};std::vector<Br> prev;uint64_t reps=0,labels=0,gap_signs=0;
 for(int n=3;n<=N;n++){
  int m=n-1;Poly b(m);
  for(int i=0;i<m-1;i++){b[i]+=(i+1)*A[i];b[i+1]+=(m-i-1)*A[i];}
  A=std::move(b);prev=roots(project(A),prev);
  check(prev.size()==(size_t)(n-2),"Eulerian root count");
  if(n==5){check(A==Poly{1,11,11,1},"n=5 reference");continue;}
  if(n<low)continue;
  for(auto& p:rows[n]){
   auto h=project(p);int d=n-3;check((int)h.size()==d+1,"row degree");
   for(int i=0;i<=d;i++){
    int expected=(i%2)?-1:1;
    // Certify both endpoints of every Eulerian isolating interval, stronger than gap-only checks.
    if(sign_at(h,prev[i].lo)!=expected||sign_at(h,prev[i].hi)!=expected){
     std::cerr<<"FAIL n="<<n<<" k="<<(&p-&rows[n][0]+3)<<" bracket="<<i<<"\n";
     throw std::runtime_error("strict signs at reference brackets");
    }
    gap_signs+=2;
   }
   reps++;
  }
  labels+=n-2;
  if(n%10==0||n==N)std::cerr<<"PASS n="<<n<<" represented="<<reps<<" exact signs="<<evals<<"\n";
 }
 std::cout<<"PASS n="<<low<<".."<<N<<" strict except n=5; represented rows="<<reps<<" labeled cutoffs="<<labels<<" row-bracket signs="<<gap_signs<<" total signs="<<evals<<"\n";
 return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
