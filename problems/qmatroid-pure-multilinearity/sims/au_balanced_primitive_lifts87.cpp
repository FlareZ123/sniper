// Exact binary additive lift test for the normalized pairs from the companion census.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using M=uint64_t;
using U64=uint64_t;
constexpr M I=(M(1)<<0)|(M(2)<<6)|(M(4)<<12)|(M(8)<<18)|(M(16)<<24)|(M(32)<<30);
int act(M A,int x){int y=0;while(x){int j=__builtin_ctz(x);x&=x-1;y^=(A>>(6*j))&63;}return y;}
M prod(M A,M B){M C=0;for(int j=0;j<6;j++)C|=M(act(A,(B>>(6*j))&63))<<(6*j);return C;}
M inv(M A){M B=0;for(int z=1;z<64;z++){int y=act(A,z);assert(y);if(!(y&(y-1)))B|=M(z)<<(6*__builtin_ctz(y));}assert(prod(A,B)==I&&prod(B,A)==I);return B;}
int fmul(int a,int b,int h){int y=0;for(int i=0;i<h;i++){if(b>>i&1)y^=a;a<<=1;if(a>>h)a^=(h==2?7:11);}return y;}
M expand(int A,int h){M B=0;for(int j=0;j<6;j++){int col=(A>>(6*(j/h)))&63, val=0;for(int k=0;k<6/h;k++)val|=fmul((col>>(h*k))&((1<<h)-1),1<<(j%h),h)<<(h*k);B|=M(val)<<(6*j);}return B;}
int transposeH(int A,int h){int B=0;for(int i=0;i<6/h;i++)for(int j=0;j<6/h;j++)B|=((A>>(6*i+h*j))&((1<<h)-1))<<(6*j+h*i);return B;}
M lin(M A,M B,int x){return ((x&1)?I:0)^((x&2)?A:0)^((x&4)?B:0);}
using Pair=pair<M,M>;
struct Bottom{
 M P,Q;array<M,8> R,invR;
 struct Constraint{M L1,L2,R;};vector<Constraint> c;
 Bottom(M p,M q):P(p),Q(q){for(int b=1;b<8;b++){R[b]=lin(P,Q,b);invR[b]=inv(R[b]);}
  for(int b=1;b<8;b++)for(int bp=b+1;bp<8;bp++)if(bp<(b^bp)){
   M T=prod(R[bp],invR[b]);M T1=((bp&2)?I:0)^((b&2)?T:0),T2=((bp&4)?I:0)^((b&4)?T:0);c.push_back({T1,T2,T});}
  assert(c.size()==7);
 }
};
// Restriction of the top evaluation space to the one-parameter kernel of x.
struct TopLine{M K,J;vector<M> S;TopLine(M A,M B,int x){
 M U=((x&1)?I:0)^((x&4)?A:0),V=((x&2)?I:0)^((x&4)?B:0);
 if(V){K=I;J=prod(inv(V),U);}else{K=0;J=I;}
 for(int y=0;y<8;y++){M UY=((y&1)?I:0)^((y&4)?A:0),VY=((y&2)?I:0)^((y&4)?B:0);S.push_back(prod(UY,K)^prod(VY,J));}
 sort(S.begin(),S.end());S.erase(unique(S.begin(),S.end()),S.end());assert(S.size()==4);
 }};
vector<Pair> gauge(const Bottom& b,const TopLine& t){vector<Pair> g;for(M Y0:t.S)for(M Y1:t.S)for(M Y2:t.S)g.emplace_back(Y1^prod(b.P,Y0),Y2^prod(b.Q,Y0));sort(g.begin(),g.end());g.erase(unique(g.begin(),g.end()),g.end());return g;}
struct Local{
 array<array<bool,4096>,64> allowed{};array<vector<int>,64> lists;vector<Pair> g;
 Local(const Bottom& b,const TopLine& t){
  g=gauge(b,t);for(int z=1;z<64;z++){
   array<U64,7> bad{};for(int k=0;k<7;k++)for(M Y:t.S)for(M Yp:t.S)bad[k]|=U64(1)<<(act(Yp,z)^act(b.c[k].R,act(Y,z)));
   for(int a=0;a<64;a++)for(int d=0;d<64;d++){
    bool ok=true;for(int k=0;k<7;k++){int r=act(b.c[k].L1,a)^act(b.c[k].L2,d);if(bad[k]>>r&1){ok=false;break;}}
    if(ok){int p=a|(d<<6);allowed[z][p]=true;lists[z].push_back(p);}
   }
  }
 }
 vector<Pair> solve(long long& nodes,bool normalize=true){
  for(int z=1;z<64;z++)if(lists[z].empty())return {};
  array<int,6> basis{};array<int,64> span{},values{};int N=1;
  for(int d=0;d<6;d++){U64 h=0;for(int k=0;k<N;k++)h|=U64(1)<<span[k];int best=0;for(int z=1;z<64;z++)if(!(h>>z&1)&&(!best||lists[z].size()<lists[best].size()))best=z;basis[d]=best;for(int k=0;k<N;k++)span[N+k]=span[k]^best;N*=2;}
  array<bool,4096> canon{};for(int p:lists[basis[0]]){bool ok=true;for(auto [L1,L2]:g){int delta=act(L1,basis[0])|(act(L2,basis[0])<<6);assert(allowed[basis[0]][p^delta]);if((p^delta)<p)ok=false;}canon[p]=ok;}
  vector<Pair> out;
  auto dfs=[&](auto&&self,int d)->void{
   nodes++;if(d==6){array<int,64> v{};for(int i=0;i<64;i++)v[span[i]]=values[i];M A=0,B=0;for(int j=0;j<6;j++){A|=M(v[1<<j]&63)<<(6*j);B|=M(v[1<<j]>>6)<<(6*j);}out.emplace_back(A,B);return;}
   int n=1<<d;for(int p:lists[basis[d]]){if(d==0&&normalize&&!canon[p])continue;bool ok=true;for(int k=0;k<n;k++){int w=span[n+k],val=p^values[k];if(!allowed[w][val]){ok=false;break;}values[n+k]=val;}if(ok)self(self,d+1);}
  };dfs(dfs,0);return out;
 }
 bool check(M A,M B)const{for(int z=1;z<64;z++)if(!allowed[z][act(A,z)|(act(B,z)<<6)])return false;return true;}
};
int rank12(array<unsigned,12> col){int r=0;array<unsigned,12> pivot{};for(unsigned x:col)while(x){int p=__builtin_ctz(x);if(pivot[p])x^=pivot[p];else{pivot[p]=x;r++;break;}}return r;}
bool disjoint(M A,M B,const Bottom& b,M C,M D,M E,M F){
 for(int x0=0;x0<8;x0++)for(int x1=0;x1<8;x1++)for(int x2=0;x2<8;x2++){
  auto U=[&](int x){return ((x&1)?I:0)^((x&4)?A:0);};auto V=[&](int x){return ((x&2)?I:0)^((x&4)?B:0);};
  M C0=C^U(x1)^prod(b.P,U(x0)),D0=D^V(x1)^prod(b.P,V(x0));M E0=E^U(x2)^prod(b.Q,U(x0)),F0=F^V(x2)^prod(b.Q,V(x0));
  array<unsigned,12> col{};for(int j=0;j<6;j++){col[j]=act(C0,1<<j)|(act(E0,1<<j)<<6);col[j+6]=act(D0,1<<j)|(act(F0,1<<j)<<6);}if(rank12(col)!=12)return false;
 }return true;
}
int main(int argc,char**argv){
 assert(argc>=3);int h=atoi(argv[1]);ifstream in(argv[2]);int want=(argc>3?atoi(argv[3]):-1),i=0,ncase=0,localEmpty=0,jointEmpty=0,disjointEmpty=0,wins=0;long long nodes=0,jointCount=0,disjointCount=0;
 M A0,B0;int H,G;M P,Q;while(in>>A0>>B0>>H>>P>>Q>>G){++i;if(want>=0&&(H||G)!=want)continue;if(argc>4&&i!=atoi(argv[4]))continue;++ncase;
  M A=0,B=0;for(int k=0;k<6;k++)for(int j=0;j<6;j++){A|=M((A0>>(6*k+j))&1)<<(6*j+k);B|=M((B0>>(6*k+j))&1)<<(6*j+k);}
  set<M> top,bot;for(int k=0;k<8;k++){top.insert(lin(A,B,k));bot.insert(lin(P,Q,k));}bool subfield=top==bot&&top.size()==8;for(M x:top)for(M y:top)if(!top.count(prod(x,y))||prod(x,y)!=prod(y,x))subfield=false;
  if(subfield){cerr<<"COMMON FIELD-ALGEBRA case "<<i<<" analytic exclusion\n";continue;}
  Bottom b(P,Q);TopLine t1(A,B,1),t2(A,B,2);Local l1(b,t1),l2(b,t2);
  long long n0=nodes;auto df=l1.solve(nodes),ce=l2.solve(nodes);cout<<"case "<<i<<" A="<<A0<<" B="<<B0<<" H="<<H<<" local="<<df.size()<<","<<ce.size()<<" nodes="<<nodes-n0<<flush;
  if(df.empty()||ce.empty()){++localEmpty;cout<<" EMPTY\n";continue;}
  vector<TopLine> ts;vector<Local> ls;for(int x=3;x<8;x++){ts.emplace_back(A,B,x);ls.emplace_back(b,ts.back());}
  // Both independent local normalizations can be made simultaneous only
  // after restoring the full gauge on the second line. Thus keep the first
  // local pair normalized, restore all gauges of the second, and test.
  set<Pair> restored;for(auto [C,E]:ce)for(auto [G1,G2]:l2.g)restored.emplace(C^G1,E^G2);
  long long nJoint=0,nDisjoint=0,nWin=0;
  for(auto [D,F]:df)for(auto [C,E]:restored){jointCount++;bool ok=true;for(size_t k=0;k<ts.size();k++){auto& t=ts[k];if(!ls[k].check(prod(C,t.K)^prod(D,t.J),prod(E,t.K)^prod(F,t.J))){ok=false;break;}}
   if(ok){nJoint++;disjointCount++;if(disjoint(A,B,b,C,D,E,F)){++nWin;++wins;cerr<<"WITNESS "<<A<<' '<<B<<' '<<P<<' '<<Q<<' '<<C<<' '<<D<<' '<<E<<' '<<F<<'\n';}else nDisjoint++;}
  }
  if(!nJoint)jointEmpty++;else if(!nWin)disjointEmpty++;
  cout<<" joint="<<nJoint<<" disjointFail="<<nDisjoint<<" wins="<<nWin<<'\n';
 }
 cerr<<"TOTAL cases="<<ncase<<" localEmpty="<<localEmpty<<" jointEmpty="<<jointEmpty<<" disjointEmpty="<<disjointEmpty<<" wins="<<wins<<" nodes="<<nodes<<" jointCount="<<jointCount<<" disjointCount="<<disjointCount<<'\n';
}
