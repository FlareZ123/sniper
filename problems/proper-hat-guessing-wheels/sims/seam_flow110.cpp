// Exhaustive exact abstract seam classification for P6 with eight available colors.
// A=good left second-layer rows, B=good right second-layer rows.
// Partition all 56 proper central pairs between a left and a right blockage.
// Circulation tests exact feasibility of every canonical A,B and tight-row pair.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <queue>
#include <vector>
using namespace std;
constexpr int N=20,S=16,T=17,SS=18,TT=19;
struct Arc{int to,rev,cap;};
struct Flow{vector<Arc>g[N];int bal[N]{},lev[N],ptr[N];
 void add(int u,int v,int c){g[u].push_back({v,(int)g[v].size(),c});g[v].push_back({u,(int)g[u].size()-1,0});}
 void bound(int u,int v,int l,int r){assert(l<=r);add(u,v,r-l);bal[u]-=l;bal[v]+=l;}
 bool bfs(){fill(lev,lev+N,-1);queue<int>q;q.push(SS);lev[SS]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap&&lev[e.to]<0){lev[e.to]=lev[u]+1;q.push(e.to);}}return lev[TT]>=0;}
 int dfs(int u,int z){if(u==TT)return z;for(int &i=ptr[u];i<(int)g[u].size();i++){auto&e=g[u][i];if(e.cap&&lev[e.to]==lev[u]+1){int f=dfs(e.to,min(z,e.cap));if(f){e.cap-=f;g[e.to][e.rev].cap+=f;return f;}}}return 0;}
 bool feasible(){add(T,S,56);int req=0;for(int u=0;u<T+1;u++){if(bal[u]>0){add(SS,u,bal[u]);req+=bal[u];}else if(bal[u]<0)add(u,TT,-bal[u]);}int f=0;while(bfs()){fill(ptr,ptr+N,0);while(int x=dfs(SS,100))f+=x;}return f==req;}
};
int pc(int x){return __builtin_popcount((unsigned)x);}bool bit(int x,int i){return (x>>i)&1;}
// All tight rows/columns chosen exactly; if X[i,j] is left-blocked,
// right blocks its complement. At tight column j all X rows lie in A;
// at tight right row i all non-X cols lie in B.
bool feasible(int A,int B,int L,int R){
 int rl[8]{},ru[8]{},cl[8]{},cu[8]{};unsigned char type[8][8]{};
 for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(i!=j){bool x=bit(R,i)&&!bit(B,j),y=bit(L,j)&&!bit(A,i);if(x&&y)return false;type[i][j]=x?2:y?0:1;rl[i]+=x;cl[j]+=x;ru[i]+=!y;cu[j]+=!y;}
 for(int i=0;i<8;i++){if(rl[i]>(bit(R,i)?3:7)||ru[i]<(bit(R,i)?3:4)||cl[i]>(bit(L,i)?4:3)||cu[i]<(bit(L,i)?4:0))return false;}
 Flow f;for(int i=0;i<8;i++){f.bound(S,i,bit(R,i)?3:4,bit(R,i)?3:7);f.bound(i+8,T,bit(L,i)?4:0,bit(L,i)?4:3);for(int j=0;j<8;j++)if(type[i][j])f.bound(i,j+8,type[i][j]==2,1);}return f.feasible();
}
int main(){int profiles=0,yes=0,minsum=100;long long tests=0;for(int a=0;a<=8;a++)for(int b=a;b<=8;b++)for(int c=max(0,a+b-8);c<=a;c++){
 int A=(1<<a)-1,B=(1<<c)-1;B|=((1<<(b-c))-1)<<a;assert(pc(A&B)==c&&pc(B)==b);profiles++;bool found[9][9]{};int wL[9][9]{},wR[9][9]{};
 for(int L=0;L<256;L++){int l=pc(L);if(l&&a<4)continue;bool bad=false;for(int j=0;j<8;j++)if(bit(L,j)&&pc(A&~(1<<j))<4)bad=true;if(bad)continue;
 for(int R=0;R<256;R++){int r=pc(R);if(l+r<8||found[l][r]||(r&&b<4))continue;bad=false;for(int i=0;i<8;i++)if(bit(R,i)&&pc(B&~(1<<i))<4)bad=true;if(bad)continue;tests++;if(feasible(A,B,L,R)){found[l][r]=true;wL[l][r]=L;wR[l][r]=R;}}}
 bool ok=false;for(int l=0;l<=8;l++)for(int r=0;r<=8;r++)if(found[l][r]){if(!ok)cout<<"PROFILE "<<a<<' '<<b<<' '<<c;ok=true;cout<<" "<<l<<","<<r<<":"<<wL[l][r]<<","<<wR[l][r];}if(ok){cout<<"\n";yes++;if(b<8)minsum=min(minsum,a+b);}}
 cerr<<"profiles="<<profiles<<" feasible="<<yes<<" tests="<<tests<<" minsum_both_partial="<<minsum<<"\n";
}
