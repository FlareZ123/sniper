// Exhaustive finite-state certificate for the high-girth shore theorem.
// g++ -std=c++17 -O3 highgirth_certificate.cpp -o cert && ./cert
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask=__uint128_t;
struct Hash { size_t operator()(Mask x) const {return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ULL);} };
int count(Mask x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int first(Mask x){assert(x);return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
Mask bit(int i){assert(0<=i&&i<128);return Mask(1)<<i;}
struct State {int c,s,e,k,t;};
vector<State> states;
Mask join_table[72][72],flip_table[72];
int id(int c,int s,int e,int k,int t){int z=s==1?0:s==2?1:e?2:3;return (((c*4+z)*3+k+1)*3+t+1);}
void initialize(){
 for(int c:{0,1})for(int z=0;z<4;z++)for(int k=-1;k<=1;k++)for(int t=-1;t<=1;t++)states.push_back({c,z<2?z+1:3,z!=3,k,t});
 for(int i=0;i<72;i++){
  auto a=states[i];flip_table[i]=bit(id(1-a.c,a.s,a.e,-a.k,-a.t));
  for(int j=0;j<72;j++){
   auto b=states[j];
   for(int c:{0,1}){
    bool x=a.c==c,y=b.c==c;
    if((x&&!a.e)||(y&&!b.e))continue;
    int s=1+a.s*x+b.s*y,k=a.k+b.k+c;
    int t=a.t+b.t+(!x&&a.s==3)*(2*a.c-1)+(!y&&b.s==3)*(2*b.c-1);
    if(s<=3&&abs(k)<=1&&abs(t)<=1)join_table[i][j]|=bit(id(c,s,!(x&&y),k,t));
   }
  }
 }
}
Mask reverse_colors(Mask a){Mask r=0;for(;a;a&=a-1)r|=flip_table[first(a)];return r;}
Mask join(Mask a,Mask b){Mask r=0;for(;a;a&=a-1)for(Mask q=b;q;q&=q-1)r|=join_table[first(a)][first(q)];return r;}
vector<Mask> minimal(const unordered_set<Mask,Hash>& S){
 vector<Mask> v(S.begin(),S.end()),out;
 sort(v.begin(),v.end(),[](Mask a,Mask b){return count(a)!=count(b)?count(a)<count(b):a<b;});
 for(Mask p:v){bool covered=false;for(Mask q:out)if((p&q)==q){covered=true;break;}if(!covered)out.push_back(p);}
 return out;
}
pair<vector<Mask>,vector<Mask>> extend(const vector<Mask>& A,const vector<Mask>& B){
 vector<Mask> C;for(Mask b:B)C.push_back(reverse_colors(b));
 unordered_set<Mask,Hash> S,T;
 for(size_t i=0;i<C.size();i++)for(size_t j=i;j<C.size();j++)S.insert(join(C[i],C[j]));
 auto X=minimal(S);T.insert(X.begin(),X.end());
 for(Mask a:A)for(Mask b:C)T.insert(join(a,b));
 return {X,minimal(T)};
}
using Corrections=set<pair<int,int>>;
Corrections remote(Mask A,Mask B){
 Corrections out;
 for(;A;A&=A-1)for(Mask Q=B;Q;Q&=Q-1){
  auto a=states[first(A)],b=states[first(Q)];int k=a.k+b.k,t=a.t+b.t;
  if(a.c==b.c){if(!a.e||!b.e||a.s+b.s>3)continue;t+=(a.s+b.s==3)*(2*a.c-1);}
  else t+=(a.s==3)*(2*a.c-1)+(b.s==3)*(2*b.c-1);
  if(abs(k)<=2&&abs(t)<=3)out.emplace(k,t);
 }
 return out;
}
Corrections reverse_corrections(const Corrections& S){Corrections out;for(auto [k,t]:S)out.emplace(-k,-t);return out;}
Corrections sum(const Corrections& A,const Corrections& B){Corrections out;for(auto [k,t]:A)for(auto [l,u]:B)out.emplace(k+l,t+u);return out;}
vector<Corrections> minimal_corrections(const set<Corrections>& S){
 vector<Corrections> v(S.begin(),S.end()),out;
 sort(v.begin(),v.end(),[](const auto&a,const auto&b){return a.size()!=b.size()?a.size()<b.size():a<b;});
 for(const auto&p:v){bool covered=false;for(const auto&q:out)if(includes(p.begin(),p.end(),q.begin(),q.end())){covered=true;break;}if(!covered)out.push_back(p);}
 return out;
}
using Profile=array<Corrections,4>;
Profile root(Mask A,Mask B){
 Profile out;
 for(;A;A&=A-1)for(Mask Q=B;Q;Q&=Q-1){
  auto a=states[first(A)],b=states[first(Q)];bool x=a.c==1,y=b.c==1;
  if((x&&!a.e)||(y&&!b.e))continue;
  int s=1+a.s*x+b.s*y;if(s>3)continue;
  int k=a.k+b.k,t=a.t+b.t+(!x&&a.s==3)*(2*a.c-1)+(!y&&b.s==3)*(2*b.c-1);
  out[s].emplace(k,t);
 }
 return out;
}
const array<array<int,3>,6> targets={{{1,-1,-1},{1,-1,0},{1,0,0},{1,0,1},{2,0,0},{3,0,0}}};
int target_bits(const Profile& P,const Corrections& R){
 int bits=0;for(int j=0;j<6;j++){auto [s,k,t]=targets[j];for(auto [a,b]:R)if(P[s].count({k-a,t-b})){bits|=1<<j;break;}}
 return bits;
}
bool good(int p){if(p&8)p|=32;return (p&37)==37||(p&25)==25||(p&58)==58;}
int main(){
 initialize();Mask base=bit(id(0,1,1,0,0));vector<Mask>A{base},B{base,bit(id(0,2,1,0,0))};
 for(int d=1;d<=11;d++){auto [X,Y]=extend(A,B);A=move(X);B=move(Y);cout<<"depth "<<d<<": "<<A.size()<<" "<<B.size()<<"\n";}
 assert(A.size()==46&&B.size()==94);
 set<Corrections> all;
 for(Mask a:A)for(Mask b:A)all.insert(remote(a,b));
 for(Mask a:B)for(Mask b:B)all.insert(remote(a,reverse_colors(b)));
 vector<Corrections> before(all.begin(),all.end());for(auto&s:before)all.insert(reverse_corrections(s));
 auto C=minimal_corrections(all);assert(C.size()==7);vector<Corrections> scenarios;
 for(const auto&S:C){
  bool neg=false,pos=false;for(auto[k,t]:S){neg|=k<0;pos|=k>0;}
  assert(S.count({0,0})&&(neg||pos));
  cout<<"remote:";for(auto[k,t]:S)cout<<" ("<<k<<","<<t<<")";cout<<"\n";
  if(neg&&pos)scenarios.push_back(S);
  else{int sign=neg?1:-1;for(int h:{0,sign})for(int j:{0,sign}){if(h==sign&&j==0)continue;scenarios.push_back(sum(sum(S,{{0,0},{sign,h}}),{{0,0},{sign,j}}));}}
 }
 assert(scenarios.size()==15);
 uint64_t tests=0,fail=0,rootpairs=0;
 for(int same:{0,1}){auto& L=same?A:B;for(Mask a:L)for(Mask b:L){
  Mask q=same?b:reverse_colors(b);auto P=root(a,q),Q=root(reverse_colors(a),reverse_colors(q));rootpairs++;
  for(const auto&R:scenarios){tests++;int bits=target_bits(P,R)|target_bits(Q,reverse_corrections(R));if(!good(bits))fail++;}
 }}
 cout<<"ordered root pairs="<<rootpairs<<" scenarios="<<scenarios.size()<<" checks="<<tests<<" failures="<<fail<<"\n";
 assert(rootpairs==10952&&tests==164280&&fail==0);
}
