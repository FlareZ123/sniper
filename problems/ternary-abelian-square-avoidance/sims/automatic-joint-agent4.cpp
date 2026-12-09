// Exact joint enumeration of reachable k-uniform substitutions and ternary
// codings, canonical in first-appearance order. Every explored prefix is
// forced by a partial transition table. No probabilistic filters.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <chrono>
using namespace std;
constexpr int MAX=16,BASE=8,MAXP=65536;
int n,k,N;
int h[MAX][BASE], col[MAX], cnt[3];
int w[MAXP];uint64_t pc[MAXP+1];
uint64_t nodes=0,branches=0,dead=0,unresolved=0,complete=0, maxlen=0;
vector<uint64_t> reached;
bool add(int j,int x){
    if(j&&w[j-1]==x)return false;
    w[j]=x;pc[j+1]=pc[j]+(uint64_t(1)<<(16*col[x]));
    for(int t=2;2*t<=j+1;++t)if(pc[j+1]-pc[j+1-t]==pc[j+1-t]-pc[j+1-2*t])return false;
    return true;
}
void print_candidate(int seen,int assigned){
    cout<<"UNRESOLVED seen="<<seen<<" assigned="<<assigned<<" h:";
    for(int i=0;i<seen;i++){cout<<' ';for(int b=0;b<k;b++)cout<<h[i][b]<<',';}
    cout<<" color ";for(int i=0;i<seen;i++)cout<<col[i];cout<<endl;
}
void dfs(int j,int seen,int nc,int assigned){
    // Consume a deterministic run before branching; rollback only changes
    // to the transition table and colors, not the scratch prefix arrays.
    ++nodes;
    while(j<N){
      int a=w[j/k],b=j%k;
      if(h[a][b]<0)break;
      if(!add(j,h[a][b])){++dead;return;}++j;
    }
    maxlen=max<uint64_t>(maxlen,j);reached[j]++;
    if(j==N){++unresolved;print_candidate(seen,assigned);return;}
    // If every reachable row is fully assigned and no new state can be
    // reached, the state count is final, even if less than n.
    if(assigned==seen*k){++complete;return;}
    int a=w[j/k],b=j%k;
    for(int x=0;x<=min(seen,n-1);++x){
      bool fresh=x==seen;
      if(!fresh){
        if(!add(j,x))continue;
        h[a][b]=x;++branches;
        dfs(j+1,seen,nc,assigned+1);h[a][b]=-1;
      }else{
        for(int c=0;c<=min(nc,2);++c){
          cnt[c]++;col[x]=c;
          int missing=0;for(int z=0;z<3;++z)missing+=max(0,2-cnt[z]);
          if(missing<=n-seen-1 && add(j,x)){
             h[a][b]=x;++branches;
             dfs(j+1,seen+1,max(nc,c+1),assigned+1);h[a][b]=-1;
          }
          cnt[c]--;
        }
      }
    }
}
int main(int argc,char**argv){n=atoi(argv[1]);k=atoi(argv[2]);N=atoi(argv[3]);if(n<6||n>MAX||k<2||k>BASE||N>MAXP)return 2;for(auto&r:h)fill(begin(r),end(r),-1);reached.resize(N+1);h[0][0]=0;col[0]=0;cnt[0]=1;w[0]=0;pc[1]=1;dfs(1,1,1,1);cout<<"n<="<<n<<" k="<<k<<" N="<<N<<" nodes="<<nodes<<" branches="<<branches<<" deterministic_fail="<<dead<<" unresolved="<<unresolved<<" max_branch_prefix="<<maxlen<<" complete="<<complete<<"\n";}
