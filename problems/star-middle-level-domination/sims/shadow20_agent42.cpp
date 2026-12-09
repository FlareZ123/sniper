// Exact upper bound for the open shadow of 20 four-subsets of nine labels.
// Build g++ -O3 -std=c++17 shadow20_agent42.cpp -o shadow20; run ./shadow20.
// This enumerates the four nontrivial overlap-deficit-four profiles.
// The pair-link argument in the manuscript excludes the other profiles.
#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
U bit(int i){return U(1)<<i;}
vector<int> V; U ALL, NB[126], COMP[126]; int ind[512];
struct Block {int a;U d;}; vector<Block> B[6];
uint64_t cnt[8]={},cliquenodes=0;
int popmask(U D,int pair){int s=0;while(D){int i=first(D);D&=D-1;if((V[i]&pair)==pair)s|=V[i]^pair;}return __builtin_popcount((unsigned)s);}
bool clique(U P,int need){
 ++cliquenodes;if(need<=0)return true;if(pc(P)<need)return false;
 // greedily color compatibility graph: a clique takes at most one vertex of each color.
 int order[126],color[126],len=0,c=0;U R=P;
 while(R){++c;U Q=R;while(Q){int v=first(Q);Q&=Q-1;R&=~bit(v);Q&=~COMP[v];order[len]=v;color[len++]=c;}}
 for(int j=len-1;j>=0;--j){if(color[j]<need)return false;int v=order[j];if(clique(P&COMP[v],need-1))return true;P&=~bit(v);}return false;
}
vector<Block> chosen;
// Complete proposed collision list, forced centers D; all extras must be a packing separated from D.
bool check(U D){
 ++cnt[0];int h[126]={};U unionN=0,Q=D;while(Q){int j=first(Q);Q&=Q-1;unionN|=NB[j];U t=NB[j];while(t){int a=first(t);t&=t-1;++h[a];}}
 int expected[126]={};for(auto b:chosen)expected[b.a]=pc(b.d);
 for(int i=0;i<126;++i)if((h[i]>=2?h[i]:0)!=expected[i])return false;
 ++cnt[1];int n=pc(D),need=20-n;if(need<=0)return true;
 // additional blocks must avoid every already covered 4-set.
 U P=ALL&~D;Q=P;while(Q){int i=first(Q);Q&=Q-1;if(NB[i]&unionN)P&=~bit(i);}
 if(pc(P)<need)return false;
 ++cnt[2];
 int sum=0,labels[9]={};
 for(int i=0;i<9;++i)for(int j=i+1;j<9;++j){int pair=(1<<i)|(1<<j);int used=popmask(D,pair);int bound=(7-used)/2;int c=0;Q=P;while(Q){int z=first(Q);Q&=Q-1;if((V[z]&pair)==pair)++c;}bound=min(bound,c);sum+=bound;labels[i]+=bound;labels[j]+=bound;}
 if(sum<6*need)return false;
 ++cnt[3];int lb=0;for(int x:labels)lb+=x/3;if(lb<4*need)return false;
 ++cnt[4];if(clique(P,need)){++cnt[5];cout<<"FOUND forced:";Q=D;while(Q){int j=first(Q);Q&=Q-1;cout<<" "<<V[j];}cout<<" need="<<need<<endl;return true;}return false;
}
bool rec(const vector<int>&profile,int pos,int start,U D){
 if(pos==(int)profile.size())return check(D);
 int h=profile[pos];for(int i=start;i<(int)B[h].size();++i){auto b=B[h][i];bool ok=true;for(auto a:chosen){if(a.a==b.a||pc(NB[a.a]&(D|b.d))!=pc(a.d)||pc(NB[b.a]&(D|b.d))!=pc(b.d)){ok=false;break;}}if(!ok)continue;chosen.push_back(b);if(rec(profile,pos+1,pos+1<(int)profile.size()&&profile[pos+1]==h?i+1:0,D|b.d))return true;chosen.pop_back();}return false;
}
int main(){for(int x=0;x<512;++x)if(__builtin_popcount((unsigned)x)==4){ind[x]=V.size();V.push_back(x);}ALL=bit(126)-1;
 for(int i=0;i<126;++i)for(int j=0;j<126;++j){if(!(V[i]&V[j]))NB[i]|=bit(j);if(i!=j&&__builtin_popcount((unsigned)(V[i]&V[j]))<=2)COMP[i]|=bit(j);}for(int a=0;a<126;++a){int n[5],k=0;U Q=NB[a];while(Q){int i=first(Q);Q&=Q-1;n[k++]=i;}assert(k==5);for(int m=0;m<32;++m){int h=__builtin_popcount((unsigned)m);if(h<2)continue;U d=0;for(int j=0;j<5;++j)if(m>>j&1)d|=bit(n[j]);B[h].push_back({a,d});}}
 for(vector<int> profile:vector<vector<int>>{{5},{4,2},{3,3},{3,2,2}}){fill(begin(cnt),end(cnt),0);cliquenodes=0;chosen={B[profile[0]][0]};bool found=rec(profile,1,0,chosen[0].d);cout<<"profile";for(int x:profile)cout<<" "<<x;cout<<" found="<<found<<" counts";for(int i=0;i<6;++i)cout<<" "<<cnt[i];cout<<" clique_nodes="<<cliquenodes<<endl;if(found)return 1;}
}
