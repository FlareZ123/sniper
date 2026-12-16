#include <array>
#include <vector>
#include <iostream>
#include <set>
#include <numeric>
#include <algorithm>
#include <cassert>
#include <bitset>
#include <cstdint>
using namespace std;
constexpr int N=729;
using Mask=bitset<N>;
int a[27][27],m[27][27],ng[27],iv[27],sig[3][27],power[26],lg[27];
uint16_t av[N][N],sv[N][N],nv[N],sm[27][N];
int v(int x,int y){return x+27*y;}
int mul(int x,int y){int c[5]={};for(int i=0;i<3;i++){int xx=x%3;x/=3;int yy=y;for(int j=0;j<3;j++){c[i+j]+=xx*(yy%3);yy/=3;}}for(int i=4;i>=3;i--){c[i-2]+=c[i];c[i-3]+=2*c[i];}return c[0]%3+3*(c[1]%3)+9*(c[2]%3);}
int add(int x,int y){return (x+y)%3+3*((x/3+y/3)%3)+9*((x/9+y/9)%3);}
void setup(){for(int x=0;x<27;x++)for(int y=0;y<27;y++){a[x][y]=add(x,y);m[x][y]=mul(x,y);if(a[x][y]==0)ng[x]=y;if(m[x][y]==1)iv[x]=y;}
for(int x=0;x<27;x++){sig[0][x]=x;sig[1][x]=m[m[x][x]][x];}for(int x=0;x<27;x++)sig[2][x]=sig[1][sig[1][x]];
for(int t=2;t<27;t++){power[0]=1;for(int i=1;i<26;i++)power[i]=m[t][power[i-1]];if(find(power+1,power+26,1)==power+26){for(int i=0;i<26;i++)lg[power[i]]=i;break;}}
assert(power[0]==1 && set<int>(power,power+26).size()==26);
for(int x=0;x<N;x++){nv[x]=v(ng[x%27],ng[x/27]);for(int y=0;y<N;y++){av[x][y]=v(a[x%27][y%27],a[x/27][y/27]);sv[x][y]=v(a[x%27][ng[y%27]],a[x/27][ng[y/27]]);}for(int t=0;t<27;t++)sm[t][x]=v(m[t][x%27],m[t][x/27]);}}
int J[N];bool good[N];Mask L[N];vector<uint16_t> ll[N];int ci[N],cnt;
vector<Mask> diff;
vector<uint8_t> done;
void init(){cnt=0;for(int c=0;c<N;c++)if(c<=nv[c]){ci[c]=ci[nv[c]]=cnt++;}assert(cnt==365);for(int c=0;c<N;c++){L[c].reset();ll[c].clear();for(int d=0;d<N;d++)if(good[av[d][c]]&&good[sv[d][c]]){L[c].set(d);ll[c].push_back(d);}}diff.assign(cnt*cnt,Mask());done.assign(cnt*cnt,0);}
const Mask& difference(int x,int y){int i=ci[x],j=ci[y];if(i>j){swap(i,j);swap(x,y);}int k=i*cnt+j;if(!done[k]){auto &mask=diff[k];for(int u:ll[x])for(int v:ll[y])mask.set(sv[u][v]);done[k]=1;}return diff[k];}
int z[13],C[13][13];Mask D[13][13];long long nodes,pass1,pass2,pass4;
Mask shifted(int c,int u){Mask r;for(int v:ll[c])r.set(av[u][v]);return r;}
int f[13];
// Backtrack on row potentials. Maintain domains for each column potential.
bool dfs(uint16_t used, array<Mask,13> &gdom){nodes++;if(used==8191)return true;int i=-1;Mask best;size_t nb=N+1;
for(int j=1;j<13;j++)if(!(used>>j&1)){Mask cand=D[0][j];size_t n=cand.count();if(!n)return false;if(n<nb){i=j;best=cand;nb=n;if(n==1)break;}}
assert(i>=0);
for(size_t u=best._Find_first();u<N;u=best._Find_next(u)){f[i]=u;array<Mask,13> g;bool ok=true;for(int j=0;j<13;j++){g[j]=gdom[j]&shifted(C[i][j],u);if(g[j].none()){ok=false;break;}}if(ok&&dfs(used|(1<<i),g))return true;}return false;}
// x[i] = cross into second block, y[j] = cross into first block.
bool test(int aa,int bb,int cc,int dd,int j,int k,int l,int h){int X[13],Y[13];for(int i=0;i<13;i++){X[i]=v(m[aa][sig[j][z[i]]],m[bb][sig[k][z[i]]]);Y[i]=v(m[cc][sig[l][z[i]]],m[dd][sig[h][z[i]]]);}
for(int i=0;i<13;i++)for(int b=0;b<13;b++){C[i][b]=sv[sm[iv[z[b]]][X[i]]][J[sm[iv[z[i]]][Y[b]]]];if(L[C[i][b]].none())return false;}pass1++;
// Pairwise potential differences, f_i-f_j (symmetric masks).
for(int i=0;i<13;i++)for(int j=i+1;j<13;j++){Mask d;d.set();for(int k=0;k<13;k++){d&=difference(C[i][k],C[j][k]);if(d.none())return false;}D[i][j]=D[j][i]=d;}pass2++;
array<Mask,13> gdom;for(int i=0;i<13;i++)gdom[i]=L[C[0][i]];f[0]=0;if(dfs(1,gdom)){pass4++;return true;}return false;}

// Field factor reduction: classify all invertible F3-linear maps H -> H
// under left/right multiplication and the two independent Frobenius actions.
using Linear = array<int,27>;
const array<array<int,3>,8> orbitReps={{{0,0,1},{0,1,1},{1,1,2},{1,1,3},{1,1,9},{1,1,10},{1,1,11},{1,1,20}}};
Linear linearized(array<int,3> c){Linear F;for(int x=0;x<27;x++)F[x]=a[a[m[c[0]][x]][m[c[1]][sig[1][x]]]][m[c[2]][sig[2][x]]];return F;}
bool invertible(const Linear &F){return set<int>(F.begin(),F.end()).size()==27;}
void checkOrbits(){set<Linear> all,seen;for(int i=0;i<27;i++)for(int j=0;j<27;j++)for(int k=0;k<27;k++){auto F=linearized({i,j,k});if(invertible(F))assert(all.insert(F).second);}assert(all.size()==11232);
for(auto rep:orbitReps){auto F=linearized(rep);assert(invertible(F));set<Linear> orb;for(int x=1;x<27;x++)for(int y=1;y<27;y++)for(int p=0;p<3;p++)for(int q=0;q<3;q++){Linear G;for(int z=0;z<27;z++)G[z]=m[x][sig[p][F[m[y][sig[q][z]]]]];orb.insert(G);}for(auto& G:orb)assert(seen.insert(G).second);cout<<"orbit "<<rep[0]<<","<<rep[1]<<","<<rep[2]<<" size="<<orb.size()<<"\n";}assert(seen==all);}
int trace(int x){int t=a[a[x][sig[1][x]]][sig[2][x]];assert(t<3);return t;}
Linear normalize(Linear F){assert(invertible(F));int s=iv[F[1]];for(int &x:F)x=m[s][x];assert(F[1]==1);return F;}
Linear invAdjoint(const Linear &T){Linear S;for(int x=0;x<27;x++){int count=0;for(int y=0;y<27;y++){bool ok=true;for(int u=0;u<27;u++)if(trace(m[y][T[u]])!=trace(m[x][u])){ok=false;break;}if(ok){count++;S[x]=y;}}assert(count==1);}return S;}
vector<array<int,3>> projective(){vector<array<int,3>> out;for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++)if((x?x:y?y:z)==1)out.push_back({x,y,z});assert(out.size()==13);return out;}
// All pairs of H-elements are encoded x+27*y. Output change sends
// the forbidden rank-one directions to (lambda,-lambda^3).
struct Basis{int A,B,P,Q,c;Basis(int A,int B,int P,int Q):A(A),B(B),P(P),Q(Q){c=sig[2][m[a[P][ng[sig[1][P]]]][iv[a[sig[1][Q]][ng[Q]]]]];assert(c>=3);}
int change(int x,int y)const{return v(a[x][m[c][y]],ng[a[x][m[sig[1][c]][y]]]);}
int forbidden(array<int,3> r)const{int f=a[r[1]][ng[m[r[0]][P]]],g=a[r[2]][ng[m[r[0]][Q]]];int out=change(f,g);int x=out%27,y=out/27;assert(x&&y&&y==ng[sig[1][x]]);return out;}
array<int,3> top(array<int,3> x)const{int u=ng[a[x[1]][m[x[2]][B]]],w=a[x[0]][m[x[2]][A]];return {u,w,a[m[A][u]][m[B][w]]};}};
struct Data{array<int,N> gauge;array<bool,N> good;int count;};
Data prepare(const Basis &b1,const Basis &b2,array<int,3> x){Data out;out.gauge.fill(-1);out.good.fill(true);auto t1=b1.top(x),t2=b2.top(x);set<int> span;
for(int p=0;p<3;p++)for(int q=0;q<3;q++)for(int r=0;r<3;r++)span.insert(v(a[a[m[p][t1[0]]][m[q][t1[1]]]][m[r][t1[2]]],a[a[m[p][t2[0]]][m[q][t2[1]]]][m[r][t2[2]]]));assert(span.size()==9);
for(int x:span)for(int y:span)for(int z:span){int g1=b1.change(a[y%27][ng[m[b1.P][x%27]]],a[z%27][ng[m[b1.Q][x%27]]]);int g2=b2.change(a[y/27][ng[m[b2.P][x/27]]],a[z/27][ng[m[b2.Q][x/27]]]);assert(out.gauge[g1]==-1);out.gauge[g1]=g2;}
assert(set<int>(out.gauge.begin(),out.gauge.end()).size()==N);assert(out.gauge[0]==0);for(int i=0;i<N;i++)assert(out.gauge[nv[i]]==nv[out.gauge[i]]);
for(auto r:projective()){int g1=b1.forbidden(r),g2=b2.forbidden(r);for(int i=0;i<27;i++)for(int j=0;j<27;j++)out.good[sv[sm[j][g2]][out.gauge[sm[i][g1]]]]=false;}
out.count=accumulate(out.good.begin(),out.good.end(),0);assert(!out.good[0]);for(int i=0;i<N;i++)assert(out.good[i]==out.good[nv[i]]);return out;}
int main(int argc,char**argv){setup();checkOrbits();for(int i=0;i<13;i++)z[i]=power[2*i];int only=argc>1?atoi(argv[1]):-1;for(int typ=1;typ<8;typ++){
if(only>=0&&typ!=only)continue;auto T=normalize(linearized(orbitReps[typ]));auto S=normalize(invAdjoint(T));Basis b1(3,9,3,9),b2(T[3],T[9],S[3],S[9]);Data best;best.count=N+1;array<int,3> bestx;
for(auto x:projective()){auto d=prepare(b1,b2,x);if(d.count<best.count){best=d;bestx=x;}}
copy(best.gauge.begin(),best.gauge.end(),J);copy(best.good.begin(),best.good.end(),good);init();nodes=pass1=pass2=pass4=0;long long cases=0;
// Normalize the first cross coefficient to 1 by scaling block 2.
// Exhaust every remaining coefficient and exponent; no residual orbit pruning.
for(int j=0;j<3;j++)for(int k=0;k<3;k++)for(int l=0;l<3;l++)for(int h=0;h<3;h++){
for(int b=0;b<26;b+=2)for(int c=0;c<26;c++)for(int d=c%2;d<26;d+=2){cases++;if(test(1,power[b],power[c],power[d],j,k,l,h)){cout<<"WIN typ="<<typ<<" coeff="<<1<<","<<power[b]<<","<<power[c]<<","<<power[d]<<" exps="<<j<<k<<l<<h<<endl;}}
}
cout<<"typ "<<typ<<" T="<<T[3]<<","<<T[9]<<" S="<<S[3]<<","<<S[9]<<" x="<<bestx[0]<<bestx[1]<<bestx[2]<<" good="<<best.count<<" cases="<<cases<<" pass1="<<pass1<<" pass2="<<pass2<<" pass4="<<pass4<<" nodes="<<nodes<<endl;
assert(cases==355914);assert(pass4==0);}}
