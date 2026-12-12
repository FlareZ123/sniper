// Local census for a minimum-degree-minus-one cut of size six, Delta<=9, n<=20.
// Agent 70. All filters are necessary, no solver/float/random dependencies.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;using M=uint32_t;using U=uint64_t;
int pc(M a){return __builtin_popcount(a);}int bit(M a){return __builtin_ctz(a);}M one(int i){return M(1)<<i;}M all(int n){return one(n)-1;}
struct G{string name;int n;array<M,9>a{};};vector<G> cuts,comps;G A,C;
constexpr int s=6,delta=7,D=9;constexpr M F=63;int p,q,a,ta,chiA,beta,limit,capC,minD;
array<int,64> ed{},cc{};array<bool,64> ip{},ind{},tf{};array<M,64> bad{},mand{},canon{};array<U,64> compat{};
array<int,9> kd{};array<int,6> clo{},chi{};
U nodes,leaves,sols,prune[8];bool stopFirst=true;
using Dom=array<vector<M>,9>;using Graph=array<M,20>;
int edges(const Graph&g,M S){int e=0;for(M t=S;t;t&=t-1)e+=pc(g[bit(t)]&S);return e/2;}
int components(const Graph&g,M S){int c=0;while(S){++c;M q=one(bit(S));S^=q;while(q){int x=bit(q);q&=q-1;M z=g[x]&S;S^=z;q|=z;}}return c;}
bool forest(const Graph&g,M S){return edges(g,S)==pc(S)-components(g,S);}
bool hasPair(const Graph&g,M S){for(M t=S;t;t&=t-1)if(S&~(g[bit(t)]|one(bit(t))))return true;return false;}
int triangles(const Graph&g,M S){int t=0;for(M z=S;z;z&=z-1)t+=edges(g,g[bit(z)]&S);return t/3;}
int Ecap(int n,int b){int best=-1;for(int e=0;e<=n*n/3;++e){int k=2*e/n,r=2*e%n,Q=(n-r)*k*k+r*(k+1)*(k+1);if(Q-n*e<=3*(e-n+1-b))best=e;}return best;}
bool prepA(){Graph g{};for(int x=0;x<s;++x)g[x]=A.a[x];a=edges(g,F);ta=triangles(g,F);chiA=s-a+ta;if(a<s-2)return false;int simp=0;for(int x=0;x<s;++x)if(edges(g,g[x])==pc(g[x])*(pc(g[x])-1)/2)++simp;if(simp>2)return false;
 for(M S=0;S<=F;++S){ed[S]=edges(g,S);cc[S]=components(g,S);ind[S]=ed[S]==0;ip[S]=hasPair(g,S);tf[S]=triangles(g,S)==0;mand[S]=F;for(M t=S;t;t&=t-1){int x=bit(t);for(M z=t&(t-1)&~g[x];z;z&=z-1)mand[S]&=one(x)|one(bit(z));}canon[S]=S;}
 for(M S=0;S<=F;++S){bad[S]=mand[S];for(M t=F&~S;t;t&=t-1){int x=bit(t);if(!ip[S&A.a[x]])bad[S]|=one(x);}compat[S]=0;for(M T=0;T<=F;++T)if(pc(T)>=3&&tf[T]&&ip[S&T]){bool ok=true;for(M z=F&~(S|T);z;z&=z-1)if(!ip[S&T&A.a[bit(z)]]){ok=false;break;}if(ok)compat[S]|=U(1)<<T;}}
 vector<int> per(s);iota(per.begin(),per.end(),0);do{bool ok=true;for(int x=0;x<s&&ok;++x)for(int y=0;y<x;++y)if(bool(A.a[x]&one(y))!=bool(A.a[per[x]]&one(per[y]))){ok=false;break;}if(ok)for(M S=0;S<=F;++S){M T=0;for(M z=S;z;z&=z-1)T|=one(per[bit(z)]);canon[S]=min(canon[S],T);}}while(next_permutation(per.begin(),per.end()));return true;}
bool prepC(){p=C.n;int e=0,t=0;for(int x=0;x<p;++x){kd[x]=pc(C.a[x]);e+=kd[x];for(int y=x+1;y<p;++y)if(C.a[x]&one(y))t+=pc(C.a[x]&C.a[y]);}e/=2;t/=3;beta=e-t-p+1;if(beta<max(0,chiA))return false;limit=2*(beta-chiA);int ecD=Ecap(q,max(0,chiA));if(ecD<0)return false;minD=max(3*q,delta*q-2*ecD);capC=D*s-2*a-minD;if(capC<max(3*p,delta*p-2*e))return false;for(int x=0;x<s;++x){clo[x]=max(1,delta-pc(A.a[x])-q);chi[x]=D-pc(A.a[x])-1;if(clo[x]>chi[x])return false;}return true;}
M pairBad(int x,M S,int y,M T){M B=bad[S]|bad[T];if(!(C.a[x]&one(y)))B|=mand[S&T];return B;}
bool pairOK(int x,M S,int y,M T){M Z=S&T;if(pc(pairBad(x,S,y,T))>1)return false;if(C.a[x]&one(y))return ind[Z]&&pc(Z)+pc(C.a[x]&C.a[y])>=2;return ip[Z];}
// Certain and possible graph of A union C. Every witness for any tuple
// containing a C vertex lies here, since the opposite component has no C edges.
bool graphOK(const array<M,9>&lo,const array<M,9>&hi){Graph g{},h{};int N=s+p;for(int a=0;a<s;++a)g[a]=h[a]=A.a[a];for(int x=0;x<p;++x){g[s+x]=(C.a[x]<<s)|lo[x];h[s+x]=(C.a[x]<<s)|hi[x];for(int a=0;a<s;++a){if(lo[x]&one(a))g[a]|=one(s+x);if(hi[x]&one(a))h[a]|=one(s+x);}}M F0=all(N);if(triangles(g,F0)>edges(g,F0)-N+components(g,F0))return false;
 for(int x=0;x<N;++x)for(int y=x+1;y<N;++y){M cert=g[x]&g[y],poss=h[x]&h[y];if(g[x]&one(y)){if(pc(cert)>6)return false;for(M t=cert;t;t&=t-1)if(g[bit(t)]&cert)return false;if(y>=s&&pc(poss)<2)return false;}else if(!(h[x]&one(y))){if(!forest(g,cert))return false;if(y>=s&&!hasPair(g,poss))return false;}}
 for(int x=s;x<N;++x)for(int y=0;y<N;++y)if(y!=x&&!(h[x]&one(y)))for(int z=y+1;z<N;++z)if(z!=x&&!(h[x]&one(z))&&!(h[y]&one(z))&&!hasPair(g,h[x]&h[y]&h[z]))return false;return true;}
int surplus(int x,M S,const array<M,9>&lo,const array<M,9>&hi,const Dom&dom){int cost=0;for(M t=S;t;t&=t-1){int a=bit(t),l=pc(A.a[a]&S),h=l;for(M z=C.a[x];z;z&=z-1){int y=bit(z);l+=bool(lo[y]&one(a));h+=bool(hi[y]&one(a));}if(h<2||l>min(6,2+limit))return -1;cost+=max(0,l-2);if(cost>limit)return -1;}
 for(M t=F&~S;t;t&=t-1){int a=bit(t);M W=S&A.a[a];int poss=pc(W);for(M z=C.a[x];z;z&=z-1)poss+=bool(hi[bit(z)]&one(a));if(poss<2)return -1;for(M u=t&(t-1)&~A.a[a];u;u&=u-1){int b=bit(u);M w=W&A.a[b],py=0;bool ok=ip[w];if(!ok){for(M z=C.a[x];z;z&=z-1){int y=bit(z);bool avail=false;for(M T:dom[y])if((T&(one(a)|one(b)))==(one(a)|one(b))){avail=true;if(w&~T){ok=true;break;}}if(avail)py|=one(y);if(ok)break;}if(!ok)for(M z=py;z;z&=z-1)if(py&~(C.a[bit(z)]|one(bit(z)))){ok=true;break;}}if(!ok)return -1;}}
 return cost;}
// Optimistic domain for any vertex on the other side. Exact cross pair/I3
// checks for fixed C masks; for unfixed masks retain union of possible supports.
U opposite(const Dom&dom,M forcedBad){U U0=0;int ml=max(3,delta-(q-1-(chiA>0)));for(M T=0;T<=F;++T)if(pc(T)>=ml&&tf[T]&&pc(bad[T])<=1&&(T&forcedBad)==forcedBad)U0|=U(1)<<T;for(int x=0;x<p&&U0;++x){U u=0;for(M S:dom[x])u|=compat[S];U0&=u;}
 for(int x=0;x<p&&U0;++x)if(dom[x].size()==1)for(int y=x+1;y<p;++y)if(dom[y].size()==1&&!(C.a[x]&one(y))){M Z=dom[x][0]&dom[y][0];for(U u=U0;u;u&=u-1){int T=__builtin_ctzll(u);if(!ip[Z&T])U0&=~(U(1)<<T);}}
 return U0;}
bool propagate(Dom&dom){bool change=true;while(change){change=false;array<M,9>lo{},hi{};M B=0,univ=F;int colL[6]{},colH[6]{},szlo[9]{},minSum=0;for(int x=0;x<p;++x){if(dom[x].empty())return false;lo[x]=F;M cb=F;szlo[x]=100;for(M S:dom[x]){lo[x]&=S;hi[x]|=S;cb&=bad[S];szlo[x]=min(szlo[x],pc(S));}B|=cb;univ&=lo[x];minSum+=szlo[x];for(int a=0;a<s;++a){colL[a]+=bool(lo[x]&one(a));colH[a]+=bool(hi[x]&one(a));}}
 for(int x=0;x<p;++x)if(dom[x].size()==1)for(int y=x+1;y<p;++y)if(dom[y].size()==1&&!(C.a[x]&one(y)))B|=mand[dom[x][0]&dom[y][0]];
 if(pc(B)>1||pc(univ)>1||minSum>capC){++prune[0];return false;}int up[6];for(int a=0;a<s;++a){up[a]=chi[a];if(B&one(a))up[a]=min(up[a],D-pc(A.a[a])-q);if(colL[a]>up[a]||colH[a]<clo[a]){++prune[0];return false;}}
 if(!graphOK(lo,hi)){++prune[1];return false;}U opp=opposite(dom,B);if(!opp){++prune[2];return false;}M opU=0,opI=F;int opMax=0;for(U u=opp;u;u&=u-1){M T=__builtin_ctzll(u);opU|=T;opI&=T;opMax=max(opMax,pc(T));}if(opU!=F||pc(opI)>1||q*opMax<minD){++prune[2];return false;}
 // If the opposite domain itself forces a universal color, spend its degree.
 if(opI){int a=bit(opI);up[a]=min(up[a],D-pc(A.a[a])-q);if(colL[a]>up[a])return false;}
 array<vector<int>,9>costs;int minCost[9]{},minTot=0;for(int x=0;x<p;++x){int m=10000;for(M S:dom[x]){int cost=surplus(x,S,lo,hi,dom);costs[x].push_back(cost);if(cost>=0)m=min(m,cost);}if(m==10000)return false;minCost[x]=m;minTot+=m;}if(minTot>limit){++prune[3];return false;}
 for(int x=0;x<p;++x){auto &v=dom[x];vector<M>next;for(size_t i=0;i<v.size();++i){M S=v[i];int cost=costs[x][i];if(cost<0||cost+minTot-minCost[x]>limit||pc(bad[S]|B)>1||pc(S)+minSum-szlo[x]>capC||!(compat[S]&opp))continue;bool ok=true;for(int a=0;a<s&&ok;++a){int l=colL[a]-bool(lo[x]&one(a))+bool(S&one(a));int h=colH[a]-bool(hi[x]&one(a))+bool(S&one(a));if(l>up[a]||h<clo[a])ok=false;}if(!ok)continue;for(int y=0;y<p&&ok;++y)if(y!=x){bool av=false;for(M T:dom[y])if(pairOK(x,S,y,T)&&pc(pairBad(x,S,y,T)|B)<=1){av=true;break;}if(!av)ok=false;}if(ok)next.push_back(S);}if(next.empty()){++prune[4];return false;}if(next.size()!=v.size()){v=move(next);change=true;}}
 // Euler D_C lower bound, now masks need not be forests.
 int md=0;for(int x=0;x<p;++x){int mn=100;for(M S:dom[x])mn=min(mn,ed[S]-pc(S));md+=mn;for(int y=x+1;y<p;++y)if(C.a[x]&one(y)){int m=100;for(M S:dom[x])for(M T:dom[y])if(pairOK(x,S,y,T))m=min(m,pc(S&T));if(m==100)return false;md+=m;}}if(md>beta-chiA){++prune[5];return false;}
 }return true;}
void dfs(Dom dom,bool first){if(stopFirst&&sols)return;++nodes;if(!propagate(dom))return;int x=-1;for(int i=0;i<p;++i)if(dom[i].size()>1&&(x<0||dom[i].size()<dom[x].size()))x=i;if(x<0){++leaves;int Dc=0;for(int x=0;x<p;++x){M S=dom[x][0];Dc+=ed[S]-pc(S);for(int y=x+1;y<p;++y)if(C.a[x]&one(y))Dc+=pc(S&dom[y][0]);}if(Dc<0||Dc>beta-chiA)return;++sols;if(sols<=3){cout<<"SURV "<<A.name<<" "<<C.name<<" q="<<q<<" chiA="<<chiA<<" beta="<<beta<<" Dc="<<Dc<<" masks";for(int x=0;x<p;++x)cout<<" "<<dom[x][0];cout<<endl;}return;}
 for(M S:dom[x]){if(first&&canon[S]!=S)continue;Dom d=dom;d[x]={S};dfs(move(d),false);if(stopFirst&&sols)return;}}
int main(int argc,char**argv){if(argc<2)return 1;int shard=argc>2?stoi(argv[2]):0,shards=argc>3?stoi(argv[3]):1;int maxP=argc>4?stoi(argv[4]):7;ifstream f(argv[1]);char k;G g;while(f>>k>>g.name>>g.n){for(int i=0;i<g.n;++i)f>>g.a[i];(k=='A'?cuts:comps).push_back(g);}U Nnodes=0,Ncase=0,Nsols=0;for(int ai=0;ai<(int)cuts.size();++ai){if(ai%shards!=shard)continue;A=cuts[ai];if(!prepA())continue;U ac=0,an=0,as=0;for(G c:comps){C=c;p=C.n;if(p>maxP)continue;for(q=p;q<=14-p;++q){if(!prepC())continue;Dom dom;for(int x=0;x<p;++x)for(M S=0;S<=F;++S)if(pc(S)>=3&&tf[S]&&pc(S)+kd[x]>=delta&&pc(S)+kd[x]<=D&&pc(bad[S])<=1)dom[x].push_back(S);nodes=leaves=sols=0;fill(prune,prune+8,0);dfs(move(dom),true);++ac;an+=nodes;as+=sols;}}Nnodes+=an;Ncase+=ac;Nsols+=as;cout<<"CUT "<<A.name<<" a="<<a<<" chi="<<chiA<<" cases="<<ac<<" nodes="<<an<<" survivors="<<as<<endl;}cout<<"DONE cases="<<Ncase<<" nodes="<<Nnodes<<" survivors="<<Nsols<<endl;}
