#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <bitset>
using namespace std;using U=unsigned;
const int N=7,M=512;int labels[N];U active[N];struct State{U sm[N],hp[15];};vector<State> st[N];
using Pair=array<U,2>;vector<Pair> edges[N][N][M][M];
vector<Pair> make_edge(int i,int j,int a,int b){auto &A=st[i][a],&B=st[j][b];U common=active[i]&active[j],so=A.sm[j]|B.sm[i];assert(!(so&~common));U left=common&~so;vector<Pair> out;for(U x:A.hp)if(!(x&so))for(U y:B.hp)if(!(y&so)&&((x|y)&common)==left)out.push_back({x,y});return out;}
// A shared predicate: every local triple uses the same three point-equivalence tests.
bool valid(int i,int j,int k,int a,int b,int c,Pair x,Pair y,Pair z){
 auto &A=st[i][a],&B=st[j][b],&C=st[k][c];
 U di=active[i]^A.sm[j]^A.sm[k],dj=active[j]^B.sm[i]^B.sm[k],dk=active[k]^C.sm[i]^C.sm[j];
 bool eqi=x[0]==y[0],eqj=x[1]==z[0],eqk=y[1]==z[1];
 if((eqi&&(B.sm[i]&C.sm[i]))||(eqj&&(A.sm[j]&C.sm[j]))||(eqk&&(A.sm[k]&B.sm[k])))return false;
 return eqi==(z[0]==dj)&&eqi==(z[1]==dk)&&eqj==(y[0]==di)&&eqj==(y[1]==dk)&&eqk==(x[0]==di)&&eqk==(x[1]==dj);
}
bool tr_ok(int i,int j,int k,int a,int b,int c){auto &ij=edges[i][j][a][b],&ik=edges[i][k][a][c],&jk=edges[j][k][b][c];for(auto x:ij)for(auto y:ik)for(auto z:jk)if(valid(i,j,k,a,b,c,x,y,z))return true;return false;}
using D=bitset<M>;D compat[N][N][M];vector<uint8_t> cache[N][N][N];int chosen[N];long long nodes=0,leaves=0,checks=0,passed=0;
bool gettri(int i,int j,int k,int a,int b,int c){auto &z=cache[i][j][k][(a*st[j].size()+b)*st[k].size()+c];if(z)return z==2;checks++;bool ok=tr_ok(i,j,k,a,b,c);z=ok?2:1;passed+=ok;return ok;}
// Exact shared choice of each edge across all triangles.
const int E=N*(N-1)/2;
struct Constraint{array<int,3> e;vector<array<int,3>> tuples;};
long long sharednodes=0,sharedleaves=0;
bool shared(bool complete){
 int ei[N][N];vector<Pair> ed[E];int m=0;
 for(int i=0;i<N;i++)if(chosen[i]>=0)for(int j=i+1;j<N;j++)if(chosen[j]>=0){ei[i][j]=ei[j][i]=m;ed[m++]=edges[i][j][chosen[i]][chosen[j]];}
 vector<Constraint> cs;
 for(int i=0;i<N;i++)if(chosen[i]>=0)for(int j=i+1;j<N;j++)if(chosen[j]>=0)for(int k=j+1;k<N;k++)if(chosen[k]>=0){
  Constraint con{{ei[i][j],ei[i][k],ei[j][k]}, {}};auto &ij=ed[con.e[0]],&ik=ed[con.e[1]],&jk=ed[con.e[2]];
  for(int a=0;a<(int)ij.size();a++)for(int b=0;b<(int)ik.size();b++)for(int c=0;c<(int)jk.size();c++)if(valid(i,j,k,chosen[i],chosen[j],chosen[k],ij[a],ik[b],jk[c]))con.tuples.push_back({a,b,c});
  assert(!con.tuples.empty());cs.push_back(move(con));
 }
 using ED=bitset<225>;array<ED,E> dom;for(int e=0;e<m;e++)for(int a=0;a<(int)ed[e].size();a++)dom[e].set(a);
 auto solve=[&](auto&&self,array<ED,E> d)->bool{
  sharednodes++;
  bool change=true;while(change){change=false;for(auto&c:cs){array<ED,3> sup;for(auto t:c.tuples)if(d[c.e[0]][t[0]]&&d[c.e[1]][t[1]]&&d[c.e[2]][t[2]])for(int j=0;j<3;j++)sup[j].set(t[j]);
   for(int j=0;j<3;j++){int e=c.e[j];if(sup[j].none())return false;if(sup[j]!=d[e]){d[e]=sup[j];change=true;}}}}
  if(!complete)return true;int e=-1;for(int j=0;j<m;j++)if(d[j].count()>1&&(e<0||d[j].count()<d[e].count()))e=j;
  if(e<0){sharedleaves++;return true;}
  for(int a=0;a<(int)ed[e].size();a++)if(d[e][a]){auto sub=d;sub[e].reset();sub[e].set(a);if(self(self,sub))return true;}return false;
 };
 return solve(solve,dom);
}
void dfs(array<D,N> dom,int depth){nodes++;if(depth==N){leaves++;if(shared(true))cout<<"RELAXED WITNESS\n";return;}
 int i=-1;for(int j=0;j<N;j++)if(chosen[j]<0&&(i<0||dom[j].count()<dom[i].count()))i=j;assert(i>=0);
 for(int a=0;a<(int)st[i].size();a++)if(dom[i][a]){auto sub=dom;chosen[i]=a;bool ok=true;
 for(int j=0;j<N&&ok;j++)if(chosen[j]<0){sub[j]&=compat[i][j][a];if(sub[j].none())ok=false;}
 for(int j=0;j<N&&ok;j++)if(j!=i&&chosen[j]>=0)for(int k=0;k<N&&ok;k++)if(chosen[k]<0){int is[3]={i,j,k};sort(is,is+3);for(int b=0;b<(int)st[k].size();b++)if(sub[k][b]){int v[3];for(int t=0;t<3;t++)v[t]=is[t]==k?b:chosen[is[t]];if(!gettri(is[0],is[1],is[2],v[0],v[1],v[2]))sub[k].reset(b);}if(sub[k].none())ok=false;}
 if(ok&&depth>=3&&depth<N-1)ok=shared(false);if(ok)dfs(sub,depth+1);chosen[i]=-1;}
}
int main(){U labelmask=0;for(int i=0;i<N;i++){cin>>labels[i];labelmask|=1u<<labels[i];for(int p=1;p<16;p++)if(__builtin_parity(labels[i]&p))active[i]|=1u<<p;}for(int i=0;i<N;i++){int n;cin>>n;assert(n>0&&n<=M);st[i].resize(n);for(auto&s:st[i]){for(int j=0;j<N;j++)if(i!=j)cin>>s.sm[j];for(auto&u:s.hp)cin>>u;}chosen[i]=-1;}
 long long ne=0;for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j)for(int a=0;a<(int)st[i].size();a++)for(int b=0;b<(int)st[j].size();b++){edges[i][j][a][b]=make_edge(i,j,a,b);int n=edges[i][j][a][b].size();ne+=n;if(n)compat[i][j][a].set(b);}
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++)cache[i][j][k].resize(st[i].size()*st[j].size()*st[k].size());
 array<D,N> dom;for(int i=0;i<N;i++)for(int a=0;a<(int)st[i].size();a++)dom[i].set(a);int fixed,nrep;cin>>fixed>>nrep;assert(fixed>=0&&fixed<N&&nrep>0);dom[fixed].reset();for(int k=0;k<nrep;k++){int r;cin>>r;assert(r>=0&&r<(int)st[fixed].size());dom[fixed].set(r);}dfs(dom,0);
 cout<<"orbit "<<labelmask<<" edge choices "<<ne<<" nodes "<<nodes<<" checks "<<checks<<" passed "<<passed<<" leaves "<<leaves<<" sharednodes "<<sharednodes<<" sharedleaves "<<sharedleaves<<"\n";
 if(labelmask==382){assert(ne==12698040&&nodes==32142&&checks==26727983&&passed==16657673&&sharednodes==46818&&leaves==0&&sharedleaves==0);cout<<"PASS\n";}
 if(labelmask==5546){assert(ne==6155016&&nodes==152117&&checks==29371981&&passed==19973081&&sharednodes==649032&&leaves==0&&sharedleaves==0);cout<<"PASS\n";}
}
