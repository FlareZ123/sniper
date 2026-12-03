// Exact global stable-path ordering DP on the twin quotient of Agent12's 29-vertex witness.
// g++ -O3 -std=c++17 golden-tree-dp-agent10.cpp -o dp && ./dp > tree.json
// ~941 MB RAM. stdout gives the exact compressed tree as JSON; diagnostics on stderr.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;using I=uint32_t;using M=uint32_t;
const int K=19;
const int cap[K]={1,1,6,1,2,1,1,1,2,1,3,1,1,2,1,1,1,1,1};
const M adj[K]={4864,13056,62208,520960,200448,478976,487168,491264,1023,37375,3312,66800,516751,520398,504044,487948,456952,389368,258280};
U st[K],N=1;vector<I>D;vector<vector<int>>types;vector<U>order;
map<vector<int>,int>canonical;unordered_map<U,int>memo;
M present(U s){M z=0;for(int u=0;u<K;u++)if(s/st[u]%(cap[u]+1))z|=1u<<u;return z;}
int build(U s,int v){
 U key=s*K+v;auto f=memo.find(key);if(f!=memo.end())return f->second;
 U cur=s;vector<int>ch;
 while(M nbr=adj[v]&present(cur)){
  int best=-1;for(M z=nbr;z;z&=z-1){int u=__builtin_ctz(z);U p=cur-st[u];if(1+D[p*K+u]+D[p*K+v]==D[cur*K+v]){best=u;break;}}
  assert(best>=0);cur-=st[best];ch.push_back(build(cur,best));
 }
 sort(ch.begin(),ch.end());U size=1;for(int i:ch)size+=order[i];assert(size==1+D[key]);
 auto it=canonical.find(ch);int idx;
 if(it==canonical.end()){idx=types.size();types.push_back(ch);order.push_back(size);canonical.emplace(ch,idx);}else idx=it->second;
 memo.emplace(key,idx);return idx;
}
int main(){
 for(int i=0;i<K;i++){st[i]=N;N*=cap[i]+1;for(int j=0;j<K;j++)assert(((adj[i]>>j)&1)==((adj[j]>>i)&1));}
 assert(N==12386304);D.resize(N*K);
 int count[K]={0};M pres=0;
 for(U s=1;s<N;s++){
  for(int i=0;i<K;i++){if(++count[i]<=cap[i]){pres|=1u<<i;break;}count[i]=0;pres&=~(1u<<i);}
  I*row=D.data()+s*K;M active=0;for(M z=pres;z;z&=z-1)active|=adj[__builtin_ctz(z)];
  for(int v=0;v<K;v++)row[v]=(active>>v&1)?UINT32_MAX:0;
  for(M z=pres;z;z&=z-1){int u=__builtin_ctz(z);const I*p=D.data()+(s-st[u])*K;for(M w=adj[u];w;w&=w-1){int v=__builtin_ctz(w);U val=1ull+p[u]+p[v];assert(val<UINT32_MAX);row[v]=min(row[v],I(val));}}
 }
 I best=UINT32_MAX;int bv=-1;
 for(int v=0;v<K;v++){I sz=1+D[(N-1-st[v])*K+v];cerr<<"root "<<v<<" order "<<sz<<endl;if(sz<best){best=sz;bv=v;}}
 assert(best==55828&&bv==8);int root=build(N-1-st[bv],bv);assert(types.size()==215);
 cout<<"{\"root\":"<<root<<",\"order\":"<<order[root]<<",\"types\":[";
 for(int i=0;i<(int)types.size();i++){if(i)cout<<",";cout<<"[";for(int j=0;j<(int)types[i].size();j++)cout<<(j?",":"")<<types[i][j];cout<<"]";}cout<<"]}\n";
}
