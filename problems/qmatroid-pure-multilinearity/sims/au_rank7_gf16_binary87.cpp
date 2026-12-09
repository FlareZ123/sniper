// Exact common-GF(16)-scalar shortened-pencil obstruction, arbitrary F2-linear lifts.
// C++17; assertions enabled. Optional certificate output: ./check certs.tsv
#include <bits/stdc++.h>
using namespace std;
using Mask=__uint128_t;
constexpr int N=16,Q=4096,MOD=19;
int M[N][N],I[N],tr[N],xx[7],yy[7],k[7];
vector<int> G[7]; bool good[7][Q];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&N)a^=MOD;}return c;}
int scale(int a,int x){return M[a&15][x]|(M[(a>>4)&15][x]<<4)|(M[a>>8][x]<<8);}
int eval(int a,int p){int y=0;for(int j=0;j<3;j++)if(p>>(j+1)&1)y^=(a>>(4*j))&15;return y;}
set<int> E(int i){set<int>e;for(int j=0;j<7;j++)e.insert(M[xx[i]][yy[j]]^M[yy[i]][xx[j]]);assert(e.size()==4);return e;}
void init(){
 for(int a=0;a<N;a++)for(int b=0;b<N;b++){M[a][b]=mul(a,b);if(M[a][b]==1){assert(!I[a]);I[a]=b;}}for(int a=1;a<N;a++)assert(I[a]);
 for(int a=0;a<N;a++){int x=a,t=a;for(int j=1;j<4;j++){x=M[x][x];t^=x;}assert(t<2);tr[a]=t;}
 for(int i=1;i<8;i++){xx[i-1]=(i&1?1:0)^(i&4?2:0);yy[i-1]=(i&2?1:0)^(i&4?4:0);}
 for(int i=0;i<7;i++){
  auto e=E(i);set<int> R;for(int p:e)if(p)for(int s:e)if(s)R.insert(M[p][I[s]]);
  for(int a=1;a<Q;a++){bool ok=1;for(int p=1;p<N&&ok;p++)for(int s=p+1;s<N;s++)if(!R.count(M[p][I[s]])&&M[s][eval(a,p)]==M[p][eval(a,s)]){ok=0;break;}if(ok){G[i].push_back(a);good[i][a]=1;}}
  assert(G[i].size()==(i==2?120:780));
 }
 for(int i=3;i<7;i++)k[i]=M[xx[i]][I[xx[i]^yy[i]]];
 assert(k[3]==14&&k[4]==10&&k[5]==12&&k[6]==9);
}
vector<vector<int>> images(){
 set<vector<int>> cur{{0}};const int counts[]={1,120,805,345,13};
 for(int d=1;d<=4;d++){
  set<vector<int>> next;
  for(auto&S:cur)for(int a:G[2]){if(binary_search(S.begin(),S.end(),a))continue;bool ok=1;for(int s:S)if(!good[2][s^a]){ok=0;break;}if(ok){vector<int>T=S;for(int s:S)T.push_back(s^a);sort(T.begin(),T.end());next.insert(T);}}
  cur=move(next);assert(cur.size()==counts[d]);cout<<"D image dim="<<d<<" count="<<cur.size()<<"\n";
 }
 set<vector<int>> orb;
 for(auto&S:cur){vector<int>T=S;for(int a=2;a<N;a++){vector<int>U;for(int s:S)U.push_back(scale(s,a));sort(U.begin(),U.end());T=min(T,U);}orb.insert(T);}
 assert(orb.size()==9);cout<<"image scalar orbits="<<orb.size()<<"\n";
 return vector<vector<int>>(orb.begin(),orb.end());
}
// All scalar-part functionals use 96 independent binary variables.
// First 48: C at t=1,2,4,8 and p=2,4,8; next 48: D likewise.
Mask eq(int t,int p,int coef,int offset){Mask v=0;for(int j=0;j<4;j++)if(t>>j&1)for(int l=0;l<3;l++)if(p>>(l+1)&1)for(int h=0;h<4;h++)if(tr[M[coef][1<<h]])v^=Mask(1)<<(offset+12*j+4*l+h);return v;}
struct Con{int x,t,p,s,b;Mask form;};
vector<Con> cons;int dim2=0;
void build(){
 for(int x=0;x<7;x++){auto e=E(x);for(int t=1;t<N;t++)for(int p=1;p<N;p++)for(int s=p+1;s<N;s++){
  set<int>T;for(int a:e)for(int b:e)T.insert(M[t][M[s][a]^M[p][b]]);
  if(T.size()==16)continue;if(T.size()==4){dim2++;continue;}assert(T.size()==8);
  int b=0;for(int c=1;c<N;c++){bool ok=1;for(int z:T)if(tr[M[z][c]]){ok=0;break;}if(ok){assert(!b);b=c;}}assert(b);
  int u=M[yy[x]][t],v=M[xx[x]][t];Mask form=eq(u,p,M[s][b],0)^eq(u,s,M[p][b],0)^eq(v,p,M[s][b],48)^eq(v,s,M[p][b],48);
  cons.push_back({x,t,p,s,b,form});
 }}
 assert(cons.size()+dim2==4275);cout<<"codimension-one constraints="<<cons.size()<<" omitted codimension-two="<<dim2<<"\n";
}
// Exact augmented elimination with explicit XOR dependency (for certificates).
struct Row{Mask a=0;bitset<5000> dep;};
struct Sys{
 array<Row,96> piv;int rank=0;
 bool add(Mask a,int id,bitset<5000>&witness){
  Row r;r.a=(a<<1)|1;r.dep.set(id);
  while(r.a>1){uint64_t hi=r.a>>64;int h=hi?127-__builtin_clzll(hi):63-__builtin_clzll((uint64_t)r.a);assert(h>=1&&h<=96);if(piv[h-1].a){r.a^=piv[h-1].a;r.dep^=piv[h-1].dep;}else{piv[h-1]=r;rank++;return true;}}
  if(!r.a)return true;witness=r.dep;return false;
 }
};
uint64_t nd=0,okd=0,sols=0,nodes[4]={},disjoint=0,excluded=0;
map<int,int> witness_hist,rank_hist;
int D[16],A[16];vector<int>allow[16];bool member[16][Q];
ofstream cert;
void complete(){
 ++sols;int B[16];for(int t=0;t<N;t++)B[t]=A[t]^D[t];
 // A nonzero intersection yields u,v,w on one output L-line, rank <=4.
 for(int t=1;t<N;t++)for(int s=1;s<N;s++)if(A[t]==B[s])return;
 ++disjoint;Sys S;bitset<5000>witness;
 for(int id=0;id<(int)cons.size();id++){
  auto&C=cons[id];int u=M[yy[C.x]][C.t],v=M[xx[C.x]][C.t];int f=A[u]^B[v];
  if(M[C.s][eval(f,C.p)]!=M[C.p][eval(f,C.s)])continue;
  if(S.add(C.form,id,witness))continue;
  // Verify the explicit contradiction before accepting exclusion.
  Mask sum=0;int rhs=0;for(int i=0;i<(int)cons.size();i++)if(witness[i]){auto&c=cons[i];int g=A[M[yy[c.x]][c.t]]^B[M[xx[c.x]][c.t]];assert(M[c.s][eval(g,c.p)]==M[c.p][eval(g,c.s)]);sum^=c.form;rhs^=1;}
  assert(sum==0&&rhs==1);++excluded;witness_hist[witness.count()]++;rank_hist[S.rank]++;
  if(cert){for(int j=0;j<4;j++)cert<<A[1<<j]<<' ';for(int j=0;j<4;j++)cert<<D[1<<j]<<' ';cert<<witness.count();for(int i=0;i<(int)cons.size();i++)if(witness[i]){auto&c=cons[i];cert<<' '<<c.x<<' '<<c.t<<' '<<c.p<<' '<<c.s<<' '<<c.b;}cert<<'\n';}
  return;
 }
 assert(false&&"possible scalar completion survived linear equations");
}
void search(int i){
 if(i==4){complete();return;}
 int b=1<<i;for(int a:allow[b]){bool ok=true;for(int t=1;t<b;t++)if(!member[t^b][A[t]^a]){ok=false;break;}if(!ok)continue;for(int t=0;t<b;t++)A[t^b]=A[t]^a;nodes[i]++;search(i+1);}
}
void checkD(){
 ++nd;for(int t=1;t<N;t++){
  allow[t].clear();fill(member[t],member[t]+Q,false);
  for(int a:G[1]){if(!good[0][a^D[t]])continue;bool ok=1;for(int i=3;i<7;i++)if(!good[i][a^D[M[t][k[i]]]]){ok=0;break;}if(ok){allow[t].push_back(a);member[t][a]=true;}}
  if(allow[t].empty())return;
 }
 ++okd;search(0);
}
int main(int argc,char**argv){
 if(argc>1){cert.open(argv[1]);assert(cert);}
 init();build();auto sp=images();
 for(auto&S:sp){
  int a=S[1];uint64_t old=sols,oldd=okd,oldr=disjoint;
  for(int b:S)if(b&&b!=a)for(int c:S)if(c&&c!=a&&c!=b&&c!=(a^b))for(int d:S){
   if(d==0||d==a||d==b||d==c||d==(a^b)||d==(a^c)||d==(b^c)||d==(a^b^c))continue;
   for(int i=0;i<N;i++)D[i]=(i&1?a:0)^(i&2?b:0)^(i&4?c:0)^(i&8?d:0);checkD();
  }
  cout<<"image "<<a<<" goodD="<<okd-oldd<<" solutions="<<sols-old<<" disjoint="<<disjoint-oldr<<"\n";
 }
 cout<<"D="<<nd<<" goodD="<<okd<<" solutions="<<sols<<" nodes=";for(auto n:nodes)cout<<n<<",";cout<<"\n";
 cout<<"disjoint="<<disjoint<<" excluded="<<excluded<<" witness sizes=";for(auto[w,n]:witness_hist)cout<<w<<":"<<n<<",";cout<<" contradiction ranks=";for(auto[r,n]:rank_hist)cout<<r<<":"<<n<<",";cout<<"\n";
 assert(nd==12096&&okd==2712&&sols==107660&&disjoint==140&&excluded==140);
}
