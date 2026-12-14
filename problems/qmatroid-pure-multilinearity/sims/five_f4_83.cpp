// Exhaustive GF4-centralizer five-flag bottom pencils.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
using namespace std;using U=uint16_t;using V=uint64_t;
int m[4][4];
int mul(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&4)a^=7;}return x;}
int sc(int a,int v){return m[a][v&3]|(m[a][v>>2]<<2);}
int app(U a,int v){int x=0;while(v){int k=__builtin_ctz(v);x^=(a>>(4*k))&15;v&=v-1;}return x;}
U comp(U a,U b){U z=0;for(int i=0;i<4;i++)z|=app(a,(b>>(4*i))&15)<<(4*i);return z;}
int rank4(U a){int p[4]={},r=0;for(int i=0;i<4;i++){int v=(a>>(4*i))&15;while(v){int j=31-__builtin_clz(v);if(p[j])v^=p[j];else{p[j]=v;r++;break;}}}return r;}
int rank8(V a){int p[8]={},r=0;for(int i=0;i<8;i++){int v=(a>>(8*i))&255;while(v){int j=31-__builtin_clz(v);if(p[j])v^=p[j];else{p[j]=v;r++;break;}}}return r;}
V pack(U a,U b,U c,U d){V r=0;for(int i=0;i<4;i++){r|=V(((a>>(4*i))&15)|(((c>>(4*i))&15)<<4))<<(8*i);r|=V(((b>>(4*i))&15)|(((d>>(4*i))&15)<<4))<<(8*(i+4));}return r;}
int main(){for(int a=0;a<4;a++)for(int b=0;b<4;b++)m[a][b]=mul(a,b);U I=0x8421,M[4]={};for(int a=0;a<4;a++)for(int j=0;j<4;j++)M[a]|=sc(a,1<<j)<<(4*j);vector<U> rank1,lin,lininv;bool isr[65536]={};for(int i=0;i<65536;i++){U a=i;int r=rank4(a);if(r==1){rank1.push_back(a);isr[a]=1;}if(comp(a,M[2])==comp(M[2],a)){lin.push_back(a);if(r==4)lininv.push_back(a);}}
assert(rank1.size()==225&&lin.size()==256&&lininv.size()==180);
set<U> uncovered(rank1.begin(),rank1.end());vector<U> reps;for(U g:rank1)if(uncovered.count(g)){reps.push_back(g);for(U S:lininv){U Si=0;for(U T:lininv)if(comp(S,T)==I){Si=T;break;}assert(Si);uncovered.erase(comp(comp(S,g),Si));}}
assert(uncovered.empty()&&reps==vector<U>({1,2,3,4}));cerr<<"rank1 reps "<<reps.size()<<"\n";
set<array<U,7>> pencils;for(U A:lininv)if(A!=I&&rank4(A^I)==4)for(U B:lininv)if(B!=I&&B!=A&&B!=(A^I)&&rank4(B^I)==4&&rank4(B^A)==4&&rank4(B^A^I)==4){int cc=0;for(U C:lin)if(comp(C,A)==comp(A,C)&&comp(C,B)==comp(B,C))cc++;if(cc!=4)continue;array<U,7> s={I,A,B,U(A^I),U(B^I),U(A^B),U(A^B^I)};sort(s.begin(),s.end());pencils.insert(s);}
assert(pencils.size()==245);cerr<<"nonsingular D-linear 3-pencils "<<pencils.size()<<"\n";
long long quadruples=0,gooddef=0,goodpairs=0,pass=0;int idx=0;for(U G:reps){long long local=0;for(U H:rank1)for(U R1:rank1){U K=G^H^R1;U base=G^comp(K,M[2])^comp(comp(M[2],H),M[2]);for(U Rw:rank1){U Z=Rw^base;if(comp(Z,M[2])!=comp(M[3],Z))continue;
 U Rww=G^comp(Z^K,M[3])^comp(M[3],Z)^comp(comp(M[3],H),M[3]);if(!isr[Rww])continue;quadruples++;
 assert((G^Z^K^Z^H)==R1);assert((G^comp(Z^K,M[2])^comp(M[2],Z)^comp(comp(M[2],H),M[2]))==Rw);
 V F=pack(Z,H,G,Z^K);bool good[65536]={};int n=0;for(U A:lin)if(A<(A^I))if(rank8(F^pack(A,0,0,A))==8&&rank8(F^pack(A^I,0,0,A^I))==8){good[A]=good[A^I]=true;n+=2;}if(n<8)continue;gooddef++;goodpairs+=n/2;
 for(auto &P:pencils){for(U A:lin)if(good[A]){bool canonical=true;for(U p:P)if((A^p)<A){canonical=false;break;}if(!canonical)continue;bool ok=true;for(U p:P)if(!good[A^p]){ok=false;break;}if(ok){pass++;local++;cout<<"WITNESS "<<G<<" "<<H<<" "<<R1<<" "<<Rw<<" "<<Z<<" "<<K<<" "<<A<<" P";for(U p:P)cout<<" "<<p;cout<<"\n";}}}
 }}cerr<<"rep "<<++idx<<" G="<<G<<" quads="<<quadruples<<" good="<<gooddef<<" pairs="<<goodpairs<<" pass="<<pass<<"\n";}
assert(quadruples==7392&&gooddef==7392&&goodpairs==53544&&pass==1392);
cout<<"DONE "<<quadruples<<" "<<gooddef<<" "<<goodpairs<<" "<<pass<<"\n";
}
