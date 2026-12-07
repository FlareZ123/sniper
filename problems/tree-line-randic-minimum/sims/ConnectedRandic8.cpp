// A8: exact finite connected NON-TREE exclusion for Zhang-Wu, n=5..1999.
// C++17; all bounds use signed integer arithmetic, with 128-bit products.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <stdexcept>
#include <unordered_map>
#include <utility>
#include <vector>
using I=int64_t; using W=__int128_t;
constexpr I S=1000000000000LL, INF=std::numeric_limits<I>::max()/4;
void req(bool x,const char* s){if(!x)throw std::runtime_error(s);}
std::unordered_map<I,I> sqrt_cache;
I ilow(I q){req(q>0,"radicand");auto it=sqrt_cache.find(q);if(it!=sqrt_cache.end())return it->second;
 I l=0,h=S+1; W ss=(W)S*S;while(h-l>1){I m=(l+h)/2;if((W)m*m*q<=ss)l=m;else h=m;}
 req((W)l*l*q<=ss&&ss<(W)(l+1)*(l+1)*q,"integer sqrt bounds");return sqrt_cache.emplace(q,l).first->second;}
I rl(I a,I b){req(a>=0&&b>0,"rational lower");return (W)S*a/b;}
I rh(I a,I b){req(a>=0&&b>0,"rational upper");return ((W)S*a+b-1)/b;}
I dl(int x,int y){req(x>=1&&y>=x,"delta");return std::max<I>(0,ilow((I)x*y)-rh(1,y));}
I sl(int d,int u){req(d>=2&&u>=0&&u<d,"s domain");I h=d-u;return (u-1)*(S/4)+rl(h*(h-1),2LL*d*(d-1));}
I target(int n){int p=(n-1)/2,u=(n-1)%2,d=p+u;return rh((I)p*(p-1)/2,d)+rh((I)u*(u-1)/2,d-1)+(I)p*u*(ilow((I)d*(d-1))+1)+(I)p*(ilow(d)+1);}
I sm(int u,int mark,int p){int d=std::max(u==0?2:3,u+1+mark+p);return sl(d,u);}
I local(int u,int p,int t,int D){int d=p+u+t;if(d<2||(d==2&&u>0))return INF;req(d<=D,"degree cap");return sl(d,u)+(I)p*dl(1,d)+(I)u*p*dl(d-1,d)+(I)u*t*std::min(dl(d-1,d),dl(d-1,d+D-2));}
using A=std::array<I,4>; A inf4(){return {INF,INF,INF,INF};}
void add(I &a,I b,I c){if(b!=INF&&c!=INF)a=std::min(a,b+c);}
struct Stat { I gap=INF; int n=0,b=0,count=0;void pass(I x,int nn,int bb){req(x>0,"nonpositive certificate gap");++count;if(x<gap){gap=x;n=nn;b=bb;}}void show(const char* label){std::cout<<label<<": "<<count<<" PASS; min scaled gap "<<gap<<" at n="<<n<<", b="<<b<<'\n';}};
// Exact c, p, u, with at least three core vertices of core degree >= 2.
I fixed(int c,int U,int P){int D=P+U+c-1;
 std::vector<std::vector<std::array<I,2>>> L(U+1,std::vector<std::array<I,2>>(P+1,{INF,INF}));
 for(int u=0;u<=U;++u)for(int p=0;p<=P;++p)for(int t=1;t<c;++t)L[u][p][t>=2]=std::min(L[u][p][t>=2],local(u,p,t,D));
 std::vector<std::vector<A>> B(U+1,std::vector<A>(P+1,inf4()));B[0][0][0]=0;
 for(int j=0;j<c;++j){auto C=std::vector<std::vector<A>>(U+1,std::vector<A>(P+1,inf4()));
  for(int u=0;u<=U;++u)for(int p=0;p<=P;++p)for(int z=0;z<4;++z){if(B[u][p][z]==INF)continue;
   for(int a=0;a+u<=U;++a)for(int h=0;h+p<=P;++h)for(int mark=0;mark<2;++mark)add(C[u+a][p+h][std::min(3,z+mark)],B[u][p][z],L[a][h][mark]);}
  B.swap(C);}
 return B[U][P][3];}
int main(){Stat coarse,selected,relaxed,refined;std::vector<std::pair<int,int>> candidates;int Bmax=0;
 for(int n=5;n<=1999;++n){I tar=target(n);for(int b=3+(n%2==0);b<=n;b+=2){int p=(n-b)/2,D=n-1-p;I gap=n*(S/4)+rl(b,12)+(I)p*std::min(dl(1,2),dl(1,D))-tar;
  if(gap>0)coarse.pass(gap,n,b);else{candidates.emplace_back(n,b);Bmax=std::max(Bmax,b);}}}
 std::vector<std::vector<A>> C(Bmax+1,std::vector<A>(Bmax+1,inf4()));C[0][0][0]=0;
 // C[c][u][z] lower bounds s-sum for c vertices, u direct leaves, at least z marked.
 for(int c=1;c<=Bmax;++c)for(int u=0;u+c<=Bmax;++u)for(int z=0;z<=3;++z)for(int a=0;a<=u;++a)for(int m=0;m<2;++m)add(C[c][u][z],sm(a,m,0),C[c-1][u-a][std::max(0,z-m)]);
 std::map<int,std::vector<int>> byb;
 for(auto [n,b]:candidates){int p=(n-b)/2,D=n-1-p;I pg=(I)p*std::min(dl(1,2),dl(1,D)),best=INF;
  for(int c=3;c<=b;++c){int u=b-c;for(int a=0;a<=u;++a)for(int m=0;m<2;++m)add(best,sm(a,m,(p+c-1)/c),C[c-1][u-a][3-m]);}
  req(best!=INF,"selected-vertex states");I gap=n*(S/4)+pg+best-target(n);if(gap>0)selected.pass(gap,n,b);else byb[b].push_back(p);}
 std::vector<std::pair<int,int>> last;
 for(auto &[b,ps]:byb){int P=*std::max_element(ps.begin(),ps.end()),D=P+b-1;
  // Relax exact c to mass b, but t <= b-u-1; local costs uniform in p_total <= P.
  std::vector<std::vector<std::array<I,2>>> L(b+1,std::vector<std::array<I,2>>(P+1,{INF,INF}));
  for(int m=1;m<=b;++m)for(int p=0;p<=P;++p)for(int t=1;t<=b-m;++t)L[m][p][t>=2]=std::min(L[m][p][t>=2],local(m-1,p,t,D));
  std::vector<std::vector<A>> B(b+1,std::vector<A>(P+1,inf4()));B[0][0][0]=0;
  for(int w=1;w<=b;++w)for(int m=1;m<=w;++m)for(int pv=0;pv<=P;++pv)for(int mark=0;mark<2;++mark)if(L[m][pv][mark]!=INF)
   for(int p=0;p+pv<=P;++p)for(int z=0;z<4;++z)add(B[w][p+pv][std::min(3,z+mark)],B[w-m][p][z],L[m][pv][mark]);
  for(int p:ps){int n=b+2*p;I v=B[b][p][3];req(v!=INF,"mass DP states");I gap=n*(S/4)+v-target(n);if(gap>0)relaxed.pass(gap,n,b);else last.emplace_back(n,b);}}
 for(auto [n,b]:last){int p=(n-b)/2;I v=INF;for(int c=3;c<=b;++c)v=std::min(v,fixed(c,b-c,p));req(v!=INF,"fixed core states");refined.pass(n*(S/4)+v-target(n),n,b);}
 coarse.show("coarse");selected.show("selected vertex");relaxed.show("marked mass DP");refined.show("fixed core DP");
 int total=0;for(int n=5;n<=1999;++n)for(int b=3+(n%2==0);b<=n;b+=2)++total;
 req(total==coarse.count+selected.count+relaxed.count+refined.count,"coverage");
 std::cout<<"ALL CYCLIC FINITE CASES PASS: "<<total<<" pairs; max residual b="<<Bmax<<"; exact sqrt cache "<<sqrt_cache.size()<<'\n';
}
