// Exact signed plane census for residual p=7 count profiles.
#include <bits/stdc++.h>
using namespace std;
#ifndef U
#define U 1
#endif
constexpr int N=1<<U,P=7,LINES=8;constexpr uint64_t MASK=(uint64_t(1)<<49)-1;
using Support=array<uint64_t,N>;using Labels=array<int,N>;
struct Pat{array<uint8_t,3*N>a{};Labels c{};int n=0;vector<pair<int,int>> terms;};
vector<int>subs;int subcap[16],linecap[16],subcount[16];int m,M=N*49;Labels goal;uint64_t ym[P];
int F(int m){return 1+(m+1)*(m+1)/4;}
uint64_t trans(uint64_t a,int x,int y){if(y)a=((a&ym[y])<<y)|((a&~ym[y])>>(P-y));if(x)a=((a<<(P*x))|(a>>(P*P-P*x)))&MASK;return a;}
void add(Support&A,int b,int x,int y){Support B=A;for(int u=0;u<N;u++)A[u]|=trans(B[u^b],x,y);}
int size(const Support&A){int n=0;for(auto a:A)n+=__builtin_popcountll(a);return n;}
pair<int,int> dir(int l){return l==1?make_pair(0,1):make_pair(1,l==0?0:l-1);}
bool periodic(const Support&A,int n){if(n%2==0)for(int b=1;b<N;b++){bool ok=true;for(int i=0;i<N;i++)if(A[i]!=A[i^b]){ok=false;break;}if(ok)return true;}if(n%P==0)for(int l=0;l<LINES;l++){auto[x,y]=dir(l);bool ok=true;for(int i=0;i<N;i++)if(A[i]!=trans(A[i],x,y)){ok=false;break;}if(ok)return true;}return false;}
struct State{array<Support,16>A{};State(){for(size_t i=0;i<subs.size();i++)A[i][0]=1;}};
void add(State&S,int b,int x,int y){for(size_t i=0;i<subs.size();i++)if(subs[i]>>b&1)add(S.A[i],b,x,y);}
int inSub(const Labels&v,int s){int z=0;for(int b=0;b<N;b++)if(s>>b&1)z+=v[b];return z;}
vector<Pat> pats[30],canonical[30];vector<array<int,N>> gl;uint64_t nodes[LINES+1],leaves=0;vector<Pat> chosen;bool found=false;int Lmax;
void genGL(array<int,N>&a,int j){if(j==U){for(int b=0;b<N;b++)if(goal[b]!=goal[a[b]])return;gl.push_back(a);return;}int lim=1<<j;for(int b=1;b<N;b++){bool ok=true;for(int i=0;i<lim;i++)if(a[i]==b)ok=false;if(ok){for(int i=0;i<lim;i++)a[i+lim]=a[i]^b;genGL(a,j+1);}}}
bool canon(const Pat&p){array<uint8_t,3*N>v{};for(auto&g:gl)for(int a=1;a<=3;a++){for(int b=0;b<N;b++)for(int j=1;j<=3;j++){int k=a*j%P;k=min(k,P-k);v[3*g[b]+k-1]=p.a[3*b+j-1];}if(v<p.a)return false;}return true;}
bool local(const State&S){for(size_t i=0;i<subs.size();i++){int n=size(S.A[i]);if(n>linecap[i]||periodic(S.A[i],n))return false;}return true;}
void gen(Pat pat,State S,int at){if(at==3*N){for(int b=0;b<N;b++)for(int j=1;j<=3;j++)for(int k=0;k<pat.a[3*b+j-1];k++)pat.terms.push_back({b,j});pats[pat.n].push_back(pat);if(canon(pat))canonical[pat.n].push_back(pat);return;}
 int b=at/3,j=at%3+1;for(int k=0;k<=2;k++){if(k){pat.n++;pat.c[b]++;pat.a[at]++;add(S,b,j,0);}if(pat.n>Lmax||pat.c[b]>goal[b]||!local(S))break;gen(pat,S,at+1);}}
void dfs(int line,int used,int cap,const Labels&rem,const State&S){nodes[line]++;if(found)return;if(line==LINES){if(used==m){found=true;leaves++;cerr<<"TERMINAL size "<<size(S.A[0])<<endl;for(auto&p:chosen){for(auto x:p.a)cerr<<int(x);cerr<<endl;}}return;}
 int need=m-used;int mi=max(0,need-(LINES-line-1)*cap),ma=min(need,cap);if(line<3)mi=max(mi,(need+LINES-line-1)/(LINES-line));auto[x,y]=dir(line);
 for(int sz=ma;sz>=mi;sz--){auto&pp=(line==0?canonical[sz]:pats[sz]);for(auto&p:pp){Labels r=rem;bool ok=true;for(int b=0;b<N;b++)if((r[b]-=p.c[b])<0||r[b]>(LINES-line-1)*min(6,cap)){ok=false;break;}if(!ok)continue;
  State B=S;for(auto[b,a]:p.terms)add(B,b,x*a%P,y*a%P);for(size_t i=0;i<subs.size();i++){int n=size(B.A[i]);int rest=inSub(r,subs[i]);if(n+F(rest)-1>subcap[i]||periodic(B.A[i],n)){ok=false;break;}}
  if(!ok)continue;chosen.push_back(p);dfs(line+1,used+sz,line<3?sz:cap,r,B);chosen.pop_back();if(found)return;
 }} }
int main(int argc,char**argv){assert(argc==N+3);m=atoi(argv[1]);Lmax=atoi(argv[2]);for(int b=0;b<N;b++)goal[b]=atoi(argv[b+3]);assert(accumulate(goal.begin(),goal.end(),0)==m);
 for(int s=1;s<(1<<N);s+=2){bool ok=true;for(int a=0;a<N;a++)if(s>>a&1)for(int b=0;b<N;b++)if((s>>b&1)&&!(s>>(a^b)&1))ok=false;if(ok)subs.push_back(s);}sort(subs.begin(),subs.end(),[](int a,int b){return __builtin_popcount(a)>__builtin_popcount(b);});assert(subs[0]==(1<<N)-1);for(size_t i=0;i<subs.size();i++){int h=__builtin_popcount(subs[i]);int q=N/h;subcap[i]=min((F(m)-1)/q,49*h-1);linecap[i]=min((F(m)-1)/(q*P),P*h-1);}
 int bound=0;while(F(bound+1)<=linecap[0])++bound;assert(Lmax>=bound&&Lmax<30);
 for(int y=1;y<P;y++)for(int i=0;i<P;i++)ym[y]|=((uint64_t(1)<<(P-y))-1)<<(P*i);array<int,N>a{};genGL(a,0);gen(Pat{},State{},0);cerr<<"m="<<m<<" L="<<Lmax<<" goal ";for(int b:goal)cerr<<b<<",";cerr<<" patterns ";for(int k=0;k<=Lmax;k++)cerr<<pats[k].size()<<"/"<<canonical[k].size()<<" ";cerr<<endl;dfs(0,0,Lmax,goal,State{});cout<<"m="<<m<<" goal ";for(int b:goal)cout<<b<<",";cout<<" found="<<found<<" nodes";for(auto v:nodes)cout<<" "<<v;cout<<endl;return found?1:0;}
