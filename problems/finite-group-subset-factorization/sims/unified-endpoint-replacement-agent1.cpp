// Independent unified endpoint replacement classifier for the order-600 group.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mat=array<int,4>;using Vec=array<int,2>;using Key=array<int,5>;using EP=array<int,5>;
const int G=600,HN=24,VN=25;
int mod(int x,int p=5){x%=p;return x<0?x+p:x;}
Mat mul(Mat a,Mat b){Mat c{};for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)c[2*i+j]=mod(c[2*i+j]+a[2*i+k]*b[2*k+j]);return c;}
Mat neg(Mat a){for(int&x:a)x=mod(-x);return a;}
const Mat I={1,0,0,1},i={0,1,4,0},j={0,2,2,0},s={1,1,2,3};
vector<Mat> H;int ht[24][24],hi[24],vm[24][25],gt[600][600],gi[600],conj[600][600];
int addv(int x,int y){return 5*((x/5+y/5)%5)+(x%5+y%5)%5;}
int subv(int x,int y){return 5*mod(x/5-y/5)+mod(x%5-y%5);}
int scv(int x,int t){return 5*mod(t*(x/5))+mod(t*(x%5));}
int scale(int g,int t){return 25*(g/25)+scv(g%25,t);}
int detv(int a,int b){return mod((a/5)*(b%5)-(a%5)*(b/5));}
int ell(int d,int v){return d==5?v/5:mod((v%5)-d*(v/5));}
int linevec(int d){return d==5?1:5+d;}
void init(){set<Mat> Q={I,i,j,mul(i,j),neg(I),neg(i),neg(j),neg(mul(i,j))},S;for(Mat a:Q)for(Mat b:{I,s,mul(s,s)})S.insert(mul(a,b));assert(S.size()==24);H={I};S.erase(I);H.insert(H.end(),S.begin(),S.end());for(int a=0;a<24;a++){for(int b=0;b<24;b++){auto z=find(H.begin(),H.end(),mul(H[a],H[b]));assert(z!=H.end());ht[a][b]=z-H.begin();if(z==H.begin())hi[a]=b;}for(int x=0;x<25;x++)vm[a][x]=5*mod(H[a][0]*(x/5)+H[a][1]*(x%5))+mod(H[a][2]*(x/5)+H[a][3]*(x%5));}for(int a=0;a<G;a++)for(int b=0;b<G;b++)gt[a][b]=25*ht[a/25][b/25]+addv(a%25,vm[a/25][b%25]);for(int a=0;a<G;a++){gi[a]=25*hi[a/25]+vm[hi[a/25]][scv(a%25,4)];assert(gt[a][gi[a]]==0&&gt[gi[a]][a]==0);for(int b=0;b<G;b++)conj[a][b]=gt[gt[a][b]][gi[a]];}}
vector<Key> keys(){set<Key> seen;vector<Key> R;for(int a=0;a<24;a++)for(int b=a;b<24;b++)for(int c=b;c<24;c++)for(int d=c;d<24;d++){Key K={0,a,b,c,d};if(seen.count(K))continue;R.push_back(K);for(int l=0;l<24;l++)for(int r=0;r<24;r++){Key B;for(int k=0;k<5;k++)B[k]=ht[ht[l][K[k]]][r];sort(B.begin(),B.end());seen.insert(B);}}assert(R.size()==413);return R;}
using IM=array<array<int,25>,25>;using U=uint64_t;using UU=__uint128_t;
const U P=(U(1)<<61)-1;
U addp(U a,U b){U c=a+b;return c>=P?c-P:c;}
U subp(U a,U b){return a>=b?a-b:a+P-b;}
U mulp(U a,U b){UU t=UU(a)*b;U z=U(t&P)+U(t>>61);return z>=P?z-P:z;}
U powp(U a,U b){U r=1;while(b){if(b&1)r=mulp(r,a);a=mulp(a,a);b>>=1;}return r;}
// Lucas-Lehmer verifies the known Mersenne prime, exact minors <=5^25<P.
void primecheck(){U x=4;for(int k=0;k<59;k++)x=subp(mulp(x,x),2);assert(x==0);U h=1;for(int k=0;k<25;k++)h*=5;assert(h<P);}
int rank2(const IM&A,int n=25){array<uint32_t,25> b{};int r=0;for(int i=0;i<n;i++){uint32_t x=0;for(int j=0;j<n;j++)if(A[i][j]&1)x|=1u<<j;while(x){int k=__builtin_ctz(x);if(b[k])x^=b[k];else{b[k]=x;r++;break;}}}return r;}
int smallrank(IM A,int p,int n=25){int r=0;for(int c=0;c<n;c++){int t=r;while(t<n&&A[t][c]%p==0)t++;if(t==n)continue;swap(A[r],A[t]);int v=1;while(v*(A[r][c]%p)%p!=1)v++;for(int q=r+1;q<n;q++)if(A[q][c]%p){int f=mod(v*A[q][c],p);for(int j=c;j<n;j++)A[q][j]=mod(A[q][j]-f*A[r][j],p);}r++;}return r;}
struct Rank{array<array<U,25>,25> b{};array<bool,25> used{};int rank=0,n=25;Rank(const IM&A,int n=25):n(n){for(int i=0;i<n;i++){array<U,25> r{};for(int j=0;j<n;j++)r[j]=A[i][j];add(r);}}void reduce(array<U,25>&r)const{for(int j=0;j<n;j++)if(used[j]&&r[j]){U x=r[j];for(int k=j;k<n;k++)r[k]=subp(r[k],mulp(x,b[j][k]));}}void add(array<U,25> r){reduce(r);int j=0;while(j<n&&!r[j])j++;if(j==n)return;U iv=powp(r[j],P-2);for(int k=j;k<n;k++)r[k]=mulp(r[k],iv);b[j]=r;used[j]=1;rank++;}bool contains(array<U,25> r)const{reduce(r);return all_of(r.begin(),r.end(),[](U x){return x==0;});}};
// Exact rational kernel missing a direction iff its five line indicators lie in row space.
bool missing(const Rank&R){for(int d=0;d<6;d++){bool ok=1;for(int k=0;k<5;k++){array<U,25> r{};for(int v=0;v<25;v++)r[v]=ell(d,v)==k;if(!R.contains(r)){ok=0;break;}}if(ok)return true;}return false;}
// Necessary congruence P(A)y=1 modulo q=3125. Smith elimination over Z/q.
bool congruence(IM A){constexpr int q=3125;array<int,25> b;b.fill(1);auto val=[](int a){int r=0;if(!a)return 5;while(a%5==0){r++;a/=5;}return r;};for(int c=0;c<25;c++){int z=5,pi=-1,pj=-1;for(int i=c;i<25&&z;i++)for(int j=c;j<25;j++)if(val(A[i][j])<z){z=val(A[i][j]);pi=i;pj=j;if(!z)break;}if(z==5){for(int i=c;i<25;i++)if(b[i])return false;return true;}swap(A[c],A[pi]);swap(b[c],b[pi]);for(int i=0;i<25;i++)swap(A[i][c],A[i][pj]);int p=1;for(int k=0;k<z;k++)p*=5;if(b[c]%p)return false;int m=q/p,u=A[c][c]/p,iv=1;while(u*iv%m!=1)iv++;for(int i=c+1;i<25;i++){assert(A[i][c]%p==0);int f=mod((A[i][c]/p)*iv,m);for(int j=c;j<25;j++)A[i][j]=mod(A[i][j]-f*A[c][j],q);b[i]=mod(b[i]-f*b[c],q);assert(A[i][c]==0);} // upper-right coefficients also divisible by p; can eliminate by column ops, RHS unchanged.
}return true;}
int support(const EP&a){set<int> S;for(int x:a)S.insert(x/25);return S.size();}
bool triple(const EP&a){for(int x=0;x<5;x++)for(int y=x+1;y<5;y++)for(int z=y+1;z<5;z++)if(a[x]/25==a[y]/25&&a[x]/25==a[z]/25&&detv(subv(a[y]%25,a[x]%25),subv(a[z]%25,a[x]%25))==0)return true;return false;}
struct Rec{EP a;int rank;bool unit,full;};
vector<Rec> census(int lo,int high){auto K=keys();vector<Rec> R;long long total=0,sing=0,integral=0;for(int z=lo;z<high;z++){auto k=K[z];int j=0;while(j<5&&k[j]==0)j++;if(j==5||set<int>(k.begin(),k.end()).size()<3)continue;IM proj{};for(int h:k)for(int t=0;t<24;t++)proj[ht[h][t]][t]++;bool unit=Rank(proj,24).rank==24;vector<int> free;for(int a=1;a<5;a++)if(a!=j)free.push_back(a);assert(free.size()==3);for(int x=0;x<25;x++)for(int y=0;y<25;y++)for(int w=0;w<25;w++){int v=x?x:y?y:w;if(v&&((v/5&&v/5!=1)||(!(v/5)&&v%5!=1)))continue;EP A{};for(int a=0;a<5;a++)A[a]=25*k[a];A[free[0]]+=x;A[free[1]]+=y;A[free[2]]+=w;if(set<int>(A.begin(),A.end()).size()!=5||triple(A))continue;total++;IM M{};for(int a:A)for(int t=0;t<25;t++)M[addv(a%25,vm[a/25][t])][t]++;if(rank2(M)==25||smallrank(M,3)==25||smallrank(M,7)==25||smallrank(M,11)==25)continue;Rank ra(M);if(ra.rank==25)continue;sing++;if(!congruence(M))continue;integral++;bool full=!missing(ra);if(unit&&(ra.rank==24||!full))continue;R.push_back({A,ra.rank,unit,full});}if(z%20==0)cerr<<"census K "<<z<<" total "<<total<<" singular "<<sing<<" integral "<<integral<<" kept "<<R.size()<<"\n";}cerr<<"CENSUS total "<<total<<" singular "<<sing<<" integral "<<integral<<" kept "<<R.size()<<"\n";return R;}
// Check the three uniform-partner replacement shapes. Nonuniform => false.
int shape(const vector<int>&W){assert(W.size()==120);array<vector<int>,24> F;for(int w:W)F[w/25].push_back(w%25);for(auto&f:F)if(f.size()!=5)return 0;for(int d=0;d<6;d++){bool ok=1;for(auto&f:F){int mask=0;for(int v:f)mask|=1<<ell(d,v);if(mask!=31){ok=0;break;}}if(ok)return 1;}for(int d=0;d<6;d++){bool ok=1;for(int h=0;h<24;h++){int t=vm[hi[h]][subv(F[h][1],F[h][0])];if(ell(d,t)){ok=0;break;}for(int v:F[h])if(ell(d,vm[hi[h]][subv(v,F[h][0])])){ok=0;break;}if(!ok)break;}if(ok)return 2;}for(int u=0;u<25;u++){uint32_t mask=0;for(int v:F[0])mask|=1u<<addv(v,u);bool ok=1;for(int h=1;h<24;h++){uint32_t m=0;for(int v:F[h])m|=1u<<addv(v,vm[h][u]);if(m!=mask){ok=0;break;}}if(ok)return 3;}return 0;}
struct One{EP A;bool uniform;array<array<int,5>,600> place{},inc{};array<vector<int>,600> conflicts;array<int,600> deg{};array<uint8_t,600> on{},uncovered{};array<int,24> left{},chosenh{};vector<int> pick,undo;long long nodes=0,leaves=0,cap;bool retained=0,capped=0;
One(EP A,bool uniform,long long cap):A(A),uniform(uniform),cap(cap){on.fill(1);uncovered.fill(1);left.fill(25);for(int w=0;w<G;w++)for(int j=0;j<5;j++){int t=gt[A[j]][w];place[w][j]=t;inc[t][deg[t]++]=w;}for(int x:deg)assert(x==5);for(int w=0;w<G;w++){auto&v=conflicts[w];for(int t:place[w])for(int j:inc[t])v.push_back(j);sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}}
void ban(int w){if(!on[w])return;on[w]=0;undo.push_back(w);left[w/25]--;for(int t:place[w])deg[t]--;}
void choose(int w){assert(on[w]);pick.push_back(w);chosenh[w/25]++;for(int t:place[w]){assert(uncovered[t]);uncovered[t]=0;}for(int q:conflicts[w])ban(q);if(uniform&&chosenh[w/25]==5)for(int q=25*(w/25);q<25*(w/25+1);q++)ban(q);}
void pop(int w,size_t old){while(undo.size()>old){int q=undo.back();undo.pop_back();on[q]=1;left[q/25]++;for(int t:place[q])deg[t]++;}for(int t:place[w])uncovered[t]=1;chosenh[w/25]--;pick.pop_back();}
bool dfs(){if(++nodes>cap){capped=1;return true;}if(pick.size()==120){leaves++;return !shape(pick);}int t=-1,best=6;for(int x=0;x<G;x++)if(uncovered[x]&&deg[x]<best){best=deg[x];t=x;if(!best)return false;if(best==1)break;}assert(t>=0);int forced=-1;if(uniform){for(int h=0;h<24;h++){if(chosenh[h]+left[h]<5)return false;if(chosenh[h]<5&&chosenh[h]+left[h]==5){for(int q=25*h;q<25*h+25;q++)if(on[q]){forced=q;break;}}}if(forced>=0){size_t old=undo.size();choose(forced);bool r=dfs();pop(forced,old);return r;}}
for(int w:inc[t])if(on[w]){size_t old=undo.size();choose(w);bool r=dfs();pop(w,old);if(r)return true;}return false;}
bool run(){choose(0);retained=dfs();return retained;}};
struct Pair{EP A,E;bool au,eu;array<array<int,25>,600> place{};array<vector<int>,600> inc,conflicts;array<int,600> deg{};array<uint8_t,600> on{},uncovered{};array<int,24> left{},res{};array<array<int,24>,24> q{};vector<int> pick,undo;long long nodes=0,leaves=0,uniform=0,shapes[4]={};bool bad=0;
Pair(EP A,EP E,bool au,bool eu):A(A),E(E),au(au),eu(eu){uncovered.fill(1);array<bool,600> ad{};vector<int> ed;for(int a:A)for(int b:A)if(a!=b)ad[gt[gi[a]][b]]=1;for(int a:E)for(int b:E)if(a!=b)ed.push_back(gt[a][gi[b]]);sort(ed.begin(),ed.end());ed.erase(unique(ed.begin(),ed.end()),ed.end());for(int m=0;m<G;m++){bool ok=1;for(int d:ed)if(ad[conj[m][d]]){ok=0;break;}if(!ok)continue;on[m]=1;left[m/25]++;int j=0;for(int a:A)for(int e:E){int t=gt[gt[a][m]][e];place[m][j++]=t;inc[t].push_back(m);deg[t]++;}auto T=place[m];sort(T.begin(),T.end());assert(adjacent_find(T.begin(),T.end())==T.end());}for(int m=0;m<G;m++)if(on[m]){auto&v=conflicts[m];for(int t:place[m])for(int x:inc[t])v.push_back(x);sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}if(au&&eu){res.fill(1);for(int h=0;h<24;h++)q[h][h]=1;}else if(eu){res.fill(5);for(int h=0;h<24;h++)for(int a:A)q[h][ht[a/25][h]]++;}else if(au){res.fill(5);for(int h=0;h<24;h++)for(int e:E)q[h][ht[h][e/25]]++;}else{res.fill(25);for(int h=0;h<24;h++)for(int a:A)for(int e:E)q[h][ht[ht[a/25][h]][e/25]]++;}}
void ban(int w){if(!on[w])return;on[w]=0;undo.push_back(w);left[w/25]--;for(int t:place[w])deg[t]--;}
void choose(int w){assert(on[w]);pick.push_back(w);for(int t:place[w]){assert(uncovered[t]);uncovered[t]=0;}for(int q:conflicts[w])ban(q);for(int k=0;k<24;k++){res[k]-=q[w/25][k];assert(res[k]>=0);}for(int h=0;h<24;h++)if(left[h]){bool ok=1;for(int k=0;k<24;k++)if(q[h][k]>res[k]){ok=0;break;}if(!ok)for(int w=25*h;w<25*h+25;w++)ban(w);}}
void pop(int w,size_t old){while(undo.size()>old){int q=undo.back();undo.pop_back();on[q]=1;left[q/25]++;for(int t:place[q])deg[t]++;}for(int t:place[w])uncovered[t]=1;for(int k=0;k<24;k++)res[k]+=q[w/25][k];pick.pop_back();}
bool feasible(){array<int,24> upper{};for(int h=0;h<24;h++)if(left[h]){int k=left[h];for(int j=0;j<24;j++)if(q[h][j])k=min(k,res[j]/q[h][j]);for(int j=0;j<24;j++)upper[j]+=k*q[h][j];}for(int j=0;j<24;j++)if(upper[j]<res[j])return false;return true;}
void report(){leaves++;array<int,24> n{};for(int m:pick)n[m/25]++;uniform+=all_of(n.begin(),n.end(),[](int x){return x==1;});vector<int> W,X;for(int m:pick){for(int e:E)W.push_back(gt[m][e]);for(int a:A)X.push_back(gi[gt[a][m]]);}int t=shape(W);if(!t)t=shape(X);shapes[t]++;if(!t){bad=1;cerr<<"BAD A";for(int a:A)cerr<<" "<<a;cerr<<" E";for(int e:E)cerr<<" "<<e;cerr<<" M";for(int m:pick)cerr<<" "<<m;cerr<<"\n";}}
void dfs(){nodes++;if(pick.size()==24){assert(all_of(res.begin(),res.end(),[](int x){return x==0;}));report();return;}int t=-1,best=601;for(int x=0;x<G;x++)if(uncovered[x]&&deg[x]<best){t=x;best=deg[x];if(!best)return;if(best==1)break;}if(!feasible())return;assert(t>=0);for(int w:inc[t])if(on[w]){size_t old=undo.size();choose(w);dfs();pop(w,old);if(bad)return;}}
};
void print(const Rec&r){cout<<r.rank<<" "<<r.unit<<" "<<r.full;for(int x:r.a)cout<<" "<<x;cout<<"\n";}
vector<Rec> read(string p){ifstream f(p);assert(f);vector<Rec> R;Rec r;while(f>>r.rank>>r.unit>>r.full){for(int&x:r.a)f>>x;assert(f);R.push_back(r);}return R;}
int main(int argc,char**argv){init();primecheck();string mode=argv[1];if(mode=="census"){int lo=stoi(argv[2]),hi=stoi(argv[3]);for(auto&r:census(lo,hi))print(r);}else if(mode=="screen"){auto R=read(argv[2]);int lo=stoi(argv[3]),hi=stoi(argv[4]);long long cap=stoll(argv[5]);long long nodes=0,leaves=0,kept=0,capped=0;for(int k=lo;k<hi;k++){auto&r=R[k];One x(r.a,r.unit,cap);if(x.run()){print(r);kept++;capped+=x.capped;}nodes+=x.nodes;leaves+=x.leaves;if(k%100==0)cerr<<"screen "<<k<<" nodes "<<nodes<<" leaves "<<leaves<<" kept "<<kept<<" capped "<<capped<<"\n";}cerr<<"SCREEN "<<lo<<" "<<hi<<" nodes "<<nodes<<" leaves "<<leaves<<" kept "<<kept<<" capped "<<capped<<"\n";}else if(mode=="pair"){auto R=read(argv[2]);int lo=stoi(argv[3]),hi=stoi(argv[4]);long long pairs=0,nodes=0,leaves=0,uniform=0,shape[4]={};for(int i=lo;i<hi;i++){auto a=R[i];for(int j=0;j<(int)R.size();j++){auto e=R[j];if(j<i)continue; // reverse/inverse lets unordered pairs suffice
if(a.unit&&e.unit&&support(a.a)<5&&support(e.a)<5)continue;for(int t=1;t<=4;t++){EP E;for(int k=0;k<5;k++)E[k]=gi[scale(e.a[k],t)];Pair x(a.a,E,a.unit,e.unit);x.dfs();assert(!x.bad);pairs++;nodes+=x.nodes;leaves+=x.leaves;uniform+=x.uniform;for(int q=0;q<4;q++)shape[q]+=x.shapes[q];}}if(i%10==0)cerr<<"pair "<<i<<" pairs "<<pairs<<" nodes "<<nodes<<" leaves "<<leaves<<" uniform "<<uniform<<"\n";}cerr<<"PAIR "<<lo<<" "<<hi<<" pairs "<<pairs<<" nodes "<<nodes<<" leaves "<<leaves<<" uniform "<<uniform<<" shapes";for(int x=0;x<4;x++)cerr<<" "<<shape[x];cerr<<"\n";}else assert(false);}
