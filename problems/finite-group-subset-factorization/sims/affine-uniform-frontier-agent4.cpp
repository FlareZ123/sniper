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
vector<EP> census(){vector<EP> R;long long high=0,injective=0;for(int o=0;o<(int)orbits.size();o++){auto w=orbits[o];int support=set<int>(w.begin(),w.end()).size();if(support<3)continue;bool pu=unit(w);int j=1;while(w[j]==w[0])j++;array<int,3> k;int n=0;for(int i=0;i<5;i++)if(i&&i!=j)k[n++]=i;for(int a=0;a<25;a++)for(int b=0;b<25;b++)for(int c=0;c<25;c++){Word v{};v[k[0]]=a;v[k[1]]=b;v[k[2]]=c;if(!norm(v))continue;bool ok=true;for(int i=0;i<5;i++)for(int z=0;z<i;z++)if(w[i]==w[z]&&v[i]==v[z])ok=false;if(!ok)continue;auto A=matrix(w,v);if(rank2(A)==25||rankmod(A,3)==25||rankmod(A,7)==25||rankmod(A,11)==25)continue;auto r=exact(A);int rank=r.piv.size();if(rank>=24)continue;for(int q=5;q<=3125;q*=5)if(!zsolve(A,q)){ok=false;break;}if(!ok)continue;high++;if(!full(kernel(r,A)))continue;EP ep{o,rank,pu,support,{}};for(int i=0;i<5;i++)ep.a[i]=w[i]*25+v[i];R.push_back(ep);injective+=support==5;}}cout<<"CENSUS "<<high<<' '<<R.size()<<' '<<injective<<'\n'<<flush;assert(high==21832&&R.size()==2384&&injective==352);return R;}
// 1: common left transversal direction; 2: fixed right line; 3: TH; 0: none.
int shape(const vector<int>&W){assert(W.size()==120);bool points[24][25]={};int sizes[24]={};for(int w:W){assert(!points[w/25][w%25]);points[w/25][w%25]=true;sizes[w/25]++;}for(int h=0;h<24;h++)assert(sizes[h]==5);
 for(int d=0;d<6;d++){bool ok=true;for(int h=0;h<24&&ok;h++){int mask=0;for(int v=0;v<25;v++)if(points[h][v])mask|=1<<dirs[d][v];ok=mask==31;}if(ok)return 1;}
 for(int d=0;d<6;d++){bool ok=true;for(int h=0;h<24&&ok;h++){int mask=0;int hi=gi[25*h]/25;for(int v=0;v<25;v++)if(points[h][v]){int x=perm[hi][0][v];mask|=1<<dirs[d][x];}ok=__builtin_popcount((unsigned)mask)==1;}if(ok)return 2;}
 for(int x=0;x<25;x++){unsigned mask[24]={};for(int w:W)mask[w/25]|=1u<<perm[w/25][w%25][x];bool ok=true;for(int h=1;h<24;h++)ok&=mask[h]==mask[0];if(ok)return 3;}return 0;}
struct Cover{
 int out[N][5],inc[N][5],incc[N]={};vector<int> conflict[N];bool avail[N],covered[N];int degree[N],nproj[24],aproj[24];vector<int> chosen,undo;long long nodes=0,sols=0;int shapes[4]={};
 Cover(array<int,5>A){fill(avail,avail+N,true);fill(covered,covered+N,false);fill(degree,degree+N,5);fill(nproj,nproj+24,0);fill(aproj,aproj+24,25);for(int w=0;w<N;w++)for(int j=0;j<5;j++){int t=out[w][j]=gm[A[j]][w];inc[t][incc[t]++]=w;}for(int t=0;t<N;t++)assert(incc[t]==5);for(int w=0;w<N;w++){for(int t:out[w])for(int v:inc[t])conflict[w].push_back(v);sort(conflict[w].begin(),conflict[w].end());conflict[w].erase(unique(conflict[w].begin(),conflict[w].end()),conflict[w].end());}}
 void ban(int w){if(!avail[w])return;avail[w]=false;undo.push_back(w);aproj[w/25]--;for(int t:out[w])degree[t]--;}
 int select(int w){assert(avail[w]);int mark=undo.size();chosen.push_back(w);for(int t:out[w]){assert(!covered[t]);covered[t]=true;}for(int v:conflict[w])ban(v);if(++nproj[w/25]==5)for(int v=w/25*25;v<w/25*25+25;v++)ban(v);return mark;}
 void restore(int mark){int w=chosen.back();chosen.pop_back();nproj[w/25]--;for(int t:out[w])covered[t]=false;while((int)undo.size()>mark){int v=undo.back();undo.pop_back();avail[v]=true;aproj[v/25]++;for(int t:out[v])degree[t]++;}}
 void dfs(){nodes++;if(chosen.size()==120){sols++;int s=shape(chosen);shapes[s]++;assert(s);return;}int tbest=-1,best=6;for(int t=0;t<N;t++)if(!covered[t]){int d=degree[t];if(d<best){best=d;tbest=t;if(d==0)return;if(d==1)break;}}
 for(int h=0;h<24;h++)if(nproj[h]+aproj[h]<5)return;
 for(int h=0;h<24;h++)if(nproj[h]<5&&nproj[h]+aproj[h]==5){for(int w=h*25;w<h*25+25;w++)if(avail[w]){int m=select(w);dfs();restore(m);return;}assert(false);}
 assert(tbest>=0);for(int w:inc[tbest])if(avail[w]){int m=select(w);dfs();restore(m);}}
 void run(){int m=select(0);dfs();restore(m);}
};
int scaleg(int a,int s){return a/25*25+(a%25/5*s%5)*5+a%5*s%5;}
vector<int> diffs(const array<int,5>&A,bool left){vector<int>d;for(int a:A)for(int b:A)if(a!=b)d.push_back(left?gm[gi[a]][b]:gm[a][gi[b]]);sort(d.begin(),d.end());d.erase(unique(d.begin(),d.end()),d.end());return d;}
struct PairCover{
 array<int,5>A,E;vector<int> hopt[24],inc[N];bool avail[N]={},covered[N]={};int deg[N]={},hdeg[24]={};bool used[24]={};vector<int> chosen,undo;long long nodes=0,sols=0;int empty_h=0,empty_v=0,shapes[4]={};
 PairCover(array<int,5>a,array<int,5>e):A(a),E(e){auto ad=diffs(A,true),ed=diffs(E,false);BS AD;for(int x:ad)AD.set(x);for(int h=0;h<24;h++){for(int v=0;v<25;v++){int m=25*h+v;bool ok=true;for(int d:ed)if(AD[gm[gm[m][d]][gi[m]]]){ok=false;break;}if(!ok)continue;BS out;for(int a:A)for(int e:E)out.set(gm[gm[a][m]][e]);assert(out.count()==25);hopt[h].push_back(m);avail[m]=true;hdeg[h]++;for(int a:A)for(int e:E){int t=gm[gm[a][m]][e];inc[t].push_back(m);deg[t]++;}}
 if(!hdeg[h]){empty_h=1;return;}}
 for(int t=0;t<N;t++)if(!deg[t]){empty_v=1;return;}}
 void ban(int m){if(!avail[m])return;avail[m]=false;undo.push_back(m);hdeg[m/25]--;for(int a:A)for(int e:E)deg[gm[gm[a][m]][e]]--;}
 int select(int m){int mark=undo.size();chosen.push_back(m);used[m/25]=true;for(int v:hopt[m/25])ban(v);for(int a:A)for(int e:E){int t=gm[gm[a][m]][e];assert(!covered[t]);covered[t]=true;for(int v:inc[t])ban(v);}return mark;}
 void restore(int mark){int m=chosen.back();chosen.pop_back();used[m/25]=false;for(int a:A)for(int e:E)covered[gm[gm[a][m]][e]]=false;while((int)undo.size()>mark){int v=undo.back();undo.pop_back();avail[v]=true;hdeg[v/25]++;for(int a:A)for(int e:E)deg[gm[gm[a][v]][e]]++;}}
 void dfs(){nodes++;if(chosen.size()==24){sols++;vector<int> W,V;for(int m:chosen){for(int e:E)W.push_back(gm[m][e]);for(int a:A)V.push_back(gi[gm[a][m]]);}int s=shape(W);if(!s)s=shape(V);shapes[s]++;assert(s);return;}
 int best=26,hbest=-1,tbest=-1;for(int h=0;h<24;h++)if(!used[h]){int d=hdeg[h];if(d<best){best=d;hbest=h;if(d==0)return;if(d==1)break;}}
 if(best>1)for(int t=0;t<N;t++)if(!covered[t]){int d=deg[t];if(d<best){best=d;tbest=t;hbest=-1;if(d==0)return;if(d==1)break;}}
 assert(hbest>=0||tbest>=0);auto&v=hbest>=0?hopt[hbest]:inc[tbest];for(int m:v)if(avail[m]){int mark=select(m);dfs();restore(mark);}}
 void run(){if(!empty_h&&!empty_v)dfs();}
};
int main(int argc,char**argv){ginit();string mode=argc>1?argv[1]:"all";vector<EP> R;if(mode=="all"||mode=="screen"){R=census();if(mode=="screen"){for(auto&e:R){cout<<e.o<<' '<<e.r<<' '<<e.u<<' '<<e.support;for(int a:e.a)cout<<' '<<a;cout<<'\n';}return 0;}}else{string label;int high,n,inj;cin>>label>>high>>n>>inj;assert(label=="CENSUS"&&high==21832&&n==2384&&inj==352);for(int i=0;i<n;i++){EP e;cin>>e.o>>e.r>>e.u>>e.support;for(auto&a:e.a)cin>>a;assert(cin);R.push_back(e);}}
 vector<EP> hard;for(auto&e:R)if(e.support==5&&e.r==17&&e.o==315)hard.push_back(e);assert(hard.size()==6);long long cases=0,nodes=0,sols=0,shapes[4]={};if(mode=="all"||mode=="partners"){for(auto&e:R)if(e.support==5&&!(e.r==17&&e.o==315)){Cover S(e.a);S.run();cases++;nodes+=S.nodes;sols+=S.sols;for(int i=0;i<4;i++)shapes[i]+=S.shapes[i];}cout<<"PARTNER "<<cases<<' '<<nodes<<' '<<sols<<" SHAPES "<<shapes[0]<<' '<<shapes[1]<<' '<<shapes[2]<<' '<<shapes[3]<<'\n'<<flush;assert(cases==346&&nodes==5447467&&sols==22&&!shapes[0]);if(mode=="partners")return 0;}
 assert(mode=="all"||mode=="pair");int lo=mode=="all"?0:atoi(argv[2]),hi=mode=="all"?6:atoi(argv[3]);assert(lo>=0&&hi<=6&&lo<hi);long long count=0,eh=0,ev=0;nodes=sols=0;fill(shapes,shapes+4,0);for(int i=lo;i<hi;i++){for(auto&e:R)for(int s=1;s<=4;s++){auto E=e.a;for(auto&x:E)x=gi[scaleg(x,s)];PairCover P(hard[i].a,E);P.run();count++;eh+=P.empty_h;ev+=P.empty_v;nodes+=P.nodes;sols+=P.sols;for(int j=0;j<4;j++)shapes[j]+=P.shapes[j];}cout<<"PAIR "<<i<<' '<<count<<' '<<eh<<' '<<ev<<' '<<nodes<<' '<<sols<<" SHAPES "<<shapes[0]<<' '<<shapes[1]<<' '<<shapes[2]<<' '<<shapes[3]<<'\n'<<flush;}assert(count==(hi-lo)*9536&&sols==96*max(0,min(hi,5)-max(lo,1))&&!shapes[0]);cout<<"PASS uniform-middle replacement shard\n";}
