#define main rank_census_main
#include "affine-rank-obstructions-agent4.cpp"
#undef main
#include <bitset>
#include <string>
const int N=600;
int gm[N][N],gi[N],dirs[6][25];
using BS=bitset<N>;
struct EP{int o,r,u,support;array<int,5>a;};
void ginit(){init();for(int a=0;a<N;a++){int h=a/25;for(int b=0;b<N;b++)gm[a][b]=mt[h][b/25]*25+perm[h][a%25][b%25];for(int b=0;b<N;b++)if(!gm[a][b])gi[a]=b;}for(int d=0;d<6;d++)for(int x=0;x<25;x++)dirs[d][x]=d==5?x%5:(x/5+d*(x%5))%5;}
vector<vector<Z>> kernel(const R&r,const IM&A){vector<vector<Z>> K;for(int f:r.free){vector<Z> u(25);u[f]=r.det;for(int i=(int)r.piv.size()-1;i>=0;i--){int c=r.piv[i];Z s=0;for(int j=c+1;j<25;j++)s+=r.A[i][j]*u[j];assert(s%r.A[i][c]==0);u[c]=-s/r.A[i][c];}Z d=0;for(auto a:u)d=gcdz(d,a);assert(d);for(auto&a:u)a/=d;for(int i=0;i<25;i++){Z s=0;for(int j=0;j<25;j++)s+=A[i][j]*u[j];assert(!s);}K.push_back(u);}return K;}
bool full(const vector<vector<Z>>&K){for(int d=0;d<6;d++){bool any=false;for(auto&u:K){Z sums[5]={};for(int x=0;x<25;x++)sums[dirs[d][x]]+=u[x];for(auto a:sums)any|=a!=0;}if(!any)return false;}return true;}
// The singular list allows all nullities; the unit list has rank at most 23
// and every Fourier direction in the kernel. Unit rank-one is handled analytically.
pair<vector<EP>,vector<EP>> census(){vector<EP>S,U;
 for(int o=0;o<(int)orbits.size();o++){auto w=orbits[o];int support=set<int>(w.begin(),w.end()).size();if(support<3)continue;bool pu=unit(w);int j=1;while(w[j]==w[0])j++;array<int,3> k;int n=0;for(int i=0;i<5;i++)if(i&&i!=j)k[n++]=i;assert(n==3);
 for(int a=0;a<25;a++)for(int b=0;b<25;b++)for(int c=0;c<25;c++){Word v{};v[k[0]]=a;v[k[1]]=b;v[k[2]]=c;if(!norm(v))continue;bool ok=true;for(int i=0;i<5;i++)for(int z=0;z<i;z++)if(w[i]==w[z]&&v[i]==v[z])ok=false;if(!ok)continue;
 if(!pu){for(int i=0;i<5;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++)if(w[i]==w[j]&&w[j]==w[k]){int a=v[i]/5-v[j]/5,b=v[i]%5-v[j]%5,c=v[k]/5-v[j]/5,d=v[k]%5-v[j]%5;if((a*d-b*c)%5==0)ok=false;}if(!ok)continue;}
 auto A=matrix(w,v);if(rank2(A)==25||rankmod(A,3)==25||rankmod(A,7)==25||rankmod(A,11)==25)continue;auto r=exact(A);int rank=r.piv.size();if(rank==25||(pu&&rank==24))continue;for(int q=5;q<=3125;q*=5)if(!zsolve(A,q)){ok=false;break;}if(!ok)continue;if(pu&&!full(kernel(r,A)))continue;EP ep{o,rank,pu,support,{}};for(int i=0;i<5;i++)ep.a[i]=w[i]*25+v[i];(pu?U:S).push_back(ep);}}
 assert(S.size()==4626&&U.size()==1952);return {S,U};}
void printEP(const EP&e){cout<<e.o<<' '<<e.r<<' '<<e.u<<' '<<e.support;for(int a:e.a)cout<<' '<<a;cout<<'\n';}
vector<EP> readEP(int n){vector<EP> R(n);for(auto&e:R){cin>>e.o>>e.r>>e.u>>e.support;for(auto&a:e.a)cin>>a;assert(cin);}return R;}
// 1: common left transversal direction; 2: fixed right line; 3: TH; 0: none.
int shape(const vector<int>&W){assert(W.size()==120);bool points[24][25]={};int sizes[24]={};for(int w:W){assert(!points[w/25][w%25]);points[w/25][w%25]=true;sizes[w/25]++;}for(int h=0;h<24;h++)assert(sizes[h]==5);
 for(int d=0;d<6;d++){bool ok=true;for(int h=0;h<24&&ok;h++){int mask=0;for(int v=0;v<25;v++)if(points[h][v])mask|=1<<dirs[d][v];ok=mask==31;}if(ok)return 1;}
 for(int d=0;d<6;d++){bool ok=true;for(int h=0;h<24&&ok;h++){int mask=0;int hi=gi[25*h]/25;for(int v=0;v<25;v++)if(points[h][v])mask|=1<<dirs[d][perm[hi][0][v]];ok=__builtin_popcount((unsigned)mask)==1;}if(ok)return 2;}
 for(int x=0;x<25;x++){unsigned mask[24]={};for(int w:W)mask[w/25]|=1u<<perm[w/25][w%25][x];bool ok=true;for(int h=1;h<24;h++)ok&=mask[h]==mask[0];if(ok)return 3;}return 0;}
struct Solver{
 array<int,5>A;bool uniform;int out[N][5],inc[N][5],incc[N]={};vector<int> conflict[N];bool avail[N],covered[N];int degree[N],nproj[24],aproj[24];vector<int> chosen,undo;long long nodes=0,solutions=0,nonreplace=0;long long cap;bool stopped=false;int dirs[6][25];
 Solver(array<int,5>a,bool u,long long c):A(a),uniform(u),cap(c){fill(avail,avail+N,true);fill(covered,covered+N,false);fill(degree,degree+N,5);fill(nproj,nproj+24,0);fill(aproj,aproj+24,25);for(int w=0;w<N;w++)for(int j=0;j<5;j++){int t=out[w][j]=gm[A[j]][w];inc[t][incc[t]++]=w;}for(int t=0;t<N;t++)assert(incc[t]==5);for(int w=0;w<N;w++){for(int t:out[w])for(int v:inc[t])conflict[w].push_back(v);sort(conflict[w].begin(),conflict[w].end());conflict[w].erase(unique(conflict[w].begin(),conflict[w].end()),conflict[w].end());}for(int d=0;d<6;d++)for(int x=0;x<25;x++)dirs[d][x]=d==5?x%5:(x/5+d*(x%5))%5;}
 void ban(int w){if(!avail[w])return;avail[w]=false;undo.push_back(w);aproj[w/25]--;for(int t:out[w])degree[t]--;}
 int select(int w){assert(avail[w]);int mark=undo.size();chosen.push_back(w);for(int t:out[w]){assert(!covered[t]);covered[t]=true;}for(int v:conflict[w])ban(v);if(++nproj[w/25]==5&&uniform)for(int v=w/25*25;v<w/25*25+25;v++)ban(v);return mark;}
 void restore(int mark){int w=chosen.back();chosen.pop_back();nproj[w/25]--;for(int t:out[w])covered[t]=false;while((int)undo.size()>mark){int v=undo.back();undo.pop_back();avail[v]=true;aproj[v/25]++;for(int t:out[v])degree[t]++;}}
 void dfs(){if(stopped)return;if(++nodes>cap){stopped=true;return;}if(chosen.size()==120){solutions++;if(!uniform||shape(chosen)==0){nonreplace++;stopped=true;}return;}
  int tbest=-1,best=6;for(int t=0;t<N;t++)if(!covered[t]){int d=degree[t];if(d<best){best=d;tbest=t;if(d==0)return;if(d==1)break;}}
  if(uniform)for(int h=0;h<24;h++)if(nproj[h]+aproj[h]<5)return;
  // Projected blocks that must use all remaining candidates: choose first one.
  if(uniform)for(int h=0;h<24;h++)if(nproj[h]<5&&nproj[h]+aproj[h]==5){for(int w=h*25;w<h*25+25;w++)if(avail[w]){int m=select(w);dfs();restore(m);return;}assert(false);}
  assert(tbest>=0);for(int w:inc[tbest])if(avail[w]){int m=select(w);dfs();restore(m);if(stopped)return;}
 }
 void run(){int m=select(0);dfs();restore(m);}
};
int scaleg(int a,int s){return a/25*25+(a%25/5*s%5)*5+a%5*s%5;}
vector<int> diffs(const array<int,5>&A,bool left){vector<int>d;for(int a:A)for(int b:A)if(a!=b)d.push_back(left?gm[gi[a]][b]:gm[a][gi[b]]);sort(d.begin(),d.end());d.erase(unique(d.begin(),d.end()),d.end());return d;}
struct NCover{
 array<int,5>A,E;bool eu;vector<int> hopt[24],inc[N];bool avail[N]={},covered[N]={};int deg[N]={},hdeg[24]={},chosen_h[24]={},res[24],Q[24][24]={};vector<int> chosen,undo;long long nodes=0,sols=0,nonuniform=0;int empty=0;
 NCover(array<int,5>a,array<int,5>e,bool u):A(a),E(e),eu(u){fill(res,res+24,u?5:25);for(int h=0;h<24;h++)for(int a:A)if(u)Q[h][mt[a/25][h]]++;else for(int e:E)Q[h][mt[mt[a/25][h]][e/25]]++;
 auto ad=diffs(A,true),ed=diffs(E,false);BS AD;for(int x:ad)AD.set(x);for(int h=0;h<24;h++)for(int v=0;v<25;v++){int m=25*h+v;bool ok=true;for(int d:ed)if(AD[gm[gm[m][d]][gi[m]]]){ok=false;break;}if(!ok)continue;BS out;for(int a:A)for(int e:E)out.set(gm[gm[a][m]][e]);assert(out.count()==25);hopt[h].push_back(m);avail[m]=true;hdeg[h]++;for(int a:A)for(int e:E){int t=gm[gm[a][m]][e];inc[t].push_back(m);deg[t]++;}}
 for(int t=0;t<N;t++)if(!deg[t]){empty=1;return;}}
 void ban(int m){if(!avail[m])return;avail[m]=false;undo.push_back(m);hdeg[m/25]--;for(int a:A)for(int e:E)deg[gm[gm[a][m]][e]]--;}
 int select(int m){int mark=undo.size();chosen.push_back(m);chosen_h[m/25]++;for(int g=0;g<24;g++){res[g]-=Q[m/25][g];assert(res[g]>=0);}for(int a:A)for(int e:E){int t=gm[gm[a][m]][e];assert(!covered[t]);covered[t]=true;for(int v:inc[t])ban(v);}for(int h=0;h<24;h++)if(hdeg[h]){bool ok=true;for(int g=0;g<24;g++)if(Q[h][g]>res[g]){ok=false;break;}if(!ok)for(int v:hopt[h])ban(v);}return mark;}
 void restore(int mark){int m=chosen.back();chosen.pop_back();chosen_h[m/25]--;for(int g=0;g<24;g++)res[g]+=Q[m/25][g];for(int a:A)for(int e:E)covered[gm[gm[a][m]][e]]=false;while((int)undo.size()>mark){int v=undo.back();undo.pop_back();avail[v]=true;hdeg[v/25]++;for(int a:A)for(int e:E)deg[gm[gm[a][v]][e]]++;}}
 bool projection_possible(){int mx[24];for(int h=0;h<24;h++){int z=hdeg[h];if(z)for(int g=0;g<24;g++)if(Q[h][g])z=min(z,res[g]/Q[h][g]);mx[h]=z;}for(int g=0;g<24;g++){int z=0;for(int h=0;h<24;h++)z+=Q[h][g]*mx[h];if(z<res[g])return false;}return true;}
 void dfs(){nodes++;if(chosen.size()==24){sols++;for(int g:res)assert(!g);bool unif=true;for(int g:chosen_h)unif&=g==1;if(!unif)nonuniform++;return;}
 int best=N+1,tbest=-1;for(int t=0;t<N;t++)if(!covered[t]){int d=deg[t];if(d<best){best=d;tbest=t;if(d==0)return;if(d==1)break;}}
 if(best>1&&!projection_possible())return;
 assert(tbest>=0);for(int m:inc[tbest])if(avail[m]){int mark=select(m);dfs();restore(mark);}}
 void run(){if(!empty)dfs();}
};
int main(int argc,char**argv){ginit();assert(argc>=2);string mode=argv[1];
 if(mode=="census"){auto[S,U]=census();cout<<S.size()<<' '<<U.size()<<'\n';for(auto&e:S)printEP(e);for(auto&e:U)printEP(e);return 0;}
 int ns,nu;cin>>ns>>nu;auto R=readEP(ns+nu);
 if(mode=="sing"||mode=="unit"){assert(ns==4626&&nu==1952);bool u=mode=="unit";int lo=atoi(argv[2]),hi=atoi(argv[3]);assert(lo>=0&&hi<=(u?nu:ns)&&lo<hi);long long nodes=0,sols=0,retained=0,found=0,capped=0;
 for(int i=lo;i<hi;i++){auto&e=R[(u?ns:0)+i];assert(e.u==u);Solver S(e.a,u,200000);S.run();nodes+=S.nodes;sols+=S.solutions;if(S.stopped){printEP(e);retained++;found+=S.nonreplace;capped+=!S.nonreplace;}}
 cerr<<mode<<' '<<lo<<' '<<hi<<" NODES "<<nodes<<" LEAVES "<<sols<<" RETAINED "<<retained<<" FOUND "<<found<<" CAPPED "<<capped<<'\n';return 0;}
 assert(mode=="pair"&&ns==74&&nu==192);int lo=atoi(argv[2]),hi=atoi(argv[3]),elo=atoi(argv[4]),ehi=atoi(argv[5]);assert(0<=lo&&lo<hi&&hi<=ns&&0<=elo&&elo<ehi&&ehi<=ns+nu);long long count=0,empty=0,nodes=0,sols=0,nonuniform=0;
 for(int i=lo;i<hi;i++)for(int j=elo;j<ehi;j++)for(int s=1;s<=4;s++){auto e=R[j].a;for(auto&x:e)x=gi[scaleg(x,s)];NCover P(R[i].a,e,R[j].u);P.run();count++;empty+=P.empty;nodes+=P.nodes;sols+=P.sols;nonuniform+=P.nonuniform;}
 cout<<"PAIR "<<lo<<' '<<hi<<' '<<elo<<' '<<ehi<<" CASES "<<count<<" EMPTY "<<empty<<" NODES "<<nodes<<" LEAVES "<<sols<<" NONUNIFORM "<<nonuniform<<'\n';assert(nonuniform==0);}
