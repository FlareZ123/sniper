// Exact low-height search for a missing-middle quartic. Input is certified
// local monic quartic lists from degree4_mid_lattice_input34.py.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using I=int64_t; using W=__int128_t;
I mul(I a,I b,I K){return W(a)*b%K;}
I mod(I a,I K){a%=K;return a<0?a+K:a;}
I inv(I a,I K){I r=K,s=a,t=0,u=1;while(s){I q=r/s,z=r-q*s;r=s;s=z;z=t-q*u;t=u;u=z;}assert(r==1);return mod(t,K);}
I isqrt(I K){I a=0,b=K;while(a<b){I m=a+(b-a+1)/2;if(m<=K/m)a=m;else b=m-1;}return a;}
I fl(I a,I b){assert(b>0);I q=a/b,r=a%b;return q-(r<0);}
I ce(I a,I b){return -fl(-a,b);}
struct Vec{I x,y;};
W dot(Vec a,Vec b){return W(a.x)*b.x+W(a.y)*b.y;}
W absw(W a){return a<0?-a:a;}
std::pair<Vec,Vec> reduce(I K,I b){
 Vec u{1,b},v{0,K};W nu=dot(u,u),nv=dot(v,v);
 for(;;){if(nu>nv){std::swap(u,v);std::swap(nu,nv);}W p=dot(u,v);
  if(2*absw(p)<=nu)break;
  I m=I((absw(p)+nu/2)/nu);if(p<0)m=-m;
  v={I(W(v.x)-W(m)*u.x),I(W(v.y)-W(m)*u.y)};
  W nn=dot(v,v);assert(nn<nv);nv=nn;
 }
 assert(absw(W(u.x)*v.y-W(u.y)*v.x)==K);
 return {u,v};
}
struct Tuple{I a,c,r;};
struct Group{I b;std::vector<Tuple> t;};
struct Prime{I p;std::vector<Group> groups;};
struct Search{
 int q;I K,B;std::vector<std::vector<Group>> lists;std::vector<const Group*> chosen;
 uint64_t classes=0,bclasses=0,projections=0,tuples=0,small=0;
 Search(int q_,I K_):q(q_),K(K_),B(isqrt(K)){}
 bool viable(const std::vector<I>&v){I g=0,lo=K,hi=0;for(I z:v)if(z){g=std::gcd(g,z);lo=std::min(lo,z);hi=std::max(hi,z);}return g==1&&hi>lo;}
 void check(I a,I b,I c,I r,Vec z){
  ++tuples;
  if(!a||!b||!c)return;
  if(z.y>0){I aa=mul(a,z.x,K),cc=mul(c,z.x,K);if(aa>B||cc>B||!aa||!cc)return;
   if(!viable({aa,z.y,cc,z.x}))return;
   ++small;std::cout<<"SMALL X "<<K<<" "<<a<<" "<<b<<" "<<c<<" "<<z.x<<" "<<z.y<<"\n";
  }else{
   if(mul(r,z.x,K)>B)return;
   std::vector<I>y(q,0);y[q-2]=z.x;I ai=inv(a,K);
   for(int j=1;j<q;j++){
    I w=mod(mul(b,y[(j+q-1)%q],K)+mul(c,y[(j+q-3)%q],K)+y[(j+q-4)%q],K);
    I t=mod(-mul(ai,w,K),K);if(t>B)return;
    if(j>=q-4){assert(t==(j==q-2?z.x:0));}
    y[j]=t;
   }
   assert(y[q-5]==-z.y);
   if(!viable(y))return;
   ++small;std::cout<<"SMALL Y "<<K<<" "<<a<<" "<<b<<" "<<c<<" "<<z.x<<" "<<z.y<<"\n";
  }
 }
 void tuple_dfs(size_t i,I a,I b,I c,I r,Vec z){
  if(i==chosen.size()){check(a,b,c,r,z);return;}
  for(const auto&t:chosen[i]->t)tuple_dfs(i+1,mod(a+t.a,K),b,mod(c+t.c,K),mod(r+t.r,K),z);
 }
 void projected(Vec z,I b){
  if(z.x<1||z.x>B||z.y<-B||z.y>B||!z.y)return;
  if(std::gcd(z.x,z.y)!=1||std::gcd(z.x,K)!=1)return;
  assert(mul(b,z.x,K)==mod(z.y,K));++projections;
  tuple_dfs(0,0,b,0,0,z);
 }
 void lattice(I b){
  if(!b)return;
  auto [u,v]=reduce(K,b);
  I N=I(W(B)*(std::abs(u.x)+std::abs(u.y))/K);
  assert(N<=2);
  projected(u,b);projected({-u.x,-u.y},b);
  for(I n=-N;n<=N;n++)if(n){
   I lo=-2*K,hi=2*K;
   auto restrict=[&](I a,I b0,I L,I H){
    if(!a){if(b0<L||b0>H){lo=1;hi=0;}return;}
    if(a<0){a=-a;b0=-b0;I old=L;L=-H;H=-old;}
    lo=std::max(lo,ce(L-b0,a));hi=std::min(hi,fl(H-b0,a));
   };
   restrict(u.x,n*v.x,1,B);restrict(u.y,n*v.y,-B,B);
   for(I m=lo;m<=hi;m++)projected({m*u.x+n*v.x,m*u.y+n*v.y},b);
  }
 }
 void bdfs(size_t i,I b,uint64_t mult){
  if(i==lists.size()){++bclasses;classes+=mult;lattice(b);return;}
  for(const auto&g:lists[i]){chosen[i]=&g;bdfs(i+1,mod(b+g.b,K),mult*g.t.size());}
 }
};
int main(int argc,char**argv){int q,n;std::cin>>q>>n;assert(q==23&&n==5);std::vector<Prime> ps(n);
 for(auto&pp:ps){int m;std::cin>>pp.p>>m;std::map<I,std::vector<Tuple>> g;
  for(int j=0;j<m;j++){I a,b,c,r;std::cin>>a>>b>>c>>r;assert(a>0&&a<pp.p&&b>=0&&b<pp.p&&c>=0&&c<pp.p&&r==mod(-mul(c,inv(a,pp.p),pp.p),pp.p));g[b].push_back({a,c,r});}
  for(auto&[b,t]:g)pp.groups.push_back({b,t});
 }
 uint64_t classes=0,bc=0,pr=0,tu=0,sm=0;
 for(int mask=1;mask<(1<<n);mask++){
  if(argc>1&&mask!=atoi(argv[1]))continue;
  I K=1;for(int i=0;i<n;i++)if(mask>>i&1)K*=ps[i].p;assert(K<2000000000000LL);
  Search s(q,K);
  for(int i=0;i<n;i++)if(mask>>i&1){I p=ps[i].p,M=K/p,C=M*inv(M%p,p);auto gs=ps[i].groups;
   for(auto&g:gs){g.b=mul(g.b,C,K);for(auto&t:g.t){t.a=mul(t.a,C,K);t.c=mul(t.c,C,K);t.r=mul(t.r,C,K);}}
   s.lists.push_back(std::move(gs));
  }
  s.chosen.resize(s.lists.size());s.bdfs(0,0,1);classes+=s.classes;bc+=s.bclasses;pr+=s.projections;tu+=s.tuples;sm+=s.small;
  std::cout<<"SUBSET "<<mask<<" K "<<K<<" classes "<<s.classes<<" bclasses "<<s.bclasses<<" projections "<<s.projections<<" tuple_tests "<<s.tuples<<" small "<<s.small<<std::endl;
 }
 std::cout<<"TOTAL classes "<<classes<<" bclasses "<<bc<<" projections "<<pr<<" tuple_tests "<<tu<<" small "<<sm<<std::endl;
 if(argc==1)assert(classes==208272383&&bc==45480959&&pr==53477225&&tu==244808680&&sm==14);
}
