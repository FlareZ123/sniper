#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint32_t;
using Domains=vector<vector<U>>;
int n,p;uint64_t nodes=0,leaves=0;map<pair<int,int>,uint64_t> counts;vector<U> rows;
int nullity(){int a[15][15]={};for(int i=1;i<n;i++)for(int j=0;j<n;j++)a[i-1][j]=((rows[i]>>j&1)-(rows[0]>>j&1)+p)%p;int rank=0;for(int j=0;j<n;j++){int i=rank;while(i<n-1&&!a[i][j])i++;if(i==n-1)continue;for(int k=j;k<n;k++)swap(a[i][k],a[rank][k]);int inv=1;while(inv*a[rank][j]%p!=1)inv++;for(int k=j;k<n;k++)a[rank][k]=a[rank][k]*inv%p;for(i=rank+1;i<n-1;i++){int c=a[i][j];for(int k=j;k<n;k++)a[i][k]=(a[i][k]+p*p-c*a[rank][k])%p;}rank++;}return n-rank;}
void rec(const Domains& ds,U used){nodes++;if(used==(1u<<n)-1){leaves++;int d=__builtin_popcount(rows[0]);bool regular=true;for(int i=1;i<n;i++)if(__builtin_popcount(rows[i])!=d)regular=false;int k=nullity();counts[{regular,k}]++;if(k<2){cerr<<"BAD ";for(U x:rows)cerr<<hex<<x<<" ";cerr<<dec<<endl;}return;}
 int i=-1;for(int j=0;j<n;j++)if(!(used>>j&1)&&(i<0||ds[j].size()<ds[i].size()))i=j;
 for(U m:ds[i]){rows[i]=m;Domains nd(n);bool ok=true;for(int j=0;j<n;j++){if(j==i||(used>>j&1))continue;for(U a:ds[j])if((a>>i&1)==(m>>j&1))nd[j].push_back(a);if(nd[j].empty()){ok=false;break;}}if(ok)rec(nd,used|(1u<<i));}}
int main(int argc,char**argv){n=atoi(argv[1]);p=atoi(argv[2]);rows.resize(n);int total=n*(n+1)/2;vector<Domains> all(total+1,Domains(n));for(U m=0;m<(1u<<n);m++){int s=0;for(int j=0;j<n;j++)if(m>>j&1)s+=j+1;for(int i=0;i<n;i++)if(!(m>>i&1))all[s][i].push_back(m);}for(int c=0;c<=total-n;c++){bool ok=true;for(auto&d:all[c])if(d.empty())ok=false;if(ok)rec(all[c],0);if(c%5==0)cerr<<"sum "<<c<<" nodes "<<nodes<<" leaves "<<leaves<<endl;}cout<<"n="<<n<<" p="<<p<<" nodes="<<nodes<<" leaves="<<leaves<<"\n";for(auto [k,v]:counts)cout<<"regular="<<k.first<<" nullity="<<k.second<<" counts="<<v<<"\n";}
