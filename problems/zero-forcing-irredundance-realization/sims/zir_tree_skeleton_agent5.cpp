#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}int idx(U x){return __builtin_ctzll(x);}U bit(int i){return U(1)<<i;}
struct G{int n=0;array<U,40>N{};int add(){return n++;}void edge(int a,int b){N[a]|=bit(b);N[b]|=bit(a);}U full(){return bit(n)-1;}
 U cl(U s)const{for(;;){U old=s;for(U b=s;b;b&=b-1){U w=N[idx(b)]&~s;if(w&&!(w&(w-1)))s|=w;}if(s==old)return s;}}
 bool irr(U s)const{for(U b=s;b;b&=b-1){U q=b&-b;if(cl(s^q)&q)return false;}return true;}
 int wfZ(){U alive=full();int z=0;while(alive){bool removed=false;for(U b=alive;b;b&=b-1){int v=idx(b);U leaves=0;for(U nb=N[v]&alive;nb;nb&=nb-1){int w=idx(nb);if(pc(N[w]&alive)==1)leaves|=bit(w);}if(pc(leaves)>=2){z+=pc(leaves)-1;alive&=~(leaves|bit(v));removed=true;break;}}
 if(!removed){for(U b=alive;b;b&=b-1)if(pc(N[idx(b)]&alive)!=1)return -1;return z+pc(alive)/2;}}
 return z;}
 bool maximal_pair(array<U,40>& compat){U f=full();array<U,40> single{};array<array<U,40>,40> p{},reach{};for(int a=0;a<n;a++)single[a]=cl(bit(a));
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){U ca=single[a]|single[b];U c=cl(ca);p[a][b]=p[b][a]=c;if(!(single[a]&bit(b))&&!(single[b]&bit(a))){compat[a]|=bit(b);compat[b]|=bit(a);}for(U d=c;d;d&=d-1){int t=idx(d);reach[a][t]|=bit(b);reach[b][t]|=bit(a);}}
 for(int a=0;a<n;a++)for(U b=compat[a]&~(bit(a+1)-1);b;b&=b-1){int v=idx(b);if((p[a][v]|reach[a][v]|reach[v][a])==f)return true;}return false;}
 bool find_irrelevant_large(U s,U cand,int need,const array<U,40>&compat,uint64_t &tests){if(need==0)return true;if(pc(cand)<need)return false;
 // greedily color pair-compatibility graph; the clique number cannot exceed color count
 U todo=cand;int colors=0;array<int,40> order{},bound{};int m=0;while(todo){colors++;U rem=todo;while(rem){int v=idx(rem);U q=bit(v);order[m]=v;bound[m++]=colors;todo^=q;rem&=~(q|compat[v]);}}
 for(int j=m-1;j>=0;j--){if(bound[j]<need)return false;int v=order[j];U q=bit(v);if(!(cand&q))continue;U next=cand&compat[v];if(pc(next)>=need-1){++tests;if(irr(s|q)&&find_irrelevant_large(s|q,next,need-1,compat,tests))return true;}cand^=q;}return false;}
};
uint64_t all=0,wf=0,mp=0,tests=0;int maxn=0,maxz=0;array<uint64_t,40> sizes{};array<int,4> direct{},l2{},l3{};array<int,3> lens{};vector<pair<int,int>> E;int H,split;
void check(){for(int i=0;i<H;i++){int d=0;for(auto [a,b]:E)d+=(i==a||i==b);if(d+direct[i]+l2[i]+l3[i]<3)return;}
 // symmetry of path skeleton by reversal, star by permutation of leaves
 if(H==2||H==3||(H==4&&E[0]==pair<int,int>{0,1}&&E[1]==pair<int,int>{1,2})){
  vector<int>x,y;for(int i=0;i<H;i++){x.insert(x.end(),{direct[i],l2[i],l3[i]});y.insert(y.end(),{direct[H-1-i],l2[H-1-i],l3[H-1-i]});}for(int i=0;i<H-1;i++){x.push_back(lens[i]);y.push_back(lens[H-2-i]);}if(x>y)return;
 }else if(H==4){for(int i=2;i<=3;i++)if(array<int,4>{lens[i-2],direct[i-1],l2[i-1],l3[i-1]}>array<int,4>{lens[i-1],direct[i],l2[i],l3[i]})return;}
 ++all;G g;for(int i=0;i<H;i++)g.add();auto path=[&](int a,int b,int L){for(int j=1;j<L;j++){int u=g.add();g.edge(a,u);a=u;}g.edge(a,b);};
 for(int i=0;i<(int)E.size();i++)path(E[i].first,E[i].second,lens[i]);
 for(int i=0;i<H;i++)for(int L=1;L<=3;L++){int k=L==1?direct[i]:L==2?l2[i]:l3[i];for(int j=0;j<k;j++){int b=g.add();path(i,b,L);}}
 assert(g.n<=37);int z=g.wfZ();if(z<3)return;wf++;array<U,40> compat{};if(!g.maximal_pair(compat))return;mp++;sizes[g.n]++;maxn=max(maxn,g.n);maxz=max(maxz,z);
 if(g.find_irrelevant_large(0,g.full(),z+1,compat,tests)){cerr<<"COUNTEREXAMPLE h="<<H<<" n="<<g.n<<" Z="<<z<<" edges ";for(int i=0;i<g.n;i++)for(U b=g.N[i]&~(bit(i+1)-1);b;b&=b-1)cerr<<i<<"-"<<idx(b)<<",";cerr<<endl;exit(2);} }
void legs(int i,int rem){if(i==H){check();return;}for(int a=0;a<=rem;a++)for(int b=0;b<=rem-a;b++){l2[i]=a;l3[i]=b;for(int d=0;d<=3;d++){direct[i]=d;int deg=0;for(auto [u,v]:E)deg+=(u==i||v==i);if(deg+d+a+b>=3)legs(i+1,rem-a-b);}}}
void lengths(int i){if(i==H-1){legs(0,4);return;}for(int l=1;l<=4;l++){if(i==0&&split&&l!=split)continue;lens[i]=l;lengths(i+1);}}
int main(int argc,char**argv){H=atoi(argv[1]);int star=argc>2?atoi(argv[2]):0;split=argc>3?atoi(argv[3]):0;if(star){E={{0,1},{0,2},{0,3}};}else for(int i=0;i<H-1;i++)E.emplace_back(i,i+1);lengths(0);cout<<"h="<<H<<" star="<<star<<" split="<<split<<" skeletons="<<all<<" wellforced Z>=3="<<wf<<" maximalpair="<<mp<<" maxn="<<maxn<<" maxZ="<<maxz<<" irr tests="<<tests<<" PASS\n";for(int n=0;n<40;n++)if(sizes[n])cout<<n<<":"<<sizes[n]<<" ";cout<<endl;}
