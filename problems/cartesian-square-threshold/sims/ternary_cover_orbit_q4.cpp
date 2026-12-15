#include <array>
#include <vector>
#include <bitset>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
#ifndef QVAL
#define QVAL 5
#endif
#ifndef MIN_SIZE
#define MIN_SIZE 11
#endif
constexpr int pow3(int q){return q==0?1:3*pow3(q-1);}
const int Q=QVAL,N=pow3(Q),NC=(N-1)/2;
using U=bitset<N>;using CM=bitset<NC>;
const U ALL=~U();int p[Q];U m[Q][3];
struct Col{int n; array<int,Q> a;};vector<Col>C;vector<int> chosen;
vector<array<uint16_t,NC>> group;
U shift(U x,const Col&c,int sign=1){for(int i=0;i<Q;i++){int k=c.a[i]*sign%3;if(!k)continue;int j=p[i];if(k==1)x=((x&(m[i][0]|m[i][1]))<<j)|((x&m[i][2])>>(2*j));else x=((x&(m[i][1]|m[i][2]))>>j)|((x&m[i][0])<<(2*j));}return x;}
U add(U x,const Col&c){return shift(x,c,1)|shift(x,c,2);}
U T;U T_i[Q];
uint64_t nodes=0,raw=0,sol=0;array<uint64_t,NC+1> rankcnt{},depth{};
void check(){raw++;int d=chosen.size();if(d<2)return;
 for(int i=0;i<Q;i++){int w=0;for(int a:chosen)w+=C[a].a[i]!=0;if(w<2)return;for(int j=0;j<i;j++){bool same=1,opp=1;for(int a:chosen){same&=C[a].a[i]==C[a].a[j];opp&=C[a].a[i]==(3-C[a].a[j])%3;}if(same||opp)return;}}
 for(int k=0;k<d;k++){U B=T;for(int j=0;j<d;j++)if(j!=k)B=add(B,C[chosen[j]]);if(!B[0])return;}
 U R(1);for(int a:chosen)R=add(R,C[a]);for(int i=0;i<Q;i++)if((R&T_i[i]).none())return;
 sol++;rankcnt[d]++;if(d+Q>=MIN_SIZE){cout<<"solution rank "<<d<<": ";for(int a:chosen)cout<<C[a].n<<",";cout<<"\n";}
}
void dfs(CM cand,U B,const vector<int>&H){nodes++;depth[chosen.size()]++;if(!B[0])check();
 while(cand.any()){
  int j=cand._Find_first();CM orb;vector<int> stab;for(int h:H){int k=group[h][j];orb.set(k);if(k==j)stab.push_back(h);}
  U b=add(B,C[j]);if(b!=ALL&&b!=B){chosen.push_back(j);CM next=cand;next.reset(j);dfs(next,b,stab);chosen.pop_back();}
  cand&=~orb;
 }
}
int main(){p[0]=1;for(int i=1;i<Q;i++)p[i]=3*p[i-1];int ix[N];fill(ix,ix+N,-1);
 for(int j=0;j<N;j++){array<int,Q>a;int nz=0,first=0;for(int i=0;i<Q;i++){a[i]=j/p[i]%3;m[i][a[i]].set(j);if(a[i]){nz++;if(!first)first=a[i];}}if(nz==Q)T.set(j);if(nz==Q-1)for(int i=0;i<Q;i++)if(!a[i])T_i[i].set(j);if(first==1){ix[j]=C.size();C.push_back({j,a});}}
 array<int,Q>perm;for(int i=0;i<Q;i++)perm[i]=i;do{for(int signs=0;signs<(1<<(Q-1));signs++){array<uint16_t,NC>g;for(int j=0;j<NC;j++){array<int,Q>a;int first=0;for(int i=0;i<Q;i++){a[i]=C[j].a[perm[i]]*((i&&((signs>>(i-1))&1))?2:1)%3;if(a[i]&&!first)first=a[i];}int t=0;for(int i=0;i<Q;i++)t+=p[i]*(a[i]*first%3);g[j]=ix[t];}group.push_back(g);}}while(next_permutation(perm.begin(),perm.end()));
 vector<int>H(group.size());for(int i=0;i<H.size();i++)H[i]=i;CM cand;cand.set();cerr<<C.size()<<" dirs, group "<<H.size()<<"\n";dfs(cand,T,H);cout<<"nodes "<<nodes<<" raw "<<raw<<" minimal "<<sol<<"\n";for(int i=0;i<=NC;i++)if(depth[i])cout<<i<<" depth "<<depth[i]<<" minimal "<<rankcnt[i]<<"\n";}
