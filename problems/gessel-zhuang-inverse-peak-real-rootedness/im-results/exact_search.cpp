// Gessel--Zhuang conditional rows; exact integer recurrence and Descartes certificates.
// g++ -O3 -fopenmp exact_search.cpp -lgmpxx -lgmp -o exact_search
// OMP_NUM_THREADS=5 ./exact_search 200 1 ... 50 51 64 80 100 125 150 200
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
#include <omp.h>
using Z=mpz_class; using P=std::vector<Z>; using M=std::vector<P>;
void trim(P& p){while(p.size()>1&&p.back()==0)p.pop_back();}
P plus(P a,const P& b,int s=1){a.resize(std::max(a.size(),b.size()));for(size_t i=0;i<b.size();i++)a[i]+=s*b[i];trim(a);return a;}
P times(P a,int s){for(auto& x:a)x*=s;trim(a);return a;}
M step(const M& prev,const M& cur,int n,bool A,bool B){
 int nr=(n+1-(A?0:1))/2+1,nc=(n+1-(B?0:1))/2+1;
 M out(nr,P(nc));
 for(int i=0;i<(int)cur.size();i++)for(int j=0;j<(int)cur[i].size();j++){
  const Z& x=cur[i][j];if(x==0)continue;
  int a=(A?1:2)+2*i,b=(B?1:2)+2*j,c=n-(A?0:1)-2*i,d=n-(B?0:1)-2*j;
  if(a*b)out[i][j]+=x*(a*b);
  if(c*b)out[i+1][j]+=x*(c*b);
  if(a*d)out[i][j+1]+=x*(a*d);
  if(c*d)out[i+1][j+1]+=x*(c*d);
 }
 int c=A&&B?n:n-1;
 if(c)for(int i=0;i<(int)prev.size();i++)for(int j=0;j<(int)prev[i].size();j++){
  Z x=prev[i][j]*c;if(x==0)continue;
  out[i][j]+=x;out[i+1][j]-=x;out[i][j+1]-=x;out[i+1][j+1]+=x;
 }
 for(auto& row:out)for(auto& x:row){assert(x>=0);assert(mpz_divisible_ui_p(x.get_mpz_t(),n+1));mpz_divexact_ui(x.get_mpz_t(),x.get_mpz_t(),n+1);}
 return out;
}
M tr(const M& a){M r(a[0].size(),P(a.size()));for(size_t i=0;i<a.size();i++)for(size_t j=0;j<a[i].size();j++)r[j][i]=a[i][j];return r;}
M runs(const M& Pp,const M& Lp,int n){
 M U;P old{0};
 for(int k=1;k<=n;k++){P row=(k%2?Lp[(k-1)/2]:Pp[(k-2)/2]);row=plus(std::move(row),old,-1);old=row;U.push_back(std::move(row));}
 P tail=(n%2?Pp[(n-1)/2]:Lp[n/2]);assert(plus(tail,U.back(),-1)==P{0});
 return U;
}
M biruns(const M& U,int n){if(n==1)return {{1}};M G;P old{0};for(auto& u:U){P g=plus(times(u,2),old,-1);G.push_back(g);old=g;}assert(G.back()==P{0});G.pop_back();return G;}
void primitive(P& p){Z g=0;for(auto& x:p){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),x.get_mpz_t());if(g==1)return;}if(g>1)for(auto& x:p)mpz_divexact(x.get_mpz_t(),x.get_mpz_t(),g.get_mpz_t());}
int sg(const Z& x){return mpz_sgn(x.get_mpz_t());}
int deg(P const& p){return (int)p.size()-1;}
struct Result{int degree,negative,repeated,zero;};
int variation(const P& p){int v=0,last=0;for(auto& x:p){int z=sg(x);if(z&&last&&z!=last)v++;if(z)last=z;}return v;}
void reduce2(P& p){mp_bitcnt_t t=~(mp_bitcnt_t)0;for(auto& x:p)if(x!=0){t=std::min(t,mpz_scan1(x.get_mpz_t(),0));if(!t)return;}if(t&&t!=~(mp_bitcnt_t)0)for(auto& x:p)mpz_tdiv_q_2exp(x.get_mpz_t(),x.get_mpz_t(),t);}
P shift2(P p){int d=deg(p);for(int k=d-1;k>=0;k--)for(int j=k;j<d;j++)p[j]+=p[j+1];for(int j=1;j<=d;j++)mpz_mul_2exp(p[j].get_mpz_t(),p[j].get_mpz_t(),j);return p;}
struct Iso{int roots=0,split=0,unresolved=0,maxdepth=0,repeated=0;};
void isolate(P p,int depth,Iso& out){
 int v=variation(p);if(!v)return;if(v==1){out.roots++;return;}out.maxdepth=std::max(out.maxdepth,depth);if(depth>=2048||++out.split>=500000){out.unresolved++;return;}
 P right=shift2(p);int mult=0;while(mult<deg(right)&&right[mult]==0)mult++;if(mult){out.roots+=mult;if(mult>1)out.repeated++;}
 std::reverse(p.begin(),p.end());P left=shift2(std::move(p));std::reverse(left.begin(),left.end());
 trim(left);if(mult)right.erase(right.begin(),right.begin()+mult);trim(right);reduce2(left);reduce2(right);
 isolate(std::move(left),depth+1,out);isolate(std::move(right),depth+1,out);
}
Result descartes(P p){trim(p);if(p==P{0})return {0,0,0,0};int z=0;while(p.size()>1&&p[0]==0){p.erase(p.begin());z++;}int d=deg(p);if(d<=0)return {d,0,0,z};
 for(int j=1;j<=d;j+=2)p[j]=-p[j];Iso iso;primitive(p);isolate(p,0,iso);return {d,iso.roots,iso.repeated,z};
}
bool newton(P p){trim(p);while(p.size()>1&&p.front()==0)p.erase(p.begin());int d=deg(p);for(int j=1;j<d;j++){if(p[j]*p[j]*(j*(d-j))<p[j-1]*p[j+1]*((j+1)*(d-j+1)))return false;}return true;}
void dump(const P& p,const std::string& tag,int n,int k){std::ofstream f("exception-"+tag+"-"+std::to_string(n)+"-"+std::to_string(k)+".txt");for(auto& x:p)f<<x<<"\n";}
int main(int argc,char** argv){
 int N=argc>1?std::stoi(argv[1]):200;std::set<int> targets;for(int i=2;i<argc;i++)targets.insert(std::stoi(argv[i]));
 M pp0{{1}},pp{{1}},lp0{{1}},lp{{1}},ll0{{1}},ll{{1}};long long newtons=0,roots=0;
 for(int n=1;n<=N;n++){
  M pl=tr(lp),up=runs(pp,lp,n),ul=runs(pl,ll,n),br=biruns(up,n);
  std::vector<std::pair<std::string,const M*>> ms={{"PP",&pp},{"LP",&lp},{"PL",&pl},{"LL",&ll},{"UP",&up},{"UL",&ul},{"GP",&br}};
  struct Job{std::string tag;int k;P p;};std::vector<Job> jobs;
  for(auto [tag,mat]:ms)for(int i=0;i<(int)mat->size();i++){
   auto& p=(*mat)[i];int k=i+(tag[0]=='U'||tag[0]=='G');assert(std::all_of(p.begin(),p.end(),[](auto& x){return x>=0;}));
   if(!newton(p)){std::cout<<"NEWTON FAILURE "<<tag<<" n="<<n<<" k="<<k<<std::endl;dump(p,tag,n,k);return 1;}newtons++;
   if(targets.count(n)||targets.count(0))jobs.push_back({tag,k,p});
  }
  if(!jobs.empty()){
   auto t=std::chrono::steady_clock::now();int failures=0;int repeated=0;
   #pragma omp parallel for schedule(dynamic) reduction(+:failures,repeated)
   for(int i=0;i<(int)jobs.size();i++){
    auto& j=jobs[i];Result r=descartes(j.p);
    if(r.negative!=r.degree||r.repeated!=0){
     #pragma omp critical
     {std::cout<<"UNCERTIFIED "<<j.tag<<" n="<<n<<" k="<<j.k<<" degree="<<r.degree<<" certified negative="<<r.negative<<" repeated="<<r.repeated<<" zero="<<r.zero<<std::endl;dump(j.p,j.tag,n,j.k);}
     if(r.repeated==0)failures++;else repeated++;
    }
   }
   roots+=jobs.size();std::cout<<"n="<<n<<" exact Descartes rows="<<jobs.size()<<" uncertified="<<failures<<" repeated="<<repeated<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;
   if(failures||repeated)return 2;
  }
  if(n%25==0)std::cout<<"n="<<n<<" cumulative Newton="<<newtons<<" exact roots="<<roots<<std::endl;
  if(n<N){auto p=step(pp0,pp,n,0,0),l=step(lp0,lp,n,1,0),b=step(ll0,ll,n,1,1);pp0=std::move(pp);pp=std::move(p);lp0=std::move(lp);lp=std::move(l);ll0=std::move(ll);ll=std::move(b);}
 }
}
