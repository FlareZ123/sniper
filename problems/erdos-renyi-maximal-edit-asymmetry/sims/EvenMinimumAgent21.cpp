// Agent 21: exact 24-vertex witness (puncture of the 25-vertex witness).
// g++ -std=c++17 -O3 -Wall -Wextra -Werror EvenMinimumAgent21.cpp -o even; ./even
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <utility>
#include <vector>
#include <unordered_map>
using namespace std;
using Mask=uint32_t;using Count=uint64_t;
constexpr int n=24,t=11,Qmax=20;
constexpr Mask all=(1u<<n)-1;
using Graph=array<Mask,n>;Graph R;array<int,n> D;
int pc(Mask x){return __builtin_popcount(x);}bool bit(Mask x,int i){return (x>>i)&1;}int first(Mask x){assert(x);return __builtin_ctz(x);}
using Perm=array<int,n>;
struct Anchors{
 array<int,3>a;
 array<Mask,8> cells{};
 array<uint64_t,n> degree{};
 array<uint8_t,n> which{};
 array<uint8_t,36> ec{};
 uint64_t basekey=0,key=0;int dmask=0;Mask todo;
 Anchors(int x,int y,int z):a{x,y,z}{
  Mask A=(1u<<x)|(1u<<y)|(1u<<z);todo=all^A;
  basekey=bit(R[x],y)+2*bit(R[x],z)+4*bit(R[y],z);
  dmask=(D[x]==12)+2*(D[y]==12)+4*(D[z]==12);
  for(Mask I=todo;I;I&=I-1){int i=first(I);int c=bit(R[i],x)+2*bit(R[i],y)+4*bit(R[i],z);cells[c]|=1u<<i;which[i]=c;}
  updateKey(dmask);
 }
 void updateKey(int dm){key=basekey|(uint64_t(dm)<<3);for(int c=0;c<8;++c)key|=uint64_t(pc(cells[c]))<<(6+5*c);}
 void profiles(){
  degree.fill(0);ec.fill(0);int off=0;
  for(int c=0;c<8;++c){
   for(Mask I=todo;I;I&=I-1){int i=first(I);degree[i]|=uint64_t(pc(R[i]&cells[c]))<<(8*c);}
   for(int b=c;b<8;++b){int m=0;for(Mask I=cells[b];I;I&=I-1)m+=pc(R[first(I)]&cells[c]);ec[off++]=m/(1+(b==c));}
  }
  for(int c=0;c<8;++c)for(Mask I=cells[c];I;I&=I-1)which[first(I)]=c;
 }
};
int sad(uint64_t a,uint64_t b){int q=0;for(int k=0;k<8;++k){q+=abs(int(a&255)-int(b&255));a>>=8;b>>=8;}return q;}
struct Search{
 Count nodes=0,pairs=0,coarse=0,passed=0,leaves=0,patterns=0,triples=0;
 Perm p{};const Anchors *s=nullptr,*d=nullptr;int cap=Qmax;int lb[n][n],cost[n][n];
 bool dfs(Mask todo,Mask unused,int q,int moved){
  ++nodes;if(q>cap)return false;
  if(!todo){++leaves;return moved!=0;}
  if(moved+pc(todo)<=t)return false;
  int minCross=0,minRows=0,minCols=0,choose=-1,score=INT_MAX;
  array<int,n> cols;cols.fill(1000);array<Mask,n> poss{};
  for(Mask I=todo;I;I&=I-1){int i=first(I);int mi=1000,mc=1000;
   for(Mask J=unused&d->cells[s->which[i]];J;J&=J-1){int j=first(J),c=cost[i][j];if(q+c>cap)continue;
    mi=min(mi,lb[i][j]);mc=min(mc,c);cols[j]=min(cols[j],lb[i][j]);poss[i]|=1u<<j;}
   if(!poss[i])return false;
   minRows+=mi;minCross+=mc;
   if(q+minCross>cap || 2*q+minRows>2*cap)return false;
   int sc=pc(poss[i])*128-mc;if(sc<score){score=sc;choose=i;}
  }
  for(Mask J=unused;J;J&=J-1){int j=first(J);if(cols[j]>=1000)return false;minCols+=cols[j];}
  if(2*q+minCols>2*cap)return false;
  int i=choose;vector<pair<int,int>>opts;
  for(Mask J=poss[i];J;J&=J-1){int j=first(J);opts.push_back({cost[i][j],j});}sort(opts.begin(),opts.end());Mask T=todo^(1u<<i);
  for(auto[c,j]:opts){p[i]=j;Mask U=unused^(1u<<j);
   for(Mask I=T;I;I&=I-1){int v=first(I);bool a=bit(R[i],v);for(Mask J=U&d->cells[s->which[v]];J;J&=J-1){int w=first(J);cost[v][w]+=a!=bit(R[j],w);}}
   bool bad=dfs(T,U,q+c,moved+(i!=j));
   for(Mask I=T;I;I&=I-1){int v=first(I);bool a=bit(R[i],v);for(Mask J=U&d->cells[s->which[v]];J;J&=J-1){int w=first(J);cost[v][w]-=a!=bit(R[j],w);}}
   if(bad)return true;
   p[i]=-1;
  }return false;
 }
 bool anchorPair(const Anchors&ss,const Anchors&dd,int errors){
  ++pairs;s=&ss;d=&dd;cap=Qmax-errors;
  int qlower=0;for(int a=0;a<36;++a)qlower+=abs(int(s->ec[a])-int(d->ec[a]));if(qlower>cap)return false;++coarse;
  Mask todo=s->todo,unused=d->todo;p.fill(-1);int moved=0;for(int k=0;k<3;++k){p[s->a[k]]=d->a[k];moved+=s->a[k]!=d->a[k];}
  int rows=0;array<int,n>cols;cols.fill(1000);
  for(Mask I=todo;I;I&=I-1){int i=first(I),mi=1000;
   for(Mask J=d->cells[s->which[i]];J;J&=J-1){int j=first(J),l=sad(s->degree[i],d->degree[j]);lb[i][j]=l;cost[i][j]=0;mi=min(mi,l);cols[j]=min(cols[j],l);}
   rows+=mi;if(rows>2*cap)return false;
  }
  int col=0;for(Mask J=unused;J;J&=J-1)col+=cols[first(J)];if(col>2*cap)return false;
  ++passed;return dfs(todo,unused,0,moved);
 }
 unordered_map<uint64_t,vector<Anchors>> groups;
 bool testPattern(Anchors& a,int M){
  ++patterns;a.updateKey(a.dmask^M);auto it=groups.find(a.key);if(it==groups.end())return false;
  a.profiles();for(auto&b:it->second)if(anchorPair(a,b,pc(M)))return true;return false;
 }
 bool corrections(Anchors& a,const Anchors&orig,int M,int pending){
  if(!pending)return testPattern(a,M);
  int k=first(pending);bool decrease=bit(orig.dmask,k);Mask eligible=decrease?(orig.todo&R[orig.a[k]]):(orig.todo&~R[orig.a[k]]);
  for(Mask I=eligible;I;I&=I-1){int i=first(I),c=a.which[i],b=c^(1<<k);a.cells[c]^=1u<<i;a.cells[b]^=1u<<i;a.which[i]=b;
   bool bad=corrections(a,orig,M,pending^(1<<k));a.cells[c]^=1u<<i;a.cells[b]^=1u<<i;a.which[i]=c;if(bad)return true;}
  return false;
 }
 bool run(){
  for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(j!=i)for(int k=0;k<n;++k)if(k!=i&&k!=j){Anchors a(i,j,k);a.profiles();groups[a.key].push_back(move(a));}
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)for(int k=j+1;k<n;++k){
   // Turan triple cover: triples within one class or two in a class and one in its cyclic successor.
   array<int,3> ct{};++ct[i/8];++ct[j/8];++ct[k/8];bool take=false;for(int b=0;b<3;++b)take|=ct[b]==3||(ct[b]==2&&ct[(b+1)%3]==1);if(!take)continue;
   ++triples;Anchors a(i,j,k),orig=a;for(int M=0;M<8;++M)if(corrections(a,orig,M,M))return true;

  }return false;
 }
};
int main(){
 R={258110,16515133,1864131,6657603,11184771,13847811,14832524,11642196,5212388,5913688,3500712,9230128,10078797,5686933,10894437,12925337,3839401,6906737,6876430,3611414,13186726,9389274,9872234,7395570};
 for(int i=0;i<n;++i){
  D[i]=pc(R[i]);assert((R[i]&~all)==0 && (D[i]==11||D[i]==12) && !bit(R[i],i));
  for(int j=0;j<n;++j)assert(bit(R[i],j)==bit(R[j],i));
  for(int j=i+1;j<n;++j)assert(pc((R[i]^R[j])&~((1u<<i)|(1u<<j)))>=11);
 }
 assert(count(D.begin(),D.end(),11)==12 && count(D.begin(),D.end(),12)==12);
 assert(pc((R[0]^R[12])&~((1u<<0)|(1u<<12)))==11 ||
        pc((R[0]^R[13])&~((1u<<0)|(1u<<13)))==11);
 Search s;assert(!s.run());
 cout<<"24-vertex witness PASS: triples="<<s.triples<<", corrected partitions="<<s.patterns<<", matching anchors="<<s.pairs<<", coarse survivors="<<s.coarse<<", profile survivors="<<s.passed<<", DFS nodes="<<s.nodes<<", complete permutations="<<s.leaves<<'\n';
 assert(s.triples==840 && s.patterns==1435687 && s.pairs==20338907 && s.coarse==1311516 && s.passed==7561 && s.nodes==202842 && s.leaves==0);
}
