#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
using namespace std;using U=unsigned;
const int N=9;int labels[N];U active[N];struct State{U sm[N],hp[15];};vector<State> st[N];
using Pair=array<U,2>;vector<Pair> edges[N][N][16][16];
// Ordered edge: first coordinate is heavy point at i, second at j.
vector<Pair> make_edge(int i,int j,int a,int b){auto &A=st[i][a],&B=st[j][b];U common=active[i]&active[j],so=A.sm[j]|B.sm[i];assert(!(so&~common));U left=common&~so;vector<Pair> out;for(U x:A.hp)if(!(x&so))for(U y:B.hp)if(!(y&so)&&((x|y)&common)==left)out.push_back({x,y});return out;}
// All three equivalent ways for a point of Li to lie in Hj and Hk.
bool tr_ok(int i,int j,int k,int a,int b,int c){auto &A=st[i][a],&B=st[j][b],&C=st[k][c];auto &ij=edges[i][j][a][b],&ik=edges[i][k][a][c],&jk=edges[j][k][b][c];if(ij.empty()||ik.empty()||jk.empty())return false;
 U di=active[i]^A.sm[j]^A.sm[k],dj=active[j]^B.sm[i]^B.sm[k],dk=active[k]^C.sm[i]^C.sm[j];
 bool ci=B.sm[i]&C.sm[i],cj=A.sm[j]&C.sm[j],ck=A.sm[k]&B.sm[k];
 for(auto x:ij)for(auto y:ik){bool eqi=x[0]==y[0];if(eqi&&ci)continue;for(auto z:jk){bool eqj=x[1]==z[0],eqk=y[1]==z[1];if((eqj&&cj)||(eqk&&ck))continue;
 if(eqi!=(z[0]==dj)||eqi!=(z[1]==dk))continue;
 if(eqj!=(y[0]==di)||eqj!=(y[1]==dk))continue;
 if(eqk!=(x[0]==di)||eqk!=(x[1]==dj))continue;
 return true;}}
 return false;
}
U tri[N][N][N][16][16];int chosen[N];long long nodes=0,leaves=0;
void dfs(array<U,N> dom,int depth){nodes++;if(depth==N){leaves++;return;}
 int i=-1;for(int j=0;j<N;j++)if(chosen[j]<0&&(i<0||__builtin_popcount(dom[j])<__builtin_popcount(dom[i])))i=j;assert(i>=0);
 U ds=dom[i];while(ds){int a=__builtin_ctz(ds);ds&=ds-1;auto sub=dom;chosen[i]=a;bool ok=true;
 for(int j=0;j<N&&ok;j++)if(chosen[j]<0){U d=sub[j],nd=0;while(d){int b=__builtin_ctz(d);d&=d-1;if(!edges[i][j][a][b].empty())nd|=1u<<b;}sub[j]=nd;if(!nd){ok=false;break;}}
 for(int j=0;j<N&&ok;j++)if(j!=i&&chosen[j]>=0)for(int k=0;k<N&&ok;k++)if(chosen[k]<0){int is[3]={i,j,k};sort(is,is+3);U d=sub[k],nd=0;while(d){int b=__builtin_ctz(d);d&=d-1;int v[3];for(int t=0;t<3;t++)v[t]=is[t]==k?b:chosen[is[t]];if(tri[is[0]][is[1]][is[2]][v[0]][v[1]]>>v[2]&1)nd|=1u<<b;}sub[k]=nd;if(!nd)ok=false;}
 if(ok)dfs(sub,depth+1);chosen[i]=-1;}
}
int main(){U labelmask=0;for(int i=0;i<N;i++){cin>>labels[i];labelmask|=1u<<labels[i];for(int p=1;p<16;p++)if(__builtin_parity(labels[i]&p))active[i]|=1u<<p;}assert(labelmask==1918||labelmask==6106);for(int i=0;i<N;i++){int n;cin>>n;assert(n>0&&n<=16);st[i].resize(n);for(auto&s:st[i]){for(int j=0;j<N;j++)if(i!=j)cin>>s.sm[j];for(auto&u:s.hp)cin>>u;}chosen[i]=-1;}
 long long ne=0,nt=0,ntok=0;int mx=0;for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j)for(int a=0;a<(int)st[i].size();a++)for(int b=0;b<(int)st[j].size();b++){edges[i][j][a][b]=make_edge(i,j,a,b);int n=edges[i][j][a][b].size();ne+=n;mx=max(mx,n);}
 cout<<"edge choices "<<ne<<" max "<<mx<<"\n";
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++)for(int a=0;a<(int)st[i].size();a++)for(int b=0;b<(int)st[j].size();b++)for(int c=0;c<(int)st[k].size();c++){nt++;if(tr_ok(i,j,k,a,b,c)){ntok++;tri[i][j][k][a][b]|=1u<<c;}}
 cout<<"triples "<<nt<<" ok "<<ntok<<"\n";array<U,N> dom;for(int i=0;i<N;i++)dom[i]=(1u<<st[i].size())-1;dfs(dom,0);cout<<"nodes "<<nodes<<" leaves "<<leaves<<"\n";
 if(labelmask==1918)assert(ne==5634&&nt==14335&&ntok==2439&&nodes==9);
 else assert(ne==14328&&nt==61236&&ntok==19476&&nodes==32);
 assert(leaves==0);cout<<"PASS\n";
}
