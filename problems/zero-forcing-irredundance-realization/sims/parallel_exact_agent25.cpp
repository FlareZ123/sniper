#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using N=array<int,4>;using Aff=pair<int,int>;
struct Graph{vector<U>a;int add(){a.push_back(0);return a.size()-1;}void edge(int i,int j){a[i]|=1ull<<j;a[j]|=1ull<<i;}U full()const{return (1ull<<a.size())-1;}U close(U S)const{U c=S;while(1){U old=c;for(U b=c;b;b&=b-1){int v=__builtin_ctzll(b);U w=a[v]&~c;if(w&&!(w&(w-1)))c|=w;}if(old==c)return c;}}};
void module(Graph&g){int x=g.add(),y=g.add();g.edge(0,x);g.edge(x,y);g.edge(y,1);}
int id2(const N& n){int id=0,m=1;for(int z:n){assert(z>=0);id+=min(z,2)*m;m*=3;}return id;}
struct Outcome{U core;array<int,4> pattern;};
struct Table{
 Graph H;int h;U full;vector<Outcome>T;long long closure_count=0,profile_count=0;
 Table(Graph g):H(g),h(g.a.size()),full(g.full()),T(81*(1ull<<h)){
  for(int id=0;id<81;id++){
   Graph G=H;N n{};int tmp=id;U seeds=0;array<int,4> first{};first.fill(-1);
   for(int P=0;P<4;P++){n[P]=tmp%3;tmp/=3;for(int j=0;j<n[P];j++){int x=G.a.size();module(G);if(j==0)first[P]=x;seeds|=U(P)<<x;}}
   for(U R=0;R<=full;R++){
    U C=G.close(R|seeds);Outcome out{C&full,{}};
    for(int P=0;P<4;P++)if(n[P]){out.pattern[P]=(C>>first[P])&3;for(int j=1;j<n[P];j++)assert(((C>>(first[P]+2*j))&3)==U(out.pattern[P]));}
    T[id*(full+1)+R]=out;closure_count++;
   }
  }
 }
 const Outcome& at(U R,const N& n)const{return T[id2(n)*(full+1)+R];}
 bool force(U R,const N& n)const{const auto&o=at(R,n);if(o.core!=full)return false;for(int P=0;P<4;P++)if(n[P]&&o.pattern[P]!=3)return false;return true;}
 bool irr(U R,const N& n){profile_count++;for(U b=R;b;b&=b-1){U bit=b&-b;if(at(R^bit,n).core&bit)return false;}
  for(int P=1;P<4;P++)if(n[P])for(int j=0;j<2;j++)if(P>>j&1){N m=n;int Q=P^(1<<j);m[P]--;m[Q]++;if(at(R,m).pattern[Q]>>j&1)return false;}
  return true;}
};
int size(const N& n){int k=0;for(int P=0;P<4;P++)k+=n[P]*__builtin_popcount(P);return k;}
array<int,3> offsets(int l,int r,int p){int a=min(l,r),b=max(l,r);int z=p+max(0,l-1)+max(0,r-1)-(a==0&&b>=2);int u=z+(a==1&&b==1||a<=1&&b>=2&&p<=1);int i=z;
 if(a==0&&b<=1)i+=(p==0);else if(a==0&&b>=2)i+=(p==0?2:p<=2?1:0);else if(a==1&&b==1)i++;else if(a==1&&b>=2)i+=(p<=1);return {z,u,i};}
int main(){long long closures=0,profiles=0,small_cases=0,small_wf=0,large_cases=0,large_wf_all=0,large_wf_single=0,large_wf_none=0,verified=0;int maxGap=-100;
 for(int de=0;de<2;de++)for(int l0=0;l0<=3;l0++)for(int l1=0;l1<=3;l1++)for(int p=0;p<=3;p++){
  Graph H;H.add();H.add();if(de)H.edge(0,1);for(int i=0;i<l0;i++)H.edge(0,H.add());for(int i=0;i<l1;i++)H.edge(1,H.add());for(int i=0;i<p;i++){int x=H.add();H.edge(0,x);H.edge(1,x);}Table tab(H);closures+=tab.closure_count;auto [zoff,uoff,ioff]=offsets(l0,l1,p);U m0=l0==3?7ull<<2:0,m1=l1==3?7ull<<(2+l0):0,mp=p==3?7ull<<(2+l0+l1):0;auto lifts=[&](U R){return (!m0||(R&m0))&&(!m1||(R&m1))&&(!mp||(R&mp));};
  for(int q=0;q<12;q++){
   if(q<2&&(l0+p+q<2||l1+p+q<2||(!de&&p+q==0)))continue;
   int z=100,uz=-1,zir=-1,zir_lift=-1;
   for(int n0=0;n0<=q;n0++)for(int n1=0;n1<=q-n0;n1++)for(int n2=0;n2<=q-n0-n1;n2++){
    N n{n0,n1,n2,q-n0-n1-n2};int w=size(n);for(U R=0;R<=tab.full;R++)if(tab.irr(R,n)){int k=w+__builtin_popcountll(R);zir=max(zir,k);if(lifts(R))zir_lift=max(zir_lift,k);if(tab.force(R,n)){z=min(z,k);uz=max(uz,k);}}
   }
   small_cases++;int Z=q+zoff,UZ=q+uoff,I=q+ioff;int a=min(l0,l1),b=max(l0,l1);
   if(!de&&q==0&&p==1&&a==1&&b>=2){UZ--;I--;}
   if(de&&p+q==1&&a==1&&b==1)Z++;
   if(!(z==Z&&uz==UZ&&zir==I&&zir_lift==zir)){cerr<<de<<","<<l0<<","<<l1<<","<<p<<","<<q<<" got "<<z<<","<<uz<<","<<zir<<","<<zir_lift<<" predicted "<<Z<<","<<UZ<<","<<I<<"\n";return 1;}
   if(q==2){ // independent literal subset enumeration checks the profile method
    Graph G=H;for(int j=0;j<q;j++)module(G);U f=G.full();vector<U> C(f+1);for(U S=0;S<=f;S++)C[S]=G.close(S);int Z=100,UZ=-1,ZIR=-1;for(U S=0;S<=f;S++){bool ir=true;for(U b=S;b;b&=b-1){U bit=b&-b;if(C[S^bit]&bit){ir=false;break;}}if(ir){int k=__builtin_popcountll(S);ZIR=max(ZIR,k);if(C[S]==f){Z=min(Z,k);UZ=max(UZ,k);}}}assert(Z==z&&UZ==uz&&ZIR==zir);verified++;
   }
   if(z==uz){small_wf++;if(z>=3){maxGap=max(maxGap,zir-z);if(zir>=z+2){cerr<<"FINITE COUNTEREXAMPLE q="<<q<<" de="<<de<<" leaves="<<l0<<","<<l1<<" p="<<p<<" tuple="<<z<<","<<uz<<","<<zir<<"\n";return 1;}}}
  }
  set<Aff> F,I,IL;
  for(int i=0;i<256;i++){
   N c{};int tmp=i,sum=0,lo=3,hi=-1;for(int P=0;P<4;P++){c[P]=tmp%4;tmp/=4;sum+=c[P];if(c[P]==3){lo=min(lo,__builtin_popcount(P));hi=max(hi,__builtin_popcount(P));}}
   if(hi<0)continue;int w=size(c);for(U R=0;R<=tab.full;R++)if(tab.irr(R,c)){int r=w+__builtin_popcountll(R);Aff mn{lo,r-lo*sum},mx{hi,r-hi*sum};I.insert(mx);if(lifts(R))IL.insert(mx);if(tab.force(R,c)){F.insert(mn);F.insert(mx);}}
  }
  // Every affine size function has the predicted lower/upper envelope on q>=12.
  assert(F.count({1,zoff})&&F.count({1,uoff})&&I.count({1,ioff})&&IL.count({1,ioff}));
  for(Aff a:F){assert(a.first==1&&a.second>=zoff&&a.second<=uoff);}
  for(Aff a:I){assert(a.first<=1&&12*a.first+a.second<=12+ioff);}
  large_cases++;
  profiles+=tab.profile_count;
 }
 cout<<"cores="<<large_cases<<" capped_closures="<<closures<<" profile_tests="<<profiles<<" finite_q_cases="<<small_cases<<" finite_wf="<<small_wf<<" literal_crosschecks="<<verified<<" all_envelopes_and_lifts_passed\n";
}
