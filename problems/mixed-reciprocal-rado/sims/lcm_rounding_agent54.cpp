#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <array>
#include <chrono>
using namespace std;
using I=__int128_t; using U=uint64_t;
struct Row{U t,r,D,X;vector<pair<U,int>> fac;};
vector<Row> rows={
{14,131,58075341924600ULL,6206513413100ULL,{{2,3},{3,3},{5,2},{7,1},{11,1},{13,1},{17,1},{19,1},{29,1},{31,1},{37,1}}},
{15,131,58075341924600ULL,6649809234300ULL,{{2,3},{3,3},{5,2},{7,1},{11,1},{13,1},{17,1},{19,1},{29,1},{31,1},{37,1}}},
{14,227,381637961218800ULL,23537067132240ULL,{{2,4},{3,3},{5,2},{11,1},{13,1},{17,1},{19,1},{23,1},{29,1},{31,1},{37,1}}}};
vector<U> divs(const Row&R){vector<U>d{1};U prod=1;for(auto[p,e]:R.fac){auto n=d.size();U m=1;for(int j=1;j<=e;j++){m*=p;for(size_t i=0;i<n;i++)d.push_back(d[i]*m);}prod*=m;}assert(prod==R.D);return d;}
struct Entry{U s,d;bool operator<(const Entry&o)const{return s<o.s||(s==o.s&&d<o.d);}};
// Exact bounded coin search: each term's numerator is <= top; pad with top.
// Return multiplicities in ascending d order, or empty on failure.
vector<int> solve(const vector<U>&a,U t,U target){
 if(a.empty()||I(t)*a.back()<target||I(t)*a.front()>target)return {};
 U S=t*a.back()-target;vector<int> ans(a.size(),0);if(!S){ans.back()=t;return ans;}
 vector<pair<U,int>> coins;U g=0;
 for(int j=0;j+1<(int)a.size();j++){U x=a.back()-a[j];if(x<=S){coins.push_back({x,j});g=gcd(g,x);}}
 if(!g||S%g)return {};
 S/=g;for(auto&c:coins)c.first/=g;
 if(coins.size()==1){auto[x,j]=coins[0];if(S%x||S/x>t)return {};ans[j]=S/x;ans.back()=t-ans[j];return ans;}
 if(coins.size()==2){auto[x,i]=coins[0];auto[y,j]=coins[1];for(U m=0;m<=t&&m*x<=S;m++){U v=S-m*x;if(v%y==0&&m+v/y<=t){ans[i]=m;ans[j]=v/y;ans.back()=t-m-v/y;return ans;}}return {};}
 // Small S in our finite search. Min number of nonzero coins for each total.
 assert(S<100000000);vector<unsigned char> best(S+1,t+1);vector<int> pred(S+1,-1);best[0]=0;
 for(U v=1;v<=S;v++)for(auto[x,j]:coins)if(x<=v&&best[v-x]<t&&best[v]>best[v-x]+1){best[v]=best[v-x]+1;pred[v]=j;}
 if(best[S]>t)return {};
 for(U v=S;v;){int j=pred[v];assert(j>=0);ans[j]++;v-=(a.back()-a[j])/g;}
 ans.back()=t-best[S];return ans;
}
int main(int argc,char**argv){int i=argc>1?atoi(argv[1]):0;U B=argc>2?strtoull(argv[2],nullptr,10):10000000;auto R=rows.at(i);U X=R.X+1, t=R.t,r=R.r,D=R.D;
 // Every denominator is at most HX/(tX-(t-1)H) with H=tD/r.
 assert(I(r)*X>I(t-1)*D);U Y=I(D)*X/(I(r)*X-I(t-1)*D);vector<Entry> v;vector<pair<U,U>> base;U anchors=0;
 for(U g:divs(R)){
  U lo=(I(X)*g+D-1)/D,hi=min<U>(B,I(Y)*g/D);if(lo<1)lo=1;
  for(U b=lo;b<=hi;b++)if(gcd(b,g)==1){anchors++;base.push_back({b,g});}
 }
 cerr<<"row "<<i<<" B "<<B<<" X "<<X<<" Y "<<Y<<" anchors "<<anchors<<"\n";
 U scales=0,multi=0,tries=0,witnesses=0,best=R.X,entries=0;
 U chunk=argc>3?strtoull(argv[3],nullptr,10):100000000;
 U start=argc>4?strtoull(argv[4],nullptr,10):1;
 for(U lo=start;lo<=B;lo+=chunk){U hi=min(B,lo+chunk-1);v.clear();
  for(auto[b,g]:base){if(I(b)*D<=I(best)*g)continue;for(U s=(lo+b-1)/b*b;s<=hi;s+=b)v.push_back({s,g*(s/b)});}
  entries+=v.size();sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end(),[](auto a,auto b){return a.s==b.s&&a.d==b.d;})==v.end());
 for(size_t p=0,q;p<v.size();p=q){for(q=p+1;q<v.size()&&v[q].s==v[p].s;q++);scales++;if(q-p<2)continue;multi++;U s=v[p].s, target=r*s;vector<U>a;
  for(size_t j=p;j<q;j++){U d=v[j].d;if(I(s)*D/d<=best)break;a.push_back(d);if(I(t)*d<target)continue;tries++;auto ans=solve(a,t,target);if(ans.empty())continue;
   U ct=0,total=0;U mX=~U(0);for(size_t k=0;k<a.size();k++)if(ans[k]){ct+=ans[k];total+=ans[k]*a[k];assert(I(s)*D%a[k]==0);mX=min<U>(mX,I(s)*D/a[k]);}assert(ct==t&&total==target&&mX>best);best=mX;witnesses++;cout<<"WITNESS s="<<s<<" X="<<best<<" terms";for(size_t k=0;k<a.size();k++)if(ans[k])cout<<" "<<ans[k]<<"/"<<U(I(s)*D/a[k]);cout<<endl;break;
  }
 }
 cerr<<"chunk "<<lo<<".."<<hi<<" entries="<<v.size()<<" best="<<best<<"\n";
 }
 cout<<"DONE row="<<i<<" B="<<B<<" anchors="<<anchors<<" entries="<<entries<<" scales="<<scales<<" multi="<<multi<<" tries="<<tries<<" witnesses="<<witnesses<<" best="<<best<<endl;
}
