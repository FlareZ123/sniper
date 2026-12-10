#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <stdexcept>
#include <cstdlib>
using namespace std;
using I=int64_t;
using Row=vector<I>;
using Sparse=vector<pair<int,I>>;
int K,N,D;vector<int> ix,ad;vector<array<int,2>> edges;vector<Sparse> basis;
int rankr,units,leaves;I maxabs=1;long long ops=0;
void setbasis(int i,Row &v){
    if(v[i]<0)for(int j=i;j<D;j++)v[j]=-v[j];
    auto&b=basis[i];if(b.empty())++rankr;else if(b[0].second==1)--units;
    b.clear();for(int j=i;j<D;j++)if(v[j]){b.emplace_back(j,v[j]);maxabs=max(maxabs,abs(v[j]));}
    if(v[i]==1)++units;
}
void submul(Row&v,const Sparse&b,I q){
    if(!q)return;ops+=b.size();
    for(auto [j,x]:b){__int128 z=(__int128)v[j]-(__int128)q*x;
      if(z>1000000000000000LL||z< -1000000000000000LL)throw runtime_error("coefficient cap");
      v[j]=(I)z;maxabs=max(maxabs,abs(v[j]));
    }
}
void insert(Row &v){
    for(int i=0;i<D;++i)if(v[i]){
        auto&b=basis[i];if(b.empty()){setbasis(i,v);return;}
        submul(v,b,v[i]/b[0].second);
        while(v[i]){Sparse old=move(b);b.clear();if(old[0].second==1)throw runtime_error("unit remainder");--rankr;
          setbasis(i,v);fill(v.begin(),v.end(),0);for(auto [j,x]:old)v[j]=x;
          submul(v,b,v[i]/b[0].second);}
    }
}
void coeff(Row &v,int depth,int mask,int sign){
    if(depth==K){int i=ix[mask];if(i>=0)v[i]+=sign;return;}
    coeff(v,depth+1,mask|(1<<edges[depth][0]),sign);
    coeff(v,depth+1,mask|(1<<edges[depth][1]),-sign);
}
bool reduce(Row v){for(int i=0;i<D;++i)if(v[i]){auto&b=basis[i];if(b.empty()||v[i]%b[0].second)return false;submul(v,b,v[i]/b[0].second);}return true;}
void dfs(int rem,int d){
    if(units==D)return;
    if(!rem){++leaves;Row r(D,0);coeff(r,0,0,1);insert(r);return;}
    int a=__builtin_ctz(rem);int rr=rem^(1<<a),nbr=rr&ad[a];
    while(nbr&&units<D){int b=__builtin_ctz(nbr);nbr&=nbr-1;edges[d]={a,b};dfs(rr^(1<<b),d+1);}
}
void addCycle(const vector<int>&cyc,int&at){for(size_t i=0;i<cyc.size();++i)edges[at++]={2*cyc[i],2*cyc[(i+1)%cyc.size()]+1};}
Row target(int k,int which){int at=0;addCycle({0,1,3},at);
 if(k==5){if(which==0){edges[at++]={4,5};edges[at++]={8,9};}else addCycle({2,4},at);}
 if(k==6){if(which==0){edges[at++]={4,5};addCycle({4,5},at);}else{edges[at++]={8,9};addCycle({2,5},at);}}
 if(k==7)addCycle({2,5},at),addCycle({4,6},at);
 if(at!=K)throw runtime_error("target count");
 int seen=0;for(auto e:edges){if(e[0]<0||e[1]<0||e[0]>=N||e[1]>=N||e[0]==e[1]||(seen&(1<<e[0]))||(seen&(1<<e[1])))throw runtime_error("invalid target");seen|=(1<<e[0])|(1<<e[1]);}
 if(seen!=(1<<N)-1)throw runtime_error("incomplete target");Row r(D,0);coeff(r,0,0,1);return r;}
int main(){for(K=5;K<=7;K++){
 N=2*K;ix.assign(1<<N,-1);D=0;
 for(int m=0;m<(1<<N);m++)if(__builtin_popcount((unsigned)m)==K){int bal=0;bool ok=true;for(int i=0;i<N;i++){bal+=(m>>i&1)?1:-1;if(bal<0){ok=false;break;}}if(ok)ix[m]=D++;}
 if(D!=(K==5?42:K==6?132:429))throw runtime_error("coordinate count");
 ad.resize(N);edges.resize(K);basis.resize(D);
 vector<pair<int,int>> ext;for(int i=1;i<K;i++)for(int j=i+1;j<K;j++)if(j>=5)ext.emplace_back(i,j);
 int cases=0,passed=0,full=0;long long totalLeaves=0;I globalMax=0;
 for(int mask=0;mask<(1<<(int)ext.size());mask++){
  int sig[8][8]{};sig[1][2]=sig[2][1]=sig[2][3]=sig[3][2]=sig[3][4]=sig[4][3]=1;
  for(size_t j=0;j<ext.size();j++){auto [a,b]=ext[j];sig[a][b]=sig[b][a]=(mask>>j)&1;}
  fill(ad.begin(),ad.end(),0);for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(a/2==b/2||((a+b)&1)==sig[a/2][b/2]){ad[a]|=1<<b;ad[b]|=1<<a;}
  for(auto&b:basis)b.clear();rankr=units=leaves=0;maxabs=1;ops=0;dfs((1<<N)-1,0);++cases;totalLeaves+=leaves;
  int num=K==7?1:2;bool ok=true;for(int w=0;w<num;w++)if(!reduce(target(K,w))){cout<<"FAIL k="<<K<<" mask="<<mask<<" target="<<w<<" rank="<<rankr<<" units="<<units<<"\n";ok=false;}
  if(ok)++passed;if(units==D)++full;globalMax=max(globalMax,maxabs);
 }
 cout<<"k="<<K<<" passed="<<passed<<"/"<<cases<<" targets="<<passed*(K==7?1:2)<<" full="<<full<<" leaves="<<totalLeaves<<" maxabs="<<globalMax<<"\n"<<flush;
 if(passed!=cases)return 2;
}}
