#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint64_t;
int n;int id[12][12]; U bit[12][12]; int d[12];std::vector<U> all;
void rec(int i,U mask);
void pick(int i,int j,int k,U mask){
 if(!k){int pos=0, mx=0, sum=0;for(int u=i+1;u<n;u++){pos+=(d[u]>0);mx=std::max(mx,d[u]);sum+=d[u];}if((sum&1)||(mx>=pos&&pos>0))return;rec(i+1,mask);return;}
 if(n-j<k)return;
 for(int u=j;u<n;u++)if(d[u]){--d[u];pick(i,u+1,k-1,mask|bit[i][u]);++d[u];}
}
void rec(int i,U mask){while(i<n&&!d[i])++i;if(i==n){all.push_back(mask);return;}int k=d[i];d[i]=0;pick(i,i+1,k,mask);d[i]=k;}
std::vector<std::pair<int,int>> edges(U mask){std::vector<std::pair<int,int>> e;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(mask&bit[i][j])e.emplace_back(i,j);return e;}
bool connected(U mask){int seen=1,old=0;while(seen!=old){old=seen;for(int i=0;i<n;i++)if(old>>i&1)for(int j=0;j<n;j++)if(mask&bit[i][j])seen|=1<<j;}return seen==(1<<n)-1;}
std::array<int,7> profile(U mask){int full=(1<<n)-1;std::vector<int>N(n),nb(1<<n);for(auto [i,j]:edges(mask)){N[i]|=1<<j;N[j]|=1<<i;}for(int m=1;m<=full;m++)nb[m]=nb[m&(m-1)]|N[std::countr_zero((unsigned)m)];std::array<int,7> a;a.fill(2*n+1);
 for(int R=0;R<=full;R++){int free=full^R;for(int B=free;;B=(B-1)&free){int Z=full^(R|B),nr=nb[R],nbb=nb[B],w=std::popcount((unsigned)(R|B)),v=std::popcount((unsigned)R)+2*std::popcount((unsigned)B);
  if(!(Z&~1&~(nr&nbb))){if((R|B)&1)a[0]=std::min(a[0],w);else{if((nr&nbb)&1)a[1]=std::min(a[1],w);if((nr|nbb)&1)a[2]=std::min(a[2],w);}}
  if(!(Z&~1&~nbb)){if(B&1)a[3]=std::min(a[3],v);else if(R&1)a[4]=std::min(a[4],v);else{if(nbb&1)a[5]=std::min(a[5],v);a[6]=std::min(a[6],v);}}
  if(!B)break;
 }}return a;}
bool weak(std::array<int,7> p){return p[0]<=std::min({p[3],p[4],p[5]})&&std::min(p[0],p[2])<=p[6]&&std::min(p[0],p[2])+1<=p[3];}
int main(int argc,char**argv){for(int arg=1;arg<argc;arg++){n=atoi(argv[arg]);assert(n<=11&&n>=5&&n%2);int k=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){id[i][j]=id[j][i]=k;bit[i][j]=bit[j][i]=U(1)<<k++;}std::fill(d,d+n,3);d[0]=0;d[1]=d[2]=2;all.clear();rec(1,bit[0][1]|bit[0][2]);auto total=all.size();all.erase(std::remove_if(all.begin(),all.end(),[](U x){return !connected(x);}),all.end());std::sort(all.begin(),all.end());assert(std::adjacent_find(all.begin(),all.end())==all.end());std::cerr<<"enumerated n="<<n<<" total="<<total<<" connected="<<all.size()<<"\n";std::vector<bool>seen(all.size());int count=0,bad=0;std::size_t covered=0;
 for(std::size_t t=0;t<all.size();t++)if(!seen[t]){auto mask=all[t];auto e=edges(mask);auto p=profile(mask);++count;bad+=!weak(p);std::cout<<n<<" "<<mask<<" :";for(int x:p)std::cout<<" "<<x;std::cout<<" weak="<<weak(p)<<"\n";if(!weak(p)){for(auto [i,j]:e)std::cout<<i<<"-"<<j<<" ";std::cout<<"\n";}
  std::array<int,12>perm;std::iota(perm.begin(),perm.end(),0);do{for(int flip=0;flip<2;flip++){if(flip)std::swap(perm[1],perm[2]);U m=0;for(auto [i,j]:e)m|=bit[perm[i]][perm[j]];auto it=std::lower_bound(all.begin(),all.end(),m);assert(it!=all.end()&&*it==m);std::size_t u=it-all.begin();if(!seen[u]){seen[u]=true;++covered;}if(flip)std::swap(perm[1],perm[2]);}}while(std::next_permutation(perm.begin()+3,perm.begin()+n));
 }
 assert(covered==all.size());std::cout<<"SUMMARY "<<n<<" "<<total<<" "<<all.size()<<" "<<count<<" "<<bad<<"\n"<<std::flush;
 }}
