#include <array>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstring>
#include <fstream>
#include <cfenv>
#include <cstdlib>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
#include <algorithm>
#include <iomanip>
#include <cassert>
using namespace std;
using D=double;
using boost::multiprecision::cpp_int;
using Z=cpp_int;
const unsigned bits=72;
const Z scale=Z(1)<<bits;
Z fl(Z n,Z d){assert(d>0);Z q=n/d;if(n<0 && n%d!=0)--q;return q;}
Z ce(Z n,Z d){return -fl(-n,d);}
Z ipow(Z a,int k){Z v=1;for(int i=0;i<k;i++)v*=a;return v;}
Z iroot(const Z& n,int k){assert(n>=0);if(n==0||k==1)return n;Z x=Z(1)<<((boost::multiprecision::msb(n)+k)/k);for(;;){Z y=((k-1)*x+n/ipow(x,k-1))/k;if(y>=x)return x;x=y;}}
struct I{Z l,h;I():l(0),h(0){} I(long long a):l(Z(a)*scale),h(l){} I(Z a,Z b):l(move(a)),h(move(b)){} };
I operator+(const I&a,const I&b){return {a.l+b.l,a.h+b.h};}
I operator-(const I&a,const I&b){return {a.l-b.h,a.h-b.l};}
I operator*(const I&a,const I&b){if(a.l>=0&&b.l>=0)return {fl(a.l*b.l,scale),ce(a.h*b.h,scale)};Z x[4]={a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h};return {fl(*min_element(x,x+4),scale),ce(*max_element(x,x+4),scale)};}
I operator/(const I&a,const I&b){assert(b.l>0||b.h<0);if(b.h<0)return I(-a.h,-a.l)/I(-b.h,-b.l);return a*I(fl(scale*scale,b.h),ce(scale*scale,b.l));}
I powi(const I&a,int k){assert(a.l>=0);if(k==0)return I(1);return {fl(ipow(a.l,k),ipow(scale,k-1)),ce(ipow(a.h,k),ipow(scale,k-1))};}
I root(const I&a,int k){assert(a.l>=0);if(k==1)return a;Z l=iroot(a.l*ipow(scale,k-1),k), n=a.h*ipow(scale,k-1), h=iroot(n,k);if(ipow(h,k)<n)++h;return {l,h};}
D dbl(const Z&z){return ldexp(z.convert_to<D>(),-int(bits));}
const int N[10]={1,9,36,84,126,126,84,36,9,1};
const int J[10]={0,0,2,4,8,13,18,25,33,0};
int choose(int n,int k){if(k<0||k>n)return 0;int t=1;for(int i=1;i<=k;i++)t=t*(n-i+1)/i;return t;}
I polybeta[10][10];
void init_beta(){for(int j=2;j<=8;j++){polybeta[j][j]=I(j);for(int q=j+1;q<=9;q++){I t=root(I(choose(q,j)),j);I v=I(choose(q,j-1))/powi(t,j-1)-polybeta[j][j];for(int k=j+1;k<q;k++)v=v-polybeta[j][k]*I(choose(q,k))/powi(t,k);polybeta[j][q]=v*powi(t,q);}}}
struct Box{array<I,5> a;int depth;};
void show(Box z){cerr<<setprecision(17);for(auto a:z.a)cerr<<" ["<<dbl(a.l)<<","<<dbl(a.h)<<"]";cerr<<" depth "<<z.depth<<"\n";}
bool tighten(I& a,I b){a.l=max(a.l,b.l);a.h=min(a.h,b.h);return a.l<=a.h;}
// all interval intersection bounds follow necessary inequalities listed in manuscript
bool contract(Box& box){auto& [P,l,A,B,r]=box.a;for(int rep=0;rep<2;rep++){
 if(!tighten(P,I(30*scale,root(I(195000000000000000LL)/powi(l,6),7).h)))return false;
 if(!tighten(l,I(root(I(9)/(I(4)*P),2).l,root(I(195000000000000000LL)/powi(P,7),6).h)))return false;
 if(!tighten(A,I(100*scale,(powi(P,2)/I(8)).h)))return false;
 if(!tighten(B,I(83*scale,(A*P/I(4)).h)))return false;
 I t8=root(I(9),8); I v7=I(8)*powi(t8,7),v6=I(28)*powi(t8,6),v4=I(70)*powi(t8,4);
 // joint-polytope at rank 8: S_k >= (1-9r) C(8,k) 9^(k/8)+9r C(9,k).
 I p7=v7+(I(36)-v7)*I(9)*r,p6=v6+(I(84)-v6)*I(9)*r,p4=v4+(I(126)-v4)*I(9)*r;
 if(!tighten(B,I((p6-I(9)/P).l,B.h)))return false;
 if(!tighten(A,I((p4-B/P).l,A.h)))return false;
 if(!tighten(l,I(((p7-r*B)/I(9)).l,l.h)))return false;
 if(!tighten(B,I(83*scale,(I(84)*powi(root(I(5)*A/(I(4)*I(126)),2),3)).h)))return false;
 if(!tighten(A,I(100*scale,(I(84)*powi(root(P/I(32),2),3)/l).h)))return false;
 if(!tighten(B,I(83*scale,(I(126)*powi(root(I(5)*A/(I(4)*I(126)),4),5)/l).h)))return false;
 if(r.h>0 && l.h<4*scale){if(!tighten(B,I(((I(36)-I(9)*l)/I(r.h,r.h)).l, B.h)))return false;}
 if(B.h>0 && l.h<4*scale){if(!tighten(r,I(((I(36)-I(9)*l)/I(B.h,B.h)).l,r.h)))return false;}
 }return true;}
// return 0 infeasible, 1..6 repair pair, -1 unresolved
int check(Box& z){if(!contract(z))return 0;auto [P,l,A,B,r]=z.a;
 I L=l*P, s2=P+A/P, s3=l*A+r*P, s4=A+B/P, s5=l*B+r*A,s6=B+I(9)/P,s7=I(9)*l+r*B,s8(9),s9=I(9)*r;
 I S[10]={I(1),L,s2,s3,s4,s5,s6,s7,s8,s9};
 if((powi(P,7)*powi(l,6)).l>195000000000000000LL*scale)return 0;
 if(s7.h<36*scale||s6.h<84*scale||s4.h<126*scale)return 0;
 for(int j=1;j<9;j++)if((I(j+1)*S[j+1]).l>(L*S[j]).h)return 0;
 for(int j=1;j<9;j++){int k=j+1;
  I a=S[j]/I(N[j]),b=S[k]/I(N[k]);
  a.l=max(a.l,Z(0));b.l=max(b.l,Z(0));
  if(powi(a,k).h<powi(b,j).l)return 0;
 }
 // Full adjacent-lower supporting functional of the joint clique polytope.
 for(int j=8;j>=2;j--){I rt=root(S[j],j);if(rt.l<=0)continue;I rhs=polybeta[j][j]*powi(rt,j-1);for(int k=j+1;k<=9;k++)rhs=rhs+polybeta[j][k]*S[k]/powi(rt,k-j+1);if(S[j-1].h<rhs.l)return 0;}
 I den=L-r;if(den.l<=0)return -1;
 I k0=I(9)/powi(P,2), j0=(l*(B-I(9)/P)/P+r*(P-A/P))/den;
 I H=j0-A/P,E=((B-I(9)/P)/powi(P,2)+P-A/P)/den;
 I hcoef=l/P-r*P*H/I(9),ecoef=I(1)/powi(P,2)-E*r*P/I(9);
 I K[8],T[8],Q[8];
 K[4]=I(630)-I(1449)*l*r+I(91)*powi(r,2)*B;
 K[5]=I(630)*r;K[6]=I(-756)*powi(r,2);K[7]=I(0);
 T[4]=I(15)*s6-I(35)*l*s7+hcoef*I(1134)*r;
 T[5]=I(21)*r*B-I(315)*l;T[6]=I(252)*(I(1)-I(3)*l*r);T[7]=I(324)*r;
 Q[4]=I(5)*s5-I(35)*s7/P+ecoef*I(1134)*r;
 Q[5]=I(6)*s6-I(504)/P;Q[6]=I(7)*s7-I(756)*r/P;Q[7]=I(72);
 I heavy=L/I(6)-I(2)*s2/L; if(heavy.l<=0)return -1;
 int pair=0;
 for(int i=4;i<=7;i++)for(int j=i+1;j<=7;j++){pair++;I det=K[i]*T[j]-K[j]*T[i];if(det.l<=0&&det.h>=0)continue;I x=(k0*T[j]-K[j]*j0)/det,y=(K[i]*j0-k0*T[i])/det;if(x.l<=0||y.l<=0)continue;I e=E-Q[i]*x-Q[j]*y;if(e.l<=0)continue;I m=S[i]*x+S[j]*y+e/heavy;if(m.h<scale)return pair;}
 return -1;
}
int main(int argc,char**argv){init_beta();uint64_t cap=argc>1?stoull(argv[1]):100000000;vector<Box> todo;Box z{{I(30*scale,12200*scale),I(fl(scale,100),16*scale),I(100*scale,20000000*scale),I(83*scale,5000000000LL*scale),I(Z(0),ce(scale,9))},0};todo.push_back(z);uint64_t count[7]={};uint64_t n=0;int depth=0;
 const char* path=argc>2?argv[2]:nullptr;
 if(path){ifstream f(path);if(f){size_t m;f>>n>>depth;for(auto&c:count)f>>c;f>>m;todo.resize(m);for(auto&b:todo){f>>b.depth;for(auto&i:b.a)f>>i.l>>i.h;}assert(f);}}
 uint64_t stop=n+cap;
 while(!todo.empty() && n<stop){z=todo.back();todo.pop_back();n++;depth=max(depth,z.depth);int ok=check(z);if(ok>=0){count[ok]++;continue;}if(z.depth>=200){cerr<<"UNRESOLVED n="<<n<<" depth="<<depth<<"\n";show(z);return 1;}
 int i=0;D mx=-1;for(int j=0;j<5;j++){D w=j==4?(dbl(z.a[j].h)-dbl(z.a[j].l))*9:log(dbl(z.a[j].h)/dbl(z.a[j].l));if(w>mx){mx=w;i=j;}}I a=z.a[i];Z m=i==4?(a.l+a.h)/2:iroot(a.l*a.h,2);if(!(a.l<m&&m<a.h)){cerr<<"unsplittable\n";show(z);return 1;}Box y=z;y.depth=z.depth+1;z.depth++;z.a[i].h=m;y.a[i].l=m;todo.push_back(y);todo.push_back(z);
 }
 if(path){ofstream f(path,ios::trunc);f<<n<<" "<<depth<<"\n";for(auto c:count)f<<c<<" ";f<<"\n"<<todo.size()<<"\n";for(auto&b:todo){f<<b.depth;for(auto&i:b.a)f<<" "<<i.l<<" "<<i.h;f<<"\n";}assert(f);}

 cout<<(todo.empty()?"PASS":"CONTINUE")<<" nodes="<<n<<" depth="<<depth<<" pending="<<todo.size();for(int i=0;i<7;i++)cout<<" leaf"<<i<<"="<<count[i];cout<<"\n";if(!todo.empty())show(todo.back());
 return todo.empty()?0:2;
}
