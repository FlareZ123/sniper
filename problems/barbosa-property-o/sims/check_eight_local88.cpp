// Exact support-only exclusion of nonspecial eight-vertex tight local covers.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int low(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}const int N=255;
struct Hash{size_t operator()(U x)const{return hash<uint64_t>()((uint64_t)x)^hash<uint64_t>()((uint64_t)(x>>64)*0x9e3779b97f4a7c15ull);}};
vector<int>E;int id[256];U inc[256],disj[256];uint32_t pack[70];
struct Pair {int u,v,s;U both,avoid;vector<pair<U,U>>sw;unordered_set<U,Hash>shapes;};vector<Pair>P;
unordered_set<uint32_t>profiles;vector<array<int,8>>prof={{8,8,8,8,6,6,6,6},{10,8,8,6,6,6,6,6},{10,10,6,6,6,6,6,6}};
vector<U> shapes(int W){vector<U>H;for(int s=W;s;s=(s-1)&W){int k=pc(s);if(k==4)H.push_back(U(1)<<id[s]);if(k==5){U h=0;for(int e:E)if((e&s)==e)h|=U(1)<<id[e];H.push_back(h);for(int a=s;a;a=(a-1)&s)if(pc(a)==2){U z=0;int b=s^a;for(int c=b;c;c=(c-1)&b)if(pc(c)==2)z|=U(1)<<id[a|c];H.push_back(z);}}}return H;}
uint32_t degrees(U h){uint32_t d=0;for(;h;h&=h-1)d+=pack[low(h)];return d;}
void init(){fill(id,id+256,-1);for(int e=0;e<=N;e++)if(pc(e)==4){id[e]=E.size();E.push_back(e);}for(int i=0;i<70;i++)for(int j=0;j<8;j++)if(E[i]>>j&1)pack[i]|=1u<<(4*j);
 for(int s=0;s<=N;s++)for(int i=0;i<70;i++){if((E[i]&s)==s)inc[s]|=U(1)<<i;if(!(E[i]&s))disj[s]|=U(1)<<i;}
 for(int u=0;u<8;u++)for(int v=u+1;v<8;v++){int a=1<<u,b=1<<v;Pair p{u,v,a|b,inc[a|b],disj[a|b],{}, {}};for(int s=0;s<=N;s++)if(pc(s)==3&&!(s&(a|b)))p.sw.push_back({U(1)<<id[s|a],U(1)<<id[s|b]});for(U H:shapes(N^b))p.shapes.insert(H);P.push_back(move(p));}
 for(auto d:prof){sort(d.begin(),d.end());do{uint32_t z=0;for(int j=0;j<8;j++)z|=uint32_t(d[j])<<(4*j);profiles.insert(z);}while(next_permutation(d.begin(),d.end()));}
}
uint64_t checked=0,passed=0;
void admit(U H){assert(pc(H)==14&&profiles.count(degrees(H)));checked++;
 for(auto&p:P)if(pc(H&p.both)%2){U Q=H&p.avoid;for(auto[a,b]:p.sw)if(bool(H&a)!=bool(H&b))Q|=a;if(!p.shapes.count(Q))return;}passed++;
}
int bm(initializer_list<int>l){int s=0;for(int x:l)s|=1<<x;return s;}
struct Choice{U h;uint32_t d;};
vector<vector<Choice>>choose_all(const vector<U>&es,int maxk){vector<vector<Choice>>S(maxk+1);S[0].push_back({0,0});for(U e:es){uint32_t d=degrees(e);for(int k=maxk;k>0;k--)for(auto x:S[k-1])S[k].push_back({x.h|e,x.d+d});}return S;}
void odd(){auto&p=P[0];assert(p.u==0&&p.v==1);vector<U>C;for(U h=p.both;h;h&=h-1)C.push_back(h&-h);assert(C.size()==15&&p.sw.size()==20);auto CS=choose_all(C,13);
 U q1=U(1)<<id[bm({2,3,4,5})],q3a=0,q3b=0,q5a=0,q5b=0;
 for(int e:E){if((e&bm({2,3,4,5,6}))==e){q5a|=U(1)<<id[e];if((e&bm({2,3}))==bm({2,3}))q3a|=U(1)<<id[e];}if((e&bm({0,2,3,4,5}))==e){q5b|=U(1)<<id[e];if((e&bm({2,3}))==bm({2,3}))q3b|=U(1)<<id[e];}}
 for(U Q:{q1,q3a,q3b,q5a,q5b}){U A=Q&p.avoid;vector<int>un;vector<U>pairsets;for(int i=0;i<20;i++)if(Q&p.sw[i].first)un.push_back(i);else pairsets.push_back(p.sw[i].first|p.sw[i].second);int t=pc(Q),b=un.size();auto PS=choose_all(pairsets,6);uint64_t tested=0;
  for(int c=1;c<=13;c+=2){int rem=14-t-c;if(rem<0||rem%2)continue;int k=rem/2;if(k>6)continue;
   for(int uu=0;uu<(1<<b);uu++){int du=c+k+pc(uu),dv=c+k+b-pc(uu);if(du<6||du>10||dv<6||dv>10||du%2||dv%2)continue;
    U H0=A;for(int j=0;j<b;j++)H0|=(uu>>j&1)?p.sw[un[j]].first:p.sw[un[j]].second;uint32_t d0=degrees(H0);
    for(auto X:PS[k]){uint32_t d1=d0+X.d;U H1=H0|X.h;for(auto Y:CS[c]){tested++;if(profiles.count(d1+Y.d))admit(H1|Y.h);}}
   }
  }cerr<<"odd quotient "<<t<<" avoid "<<pc(A)<<" tested "<<tested<<" passed "<<passed<<endl;
 }
}
// GF(2) affine solutions on selected support columns, RHS from odd triples.
void solveH(const vector<int>&T,const array<int,8>&d){
 U cols=0;for(int i=0;i<70;i++){int hits=0;for(int r:T)hits+=!(E[i]&r);if(hits==1)cols|=U(1)<<i;}
 U row[70]={};int rhs[70]={};bool tr[256]={};for(int r:T)tr[r]=true;
 for(int s=0;s<=N;s++)if(pc(s)<=3){U x=inc[s]&cols;int y=tr[s];while(x){int i=low(x);if(row[i]){x^=row[i];y^=rhs[i];}else{row[i]=x;rhs[i]=y;break;}}if(!x&&y)return;}
 U h0=0;vector<U>basis;for(int i=69;i>=0;i--)if(row[i]&&(pc(row[i]&h0)%2!=rhs[i]))h0|=U(1)<<i;
 for(int j=0;j<70;j++)if((cols>>j&1)&&!row[j]){U h=U(1)<<j;for(int i=69;i>=0;i--)if(row[i]&&pc(row[i]&h)%2)h|=U(1)<<i;basis.push_back(h);}assert(basis.size()<=14);
 uint32_t target=0;for(int j=0;j<8;j++)target|=uint32_t(d[j])<<(4*j);
 for(U x=0;x<(U(1)<<basis.size());x++){U h=h0;for(U z=x;z;z&=z-1)h^=basis[low(z)];if(pc(h)!=14||degrees(h)!=target)continue;bool ok=true;for(int r:T)if(pc(h&disj[r])!=1){ok=false;break;}if(ok)admit(h);}
}
void even(){for(auto d:prof){vector<int>T;for(int r=0;r<=N;r++)if(pc(r)==3){int z=0;for(int i=0;i<8;i++)if(r>>i&1)z+=d[i];if(z>=22)T.push_back(r);}U row[56]={};for(int s=0;s<=N;s++)if(pc(s)==2){U x=0;for(int j=0;j<(int)T.size();j++)if((T[j]&s)==s)x|=U(1)<<j;while(x){int i=low(x);if(row[i])x^=row[i];else{row[i]=x;break;}}}
 vector<U>basis;for(int j=0;j<(int)T.size();j++)if(!row[j]){U h=U(1)<<j;for(int i=T.size()-1;i>=0;i--)if(row[i]&&pc(row[i]&h)%2)h|=U(1)<<i;basis.push_back(h);}uint64_t nt=0;for(U x=0;x<(U(1)<<basis.size());x++){U h=0;for(U z=x;z;z&=z-1)h^=basis[low(z)];if(pc(h)!=14)continue;vector<int>R;for(U z=h;z;z&=z-1)R.push_back(T[low(z)]);nt++;solveH(R,d);}cerr<<"even profile ";for(int a:d)cerr<<a<<",";cerr<<" triple kernel "<<basis.size()<<" T count "<<nt<<" passed "<<passed<<endl;}}
int main(){init();odd();assert(checked==68967&&passed==0);even();assert(checked==68967&&passed==0);cout<<"No nonspecial eight-vertex tight local support family survives.\n";}
