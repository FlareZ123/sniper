#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Exact enumeration of rational positive incidence weights. See accompanying proof.
int k, lim, p=7, weights[7], ss[128], cnt[33], uni[33];
long long vectors=0, candidates=0, fullrank=0, whole_pass=0, rowsets=0, failures=0, certs[6]={};
vector<int> rows;
int inv[37];
int rank37(const vector<int>& r){int b[7][7]={}, rank=0;for(int m:r){int a[7];for(int j=0;j<k;j++)a[j]=(m>>j)&1;for(int j=0;j<k;j++){if(!a[j])continue;if(b[j][j]){int z=a[j];for(int h=j;h<k;h++)a[h]=(a[h]-z*b[j][h]%37+37)%37;}else{int z=inv[a[j]];for(int h=j;h<k;h++)b[j][h]=a[h]*z%37;rank++;break;}}if(rank==k)return rank;}return rank;}
struct Cover {int mask, size;};
bool cert(const vector<int>& r,int d){
 vector<Cover> cv;int maxm=1<<k;
 for(int m=1;m<maxm;m++){
   bool ok=true;int privatebits=0;for(int x:r){int v=m&x;if(!v){ok=false;break;}if(!(v&(v-1)))privatebits|=v;}if(!ok||privatebits!=m)continue;
   int sz=__builtin_popcount((unsigned)m);cv.push_back({m,sz});
 }
 // Uniform probability on <=4 distinct covers. Repeated covers are not needed for this search.
 int caps[7],acc[7]={};
 for(int n=1;n<=4;n++){
  for(int j=0;j<k;j++)caps[j]=8*n*weights[j]/d;
  vector<Cover> v;for(auto c:cv){bool good=true;for(int j=0;j<k;j++)if((c.mask>>j&1)&&c.size>caps[j])good=false;if(good)v.push_back(c);}
  auto go=[&](auto&&self,int at,int left)->bool{if(!left)return true;for(int i=at;i+left<=(int)v.size();i++){auto c=v[i];bool good=true;for(int j=0;j<k;j++)if((c.mask>>j&1)&&acc[j]+c.size>caps[j]){good=false;break;}if(!good)continue;for(int j=0;j<k;j++)if(c.mask>>j&1)acc[j]+=c.size;bool yes=self(self,i+1,left-1);for(int j=0;j<k;j++)if(c.mask>>j&1)acc[j]-=c.size;if(yes)return true;}return false;};
  if(go(go,0,n)){certs[n]++;return true;}
 }
 return false;
}
void inspect(int d){
 if(cnt[d]<k||uni[d]!=(1<<k)-1)return;
 int g=d;for(int j=0;j<k;j++)g=gcd(g,weights[j]);if(g!=1)return;
 candidates++;rows.clear();for(int m=1;m<(1<<k);m++)if(ss[m]==d)rows.push_back(m);
 if(rank37(rows)<k)return;fullrank++;
 if(cert(rows,d)){whole_pass++;return;}
 int n=min(p,(int)rows.size());vector<int> r;
 auto dfs=[&](auto&&self,int at)->void{if((int)r.size()==n){if(rank37(r)!=k)return;rowsets++;if(!cert(r,d)){failures++;cout<<"FAIL k="<<k<<" d="<<d<<" weights=";for(int j=0;j<k;j++)cout<<weights[j]<<",";cout<<" rows=";for(int x:r)cout<<x<<",";cout<<"\n";if(failures>=100)exit(2);}return;}for(int i=at;i+n-(int)r.size()<=(int)rows.size();i++){r.push_back(rows[i]);self(self,i+1);r.pop_back();}};
 dfs(dfs,0);
}
void visit(){
 vectors++;fill(cnt,cnt+33,0);fill(uni,uni+33,0);
 ss[0]=0;
 for(int j=0;j<k;j++)for(int m=0;m<(1<<j);m++) {int s=ss[m]+weights[j];int u=m|(1<<j);ss[u]=s;if(s<=lim){cnt[s]++;uni[s]|=u;}}
 for(int d=weights[k-1];d<=lim;d++)if(cnt[d]>=k)inspect(d);
}
void gen(int j,int low){if(j==k){visit();return;}for(int a=low;a<=lim;a++){weights[j]=a;gen(j+1,a);}}
int main(int argc,char**argv){for(int i=1;i<37;i++)for(int j=1;j<37;j++)if(i*j%37==1)inv[i]=j;int bounds[]={0,1,1,2,3,6,14,32};int start=argc>1?atoi(argv[1]):1,end=argc>2?atoi(argv[2]):7;for(k=start;k<=end;k++){lim=bounds[k];gen(0,1);cerr<<"k="<<k<<" vectors="<<vectors<<" candidates="<<candidates<<" fullrank="<<fullrank<<" whole_pass="<<whole_pass<<" rowsets="<<rowsets<<" failures="<<failures<<" cert="<<certs[1]<<","<<certs[2]<<","<<certs[3]<<","<<certs[4]<<"\n";}return failures?1:0;}
