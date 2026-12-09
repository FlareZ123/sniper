#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std; using U=uint64_t; using H=array<int,8>;
struct Word {string s;int g;}; vector<Word>w; U tr[50][64], pp[50][50]; int L; vector<unsigned char> dom; U adj[50],gm[8]; H radix{},stride{}; vector<H>best; uint64_t nodes=0, tests=0;
int bit(const string&s){int x=1;for(char c:s)x=x*2+(c=='b');return x;}
string unbit(int x){string s;while(x>1){s+=((x&1)?'b':'a');x>>=1;}reverse(s.begin(),s.end());return s;}
bool pre(const string&a,const string&b){return a.size()<=b.size()&&b.compare(0,a.size(),a)==0;}
U resid(const string&a,const string&b){if(pre(a,b))return U(1)<<bit(b.substr(a.size()));if(pre(b,a))return U(1)<<bit(a.substr(b.size()));return 0;}
bool dominates(const H&a,const H&b){for(int i=0;i<8;i++)if(a[i]<b[i])return false;return true;}
struct State{U mask=0,seen=0;};
bool add(State old,int i,State&n){++tests;n.mask=old.mask|(U(1)<<i);n.seen=old.seen;U front=0,choices=old.mask;while(choices){int j=__builtin_ctzll(choices);choices&=choices-1;front|=pp[i][j];}U oldr=old.seen;while(oldr){int k=__builtin_ctzll(oldr);oldr&=oldr-1;front|=tr[i][k];}front&=~n.seen;while(front){int k=__builtin_ctzll(front);front&=front-1;if(k==1)return false;if(n.seen>>k&1)continue;n.seen|=U(1)<<k;choices=n.mask;while(choices){int j=__builtin_ctzll(choices);choices&=choices-1;front|=tr[j][k];}front&=~n.seen;}return true;}
int key(const H&h){int k=0;for(int g=0;g<8;g++)k+=stride[g]*h[g];return k;}
void mark(H&h,int k){if(dom[k])return;dom[k]=1;for(int g=0;g<8;g++)if(h[g]){h[g]--;mark(h,k-stride[g]);h[g]++;}}
void dfs(U P,State st,H h){++nodes;H ub=h;for(int g=0;g<8;g++)ub[g]+=__builtin_popcountll(P&gm[g]);if(dom[key(ub)])return;mark(h,key(h));if(!P)return;int i=__builtin_ctzll(P);P&=P-1;State next;if(add(st,i,next)){H hh=h;hh[w[i].g]++;dfs(P&adj[i],next,hh);}dfs(P,st,h);}
int main(int argc,char**argv){assert(argc==2);int m=stoi(argv[1]);assert(m>=0&&m<=2);for(int b=1;b<=2;b++)for(int a=1;a<=4;a++){string s=string(a,'a')+string(b,'b');do{w.push_back({s,(b-1)*4+a-1});}while(next_permutation(s.begin(),s.end()));}L=w.size();assert(L==48);if(m)w.push_back({string(m,'b'),-1});for(int i=0;i<(int)w.size();i++){for(int k=2;k<64;k++)tr[i][k]=resid(w[i].s,unbit(k));for(int j=0;j<i;j++)pp[i][j]=pp[j][i]=resid(w[i].s,w[j].s);}H h{},ub{};for(int i=0;i<L;i++){ub[w[i].g]++;gm[w[i].g]|=U(1)<<i;}int size=1;for(int g=0;g<8;g++){stride[g]=size;radix[g]=ub[g]+1;size*=radix[g];}dom.assign(size,0);State st;if(m)st.mask=U(1)<<L;U P=0;vector<State> single(L);for(int i=0;i<L;i++)if(add(st,i,single[i])){P|=U(1)<<i;for(int j=0;j<i;j++)if(P>>j&1){State pair;if(add(single[i],j,pair)){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;}}}dfs(P,st,h);for(int k=0;k<size;k++)if(dom[k]){H a{};bool maximal=true;for(int g=0;g<8;g++){a[g]=(k/stride[g])%radix[g];if(a[g]+1<radix[g]&&dom[k+stride[g]])maximal=false;}if(maximal)best.push_back(a);}sort(best.begin(),best.end());cerr<<"m="<<m<<" nodes="<<nodes<<" tests="<<tests<<" maximal="<<best.size()<<"\n";for(const auto&b:best)for(int i=0;i<8;i++)cout<<b[i]<<(i==7?'\n':' ');}
