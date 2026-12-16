// Exact balanced ternary rank-three cubic-head exclusion. GNU C++17; assertions enabled.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <cassert>
#include <set>
#include <map>
#include <cstdint>
using namespace std;
using Vec=uint16_t; using Mat=array<int,4>; using Space=array<Vec,13>;
int ad27[27][27],mul27[27][27],neg27[27],sq[27],chi[27],fr[2][27];
Vec ad[729][729],neg[729],sm[27][729],vfr[2][729],canon[729];
vector<Vec> proj; vector<array<int,4>> pplanes; vector<Vec> hlines;
int add(int a,int b){return ad27[a][b];} int mul(int a,int b){return mul27[a][b];} int sub(int a,int b){return add(a,neg27[b]);}
Vec lin(Mat A,Vec x){return add(mul(A[0],x%27),mul(A[1],x/27))+27*add(mul(A[2],x%27),mul(A[3],x/27));}
int det(Vec x,Vec y){return sub(mul(x%27,y/27),mul(x/27,y%27));}
void init(){for(int a=0;a<27;a++)for(int b=0;b<27;b++){int s=0,p=1;for(int j=0;j<3;j++,p*=3)s+=((a/p+b/p)%3)*p;ad27[a][b]=s;int c[5]={};for(int i=0,pi=1;i<3;i++,pi*=3)for(int j=0,pj=1;j<3;j++,pj*=3)c[i+j]+=(a/pi%3)*(b/pj%3);for(int i=4;i>=3;i--){c[i-2]+=c[i];c[i-3]+=2*c[i];}mul27[a][b]=c[0]%3+3*(c[1]%3)+9*(c[2]%3);}
for(int a=0;a<27;a++){neg27[a]=add(a,a);sq[a]=mul(a,a);fr[0][a]=mul(sq[a],a);}for(int a=0;a<27;a++){fr[1][a]=fr[0][fr[0][a]];chi[a]=a?2:0;}for(int a=1;a<27;a++)chi[sq[a]]=1;assert(chi[2]==2);
for(int x=0;x<729;x++){for(int y=0;y<729;y++)ad[x][y]=add(x%27,y%27)+27*add(x/27,y/27);for(int a=0;a<27;a++)sm[a][x]=mul(a,x%27)+27*mul(a,x/27);neg[x]=sm[2][x];canon[x]=min(x,(int)neg[x]);if(x&&x==canon[x])proj.push_back(x);for(int f=0;f<2;f++)vfr[f][x]=fr[f][x%27]+27*fr[f][x/27];}
assert(proj.size()==364); for(int t=0;t<27;t++)hlines.push_back(1+27*t);hlines.push_back(27);
vector<int> pp;for(int x=1;x<27;x++)if(x<neg27[x])pp.push_back(x);set<array<int,4>> ss;for(int x:pp)for(int y:pp)if(x!=y){array<int,4>a{min(x,neg27[x]),min(y,neg27[y]),min(add(x,y),neg27[add(x,y)]),min(sub(x,y),neg27[sub(x,y)])};sort(a.begin(),a.end());ss.insert(a);}for(auto a:ss)pplanes.push_back(a);assert(pplanes.size()==13);
}
vector<Mat> types(){vector<Mat> out;set<int> seen;for(int a=0;a<27;a++)if(!seen.count(a)){out.push_back({a,0,0,a});for(int s=1;s<=2;s++)for(int c=0;c<9;c++)seen.insert(add(mul(s,a),c));}assert(seen.size()==27);seen.clear();for(int a=0;a<27;a++)if(!seen.count(a)){out.push_back({a,1,0,a});for(int s=1;s<=2;s++)for(int c=0;c<9;c++)seen.insert(add(mul(s,a),c));}assert(seen.size()==27);
set<pair<int,int>> pairs;for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)if(!pairs.count({a,b})){out.push_back({a,0,0,b});for(int s=1;s<=2;s++)for(int c=0;c<9;c++){int x=add(mul(s,a),c),y=add(mul(s,b),c);pairs.insert({min(x,y),max(x,y)});}}assert(pairs.size()==351);pairs.clear();for(int t=0;t<27;t++)for(int d=1;d<27;d++){bool irr=true;for(int x=0;x<27;x++)if(add(sub(mul(x,x),mul(t,x)),d)==0){irr=false;break;}if(!irr||pairs.count({t,d}))continue;out.push_back({0,neg27[d],1,t});for(int s=1;s<=2;s++)for(int c=0;c<9;c++)pairs.insert({add(mul(s,t),mul(2,c)),add(add(d,mul(mul(s,t),c)),mul(c,c))});}assert(pairs.size()==351);return out;}
vector<Mat> mats;
int counts[729*729]; vector<int> touched;
#include <numeric>
#include <chrono>
using Word=uint64_t;
constexpr int NC=531441,NW=(NC+63)/64;
int inv27[27],primitive;
Mat eye{1,0,0,1};
Mat mscale(int s,Mat A){for(int &x:A)x=mul(s,x);return A;}
Mat madd(Mat A,Mat B){for(int i=0;i<4;i++)A[i]=add(A[i],B[i]);return A;}
Mat mmul(Mat A,Mat B){return {add(mul(A[0],B[0]),mul(A[1],B[2])),add(mul(A[0],B[1]),mul(A[1],B[3])),add(mul(A[2],B[0]),mul(A[3],B[2])),add(mul(A[2],B[1]),mul(A[3],B[3]))};}
int mdet(Mat A){return sub(mul(A[0],A[3]),mul(A[1],A[2]));}
Mat minv(Mat A){int d=mdet(A);assert(d);return mscale(inv27[d],{A[3],neg27[A[1]],neg27[A[2]],A[0]});}
Mat mfrob(Mat A){for(int &x:A)x=fr[0][x];return A;}
Mat mpow(Mat A,int n){Mat B=eye;while(n){if(n%2)B=mmul(B,A);A=mmul(A,A);n/=2;}return B;}
int index(Mat A){return ((A[0]*27+A[1])*27+A[2])*27+A[3];}
vector<Mat> generators(Mat M){if(M[1]==0&&M[2]==0){if(M[0]==M[3])return {{primitive,0,0,1},{1,1,0,1},{0,1,1,0}};return {{primitive,0,0,1},{1,0,0,primitive}};}if(M[2]==0){assert(M[0]==M[3]&&M[1]==1);return {mscale(primitive,eye),{1,1,0,1},{1,3,0,1},{1,9,0,1}};}
for(int a=0;a<27;a++)for(int b=1;b<27;b++){Mat S=madd(mscale(a,eye),mscale(b,M));if(mpow(S,728)==eye&&mpow(S,364)!=eye&&mpow(S,104)!=eye&&mpow(S,56)!=eye)return {S};}assert(false);return {};}
vector<int> orbits(Mat M){vector<pair<Mat,Mat>> gs;for(Mat S:generators(M)){assert(mmul(M,S)==mmul(S,M));gs.push_back({S,mfrob(minv(S))});}vector<int> reps,q;vector<unsigned char> seen(NC);for(int i=0;i<NC;i++)if(!seen[i]){reps.push_back(i);q.clear();q.push_back(i);seen[i]=1;for(size_t j=0;j<q.size();j++)for(auto [S,T]:gs){int k=index(mmul(mmul(S,mats[q[j]]),T));if(!seen[k]){seen[k]=1;q.push_back(k);}}}return reps;}
vector<array<unsigned char,28>> nval;
vector<Word> rmask;
bool invertible[27][27][27];
vector<int> al[27][27];
void initfull(){for(int a=1;a<27;a++)for(int b=1;b<27;b++)if(mul(a,b)==1)inv27[a]=b;for(int a=2;a<27;a++){int x=1,c=0;do{x=mul(x,a);c++;}while(x!=1);if(c==26){primitive=a;break;}}assert(primitive);
for(int a=0;a<27;a++)for(int b=0;b<27;b++)for(int c=0;c<27;c++){bool ok=true;for(int z=1;z<27;z++)if(z<neg27[z]&&add(add(mul(a,z),mul(b,fr[0][z])),mul(c,fr[1][z]))==0){ok=false;break;}invertible[a][b][c]=ok;if(ok)al[a][b].push_back(c);}int ninv=0;for(int a=0;a<27;a++)for(int b=0;b<27;b++)ninv+=al[a][b].size();assert(ninv==11232);
nval.resize(NC);rmask.assign((size_t)28*27*NW,0);for(int a=0;a<27;a++)for(int b=0;b<27;b++)for(int c=0;c<27;c++)for(int d=0;d<27;d++)mats.push_back({a,b,c,d});assert(mats.size()==NC);for(int n=0;n<NC;n++)for(int j=0;j<28;j++){Vec z=hlines[j];nval[n][j]=det(z,lin(mats[n],vfr[0][z]));int r=det(z,lin(mats[n],vfr[1][z]));rmask[((size_t)j*27+r)*NW+n/64]|=Word(1)<<(n%64);}}
// Full pencil incidence check; all nonzero inputs have distinct supports.
bool starsfull(Mat M,Mat N,Mat R){touched.clear();for(int x:proj){Vec y=sm[3][x],z=ad[ad[lin(M,x)][lin(N,vfr[0][x])]][lin(R,vfr[1][x])];Vec vals[27];for(int c=0;c<3;c++)for(int b=0;b<3;b++)for(int a=0;a<3;a++)vals[a+3*b+9*c]=canon[ad[ad[sm[a][x]][sm[b][y]]][sm[c][z]]];for(auto pl:pplanes){int p=729,q=729;for(int i:pl){int v=vals[i];if(v<p){q=p;p=v;}else if(v<q)q=v;}assert(p>0&&q<729&&p<q);int k=p*729+q;if(!counts[k])touched.push_back(k);counts[k]++;}}
bool ok=true;for(int k:touched){int c=counts[k];if(c!=1&&c!=4&&c!=13)ok=false;counts[k]=0;}return ok;}
vector<array<Mat,3>> survivors;
long long totalOrbits=0,totalLocal=0,totalScalar=0,totalPass=0;
void run(int i,Mat M){auto start=chrono::steady_clock::now();auto ns=orbits(M);array<int,28>a;for(int j=0;j<28;j++)a[j]=det(hlines[j],lin(M,hlines[j]));vector<Word> masks((size_t)28*27*NW);for(int j=0;j<28;j++)for(int b=0;b<27;b++){Word *dst=&masks[((size_t)j*27+b)*NW];for(int c:al[a[j]][b]){const Word*src=&rmask[((size_t)j*27+c)*NW];for(int w=0;w<NW;w++)dst[w]|=src[w];}}
long long local=0,pass=0,scalar=0;int done=0;for(int n:ns){array<int,28> order; iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int j,int k){return al[a[j]][nval[n][j]].size()<al[a[k]][nval[n][k]].size();});if(al[a[order[0]]][nval[n][order[0]]].empty())continue;const Word *ptr[28];for(int j=0;j<28;j++){int k=order[j];ptr[j]=&masks[((size_t)k*27+nval[n][k])*NW];}
for(int w=0;w<NW;w++){Word bits=ptr[0][w]&ptr[1][w]&ptr[2][w]&ptr[3][w];for(int k=4;k<28&&bits;k++)bits&=ptr[k][w];while(bits){int r=w*64+__builtin_ctzll(bits);bits&=bits-1;assert(r<NC);local++;if(n==0&&r==0){scalar++;continue;}if(starsfull(M,mats[n],mats[r])){pass++;survivors.push_back({M,mats[n],mats[r]});cout<<i;for(int z:M)cout<<" "<<z;for(int z:mats[n])cout<<" "<<z;for(int z:mats[r])cout<<" "<<z;cout<<endl;}}}done++;if(done%200==0)cerr<<"progress "<<i<<" "<<done<<"/"<<ns.size()<<" local="<<local<<" pass="<<pass<<endl;}
totalOrbits+=ns.size();totalLocal+=local;totalScalar+=scalar;totalPass+=pass;cerr<<"FULL "<<i<<" M=";for(int z:M)cerr<<z<<",";cerr<<" N-orbits="<<ns.size()<<" viable-N="<<done<<" no-eigen="<<local<<" scalar="<<scalar<<" stars="<<pass<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
namespace partner {
using Word=uint64_t; constexpr int WN=(729*729+63)/64;
using Pair=array<Vec,2>; using Basis=array<Pair,6>;
int tr[27]; vector<Space> supports; vector<vector<int>> inc(729);
vector<Word> good; vector<Pair> cand[6]; Pair im[729]; Basis cols;
long long nodes[7],checks=0,wins=0,repeatfail=0;
int powers[6]={1,3,9,27,81,243};
int trace(int x){return add(add(x,fr[0][x]),fr[1][x]);}
int pairing(Vec x,Vec y){return tr[add(mul(x%27,y%27),mul(x/27,y/27))];}
Vec evalU(Mat M,Mat N,Mat R,Vec x){return ad[ad[lin(M,x)][lin(N,vfr[0][x])]][lin(R,vfr[1][x])];}
Space space(Vec a,Vec b,Vec c){Space s;int k=0;for(int z=1;z<27;z++)if(z<neg27[z]){s[k++]=canon[ad[ad[sm[z%3][a]][sm[z/3%3][b]]][sm[z/9][c]]];}sort(s.begin(),s.end());assert(s[0]>0&&adjacent_find(s.begin(),s.end())==s.end());return s;}
bool allowed(Vec x,Vec p,Vec q){checks++;int k=p*729+q;return (good[(size_t)canon[x]*WN+k/64]>>(k%64))&1;}
void setup(Mat M,Mat N,Mat R){for(int a=0;a<27;a++){tr[a]=trace(a);assert(tr[a]<3);}supports.clear();for(auto&v:inc)v.clear();good.assign((size_t)729*WN,0);set<Space> unique;for(int z:proj){Vec a=z,b=sm[3][z],c=evalU(M,N,R,z);Space s;int k=0;for(int w:proj)if(!pairing(a,w)&&!pairing(b,w)&&!pairing(c,w))s[k++]=w;assert(k==13&&unique.insert(s).second);int j=supports.size();supports.push_back(s);for(int w:s)inc[w].push_back(j);}
assert(supports.size()==364);for(int w:proj){assert(inc[w].size()==13);for(int i:inc[w])for(int p:supports[i])if(p!=w)for(int q:supports[i])if(q!=w&&q!=p&&q!=canon[ad[w][p]]&&q!=canon[ad[w][neg[p]]])for(int a=1;a<3;a++)for(int b=1;b<3;b++){int v=sm[a][p]*729+sm[b][q];good[(size_t)w*WN+v/64]|=Word(1)<<(v%64);}}
for(int d=0;d<6;d++){cand[d].clear();int x=powers[d];for(int p=0;p<729;p++)for(int q=0;q<729;q++)if(allowed(x,p,q))cand[d].push_back({(Vec)p,(Vec)q});assert(cand[d].size()==5616);}checks=0;}
void leaf(){set<Space> ss;for(int x:proj){auto s=space(x,im[x][0],im[x][1]);if(!ss.insert(s).second){repeatfail++;return;}}assert(ss.size()==364);wins++;cout<<"PARTNER";for(int j=0;j<6;j++)cout<<" "<<cols[j][0]<<" "<<cols[j][1];cout<<endl;}
void dfs(int d){nodes[d]++;if(d==6){leaf();return;}int e=powers[d];for(auto [p,q]:cand[d]){bool ok=true;for(int v=1;v<e;v++)if(!allowed(e+v,ad[p][im[v][0]],ad[q][im[v][1]])){ok=false;break;}if(!ok)continue;cols[d]={p,q};for(int v=0;v<e;v++){im[e+v]={ad[p][im[v][0]],ad[q][im[v][1]]};im[2*e+v]={ad[neg[p]][im[v][0]],ad[neg[q]][im[v][1]]};}dfs(d+1);}}

void run(Mat M,Mat N,Mat R){fill(nodes,nodes+7,0);checks=wins=repeatfail=0;setup(M,N,R);int k=0;for(int i:inc[1]){Vec p=0,q=0;for(int y:supports[i])if(y!=1){p=y;break;}for(int y:supports[i])if(y!=1&&y!=p&&y!=canon[ad[1][p]]&&y!=canon[ad[1][neg[p]]]){q=y;break;}assert(p&&q&&allowed(1,p,q));cols[0]={p,q};im[1]={p,q};im[2]={neg[p],neg[q]};dfs(1);k++;}assert(k==13&&wins==0);cout<<"PARTNER CHECK nodes=";for(int d=1;d<=6;d++)cout<<nodes[d]<<",";cout<<" wins="<<wins<<" repeat="<<repeatfail<<" checks="<<checks<<endl;}
}

int main(){init();initfull();auto ms=types();assert(ms.size()==56);for(int i=0;i<56;i++)run(i,ms[i]);assert(totalOrbits==82410&&totalLocal==615948&&totalScalar==26&&totalPass==8&&survivors.size()==8);cout<<"CENSUS orbits="<<totalOrbits<<" no-eigen="<<totalLocal<<" scalar="<<totalScalar<<" star="<<totalPass<<endl;for(auto a:survivors)partner::run(a[0],a[1],a[2]);cout<<"PASS all"<<endl;}
