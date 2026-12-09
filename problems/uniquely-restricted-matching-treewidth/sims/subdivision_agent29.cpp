// Literal exhaustive checks of odd subdivision identity for ordinary matching,
// uniquely restricted matching and vertex cover on all labeled graphs n<=5.
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
struct Graph{int n;vector<U>a;unordered_map<U,uint8_t>memo;unordered_map<U,int>coverMemo;Graph(int n):n(n),a(n){memo[0]=1;coverMemo[0]=0;}
void edge(int i,int j){a[i]|=U(1)<<j;a[j]|=U(1)<<i;}
int pm(U S){auto it=memo.find(S);if(it!=memo.end())return it->second;int i=-1,d=INT_MAX;U Q=S;while(Q){int j=__builtin_ctzll(Q);Q&=Q-1;int k=__builtin_popcountll(S&a[j]);if(k<d){i=j;d=k;if(d<=1)break;}}int r=0;U T=S^(U(1)<<i),B=T&a[i];while(B){U b=B&-B;B^=b;r+=pm(T^b);if(r>=2){r=2;break;}}memo.emplace(S,r);return r;}
int vc(U S){auto it=coverMemo.find(S);if(it!=coverMemo.end())return it->second;U Q=S;while(Q){int i=__builtin_ctzll(Q);Q&=Q-1;U N=a[i]&S;if(N){int j=__builtin_ctzll(N);return coverMemo[S]=1+min(vc(S^(U(1)<<i)),vc(S^(U(1)<<j)));}}return coverMemo[S]=0;}
bool test(int k,bool ur){int omit=n-2*k;U F=(U(1)<<n)-1;function<bool(int,int,U)> rec=[&](int i,int t,U S){if(!t){int c=pm(S);return ur?c==1:c>0;}for(int j=i;j<=n-t;j++)if(rec(j+1,t-1,S^(U(1)<<j)))return true;return false;};return rec(0,omit,F);}
int optimum(bool ur){for(int k=n/2;k>=0;k--)if(test(k,ur))return k;abort();}
};
int main(){int count=0;for(int n=1;n<=5;n++){vector<pair<int,int>>E;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)E.push_back({i,j});for(int mask=0;mask<(1<<(int)E.size());mask++){int m=__builtin_popcount((unsigned)mask);Graph g(n),h(n+2*m);int t=n;for(int k=0;k<(int)E.size();k++)if(mask>>k&1){auto [u,v]=E[k];g.edge(u,v);h.edge(u,t);h.edge(t,t+1);h.edge(t+1,v);t+=2;}for(bool ur:{false,true})assert(h.optimum(ur)==m+g.optimum(ur));assert(h.vc((U(1)<<h.n)-1)==m+g.vc((U(1)<<g.n)-1));count++;}}cout<<"odd subdivision PASS "<<count<<" labeled graphs, three exact optimum identities\n";}
