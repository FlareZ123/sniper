// Exact rank-two BGGH odd-quotient short cover. C++17, stdlib only.
// Input: the 26 rows from EvenQuotientMatching94.py.
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int;
using L=long long;
I F(I m){return 1+(m+1)*(m+1)/4;}
I cap(I m,I r){I a=0;while(r*F(a+1)<F(m))++a;return a;}
I largestprime(I q){for(I p=q;p>=2;--p){if(q%p)continue;bool ok=true;for(I d=2;d*d<=p;++d)if(p%d==0)ok=false;if(ok)return p;}return 0;}
vector<vector<I>> addtable(const vector<I>& mod){I r=1;for(I d:mod)r*=d;vector<vector<I>> add(r,vector<I>(r));
 for(I i=0;i<r;++i)for(I j=0;j<r;++j){I x=i,y=j,ans=0,base=1;for(I d:mod){ans+=base*((x%d+y%d)%d);base*=d;x/=d;y/=d;}add[i][j]=ans;}return add;
}
vector<vector<I>> ninebounds(){
 vector<vector<I>> sz(10,vector<I>(5,10));
 for(auto mod:vector<vector<I>>{{9},{3,3}}){auto add=addtable(mod);
  for(I mask=0;mask<512;++mask){I n=__builtin_popcount((unsigned)mask);vector<I> sums(5);sums[0]=1;
   for(I x=0;x<9;++x)if((mask>>x)&1)for(I k=4;k>0;--k){I prev=sums[k-1];for(I y=0;y<9;++y)if((prev>>y)&1)sums[k]|=1<<add[x][y];}
   for(I k=0;k<=min(4,n);++k)sz[n][k]=min(sz[n][k],(I)__builtin_popcount((unsigned)sums[k]));
  }
 }
 assert(sz==vector<vector<I>>({{1,10,10,10,10},{1,1,10,10,10},{1,2,1,10,10},{1,3,3,1,10},{1,4,5,4,1},{1,5,7,7,5},{1,6,9,7,9},{1,7,9,9,9},{1,8,9,9,9},{1,9,9,9,9}}));return sz;
}
const auto small=ninebounds();
struct Test {
 I m,q,u,b,p,r,k,n;vector<I> mod,occ,neg;vector<vector<I>> add,mul,subs;vector<I> subcap;
 vector<pair<I,I>> pairs;L cases=0;
 Test(I m,I q,I u,I b,I h,vector<I> mods):m(m),q(q),u(u),b(b),p(h),r(q/h),k((b-1)/2),n(m-1),mod(mods),occ(r),neg(r),add(addtable(mod)),mul(r,vector<I>(k+1)){
  assert((I)add.size()==r);
  for(I i=0;i<r;++i)for(I j=0;j<r;++j)if(add[i][j]==0)neg[i]=j;
  for(I i=0;i<r;++i){for(I l=1;l<=k;++l)mul[i][l]=add[mul[i][l-1]][i];if(i<neg[i])pairs.push_back({i,neg[i]});}
  vector<vector<I>> gs={{0}};
  for(size_t t=0;t<gs.size();++t)for(I x=1;x<r;++x){vector<I> H=gs[t];if(binary_search(H.begin(),H.end(),x))continue;vector<bool> vis(r);for(I y:H)vis[y]=true;for(size_t z=0;z<H.size();++z){I y=add[H[z]][x];if(!vis[y]){vis[y]=true;H.push_back(y);}}sort(H.begin(),H.end());if((I)H.size()<r&&find(gs.begin(),gs.end(),H)==gs.end())gs.push_back(H);}
  for(auto &H:gs){subs.push_back(H);subcap.push_back(min(p*(I)H.size()-1,cap(m,r/(I)H.size())));}
 }
 bool cover(){
  for(size_t z=0;z<subs.size();++z){I s=0;for(I i:subs[z])s+=occ[i];if(s>subcap[z])return true;}
  ++cases;
  // p=9 uses both possible proper stabilizer orders 1 and 3.
  // The prime case only needs the order-one credit; d=1.
  I d=p==9?3:1;
  vector<I> dp((k+1)*r*d,-1),nx(dp.size());dp[0]=0;
  for(I i=0;i<r;++i){if(!occ[i])continue;fill(nx.begin(),nx.end(),-1);
   for(I j=0;j<=k;++j)for(I x=0;x<r;++x)for(I h=0;h<d;++h)if(dp[(j*r+x)*d+h]>=0)for(I t=0;t<=min(occ[i],k-j);++t){
    I y=add[x][mul[i][t]],w,v;
    if(p==9){assert(t<=4);w=small[occ[i]][t]-1;v=min(2,h+w/3);}else{w=t*(occ[i]-t);v=0;}
    w=min(p-1,dp[(j*r+x)*d+h]+w);I ix=((j+t)*r+y)*d+v;nx[ix]=max(nx[ix],w);
   }
   dp.swap(nx);
  }
  for(I x=0;x<r;++x){I best=-1;for(I j=0;j<=k;++j)best=max(best,dp[(j*r+x)*d+d-1]);if(best<p-1)return false;}
  return true;
 }
 // Enumerate all opposite-bin occupancies with total imbalance <=u+1.
 bool dfs(I j,I remain,I imbalance){if(remain<0||remain>2*p*((I)pairs.size()-j)||imbalance>u+1)return true;if(j==(I)pairs.size()){if(remain)return true;return cover();}
  auto [x,y]=pairs[j];for(I l=0;l<=p;++l)for(I t=max(0,l-(u+1-imbalance));t<=min(p,l+(u+1-imbalance));++t){if(l+t>remain)continue;occ[x]=l;occ[y]=t;if(!dfs(j+1,remain-l-t,imbalance+abs(l-t)))return false;}return true;
 }
 bool run(){for(I i=0;i<=min({p-1,cap(m,r),n});++i){occ[0]=i;if(!dfs(0,n-i,0))return false;}return true;}
};
int main(){I m,M,u,b,a,c;L rows=0,prime=0,nine=0,primecases=0,ninecases=0;while(cin>>m>>M>>u>>b>>a>>c){assert(a==1&&c==1&&u>0&&M%4==0&&M/4%2==1);I q=M/4,p=q==81?9:largestprime(q),r=q/p;++rows;
 assert(p>1&&r<=9&&r%2==1);
 for(auto mod:(r==9?vector<vector<I>>{{9},{3,3}}:vector<vector<I>>{{r}})){Test t(m,q,u,b,p,mod);bool v=t.run();assert(v);(p==9?ninecases:primecases)+=t.cases;cerr<<"m="<<m<<" q="<<q<<" u="<<u<<" R="<<r<<" rank="<<mod.size()<<" tested="<<t.cases<<" PASS\n";}
 ++(p==9?nine:prime);
 }assert(rows==26&&prime==24&&nine==2&&primecases==1831979&&ninecases==1228922);cout<<"PASS 26 odd quotient profiles, prime occupancy "<<primecases<<", order-nine occupancy "<<ninecases<<", residual 0\n";
}
