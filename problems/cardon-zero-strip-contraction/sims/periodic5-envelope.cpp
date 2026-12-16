// Exhaustive fixed-point enclosure for the five-factor periodic curvature lemma.
// All acceptance decisions use integers. Floating point chooses test locations only.
#include <array>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using I=int64_t; using Z=__int128_t;
constexpr I S=I(1)<<40; constexpr int N=5;
struct C{I x,y;};
C operator+(C a,C b){return {a.x+b.x,a.y+b.y};}
C operator-(C a,C b){return {a.x-b.x,a.y-b.y};}
C mul(C a,C b){return {I((Z(a.x)*b.x-Z(a.y)*b.y)/S),I((Z(a.x)*b.y+Z(a.y)*b.x)/S)};}
I normceil(C a){Z n=Z(a.x)*a.x+Z(a.y)*a.y; I k=I(sqrtl((long double)n));while(Z(k)*k<n)++k;while(k>0&&Z(k-1)*(k-1)>=n)--k;return k;}
I cmul(I a,I b){assert(a>=0&&b>=0);return I((Z(a)*b+S-1)/S);}
I cdiv(Z a,I b){assert(a>=0&&b>0);return I((a+b-1)/b);}
C unit(int q,I t){assert(0<=q&&q<4&&0<=t&&t<=S);Z den=Z(S)*S+Z(t)*t;C p{I(Z(S)*(Z(S)*S-Z(t)*t)/den),I(2*Z(S)*S*t/den)};while(q--)p={-p.y,p.x};return p;}
struct R{int q;I lo,hi;};
using Box=std::array<R,N-1>;
I lower(I d,I e){std::array<I,N> D{0,d,e,e,d},U{};U[1]=d;
 for(int j=2;j<N;j++){I u=j*D[j];for(int k=1;k<j;k++)u+=cmul(D[k],U[j-k]);U[j]=std::min(N*S,u);}
 I L=std::max(N*S,I(2*Z(N)*N*S*S/(N*S+d)));
 for(int l=1;l<N;l++){I v=N*(l+1)*S;for(int j=1;j<=l;j++)v-=2*(l+1-j)*U[j];L=std::max(L,v);}
 I t=cdiv(d,N),v=std::max(I(0),(N*S-U[2])/(2*N)-cmul(t,t));
 L=std::max(L,I(2*Z(N)*S*S/(S+t)+Z(N)*v*S*S/(Z(S+t)*(S+t))));
 const int ab[][2]={{20,10},{16,8},{20,15},{24,12},{25,20},{28,16},{30,20},{24,20},{18,12},{18,18}};
 for(auto& p:ab){I a=p[0],b=p[1],c0=160*a-4*a*a+4*a*b-2*b*b,c1=160*b-8*a*b+4*a*a+3*b*b,c2=4*a*b-2*b*b,c3=b*b;I v=N*c0*S-std::abs(c1)*U[1]-std::abs(c2)*U[2]-std::abs(c3)*U[3];if(v>0)L=std::max(L,v/800);}
 return L;
}
struct Bound{I d,e;};
Bound coeff(const Box& box,const std::array<C,N>& u){C q1{0,0},q2{0,0};for(int i=0;i<N;i++){q1=q1+u[i];for(int j=0;j<i;j++)q2=q2+mul(u[i],u[j]);}
 I d=normceil(q1)+2*N,e=normceil(q2)+8*N*(N-1)/2;
 for(int i=1;i<N;i++){I w=box[i-1].hi-box[i-1].lo; // chord <= width + 1 fixed-point unit
   ++w;d+=w;e+=cmul(w,normceil(q1-u[i])+2*(N-1));for(int j=1;j<i;j++)e+=cmul(w,box[j-1].hi-box[j-1].lo+1);}
 return {std::min(N*S,d),std::min(I(N*(N-1)/2)*S,e)};
}
I dotupper(C a,C b){return I((Z(a.x)*b.x+Z(a.y)*b.y)/S)+6;}
// Returns true only for a valid rational test point with certified curvature upper bound.
bool test(const Box& box,const std::array<C,N>& lo,const std::array<C,N>& hi,int q,I t,I L){C v=unit(q,t);Z B=0;I z=dotupper(v,{S,0});if(z>=S)return false;B+=(2*Z(S)*S+S-z-1)/(S-z);
 for(int i=1;i<N;i++){const auto& r=box[i-1];if(q==r.q&&r.lo<=t&&t<=r.hi)return false;z=std::max(dotupper(v,lo[i]),dotupper(v,hi[i]));if(z>=S)return false;B+=(2*Z(S)*S+S-z-1)/(S-z);if(13*B>25*Z(L))return false;}
 return 13*B<=25*Z(L);
}
bool accepted(const Box& box){for(int i=0;i<N-2;i++)if(box[i].q==box[i+1].q&&box[i].lo>box[i+1].hi)return true;
 std::array<C,N> u,lo,hi;u[0]=lo[0]=hi[0]={S,0};for(int i=1;i<N;i++){auto r=box[i-1];u[i]=unit(r.q,(r.lo+r.hi)/2);lo[i]=unit(r.q,r.lo);hi[i]=unit(r.q,r.hi);}
 auto de=coeff(box,u);if(de.d+de.e<=S)return true;I L=lower(de.d,de.e);
 const long double pi=acosl(-1.L),quarter=pi/2;std::array<long double,N+1> th{};for(int i=1;i<N;i++){auto r=box[i-1];th[i]=r.q*quarter+2*atanl((long double)((r.lo+r.hi)/2)/S);}std::sort(th.begin(),th.begin()+N);th[N]=2*pi;
 std::array<int,N> idx{};for(int i=0;i<N;i++)idx[i]=i;std::sort(idx.begin(),idx.end(),[&](int a,int b){return th[a+1]-th[a]>th[b+1]-th[b];});
 for(int i:idx){if(th[i+1]==th[i])continue;for(long double f:{.5L,.333333333333333333L,.666666666666666667L}){long double a=th[i]+f*(th[i+1]-th[i]);int q=std::clamp(int(a/quarter),0,3);I t=std::clamp(I(llroundl(S*tanl((a-q*quarter)/2))),I(0),S);if(test(box,lo,hi,q,t,L))return true;}}
 return false;
}
int main(int argc,char**argv){uint64_t total=0,passed=0;int maxdepth=0;for(int a=0;a<4;a++)for(int b=a;b<4;b++)for(int c=b;c<4;c++)for(int d=c;d<4;d++){
 if(argc==5&&(a!=atoi(argv[1])||b!=atoi(argv[2])||c!=atoi(argv[3])||d!=atoi(argv[4])))continue;
 struct Node{Box box;int depth;};std::vector<Node> st{{{{{a,0,S},{b,0,S},{c,0,S},{d,0,S}}},0}};uint64_t start=total;int md=0;
 while(!st.empty()){auto [box,dep]=st.back();st.pop_back();++total;md=std::max(md,dep);maxdepth=std::max(maxdepth,dep);
  if(accepted(box)){++passed;continue;}
  int k=0;for(int i=1;i<N-1;i++)if(box[i].hi-box[i].lo>box[k].hi-box[k].lo)k=i;
  if(box[k].hi-box[k].lo<=1){fprintf(stderr,"UNRESOLVED at depth %d\n",dep);for(auto r:box)fprintf(stderr,"%d %lld %lld\n",r.q,(long long)r.lo,(long long)r.hi);return 1;}
  I m=(box[k].hi+box[k].lo)/2;Node l{box,dep+1},r{box,dep+1};l.box[k].hi=m;r.box[k].lo=m;st.push_back(r);st.push_back(l);
  if(total%1000000==0)fprintf(stderr,"progress %d%d%d%d %llu depth=%d stack=%zu\n",a,b,c,d,(unsigned long long)total,maxdepth,st.size());
 }
 printf("%d%d%d%d nodes=%llu depth=%d cumulative=%llu\n",a,b,c,d,(unsigned long long)(total-start),md,(unsigned long long)total);fflush(stdout);
 }printf("PASS nodes=%llu leaves=%llu maxdepth=%d\n",(unsigned long long)total,(unsigned long long)passed,maxdepth);
}
