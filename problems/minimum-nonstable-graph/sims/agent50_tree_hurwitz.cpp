// Agent 50: exact rooted-tree/centroid enumeration and outward-rounded
// Routh-Hurwitz certificates. Compile with -O3 -std=c++17 (no fast-math).
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cfenv>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
constexpr int MAX=26;
struct Poly{array<int64_t,MAX> c{};int d=0;};
Poly one(){Poly p;p.c[0]=1;return p;}
Poly mult(const Poly&a,const Poly&b){Poly c;c.d=a.d+b.d;assert(c.d<MAX);for(int i=0;i<=a.d;i++)for(int j=0;j<=b.d;j++)c.c[i+j]+=a.c[i]*b.c[j];return c;}
Poly addshift(Poly a,const Poly&b){a.d=max(a.d,b.d+1);for(int j=0;j<=b.d;j++)a.c[j+1]+=b.c[j];return a;}
Poly strip(Poly p){while(p.d>0){int64_t sum=0;for(int j=0;j<=p.d;j++)sum+=(j&1)?-p.c[j]:p.c[j];if(sum)break;Poly q;q.d=p.d-1;q.c[0]=p.c[0];for(int j=1;j<=q.d;j++)q.c[j]=p.c[j]-q.c[j-1];assert(q.c[q.d]==p.c[p.d]);p=q;}return p;}
struct Root{int n;Poly A,I;string shape;}; vector<Root> rt;vector<int> start(MAX),endd(MAX);
long long tested=0,fallback=0,zeros=0,negative=0;
// Inputs of up/down are nonnegative finite binary64 values; zero products
// are exact. Positive interval endpoints are >=1e-100 after normalization.
inline double up(double x){if(x==0)return 0;uint64_t u;memcpy(&u,&x,8);++u;memcpy(&x,&u,8);return x;}
inline double down(double x){if(x==0)return 0;uint64_t u;memcpy(&u,&x,8);--u;memcpy(&x,&u,8);return x;}
bool interval_pass(const Poly&p){int d=p.d;if(d<=1)return p.c[0]>0&&(d==0||p.c[1]>0);double a[2][MAX]{},b[2][MAX]{};for(int j=0;j<2;j++)for(int k=0;d-j-2*k>=0;k++){assert(p.c[d-j-2*k]>-(1LL<<53)&&p.c[d-j-2*k]<(1LL<<53));a[j][k]=b[j][k]=p.c[d-j-2*k];if(a[j][k]<=0)return false;}
 for(int j=2;j<=d;j++){
  int x=j&1,y=x^1,len=(d-j)/2+1;double l[MAX]{},u[MAX]{};double mx=0;
  for(int k=0;k<len;k++){
   double v=down(a[y][0]*a[x][k+1])-up(b[x][0]*b[y][k+1]);if(!(v>0))return false;
   l[k]=down(v);u[k]=up(up(b[y][0]*b[x][k+1])-down(a[x][0]*a[y][k+1]));
   if(!(l[k]>0&&u[k]>=l[k]&&isfinite(u[k])))return false;mx=max(mx,u[k]);
  }
  int ex;frexp(mx,&ex);for(int k=0;k<len;k++){l[k]=ldexp(l[k],-ex);u[k]=ldexp(u[k],-ex);if(l[k]<1e-100)return false;}
  memcpy(a[x],l,sizeof l);memcpy(b[x],u,sizeof u);
 }return true;
}
int exact(const Poly&p){int d=p.d;vector<vector<cpp_int>>R(d+1,vector<cpp_int>((d+2)/2+2));for(int j=0;j<2;j++)for(int k=0;d-j-2*k>=0;k++)R[j][k]=p.c[d-j-2*k];if(d<=1)return p.c[0]>0&&(d==0||p.c[1]>0)?1:0;if(R[0][0]<=0||R[1][0]<=0)return 0;for(int j=2;j<=d;j++){for(int k=0;k<=(d-j)/2;k++){cpp_int t=R[j-1][0]*R[j-2][k+1]-R[j-2][0]*R[j-1][k+1];if(j>=4){assert(t%R[j-3][0]==0);t/=R[j-3][0];}R[j][k]=t;}if(R[j][0]<=0)return R[j][0]==0?0:-j;}return 1;}
void printpoly(const Poly&p){for(int j=0;j<=p.d;j++)cout<<p.c[j]<<",";}
void test(Poly p,const string&shape){++tested;p=strip(p);if(interval_pass(p))return;++fallback;int r=exact(p);if(r!=1){if(r==0)++zeros;else ++negative;cout<<"FAIL "<<r<<" shape "<<shape<<" poly ";printpoly(p);cout<<"\n";if(negative>=10){cout<<"TEN NEGATIVE\n";exit(1);}}}
void genroot(int target,int rem,int lo,Poly A,Poly I,string shape){if(rem==0){rt.push_back({target,I,addshift(I,A),"("+shape+")"});return;}for(int id=lo;id<(int)rt.size()&&rt[id].n<target;id++){if(rt[id].n>rem)break;genroot(target,rem-rt[id].n,id,mult(A,rt[id].A),mult(I,rt[id].I),shape+rt[id].shape);}}
void gentree(int n,int rem,int lo,int maxid,Poly A,Poly I,string shape){if(rem==0){test(addshift(I,A),"("+shape+")");return;}for(int id=lo;id<maxid;id++){if(rt[id].n>rem)break;gentree(n,rem-rt[id].n,id,maxid,mult(A,rt[id].A),mult(I,rt[id].I),shape+rt[id].shape);}}
int main(int argc,char**argv){static_assert(numeric_limits<double>::is_iec559&&sizeof(double)==8);assert(fegetround()==FE_TONEAREST);int nmin=argc>1?atoi(argv[1]):13,nmax=argc>2?atoi(argv[2]):23;assert(1<=nmin&&nmin<=nmax&&nmax<=23);for(int n=1;n<=nmax/2;n++){start[n]=rt.size();genroot(n,n-1,0,one(),one(),"");endd[n]=rt.size();cerr<<"rooted "<<n<<" "<<endd[n]-start[n]<<"\n";}bool ok=true;for(int n=nmin;n<=nmax;n++){tested=fallback=zeros=negative=0;auto t=chrono::steady_clock::now();gentree(n,n-1,0,endd[(n-1)/2],one(),one(),"");if(n%2==0){for(int i=start[n/2];i<endd[n/2];i++)for(int j=i;j<endd[n/2];j++){Poly p=mult(rt[i].I,rt[j].I);Poly b1=rt[i].I,b2=rt[j].I;for(int k=0;k<=rt[i].A.d;k++)b1.c[k]-=rt[i].A.c[k];for(int k=0;k<=rt[j].A.d;k++)b2.c[k]-=rt[j].A.c[k];Poly b=mult(b1,b2);for(int k=0;k<=b.d;k++)p.c[k]-=b.c[k];while(p.d&&p.c[p.d]==0)--p.d;test(p,rt[i].shape+"-"+rt[j].shape);}}cerr<<"tree "<<n<<" count="<<tested<<" fallback="<<fallback<<" zeros="<<zeros<<" negative="<<negative<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";ok=ok&&!zeros&&!negative;}return ok?0:1;}
