// Odd-ambient generalized theta certificate, Agent27, 2026-12-06.
// g++ -O3 -std=c++20 oddtheta.cpp -o oddtheta && ./oddtheta
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t; using R=array<uint16_t,16>;
void req(bool b,const char* s){if(!b)throw runtime_error(s);}
int wt(int d,int a){int z=(a+d/2+1)%4;return ((z+4-((z+3)%2))%4)/2;}
bool flex(int d,int a){return d%2&&(a+d/2)%2;}
int alt(int d,int a){return (a+((a+d/2)%2?3:1))%4;}
void arithmetic(){for(int d=0;d<8;d++)for(int a=0;a<4;a++){
 int n=0;for(int D=1;D<4;D+=2)for(int e=0;e<2;e++)if((D+8-d/2-1+e)%4==a){n++;req(wt(d,a)==D/2,"weight");req(flex(d,a)==(d%2&&e),"flex");if(!(d%2))req(alt(d,a)==(D+8-d/2-e)%4,"alternate");}req(n==1,"unique offset");}}
U type(int a){U M=0;for(int x=0;x<2;x++)for(int r=0;r<4;r++)for(int y=0;y<2;y++){int u=(a+x+y)%4;if(u!=r)M|=U(1)<<(8*(4*x+r)+4*y+u);}return M;}
U mul(U a,U b){U c=0;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(a>>(8*i+j)&1)for(int k=0;k<8;k++)if(b>>(8*j+k)&1)c|=U(1)<<(8*i+k);return c;}
R extract(U m){R P{};for(int r=0;r<4;r++)for(int s=0;s<4;s++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int u=0;u<4;u++)if(u!=s&&(m>>(8*(4*x+r)+4*y+u)&1))P[4*r+s]|=1<<(2*x+y);return P;}
bool sub(const R&a,const R&b){for(int i=0;i<16;i++)if((a[i]&b[i])!=a[i])return false;return true;}
struct Cover{vector<R> v;void put(const R&a){for(auto&b:v)if(sub(b,a))return;v.erase(remove_if(v.begin(),v.end(),[&](const R&b){return sub(a,b);}),v.end());v.push_back(a);}bool has(const R&a)const{for(auto&b:v)if(sub(b,a))return true;return false;}};
bool skinny(const R&a){for(int i=0;i<16;i++)if(i/4!=i%4&&(a[i]&6)&&(a[i]&9))return false;return true;}
array<R,4> C;
int cov(const R&a){int b=0;for(int i=0;i<4;i++)if(sub(C[i],a))b|=1<<i;return b;}
struct Word{U m;int l,w,c;bool operator==(const Word&)const=default;};
struct WH{size_t operator()(const Word&s)const{return s.m*0xbf58476d1ce4e5b9ull^(s.c+5*s.l+20*s.w);}};
struct Factor{int w;R a;};
array<vector<Factor>,2> P;vector<R> exactSkinny;
void word_certificate(){for(int a=0;a<4;a++)C[a]=extract(mul(type(a),type(a)));
 unordered_set<Word,WH> seen;vector<Word> q;auto put=[&](Word x){if(seen.insert(x).second)q.push_back(x);};
 for(int a=0;a<4;a++)put({type(a),1,wt(2,a),a});
 for(size_t i=0;i<q.size();i++){auto t=q[i];for(int a=0;a<4;a++)put({mul(t.m,type(a)),(t.l+1)%4,t.w^wt(2,a),t.c==a?a:4});}
 // Exact reachable word closure, annotated with length mod4 and constant letter.
 array<array<array<Cover,2>,2>,2> covers;int constantChecks=0;
 for(auto t:q){R a=extract(t.m);int p=t.l%2,sk=skinny(a);covers[p][t.w][sk].put(a);
  if(p==0&&sk){req(t.w==0,"skinny weight");if(find(exactSkinny.begin(),exactSkinny.end(),a)==exactSkinny.end())exactSkinny.push_back(a);}
  if(p==0)for(int i=0;i<4;i++)if(a==C[i]){req(t.c==i&&t.l==2&&t.w==0,"constant word characterization");constantChecks++;}}
 // Literal replay of coverage and metadata; all off-diagonal path cells nonempty.
 for(auto t:q){R a=extract(t.m);req(covers[t.l%2][t.w][skinny(a)].has(a),"enriched cover");for(int b=0;b<4;b++)req(seen.count({mul(t.m,type(b)),(t.l+1)%4,t.w^wt(2,b),t.c==b?b:4}),"word closure");}
 for(int p=0;p<2;p++)for(int w=0;w<2;w++)for(int sk=0;sk<2;sk++)for(auto&a:covers[p][w][sk].v){
  bool homo=true;for(int i=0;i<16;i++){if(p==1||i/4!=i%4)req(a[i]!=0,"nonempty cell");if(i/4!=i%4){int s=-1;for(int j=0;j<4;j++)if(a[i]>>j&1){int z=j/2+j%2;if(s<0)s=z;else if(s!=z)homo=false;}}}
  if(p==0&&homo)req(find(C.begin(),C.end(),a)!=C.end(),"only constant lower factors homogeneous in sum");P[p].push_back({w,a});}
 for(int a=0;a<4;a++){bool has=false;for(auto&f:P[0])if(f.w==0&&f.a==C[a])has=true;req(has,"constant lower rep");bool even=popcount(C[a][2])==1&&popcount(C[a][8])==1;bool odd=popcount(C[a][7])==1&&popcount(C[a][13])==1;req(even==(a%2==0)&&odd==(a%2==1),"constant critical parity");}
 req(exactSkinny.size()==26&&P[0].size()==84&&P[1].size()==44,"word sizes");
 cout<<"WORD PASS states="<<q.size()<<" constant="<<constantChecks<<" exact skinny="<<exactSkinny.size()<<" covers="<<P[0].size()<<","<<P[1].size()<<endl;
}
struct Mark{U a,b;int p,w,c,f;bool operator==(const Mark&)const=default;};
struct MH{size_t operator()(const Mark&t)const{return(t.a*0xbf58476d1ce4e5b9ull)^(t.b*0x94d049bb133111ebull)^(t.p+2*t.w+4*t.c+12*t.f);}};
void marked_certificate(){unordered_set<Mark,MH> seen;vector<Mark> q;auto put=[&](Mark x){if(seen.insert(x).second)q.push_back(x);};
 for(int a=0;a<4;a++)for(int x=0;x<2;x++)put({type(a),type(x?alt(2,a):a),1,wt(2,a),x,x});
 for(size_t i=0;i<q.size();i++){auto t=q[i];for(int a=0;a<4;a++)for(int x=0;x<2&&t.c+x<=2;x++)put({mul(t.a,type(a)),mul(t.b,type(x?alt(2,a):a)),t.p^1,t.w^wt(2,a),t.c+x,t.f});}
 uint64_t one=0,two=0;for(auto t:q)if(t.p==0&&skinny(extract(t.a))){R b=extract(t.b);if(t.c==1){req(!skinny(b),"single flip rich");one++;}
  if(t.c==2&&t.f){int c=cov(extract(t.a));if(c&&( !(c&5)||!(c&10))){two++;if(skinny(b)){int d=cov(b);req(!d||(d&((c&5)?10:5)),"first plus second flip escapes constant parity");}}}}
 // The queue exhausts every extension of every reachable marked word, with exactly c marks.
 cout<<"MARK PASS states="<<q.size()<<" single="<<one<<" first+second="<<two<<endl;
}
// All 16-bit cells are literal subsets of Z4^2, index 4*x+y.
// Each appended 4-bit factor cell is a subset of {0,1}^2, index 2*x+y.
array<array<uint16_t,16>,65536> sums;
void make_sums(){for(unsigned m=0;m<65536;m++){
 array<uint16_t,4> single{};for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(m>>(4*x+y)&1)for(int z=0;z<2;z++)for(int t=0;t<2;t++)single[2*z+t]|=1<<(4*((x+z)%4)+(y+t)%4);
 for(int b=1;b<16;b++){int j=countr_zero(unsigned(b));sums[m][b]=sums[m][b^(1<<j)]|single[j];}}}
R empty(){R a;a.fill(1);return a;}
R direct(){R a;for(int r=0;r<4;r++)for(int s=0;s<4;s++)a[4*r+s]=r==s?0:9;return a;}
R join(const R&a,const R&b){R c{};for(int i=0;i<16;i++)c[i]=sums[a[i]][b[i]];return c;}
bool unsaturated_join(const R&a,const R&b,R&c,int p){for(int i:{1,2,3,4,6,7,8,9,11,12,13,14}){c[i]=sums[a[i]][b[i]];if(c[i]==65535)return false;}for(int i:{0,5,10,15}){c[i]=sums[a[i]][b[i]];if(p&&c[i]==65535)return false;}return true;}
bool safeone(int d,int a,int b,const R&A){for(int r=0;r<4;r++)for(int s=0;s<4;s++)for(int f=0;f<=int(flex(d,a));f++)for(int g=0;g<=int(flex(d,b));g++){int x=(r+8-a-2*f)%4,y=(s+8-b-2*g)%4;if(A[4*r+s]>>(4*x+y)&1)return true;}return false;}
int bad(int d,int w,const R&a){int b=0;for(int l=0;l<4;l++)for(int r=0;r<4;r++)if((wt(d,l)^wt(d,r)^w)==1&&!safeone(d,l,r,a))b|=1<<(4*l+r);return b;}
bool homo(const R&a,int mod){for(int i=0;i<16;i++)if(i/4!=i%4){int s=-1;for(int j=0;j<16;j++)if(a[i]>>j&1){int z=(j/4+j%4)%mod;if(s<0)s=z;else if(s!=z)return false;}}return true;}
uint64_t evnodes=0,evsat=0,evfour=0;
void evenlength(int at,int k,int w,const R&a){evnodes++;if(k==4){req(!bad(4,w,a),"four even-length paths");evfour++;}req(k<6,"six even-length paths must saturate");for(int j=at;j<int(P[1].size());j++){R c;if(unsaturated_join(a,P[1][j].a,c,1))evenlength(j,k+1,w^P[1][j].w,c);else evsat++;}}
struct State{R a;int w;bool operator==(const State&)const=default;};
struct SH{size_t operator()(const State&s)const{U h=0x9e3779b97f4a7c15ull+s.w;for(int i=0;i<4;i++){U x;memcpy(&x,&s.a[4*i],8);h=(h^(x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2)))*0xbf58476d1ce4e5b9ull;}return h;}};
void oddlength(){unordered_set<State,SH> cur,next,fold;cur.insert({empty(),0});uint64_t transitions=0,badStates=0;
 for(int k=1;k<=23;k++){next.clear();next.reserve(cur.size()*2);for(auto&st:cur)for(auto&b:P[0]){transitions++;R a;if(unsaturated_join(st.a,b.a,a,0))next.insert({a,st.w^b.w});}
  if(k==1)next.insert({join(empty(),direct()),0});uint64_t nbad=0;for(auto&st:next)if(k>=3&&bad(k%8,st.w,st.a)){nbad++;req(st.w==0&&homo(st.a,2),"failure must be skinny");if(k%2){req(k==5,"only five-path odd failure");}else{req(homo(st.a,4),"even failure sum homogeneity");bool a=popcount(st.a[2])==1&&popcount(st.a[8])==1,b=popcount(st.a[7])==1&&popcount(st.a[13])==1;req(a||b,"opposite singleton pair");}}
  badStates+=nbad;cout<<"ODD LENGTH k="<<k<<" states="<<next.size()<<" bad="<<nbad<<endl;
  if(k==15)fold=next;if(k==23)req(next==fold,"exact fold 23 to 15");cur.swap(next);}
 cout<<"ODD LENGTH PASS transitions="<<transitions<<" bad states="<<badStates<<" fold 23->15 exact equality"<<endl;}
uint64_t fiveCases=0,fiveBad=0;vector<int> choices;
void five(int at,int k,bool dir,const R&a){if(k==5){fiveCases++;if(!bad(5,0,a))return;fiveBad++;req(!dir&&choices.size()==5,"five exceptional direct path");array<int,4> n{};int other=0;R m1=extract(mul(mul(type(2),type(2)),mul(type(3),type(3)))),m2=extract(mul(mul(type(3),type(3)),mul(type(2),type(2))));for(int j:choices){auto&b=exactSkinny[j];auto it=find(C.begin(),C.end(),b);if(it!=C.end())n[it-C.begin()]++;else{req(b==m1||b==m2,"five mixed path type");other++;}}req(n==array<int,4>{1,1,1,1}&&other==1,"five exceptional profile");return;}for(int j=at;j<int(exactSkinny.size());j++){choices.push_back(j);five(j,k+1,dir,join(a,exactSkinny[j]));choices.pop_back();}}
int main(){arithmetic();word_certificate();marked_certificate();make_sums();evenlength(0,0,0,empty());cout<<"EVEN LENGTH PASS nodes="<<evnodes<<" saturated="<<evsat<<" nonsaturated four="<<evfour<<endl;oddlength();five(0,0,false,empty());five(0,1,true,join(empty(),direct()));req(fiveBad==2,"five failures count");cout<<"FIVE PASS cases="<<fiveCases<<" bad="<<fiveBad<<endl;cout<<"ODD AMBIENT THETA CERTIFICATE PASS"<<endl;}
