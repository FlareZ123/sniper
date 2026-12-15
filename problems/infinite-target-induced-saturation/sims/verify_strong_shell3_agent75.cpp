// Exact finite strong-shell frontier, t=3. C++20, standard library only.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
const int MAX=18;
using G=array<Mask,MAX>;
int N; Mask FULL;
long long tested=0,cores=0,comp=0,weak=0,strong=0;
bool clique(const G &g,Mask m){while(m){int i=countr_zero(m);m&=m-1;if(m&~g[i])return false;}return true;}
bool triangle(const G &g,Mask m){while(m){int i=countr_zero(m);m&=m-1;Mask a=m&g[i];while(a){int j=countr_zero(a);a&=a-1;if(a&g[j])return true;}}return false;}
void add(G&g,int a,int b){g[a]|=1u<<b;g[b]|=1u<<a;}
bool freeG(const G&g){for(int i=0;i<N;i++){Mask m=FULL&~(g[i]|((1u<<(i+1))-1));while(m){int j=countr_zero(m);m&=m-1;if(triangle(g,g[i]&g[j]))return false;}}return true;}
bool coreG(const G&g){for(int i=0;i<N;i++)if(popcount(g[i])<4||clique(g,g[i])||!triangle(g,g[i]))return false;return true;}
struct Edge{int i,j,w;}; using Clause=vector<Edge>;
const int NEG=-100000;
struct Mat{int d[MAX][MAX]={};Mat(){for(int i=0;i<N;i++)for(int j=0;j<N;j++)d[i][j]=(i==j?0:NEG);}};
bool put(Mat &D,Edge e){int i=e.i,j=e.j,w=e.w;if(D.d[i][j]>=w)return true;if(D.d[j][i]!=NEG&&D.d[j][i]+w>0)return false;Mat old=D;for(int u=0;u<N;u++)if(old.d[u][i]!=NEG)for(int v=0;v<N;v++)if(old.d[j][v]!=NEG)D.d[u][v]=max(D.d[u][v],old.d[u][i]+w+old.d[j][v]);return true;}
bool solve(Mat D,const vector<Clause>&C,vector<int>&r){for(;;){Clause best;bool force=false;for(auto&c:C){bool sat=false;Clause live;for(auto e:c){if(D.d[e.i][e.j]>=e.w){sat=true;break;}if(D.d[e.j][e.i]==NEG||D.d[e.j][e.i]+e.w<=0)live.push_back(e);}if(sat)continue;if(live.empty())return false;if(live.size()==1){bool a=put(D,live[0]);assert(a);force=true;break;}if(best.empty()||live.size()<best.size())best=move(live);}if(force)continue;if(best.empty()){r.assign(N,0);for(int v=0;v<N;v++)for(int u=0;u<N;u++)r[v]=max(r[v],D.d[u][v]);return true;}for(auto e:best){Mat T=D;bool a=put(T,e);assert(a);if(solve(T,C,r))return true;}return false;}}
struct Bad{Mask p,co;};
vector<Bad> badsets(const G&h){vector<Bad> v;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){Mask p=(1u<<a)|(1u<<b)|(1u<<c)|(1u<<d);if(triangle(h,p)&&!clique(h,p)){Mask co=h[a]&h[b]&h[c]&h[d];if(co)v.push_back({p,co});}}return v;}
Mask closure(Mask s,const vector<Bad>&bs){Mask cl=s;for(;;){Mask t=cl;for(auto b:bs)if((b.p&cl)==b.p)t|=b.co;if(t==cl)return cl;cl=t;}}
void strong_clauses(const vector<Bad>&bs,vector<Clause>&C){for(Mask s=1;s<=FULL;s++){if(popcount(s)<4)continue;Mask m=closure(s,bs)&~s;while(m){int v=countr_zero(m);m&=m-1;Clause c;Mask k=s;while(k){int u=countr_zero(k);k&=k-1;c.push_back({v,u,-1});}C.push_back(move(c));}}}
void verify(const G&g,const G&h,const vector<int>&gaps,const vector<int>&r,const vector<Bad>&bs){
 assert(freeG(h)&&freeG(g)&&coreG(g));assert(r[3]==*max_element(r.begin(),r.end()));
 for(int i=0;i<3;i++)assert(r[i+1]>=r[i]+2);
 for(int k=0;k<(int)gaps.size();k++){int x=4+k,a=gaps[k];assert(r[x]==r[a]+1&&r[a+1]==r[x]+1);}
 for(int a=0;a<N;a++){Mask prev=0;for(int b=0;b<N;b++)if(a!=b){
 bool kept=(h[a]>>b&1)&&abs(r[a]-r[b])>=2;assert(bool(g[a]>>b&1)==kept);
 if(kept&&r[b]<r[a])prev|=1u<<b;
 }assert(clique(h,prev)||!triangle(h,prev));}
 for(Mask s=1;s<=FULL;s++){int m=-1;for(int a=0;a<N;a++)if(s>>a&1)m=max(m,r[a]);Mask cl=closure(s,bs);for(int a=0;a<N;a++)if(cl>>a&1)assert(r[a]<=m+1);}
}
void printG(const G&g){for(int i=0;i<N;i++)cout<<g[i]<<",";}
int ranktest(const G&g,const G&h,const vector<int>&gaps){Mat D;vector<Clause>C;for(int a=0;a<N;a++)if(a!=3&&!put(D,{a,3,0}))return 0;for(int i=0;i<3;i++)if(!put(D,{i,i+1,2}))return 0;for(int k=0;k<(int)gaps.size();k++){int x=4+k,a=gaps[k];if(!put(D,{a,x,1})||!put(D,{x,a,-1})||!put(D,{x,a+1,1})||!put(D,{a+1,x,-1}))return 0;}
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){if(g[a]>>b&1)C.push_back({{a,b,2},{b,a,2}});else if(h[a]>>b&1){if(!put(D,{a,b,-1})||!put(D,{b,a,-1}))return 0;}}
 auto bs=badsets(h);for(int v=0;v<N;v++)for(auto b:bs)if((b.p&g[v])==b.p){Clause c;Mask m=b.p;while(m){int u=countr_zero(m);m&=m-1;c.push_back({v,u,2});}C.push_back(move(c));}
 vector<int> r;if(!solve(D,C,r))return 0;weak++;strong_clauses(bs,C);if(!solve(D,C,r))return 1;strong++;verify(g,h,gaps,r,bs);cout<<"STRONG z="<<gaps.size()<<" gaps=";for(int i:gaps)cout<<i<<",";cout<<" J=";printG(g);cout<<" H=";printG(h);cout<<" ranks=";for(int i:r)cout<<i<<",";cout<<endl;return 2;}
void completions(const G&g,const vector<int>&gaps){int s=4+gaps.size();G h=g;for(int i=0;i<s;i++)for(int j=i+1;j<s;j++)add(h,i,j);vector<pair<int,int>>we;for(int i=s;i<N;i++)for(int j=i+1;j<N;j++)if(!(g[i]>>j&1))we.push_back({i,j});vector<vector<Mask>>opts;for(int w=s;w<N;w++){Mask all=(1u<<s)-1,nb=g[w]&all,non=all&~nb;vector<Mask>o;for(Mask a=non;;a=(a-1)&non){if(popcount(a)+popcount(nb)<=2)o.push_back(a);if(a==0)break;}opts.push_back(move(o));}
 function<void(int,G)> rec=[&](int w,G H){if(w<N){for(Mask x:opts[w-s]){G K=H;while(x){int a=countr_zero(x);x&=x-1;add(K,a,w);}rec(w+1,K);}return;}for(Mask m=0;m<(1u<<we.size());m++){G K=H;Mask x=m;while(x){int i=countr_zero(x);x&=x-1;add(K,we[i].first,we[i].second);}if(!freeG(K))continue;comp++;ranktest(g,K,gaps);}};rec(s,h);}
void enumg(const vector<int>&gaps){int z=gaps.size(),s=4+z,w=N-s;G base={};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)add(base,i,j);for(int k=0;k<z;k++){for(int j=0;j<4;j++)if(j!=gaps[k]&&j!=gaps[k]+1)add(base,4+k,j);for(int l=0;l<k;l++)if(gaps[k]!=gaps[l])add(base,4+k,4+l);}
 vector<Mask>opts;for(Mask m=0;m<(1u<<s);m++)if(!(m>>3&1)&&popcount(m)<=2)opts.push_back(m);vector<pair<int,int>>we;for(int i=s;i<N;i++)for(int j=i+1;j<N;j++)we.push_back({i,j});
 function<void(int,int,G)>rec=[&](int i,int st,G H){if(i<w){for(int k=st;k<(int)opts.size();k++){G K=H;Mask x=opts[k];while(x){int a=countr_zero(x);x&=x-1;add(K,s+i,a);}rec(i+1,k,K);}return;}
 // Every z in K4 needs >=2 W neighbors; every q needs nonsimplicial degree >=4.
 for(int j=0;j<s;j++){if(popcount(H[j])<4)return;if(j>=4&&popcount(H[j]>>s)<2)return;}
 for(Mask m=0;m<(1u<<we.size());m++){G K=H;Mask x=m;while(x){int k=countr_zero(x);x&=x-1;add(K,we[k].first,we[k].second);}tested++;if(!coreG(K)||!freeG(K))continue;cores++;completions(K,gaps);}
 };rec(0,0,base);}
int main(int argc,char**argv){
 assert(argc==2);N=atoi(argv[1]);assert(N==9||N==10);FULL=(1u<<N)-1;
 for(int z=1;z<=N-6;z++)for(int k=0;k<=z;k++){vector<int>gaps(z,1);fill(gaps.begin(),gaps.begin()+k,0);enumg(gaps);}
 if(N==9)assert(cores==38&&comp==64&&weak==4&&strong==0);
 if(N==10)assert(cores==3685&&comp==29081&&weak==498&&strong==37);
 cerr<<"PASS order "<<N<<": cores="<<cores<<" original completions="<<comp<<" weak="<<weak<<" strong="<<strong<<endl;
}
