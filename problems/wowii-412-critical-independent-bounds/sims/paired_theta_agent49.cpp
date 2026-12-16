#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using E=pair<int,int>;
long long kernels=0,parities=0,theta=0,pairings=0,unique_cases=0,sharp_cases=0,port_checks=0;
int bit(int x){return __builtin_ctz((unsigned)x);}int pc(int x){return __builtin_popcount((unsigned)x);}
int index_gap(int n,const vector<E>& e){
 vector<int>A(n);for(auto [u,v]:e){A[u]|=1<<v;A[v]|=1<<u;}
 vector<int> ai(1<<n),ma(1<<n);for(int s=1;s<(1<<n);++s){int u=bit(s),t=s^(1<<u);ai[s]=max(ai[t],1+ai[t&~A[u]]);ma[s]=ma[t];for(int q=A[u]&t;q;q&=q-1)ma[s]=max(ma[s],1+ma[t^(q&-q)]);}return n-ai.back()-ma.back();}
vector<E> stretch(const vector<E>& k,const vector<int>&L,int &n){vector<E>e;for(int i=0;i<(int)k.size();i++){auto [u,v]=k[i];for(int j=1;j<L[i];j++){e.push_back({u,n});u=n++;}e.push_back({u,v});}return e;}
void base(){
 vector<vector<E>>ks={{{0,1},{0,1},{0,2},{1,3},{2,3},{2,3}},{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}};
 for(auto&k:ks){int hist[2]={};for(int m=0;m<64;m++){int n=4;vector<int>L(6);for(int i=0;i<6;i++)L[i]=1+((m>>i)&1);auto e=stretch(k,L,n);int g=index_gap(n,e);assert(0<=g&&g<=1);hist[g]++;parities++;}cout<<"rank-three kernel: gap0="<<hist[0]<<" gap1="<<hist[1]<<'\n';kernels++;}
}
void run_theta(int l0,int l1,int l2){
 int n=2;vector<int>L={l0,l1,l2};auto E=stretch({{0,1},{0,1},{0,1}},L,n);int m=E.size(),all=(1<<m)-1;
 vector<int>br(m),pos(m),N(m),C(n),M(m),B(3);int p=0;for(int i=0;i<3;i++)for(int j=0;j<L[i];j++,p++){br[p]=i;pos[p]=j+1;B[i]|=1<<p;}
 for(int i=0;i<m;i++){auto [u,v]=E[i];N[i]=(1<<u)|(1<<v);C[u]|=1<<i;C[v]|=1<<i;}
 vector<int>best(1<<m,n+1),cov(1<<n);best[0]=0;for(int s=1;s<(1<<n);s++){int b=s&-s;cov[s]=cov[s^b]|C[bit(b)];best[cov[s]]=min(best[cov[s]],pc(s));}
 for(int i=0;i<m;i++)for(int s=0;s<(1<<m);s++)if(!(s>>i&1))best[s]=min(best[s],best[s|(1<<i)]);
 vector<int>W(1<<m);vector<pair<int,int>>covers;for(int s=1;s<(1<<m);s++){int b=s&-s;W[s]=W[s^b]|N[bit(b)];if(W[s]==(1<<n)-1)covers.emplace_back(pc(s),s);}sort(covers.begin(),covers.end());
 int cycles[3]={B[0]|B[1],B[0]|B[2],B[1]|B[2]};
 vector<pair<int,int>> P;auto dfs=[&](auto&&self,int left)->void{
  if(left){int a=bit(left),r=left^(1<<a);self(self,r);for(int q=r;q;q&=q-1){int b=bit(q);M[a]=1<<b;M[b]=1<<a;P.emplace_back(a,b);self(self,r^(1<<b));P.pop_back();M[a]=M[b]=0;}return;}
  pairings++;for(int cyc:cycles){bool yes=false;for(auto [a,b]:P)yes|=((cyc>>a&1)&&(cyc>>b&1));if(!yes)return;}unique_cases++;
  bool pred=((l0%2+l1%2+l2%2)==2);for(auto [a,b]:P)pred&=(br[a]==br[b]&&(L[br[a]]%2)&&(pos[a]%2)&&(pos[b]%2));
  int g=n+m;vector<int>sel(m,n+m),support(m,n+m);
  for(auto [k,s]:covers){if(k>=g && !pred)break;int q=0;for(int t=s;t;t&=t-1)q|=M[bit(t)];int z=all^q;g=min(g,k+best[z]);if(pred)for(int i=0;i<m;i++)if(!M[i]){if(s>>i&1)sel[i]=min(sel[i],k+best[z]);support[i]=min(support[i],k+best[z&~(1<<i)]);}}
  assert((g==n+1)==pred);assert(g<=n+1);if(pred){sharp_cases++;for(int i=0;i<m;i++)if(!M[i]){assert(sel[i]==n+1);assert(support[i]<=n);port_checks++;}}
 };dfs(dfs,all);theta++;
}
int main(){base();for(int a=1;a<=5;a++)for(int b=a;b<=5;b++)for(int c=b;c<=5;c++)if(a+b+c<=11)run_theta(a,b,c);cout<<"PASS kernels="<<kernels<<" parity profiles="<<parities<<" theta profiles="<<theta<<" pairings="<<pairings<<" cycle-covering="<<unique_cases<<" sharp="<<sharp_cases<<" sharp port checks="<<port_checks<<'\n';}
