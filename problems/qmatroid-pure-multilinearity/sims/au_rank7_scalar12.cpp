// Independent width-7 common-field check: determinant constraints on 35 planes,
// and a rescaled nonconstant two-point witness, rather than all additive maps.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <iostream>
using namespace std;
using Mask=__uint128_t; using Word=uint32_t;
Mask bit(int n){return Mask(1)<<n;}
vector<int> elems(Mask m){vector<int> r;for(int x=0;x<128;x++)if(m&bit(x))r.push_back(x);return r;}
Mask span(Mask m,int v){Mask r=m;for(int x:elems(m))r|=bit(x^v);return r;}
vector<int> basis(Mask m){vector<int> r;Mask h=1;for(int x:elems(m))if(!(h&bit(x))){r.push_back(x);h=span(h,x);}assert(h==m);return r;}
int deg(int x){return x?31-__builtin_clz((unsigned)x):-1;}
int rem(int x,int f){while(deg(x)>=deg(f))x^=f<<(deg(x)-deg(f));return x;}
struct Field{
 int mul[128][128]{},inv[128]{},tr[128]{};
 Field(){for(int d=1;d<=3;d++)for(int f=1<<d;f<1<<(d+1);f++)assert(rem(131,f));
 for(int x=0;x<128;x++)for(int y=0;y<128;y++){int r=0;for(int i=0;i<7;i++)if(y>>i&1)r^=x<<i;mul[x][y]=rem(r,131);if(r&&mul[x][y]==1)inv[x]=y;}
 for(int x=1;x<128;x++)assert(inv[x]);
 for(int x=0;x<128;x++){int y=x,s=x;for(int i=1;i<7;i++){y=mul[y][y];s^=y;}assert(s<2);tr[x]=s;}
 int x=1;set<int> powers;for(int i=0;i<127;i++){powers.insert(x);x=mul[x][2];}assert(x==1&&powers.size()==127);
 }
 Mask scale(Mask m,int c){Mask n=0;for(int x:elems(m))n|=bit(mul[x][c]);return n;}
 Word times(Word w,int c){return Word(mul[w&127][c])|(Word(mul[(w>>7)&127][c])<<7)|(Word(mul[(w>>14)&127][c])<<14);}
};
Word pack(int a,int b,int c){return Word(a)|(Word(b)<<7)|(Word(c)<<14);}
int coord(Word w,int i){return (w>>(7*i))&127;}
struct Constraint{array<int,3> c;Mask forbid;};
struct Local{
 Field&F;array<int,16>P{};vector<int>E,rep;array<int,128>can{};vector<Constraint>tests;vector<Word> quotient;vector<uint8_t> member;array<Word,128> H{};array<long long,8> nodes{};long long tried2=0;
 Local(Field&f,const vector<int>&pb,const vector<int>&e):F(f),E(e),member(1<<21){assert(pb.size()==4&&pb[0]==1&&E.size()==4);
 for(int i=1;i<16;i++)P[i]=P[i&(i-1)]^pb[__builtin_ctz(i)];
 for(int a=0;a<128;a++){can[a]=127;for(int e:E)can[a]=min(can[a],a^e);if(can[a]==a)rep.push_back(a);}assert(rep.size()==32);
 for(int r=1;r<16;r++)for(int s=r+1;s<16;s++)if(s<(r^s)){
  Constraint t{};for(int j=0;j<3;j++)t.c[j]=((r>>(j+1)&1)?P[s]:0)^((s>>(j+1)&1)?P[r]:0);
  for(int x:E)for(int y:E)t.forbid|=bit(F.mul[P[s]][x]^F.mul[P[r]][y]);tests.push_back(t);
 }
 assert(tests.size()==35);
 for(int a:rep)for(int b:rep)for(int c:rep){bool ok=true;for(auto t:tests)if(t.forbid&bit(F.mul[t.c[0]][a]^F.mul[t.c[1]][b]^F.mul[t.c[2]][c])){ok=false;break;}if(ok){Word w=pack(a,b,c);quotient.push_back(w);member[w]=1;}}
 }
 Word canonical(Word w)const{return pack(can[coord(w,0)],can[coord(w,1)],can[coord(w,2)]);}
 bool has(Word w)const{return member[canonical(w)];}
 vector<Word> full()const{vector<Word> r;for(Word w:quotient)for(int a:E)for(int b:E)for(int c:E)r.push_back(w^pack(a,b,c));return r;}
 vector<Word> normalized()const{vector<Word> r;for(Word w:quotient){bool yes=true;for(int e:E)if(canonical(w^pack(F.mul[P[2]][e],F.mul[P[4]][e],F.mul[P[8]][e]))<w)yes=false;if(yes)r.push_back(w);}return r;}
 bool extend(int k,const array<vector<Word>,7>& cand){if(k==7)return true;int v=1<<k;
 for(Word y:cand[k]){if(k==1&&y==F.times(H[1],2))continue;bool good=true;
  for(int j=1;j<v;j++)if(!has(F.times(y^H[j],F.inv[v^j]))){good=false;break;}
  if(!good)continue;nodes[k+1]++;for(int j=0;j<v;j++)H[v^j]=y^H[j];if(extend(k+1,cand))return true;
 }return false;}
 void check_rigidity(){array<vector<Word>,7> cand;auto all=full();for(int k=1;k<7;k++)for(Word w:all)cand[k].push_back(F.times(w,1<<k));for(Word w:normalized()){H[1]=w;nodes[1]++;assert(!extend(1,cand));}}
};
int main(){Field F;set<Mask> all,unseen;for(int x=1;x<128;x++)for(int y=x+1;y<128;y++){Mask m=span(span(1,x),y);for(int z=y+1;z<128;z++)if(!(m&bit(z)))all.insert(span(m,z));}assert(all.size()==11811);unseen=all;
 long long local=0,pairs=0,joint=0;array<long long,8> ns{};int orbits=0;
 while(!unseen.empty()){
  Mask a=*unseen.begin(),T=0;for(int g=1;g<128;g++){Mask m=F.scale(a,g);assert(unseen.erase(m)==1);if((m&bit(1))&&(!T||m<T))T=m;}
  auto tb=basis(T);assert(tb.size()==3&&tb[0]==1);int A=tb[1],B=tb[2];
  Mask raw=0;for(int x=0;x<128;x++){bool good=true;for(int t:tb)if(F.tr[F.mul[x][t]])good=false;if(good)raw|=bit(x);}assert(elems(raw).size()==16);
  Mask P=0;for(int p:elems(raw))if(p){Mask m=F.scale(raw,F.inv[p]);if(!P||m<P)P=m;}auto pb=basis(P);assert(pb.size()==4&&pb[0]==1);
  auto top=[&](int i){return pair<int,int>{(i&1?1:0)^(i&4?A:0),(i&2?1:0)^(i&4?B:0)};};
  vector<Local> ls;ls.reserve(7);for(int i=1;i<8;i++){auto[x,y]=top(i);set<int> E;for(int j=0;j<8;j++){auto[u,v]=top(j);E.insert(F.mul[x][v]^F.mul[y][u]);}assert(E.size()==4);ls.emplace_back(F,pb,vector<int>(E.begin(),E.end()));local+=ls.back().quotient.size();}
  for(int i=0;i<2;i++){ls[i].check_rigidity();for(int d=1;d<8;d++)ns[d]+=ls[i].nodes[d];}
  long long jp=0;for(Word d:ls[0].quotient)for(Word c:ls[1].quotient)for(int mask=0;mask<8;mask++){
   Word cc=c;for(int j=0;j<3;j++)if(mask>>j&1)cc^=Word(A)<<(7*j);pairs++;bool good=true;
   for(int i=3;i<8;i++){auto[x,y]=top(i);if(!ls[i-1].has(F.times(d,x)^F.times(cc,y))){good=false;break;}}
   if(good)jp++;
  }assert(jp==0);joint+=jp;orbits++;cout<<"orbit "<<orbits<<" T="<<A<<","<<B<<" joint="<<jp<<"\n"<<flush;
 }
 assert(orbits==93&&joint==0&&ns[7]==0);cout<<"PASS orbits="<<orbits<<" local="<<local<<" pairs="<<pairs<<" joint="<<joint<<" nonscalar-prefix-nodes=";for(int d=1;d<8;d++)cout<<ns[d]<<",";cout<<"\n";
}
