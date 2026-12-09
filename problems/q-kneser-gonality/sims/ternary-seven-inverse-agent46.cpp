// g++ -O3 -std=c++17 ternary-seven-inverse-agent46.cpp -o check
// ./check KIND PLACEMENT, KIND=0..5, PLACEMENT=0..2
// ./check 6 0 I J for distinct I,J in 1..6 (generalized twisted fields)
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <set>
using namespace std;
constexpr int N=2187,K=7; const int p3[K+1]={1,3,9,27,81,243,729,2187};
using V=uint16_t; using Mat=array<V,K>;
static uint8_t dig[N][K]; static V addt[N][N],negt[N],frob[N],linv[N][N];
static V f[N],label[N],g[N];
V add(V a,V b){return addt[a][b];} V neg(V a){return negt[a];} V scale(V a,int c){return c==0?0:c==1?a:neg(a);}
int mulfield(int a,int b){int c[13]={}; for(int i=0;i<K;i++)for(int j=0;j<K;j++)c[i+j]+=dig[a][i]*dig[b][j]; for(int i=12;i>=7;i--){int z=c[i]%3;c[i-7]+=z;c[i-5]+=2*z;} int r=0;for(int i=0;i<K;i++)r+=(c[i]%3)*p3[i];return r;}
int powfield(int a,int n){int b=1;for(;n;n>>=1,a=mulfield(a,a))if(n&1)b=mulfield(b,a);return b;}
V applymat(const Mat& m,int x){int a=0;for(int i=0;i<K;i++)a=add(a,scale(m[i],dig[x][i]));return a;}
int trace(int x){int t=0;for(int j=0;j<K;j++){t=add(t,x);x=frob[x];}assert(t<3);return t;}
V projective(V x){return min(x,neg(x));}
pair<V,V> canon(V a,V b){array<V,4> z{projective(a),projective(b),projective(add(a,b)),projective(add(a,neg(b)))};sort(z.begin(),z.end());return {z[0],z[1]};}
struct Space{Mat piv{};array<V,81> els{};int r=0,n=1; V reduce(V x)const{for(int j=0;j<K;j++)if(dig[x][j]&&piv[j])x=add(x,scale(piv[j],3-dig[x][j]));return x;}
 bool contains(V x)const{return reduce(x)==0;}
 // Return 0 if already contained, 1 if added, -1 if rank would exceed 4.
 int extend(V x){V y=reduce(x);if(!y)return 0;if(r==4)return -1;int j=0;while(!dig[y][j])j++;piv[j]=scale(y,dig[y][j]);r++;int old=n;for(int i=0;i<old;i++){els[n++]=add(els[i],x);els[n++]=add(els[i],neg(x));}assert(n==p3[r]);return 1;}
 uint64_t key()const{Mat z=piv;for(int j=K-1;j>=0;j--)if(z[j])for(int i=0;i<j;i++)if(z[i]&&dig[z[i]][j])z[i]=add(z[i],scale(z[j],3-dig[z[i]][j]));uint64_t t=0;for(int i=0;i<K;i++)if(z[i])t=t*N+z[i];return t;}
};
static long long seeds=0,closures[5]={},extensions=0,candidate_count=0;static set<uint64_t> visited;
static vector<V> dirs,small_dirs;
static int x0,y0,anchor,base_label;
static bool witness=false;
bool closure(Space &U,V seed){int old=U.n;if(U.extend(seed)<0)return false;for(int j=old;j<U.n;j++)if(U.extend(g[U.els[j]])<0)return false;return true;}
// All previous elements in U were already closed; extension adds a new coset and closes it.
void testfull(const Space& U){candidate_count++;assert(U.r==4);for(int i=0;i<U.n;i++)assert(U.contains(g[U.els[i]]));if(U.contains(anchor))return; // original vertical low, already excluded universally
 vector<V> labs;for(int i=0;i<U.n;i++){int a=label[add(anchor,U.els[i])];assert(a);labs.push_back(a);}
 vector<V> good;for(int z=0;z<N;z++){int a=linv[base_label][z];bool ok=true;for(int l:labs)if(!U.contains(add(linv[l][z],neg(a)))){ok=false;break;}if(ok)good.push_back(z);}
 assert(good.size()>=9);if(good.size()>=27){witness=true;cout<<"WITNESS x="<<x0<<" y="<<y0<<" anchor="<<anchor<<" U piv=";for(int v:U.piv)cout<<v<<",";cout<<" good=";for(int v:good)cout<<v<<",";cout<<"\n"<<flush;}
}
void traverse(Space U,V seed){if(witness)return;if(!closure(U,seed))return;auto key=U.key();if(!visited.insert(key).second)return;closures[U.r]++;if(U.r==4){testfull(U);return;}for(V v:dirs)if(!U.contains(v)){extensions++;traverse(U,v);if(witness)return;}}
int main(int argc,char**argv){int kind=argc>1?atoi(argv[1]):4,tp=argc>2?atoi(argv[2]):0;int ti=argc>3?atoi(argv[3]):0,tj=argc>4?atoi(argv[4]):0;assert(kind>=0&&kind<=6&&tp>=0&&tp<=2);if(kind==6)assert(tp==0&&ti>=1&&ti<=6&&tj>=1&&tj<=6&&ti!=tj);
 for(int a=0;a<N;a++){int x=a,z=0;for(int i=0;i<K;i++){dig[a][i]=x%3;x/=3;z+=((3-dig[a][i])%3)*p3[i];}negt[a]=z;}
 for(int a=0;a<N;a++)for(int b=0;b<N;b++){int s=0;for(int i=0;i<K;i++)s+=((dig[a][i]+dig[b][i])%3)*p3[i];addt[a][b]=s;}
 for(int a=0;a<N;a++){frob[a]=powfield(a,3);if(a)assert(powfield(a,N-1)==1);if(a&&a<neg(a)){dirs.push_back(a);if(a<81)small_dirs.push_back(a);}}
 assert(dirs.size()==1093&&small_dirs.size()==40);
 // Trace pairing dual basis to the polynomial basis.
 Mat dual{};for(int j=0;j<K;j++){for(int z=0;z<N;z++){bool ok=true;for(int i=0;i<K;i++)if(trace(mulfield(p3[i],z))!=(i==j)){ok=false;break;}if(ok){dual[j]=z;break;}}assert(dual[j]);}
 auto baseprod=[&](int x,int y){if(kind==6)return int(add(mulfield(x,y),mulfield(powfield(x,p3[ti]),powfield(y,p3[tj]))));int h=kind==0?0:kind<=3?kind:2;int m=mulfield(x,powfield(y,p3[h])),n=mulfield(y,powfield(x,p3[h]));int z=add(m,n);if(kind>=4){int a=mulfield(powfield(x,3),powfield(y,3)),b=mulfield(x,y);z=add(z,b);z=add(z,kind==4?neg(a):a);}return z;};
 // Build original columns and trace-adjoint columns.
 static Mat orig[N],adj[N];for(int a=0;a<N;a++)for(int j=0;j<K;j++)orig[a][j]=baseprod(a,p3[j]);
 for(int a=0;a<N;a++)for(int j=0;j<K;j++){int z=0;for(int i=0;i<K;i++)z=add(z,scale(dual[i],trace(mulfield(orig[a][i],p3[j]))));adj[a][j]=z;}
 for(int a=1;a<N;a++){bool seen[N]={};Mat m{};for(int j=0;j<K;j++)m[j]=tp==0?orig[a][j]:tp==1?adj[a][j]:applymat(adj[p3[j]],a);for(int x=0;x<N;x++){int y=applymat(m,x);assert(!seen[y]);seen[y]=true;linv[a][y]=x;}}
 // Six-dimensional Frobenius-invariant trace-zero space.
 Mat H{};int h=0;array<bool,N> in{};in[0]=true;vector<V> Hspan{0};for(int a=1;a<N;a++)if(trace(a)==0&&!in[a]){H[h++]=a;int sz=Hspan.size();for(int j=0;j<sz;j++){for(int c=1;c<3;c++){int z=add(Hspan[j],scale(a,c));Hspan.push_back(z);in[z]=true;}}}assert(h==6&&Hspan.size()==729);
 vector<pair<V,V>> pairs;int all=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){vector<int> xs{p3[i]},ys{p3[j]};for(int a=i+1;a<6;a++)if(a!=j){int sz=xs.size();for(int b=0;b<sz;b++){xs.push_back(xs[b]+p3[a]);xs.push_back(xs[b]+2*p3[a]);}}for(int a=j+1;a<6;a++){int sz=ys.size();for(int b=0;b<sz;b++){ys.push_back(ys[b]+p3[a]);ys.push_back(ys[b]+2*p3[a]);}}for(int x:xs)for(int y:ys){all++;V a=applymat(H,x),b=applymat(H,y);auto p=canon(a,b),minp=p;for(int r=1;r<7;r++){a=frob[a];b=frob[b];minp=min(minp,canon(a,b));}if(p==minp)pairs.push_back(p);}}assert(all==11011&&pairs.size()==1573);
 vector<V> anchors;for(int a=1;a<N;a++)if(a<neg(a)){int wt=0;for(int j=0;j<K;j++)wt+=(dig[a][j]!=0);if(wt<=3)anchors.push_back(a);}assert(anchors.size()==189);
 int done=0;for(auto [x,y]:pairs){x0=x;y0=y;bool seen[N]={};for(int a=0;a<N;a++){int v=linv[a][x];assert(!seen[v]);seen[v]=true;label[v]=a;f[v]=linv[a][y];}for(int v:anchors){anchor=v;base_label=label[v];assert(base_label);int fv=f[v];for(int t=0;t<N;t++)g[t]=add(f[add(v,t)],neg(fv));visited.clear();Space empty;for(int u:small_dirs){seeds++;traverse(empty,u);if(witness)break;}if(witness)break;}done++;if(done%100==0||witness)cout<<"kind="<<kind<<" tp="<<tp<<" done="<<done<<" seeds="<<seeds<<" closed="<<closures[1]<<","<<closures[2]<<","<<closures[3]<<","<<closures[4]<<" candidates="<<candidate_count<<" ext="<<extensions<<"\n"<<flush;if(witness)break;}
 assert(done==1573&&seeds==11891880&&!witness&&candidate_count==0&&closures[1]==0&&closures[3]==0&&closures[4]==0);
 const int expected[2][3]={{118,116,102},{108,121,107}};assert(closures[2]==(kind==4||kind==5?expected[kind-4][tp]:0));assert(extensions==closures[2]*1089);
 cout<<"FINAL kind="<<kind<<" ti="<<ti<<" tj="<<tj<<" tp="<<tp<<" pairs="<<done<<" seeds="<<seeds<<" closed="<<closures[1]<<","<<closures[2]<<","<<closures[3]<<","<<closures[4]<<" candidates="<<candidate_count<<" ext="<<extensions<<" witness="<<witness<<"\n";
}
