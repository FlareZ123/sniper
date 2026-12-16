// Exact true-twin group longest-path DP and full DDD extension closure.
// g++ -O3 -std=c++17 maximal_complete_gap_ports_agent79.cpp -o check && ./check
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;
using U=uint32_t;
struct Graph {
 int m,k,n; vector<int> cap, stride, weight, group; vector<U> adj;
 explicit Graph(vector<int> a, U H):m(a.size()),k(4*m),n(0),cap(k,1),stride(k),weight(a),adj(k,0) {
  auto edge=[&](int i,int j){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;};
  // selected i, port m+i, gap groups 2m+2i (left) and 2m+2i+1 (right)
  for(int i=0;i<m;i++){
   int l=2*m+2*i,r=l+1,p=m+(i+m-1)%m,q=m+i;
   cap[l]=cap[r]=a[i]; edge(l,l);edge(r,r);edge(l,p);edge(l,i);edge(r,i);edge(r,q);
   for(int j=0;j<2*m;j++) if(j!=m+i) edge(m+i,j);
  }
  int bit=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++,bit++)if(H&(U(1)<<bit))edge(i,j);
  n=accumulate(cap.begin(),cap.end(),0);
  int t=1;for(int i=0;i<k;i++){stride[i]=t;t*=cap[i]+1;for(int j=0;j<cap[i];j++)group.push_back(i);}
 }
 vector<int> deficits(int start)const{
  const int states=stride.back()*(cap.back()+1);
  vector<U> dp(states);dp[stride[start]]=U(1)<<start;
  vector<int> best(k,-1),cnt(k,0);int used=0;
  for(int s=0;s<states;s++){
   if(s){int j=0;while(cnt[j]==cap[j]){used-=cnt[j];cnt[j++]=0;}++cnt[j];++used;}
   U ends=dp[s];if(!ends)continue;
   U available=0;for(int j=0;j<k;j++)if(cnt[j]<cap[j])available|=U(1)<<j;
   U choices=0;while(ends){int j=__builtin_ctz(ends);ends&=ends-1;
    if(j!=start||cnt[j]>=2)best[j]=max(best[j],used);
    choices|=adj[j];}
   choices &= available;
   while(choices){int j=__builtin_ctz(choices);choices&=choices-1;dp[s+stride[j]]|=U(1)<<j;}
  }
  for(int j=0;j<k;j++){if(best[j]<0){if(j!=start||cap[j]>1)throw runtime_error("unreachable");}else best[j]=n-best[j];}return best;
 }
 int expected(int start,int t)const{
  if(start>=2*m){int own=(start-2*m)/2;return t==own?0:weight[t];}
  int i=start-m,j=(i+1)%m;
  return t==i||t==j?weight[t]:weight[t]+min(weight[i],weight[j]);
 }
 void closure(const vector<vector<int>>& d,int x)const{
  vector<bool> in(n,false);for(int i=0;i<m;i++)in[i]=true;in[x]=true;
  bool changed=true;while(changed){changed=false;
   for(int w=m;w<n;w++)if(!in[w]){vector<bool> seen(n,false);
    for(int t=0;t<n;t++)if(in[t]){int f=d[group[w]][group[t]];if(f<0||f>=n)throw runtime_error("invalid deficit");
     if(seen[f]){in[w]=true;changed=true;break;}seen[f]=true;}
   }
  }
  if(find(in.begin(),in.end(),false)!=in.end())throw runtime_error("proper extension survived");
 }
};
int main(){
 int graphs=0,rows=0,values=0,internal_pairs=0,ports=0,closures=0;
 for(vector<int> a:vector<vector<int>>{{1,2},{3,4},{1,2,4},{2,4,5},{3,4,5}}){int m=a.size();
  do{
   for(U H=0;H<(U(1)<<(m*(m-1)/2));H++){
    Graph G(a,H);++graphs;vector<vector<int>> d(G.k);
    for(int s=m;s<4*m;s++){
     d[s]=G.deficits(s);++rows;auto dd=vector<int>(d[s].begin(),d[s].begin()+m);sort(dd.begin(),dd.end());
     if(adjacent_find(dd.begin(),dd.end())!=dd.end())throw runtime_error("DDD collision");
     for(int t=0;t<m;t++,values++)if(d[s][t]!=G.expected(s,t))throw runtime_error("formula mismatch");
     if(s>=2*m)for(int t=2*m;t<4*m;t++)if(t!=s||G.cap[s]>1){++internal_pairs;if(d[s][t]!=0)throw runtime_error("non-Hamiltonian internal pair");}
    }
    if(m>=3){
     for(int i=0;i<m;i++){
      int j=(i+1)%m,k=a[i]<a[j]?i:j,t=0;while(t==i||t==j)++t;
      int x=2*m+2*t+(k==j);
      if(d[m+i][x]!=a[k]||d[x][m+i]!=a[k]||d[x][k]!=a[k]||d[m+i][k]!=a[k])throw runtime_error("mutual port tie missing");++ports;
     }
     for(int x=m;x<G.n;x++){G.closure(d,x);++closures;}
    }
   }
  }while(next_permutation(a.begin(),a.end()));
 }
 cout<<"PASS "<<graphs<<" hosts, "<<rows<<" outside true-twin representative rows, "<<values<<" selected deficits, "<<internal_pairs<<" internal pair checks, "<<ports<<" mutual port ties, "<<closures<<" full extension closures\n";
}
