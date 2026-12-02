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
int main(){long long closures=0,profiles=0,small_cases=0,small_wf=0,large_cases=0,large_wf_all=0,large_wf_single=0,large_wf_none=0,verified=0;int maxGap=-100;
 for(int de=0;de<2;de++)for(int l0=0;l0<=3;l0++)for(int l1=0;l1<=3;l1++)for(int p=0;p<=3;p++){
  Graph H;H.add();H.add();if(de)H.edge(0,1);for(int i=0;i<l0;i++)H.edge(0,H.add());for(int i=0;i<l1;i++)H.edge(1,H.add());for(int i=0;i<p;i++){int x=H.add();H.edge(0,x);H.edge(1,x);}Table tab(H);closures+=tab.closure_count;
  for(int q=2;q<12;q++){
   int z=100,uz=-1,zir=-1;
   for(int n0=0;n0<=q;n0++)for(int n1=0;n1<=q-n0;n1++)for(int n2=0;n2<=q-n0-n1;n2++){
    N n{n0,n1,n2,q-n0-n1-n2};int w=size(n);for(U R=0;R<=tab.full;R++)if(tab.irr(R,n)){int k=w+__builtin_popcountll(R);zir=max(zir,k);if(tab.force(R,n)){z=min(z,k);uz=max(uz,k);}}
   }
   small_cases++;assert(z<=uz&&uz<=zir);
   if(q==2){ // independent literal subset enumeration checks the profile method
    Graph G=H;for(int j=0;j<q;j++)module(G);U f=G.full();vector<U> C(f+1);for(U S=0;S<=f;S++)C[S]=G.close(S);int Z=100,UZ=-1,ZIR=-1;for(U S=0;S<=f;S++){bool ir=true;for(U b=S;b;b&=b-1){U bit=b&-b;if(C[S^bit]&bit){ir=false;break;}}if(ir){int k=__builtin_popcountll(S);ZIR=max(ZIR,k);if(C[S]==f){Z=min(Z,k);UZ=max(UZ,k);}}}assert(Z==z&&UZ==uz&&ZIR==zir);verified++;
   }
   if(z==uz){small_wf++;if(z>=3){maxGap=max(maxGap,zir-z);if(zir>=z+2){cerr<<"FINITE COUNTEREXAMPLE q="<<q<<" de="<<de<<" leaves="<<l0<<","<<l1<<" p="<<p<<" tuple="<<z<<","<<uz<<","<<zir<<"\n";return 1;}}}
  }
  set<Aff> F,I;
  for(int i=0;i<256;i++){
   N c{};int tmp=i,sum=0,lo=3,hi=-1;for(int P=0;P<4;P++){c[P]=tmp%4;tmp/=4;sum+=c[P];if(c[P]==3){lo=min(lo,__builtin_popcount(P));hi=max(hi,__builtin_popcount(P));}}
   if(hi<0)continue;int w=size(c);for(U R=0;R<=tab.full;R++)if(tab.irr(R,c)){int r=w+__builtin_popcountll(R);Aff mn{lo,r-lo*sum},mx{hi,r-hi*sum};I.insert(mx);if(tab.force(R,c)){F.insert(mn);F.insert(mx);}}
  }
  assert(!F.empty()&&!I.empty());Aff f=*F.begin();long long only=-1;bool valid=true;
  for(Aff a:F){int den=a.first-f.first,num=f.second-a.second;if(!den){if(num)valid=false;}else{if(num%den)valid=false;else{long long q=num/den;if(q<12)valid=false;else if(only<0)only=q;else if(only!=q)valid=false;}}}
  large_cases++;
  if(!valid){large_wf_none++;}
  else{
   if(only<0)large_wf_all++;else large_wf_single++;
   for(Aff i:I){long long q=only<0?12:only;int a=i.first-f.first,b=i.second-f.second;
    if(only<0&&a>0&&a*q+b<2){q=max(q,(long long)(2-b+a-1)/a);}
    long long z=f.first*q+f.second,gap=a*q+b;
    if(z>=3&&gap>=2){cerr<<"SYMBOLIC COUNTEREXAMPLE q="<<q<<" de="<<de<<" leaves="<<l0<<","<<l1<<" p="<<p<<" gap="<<gap<<"\n";return 1;}
    // q>=12 implies at least q-1 seeds (two empty modules form a fort), hence z>=11.
    if(only<0)assert(a<=0);maxGap=max(maxGap,(int)gap);
   }
  }
  profiles+=tab.profile_count;
 }
 cout<<"cores="<<large_cases<<" capped_closures="<<closures<<" profile_tests="<<profiles<<" finite_q_cases="<<small_cases<<" finite_wf="<<small_wf<<" symbolic_all="<<large_wf_all<<" symbolic_single="<<large_wf_single<<" symbolic_none="<<large_wf_none<<" literal_crosschecks="<<verified<<" max_eligible_gap="<<maxGap<<"\n";
}
