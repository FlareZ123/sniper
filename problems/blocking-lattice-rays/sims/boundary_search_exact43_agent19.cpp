#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std; using U=__uint128_t; using W=uint64_t;
int pc(U x){return popcount(W(x))+popcount(W(x>>64));}
int first(U x){return W(x)?countr_zero(W(x)):64+countr_zero(W(x>>64));}
constexpr int N=100, n=10, WORDS=29; int B=43;
struct Bits{array<W,WORDS>a{};void set(int i){a[i/64]|=W(1)<<(i%64);}void rem(int i){a[i/64]&=~(W(1)<<(i%64));}void minus(const Bits&b){for(int i=0;i<WORDS;i++)a[i]&=~b.a[i];}bool intersects(const Bits&b)const{for(int i=0;i<WORDS;i++)if(a[i]&b.a[i])return true;return false;}Bits operator&(const Bits&b)const{Bits r;for(int i=0;i<WORDS;i++)r.a[i]=a[i]&b.a[i];return r;}int count()const{int r=0;for(auto x:a)r+=popcount(x);return r;}};
struct Edge{int i,j,d,g;U ends,mid;};vector<Edge> E,allE;vector<pair<int,int>>dirs,allDirs;int lut[N][N],trans[8][N];vector<array<int,8>>segtrans;vector<Bits>conflict,bydir;array<Bits,N>byend,bymid;array<vector<int>,N>fullbyend;vector<int>mapfull;U ALL=(U(1)<<N)-1,BOUND=0;Bits initial;
int dirid(vector<pair<int,int>>&v,pair<int,int>p){auto it=find(v.begin(),v.end(),p);if(it==v.end()){v.push_back(p);return v.size()-1;}return it-v.begin();}
struct State{U L=0,M=0,one=0,two=0;uint32_t used=0;Bits act;};
vector<int> chosen,solution;long long nodes=0,leaves=0,completionNodes=0,capPrunes=0,weightPrunes=0;bool relax=false;int strategy=2;int splitA=0,splitB=10000,subA=0,subB=10000;bool splitRoot=false,splitSub=false;vector<int>stabilizer;int rootCount=-1,subCount=-1;int weightMode=1;
void force(State&s,U q){q&=~s.L;for(U r=q;r;r&=r-1)s.act.minus(bymid[first(r)]);s.L|=q;}
void select(State&s,int e){auto a=E[e];s.act.minus(conflict[e]);U new2=a.ends&s.one;s.two|=new2;s.one|=a.ends;for(U r=new2;r;r&=r-1)s.act.minus(byend[first(r)]);s.used|=uint32_t(1)<<a.d;s.act.minus(bydir[a.d]);s.L|=a.ends;s.M|=a.mid;}
// Completion of an undirected rainbow 2-factor. No orientation search is needed.
struct DS{array<W,4>a{};bool has(int d)const{return (a[d/64]>>(d%64))&1;}void set(int d){a[d/64]|=W(1)<<(d%64);}};
bool finish(U L,U one,U two,DS used){++completionNodes;U Q=L&~two;if(!Q)return true;vector<int>best,cur;for(U q=Q;q;q&=q-1){int v=first(q);cur.clear();for(int k:fullbyend[v]){auto e=allE[k];if((e.ends&Q)!=e.ends||e.mid&L||used.has(e.d))continue;cur.push_back(k);}int r=(one&(U(1)<<v))?1:2;if((int)cur.size()<r)return false;if(best.empty()||cur.size()<best.size())best=cur;}for(int k:best){auto e=allE[k];auto d=used;d.set(e.d);solution.push_back(k);if(finish(L,one|e.ends,two|(one&e.ends),d))return true;solution.pop_back();}return false;}
bool complete(U L,const State&s){++leaves;if(relax){solution.clear();for(int e:chosen)solution.push_back(mapfull[e]);return true;}DS ds;solution.clear();for(int e:chosen){int k=mapfull[e];ds.set(allE[k].d);solution.push_back(k);}if(finish(L,s.one,s.two,ds))return true;solution.clear();return false;}
// Fixed test subsets of Q: rings, parity classes and their complements.
vector<U> weightMasks;
void initMasks(){U inner=0,mid=0,central=0,parity=0,px=0,py=0;for(int i=0;i<N;i++){int x=i/n,y=i%n,r=min({x,y,n-1-x,n-1-y});U b=U(1)<<i;if(r>=2)inner|=b;if(r>=3)mid|=b;if(r>=4)central|=b;if((x+y)%2)parity|=b;if(x%2)px|=b;if(y%2)py|=b;}for(U m:{inner,mid,central,parity,px,py}){weightMasks.push_back(m);weightMasks.push_back(ALL^m);} }
bool dfs(State s,int depth=0){++nodes;int m=chosen.size();if(pc(s.L)>B||m>B)return false; if(s.L&s.M)abort();
 for(;;){int left=B-pc(s.L);if(left<0)return false;if(left<=1){for(int j=0;j<WORDS;j++)for(W q=s.act.a[j];q;q&=q-1){int e=j*64+countr_zero(q);if(pc(E[e].ends&~s.L)>left)s.act.rem(e);}}
  U Q=ALL&~(s.L|s.M),forced=0;for(U q=Q;q;q&=q-1)if(!s.act.intersects(bymid[first(q)]))forced|=U(1)<<first(q);if(!forced)break;force(s,forced);}
 int lights=pc(s.L),left=B-lights,need=N-B-pc(s.M);if(left<0)return false;U Q=ALL&~(s.L|s.M);
 if(!Q||need<=0){if(pc(s.L|Q)>B)abort();if(complete(s.L|Q,s))return true;if(!Q)return false;}
 if(m==B)return false;
 int mx[3][24]{},inc[N]{},dc[24]{};U possible=0;array<U,24>covered{};
 for(int j=0;j<WORDS;j++)for(W q=s.act.a[j];q;q&=q-1){int e=j*64+countr_zero(q);auto a=E[e];U mid=a.mid&Q;int c=pc(mid);if(!c)continue;++dc[a.d];possible|=mid;covered[a.d]|=mid;int v=pc(a.ends&~s.L);for(int k=0;k<3;k++)mx[k][a.d]=max(mx[k][a.d],c-k*v);for(U q=a.ends&s.L;q;q&=q-1)++inc[first(q)];}
 if(pc(possible)<need){++capPrunes;return false;}int deficit=0;for(U q=s.L;q;q&=q-1){int v=first(q);int degree=int((s.one>>v)&1)+int((s.two>>v)&1);deficit+=max(0,2-degree-inc[v]);}int maxedges=B-m-(deficit+1)/2;if(maxedges<0){++capPrunes;return false;}
 for(int k=0;k<3;k++){int hist[9]{};for(int d=0;d<24;d++)hist[mx[k][d]]++;int r=maxedges,cap=2*k*left;for(int c=8;c>0;c--){int t=min(r,hist[c]);cap+=t*c;r-=t;}if(cap<need){++capPrunes;return false;}}
 // Subset constraints: at most left points in any subset can become lamps.
 // Compute only when inexpensive preliminary union-capacity bounds fail to settle it.
 if(weightMode){for(U mask:weightMasks){U R=Q&mask;int req=pc(R)-left;if(req<=0)continue;int cap=0;for(int d=0;d<24;d++)cap+=min(mx[0][d],pc(covered[d]&R));if(cap<req){++weightPrunes;return false;}}}
 int bd=-1;double score=0;for(int d=0;d<24;d++){int c=mx[0][d];if(c<(strategy==1?3:strategy==2?2:1)||!dc[d])continue;double z=double(c*c*c)/(dc[d]+1);if(z>score){score=z;bd=d;}}
 if(bd>=0&&strategy){vector<tuple<int,int,int>> cand;Bits opts=s.act&bydir[bd];for(int j=0;j<WORDS;j++)for(W q=opts.a[j];q;q&=q-1){int e=j*64+countr_zero(q),c=pc(E[e].mid&Q);if(c)cand.emplace_back(-c,pc(E[e].ends&~s.L),e);}sort(cand.begin(),cand.end());bool root=splitRoot&&depth==0,sub=splitSub&&depth==1;
  if(root||sub){vector<tuple<int,int,int>> canonical;for(auto [c,v,e]:cand){bool ok=true;for(int k:stabilizer){if(sub&&segtrans[chosen.back()][k]!=chosen.back())continue;int f=segtrans[e][k];if(E[f].d==bd&&f<e){ok=false;break;}}if(ok)canonical.emplace_back(c,v,e);}cand.swap(canonical);int count=cand.size()+1;if(root){rootCount=count;cerr<<"ROOT_BRANCHES "<<count<<" slope "<<bd<<"\n";}else{subCount=count;cerr<<"SUB_BRANCHES "<<count<<" slope "<<bd<<"\n";}}
  int a=root?splitA:sub?subA:0,b=root?splitB:sub?subB:10000,index=0;for(auto [c,v,e]:cand){if(a<=index&&index<b){long long old=nodes,ol=leaves;State t=s;select(t,e);chosen.push_back(e);if(dfs(t,depth+1))return true;chosen.pop_back();if(root||sub)cout<<(root?"ROOT_CHILD ":"SUB_CHILD ")<<index<<" NO nodes="<<nodes-old<<" leaves="<<leaves-ol<<endl;}s.act.rem(e);++index;}s.act.minus(bydir[bd]);if(a<=index&&index<b){long long old=nodes,ol=leaves;if(dfs(s,depth+1))return true;if(root||sub)cout<<(root?"ROOT_CHILD ":"SUB_CHILD ")<<index<<" NO nodes="<<nodes-old<<" leaves="<<leaves-ol<<endl;}return false;
 }
 if((depth==0&&splitRoot)||(depth==1&&splitSub))abort();int best=-1,bc=99999;Bits opts;for(U q=Q;q;q&=q-1){int v=first(q);Bits x=s.act&bymid[v];int cnt=x.count();if(cnt<bc){bc=cnt;best=v;opts=x;if(bc==1)break;}}if(best<0)abort();vector<tuple<int,int,int>> cand;for(int j=0;j<WORDS;j++)for(W q=opts.a[j];q;q&=q-1){int e=j*64+countr_zero(q);cand.emplace_back(-pc(E[e].mid&Q),pc(E[e].ends&~s.L),e);}sort(cand.begin(),cand.end());for(auto [c,v,e]:cand){State t=s;select(t,e);chosen.push_back(e);if(dfs(t,depth+1))return true;chosen.pop_back();s.act.rem(e);}if(left>0){force(s,U(1)<<best);if(dfs(s,depth+1))return true;}return false;}
struct Pat{vector<int> edges;U mid;};
vector<Pat> patterns(int d){vector<Pat>p{{{},0}};for(int i=0;i<(int)E.size();i++)if(E[i].d==d&&(E[i].mid&BOUND))p.push_back({{i},E[i].mid});return p;}
bool canonical(vector<int> e){sort(e.begin(),e.end());for(int k=1;k<8;k++){vector<int>v;for(int i:e)v.push_back(segtrans[i][k]);sort(v.begin(),v.end());if(v<e)return false;}return true;}
int main(int argc,char**argv){if(argc<4)return 2;B=atoi(argv[1]);int pa=atoi(argv[2]),pb=atoi(argv[3]);if(argc>4)relax=string(argv[4])=="R";if(argc>5)strategy=atoi(argv[5]);if(argc>6)weightMode=atoi(argv[6]);if(argc>8){splitRoot=true;splitA=atoi(argv[7]);splitB=atoi(argv[8]);}if(argc>10){splitSub=true;subA=atoi(argv[9]);subB=atoi(argv[10]);}
 for(int i=0;i<N;i++){int x=i/n,y=i%n;if(x==0||x==n-1||y==0||y==n-1)BOUND|=U(1)<<i;for(int k=0;k<8;k++){int a=x,b=y;if(k&1)swap(a,b);if(k&2)a=n-1-a;if(k&4)b=n-1-b;trans[k][i]=a*n+b;}}
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){int x=i/n,y=i%n,dx=j/n-x,dy=j%n-y,g=gcd(dx,dy);U M=0,ends=(U(1)<<i)|(U(1)<<j);for(int k=1;k<g;k++)M|=U(1)<<((x+k*dx/g)*n+y+k*dy/g);int ad=dirid(allDirs,{dx/g,dy/g});int k=allE.size();allE.push_back({i,j,ad,g,ends,M});fullbyend[i].push_back(k);fullbyend[j].push_back(k);if(g<2)continue;int d=dirid(dirs,{dx/g,dy/g}),e=E.size();E.push_back({i,j,d,g,ends,M});mapfull.push_back(k);lut[i][j]=e;byend[i].set(e);byend[j].set(e);for(U q=M;q;q&=q-1)bymid[first(q)].set(e);if(!(M&BOUND))initial.set(e);}
 if(E.size()!=1844||dirs.size()!=24||allDirs.size()>256)abort();conflict.resize(E.size());bydir.resize(24);for(int e=0;e<(int)E.size();e++){auto a=E[e];bydir[a.d].set(e);conflict[e].set(e);for(U q=a.mid;q;q&=q-1)for(int w=0;w<WORDS;w++)conflict[e].a[w]|=byend[first(q)].a[w];for(U q=a.ends;q;q&=q-1)for(int w=0;w<WORDS;w++)conflict[e].a[w]|=bymid[first(q)].a[w];}
 segtrans.resize(E.size());for(int e=0;e<(int)E.size();e++)for(int k=0;k<8;k++){int a=trans[k][E[e].i],b=trans[k][E[e].j];if(a>b)swap(a,b);segtrans[e][k]=lut[a][b];}
 auto H=patterns(dirid(dirs,{0,1})),V=patterns(dirid(dirs,{1,0}));vector<Pat>P;for(auto h:H)for(auto v:V){U M=h.mid|v.mid;if(pc(BOUND&~M)>B)continue;vector<int>e=h.edges;e.insert(e.end(),v.edges.begin(),v.edges.end());if(canonical(e))P.push_back({e,M});}sort(P.begin(),P.end(),[](auto&a,auto&b){int ca=pc(a.mid),cb=pc(b.mid);return ca!=cb?ca<cb:a.edges<b.edges;});if(P.size()!=687)abort();initMasks();cerr<<"patterns "<<P.size()<<" long segments "<<E.size()<<" directions "<<dirs.size()<<"\n";
 auto start=chrono::steady_clock::now();for(int t=pa;t<min(pb,(int)P.size());t++){long long prev=nodes,ol=leaves;stabilizer.clear();auto es=P[t].edges;sort(es.begin(),es.end());for(int k=0;k<8;k++){vector<int>v;for(int i:es)v.push_back(segtrans[i][k]);sort(v.begin(),v.end());if(v==es)stabilizer.push_back(k);}State s;s.act=initial;s.L=BOUND&~P[t].mid;for(int e:P[t].edges){select(s,e);chosen.push_back(e);}for(U q=s.L;q;q&=q-1)s.act.minus(bymid[first(q)]);if(dfs(s)){cout<<(relax?"YES_RELAXATION":"YES")<<" B="<<B<<" pattern="<<t<<" nodes="<<nodes<<" leaves="<<leaves<<" completion="<<completionNodes<<"\n";for(int k:solution){auto e=allE[k];cout<<e.i/n<<","<<e.i%n<<" -- "<<e.j/n<<","<<e.j%n<<"\n";}return 0;}chosen.clear();cout<<"PATTERN "<<t<<" NO nodes="<<nodes-prev<<" leaves="<<leaves-ol<<endl;}cout<<"END nodes="<<nodes<<" leaves="<<leaves<<" completion="<<completionNodes<<" cap="<<capPrunes<<" weight="<<weightPrunes<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
