// Independent literal 1221 enumeration and component/labelwise Newton inversion.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Key=vector<int>; using Z=int64_t;
Z choose(int n,int j){if(j<0||j>n||n<0)return 0; Z x=1;for(int i=1;i<=j;i++)x=x*(n-i+1)/i;return x;}
Z get(const map<Key,Z>&m,const Key&k){auto it=m.find(k);return it==m.end()?0:it->second;}
Key cat(Key a,const Key&b){a.insert(a.end(),b.begin(),b.end());return a;}
struct Test {
 int k,lim; vector<int>w; map<Key,Z> all,ev,multi,mev,nonsingle; set<Key> profiles, uprofiles;
 Z words=0,events=0,univ=0,vecs=0,zeroGap=0;
 Test(int K,int N):k(K),lim(N){}
 void record(){
  int n=w.size();vector<int> f(k,n),l(k,-1),mult(k),ell(k),first(k,n),last(k,-1),g(k),E;
  for(int i=0;i<n;i++){int a=w[i];f[a]=min(f[a],i);l[a]=i;mult[a]++;}
  if(*min_element(mult.begin(),mult.end())==0)return;
  int m=0,c=0;bool non=true;
  for(int a=0;a<k;a++)if(mult[a]<2)non=false;
  for(int i=0;i<n;i++){
   int a=w[i];bool end=(i==f[a]||i==l[a]),mark=false;
   for(int b=0;b<a;b++)if(f[b]<i&&i<l[b])mark=true;
   if(mark){if(end)c++;else m++;}
   if(end||mark){int j=E.size();first[a]=min(first[a],j);last[a]=j;ell[a]++;E.push_back(a);}
  }
  int L=E.size(),G=0,R=0;
  for(int i=0;i<L-1;i++){
   int a=0;while(a<k&&!(first[a]<=i&&last[a]>i))a++;
   if(a<k){g[a]++;G++;}
  }
  R=L-G;
  int orig=0;for(int i=0;i<n-1;i++)for(int a=0;a<k;a++)if(f[a]<=i&&l[a]>i){orig++;break;}
  assert(n-orig==R);assert(L<=3*k-1);assert(G>=0);
  words++;all[{R,m+c,n}]++;uprofiles.insert({R,m+c});
  if(non)nonsingle[{m+c,n}]++;
  if(n==L){events++;ev[{R,m+c,G}]++;if(G>0&&*min_element(g.begin(),g.end())==0)zeroGap++;}
  if(k<=3){
   Key p={R,c};p=cat(p,ell);profiles.insert(p);
   Key q(k);for(int a=0;a<k;a++)q[a]=mult[a]-ell[a];
   multi[cat(p,q)]++;
   if(n==L)mev[cat(p,g)]++;
  }
 }
 void dfs(){
  if((int)w.size()>=k)record();
  if((int)w.size()==lim)return;
  // Appending a can only create a new forbidden a b b a ending here.
  for(int a=0;a<k;a++){
   auto first=find(w.begin(),w.end(),a);bool ok=true;
   if(first!=w.end())for(int b=a+1;b<k;b++)if(count(first+1,w.end(),b)>=2){ok=false;break;}
   if(ok){w.push_back(a);dfs();w.pop_back();}
  }
 }
 void verify(){
  int Lmax=3*k-1;
  for(const Key&p:uprofiles){int r=p[0],s=p[1];
   for(int g=1;r+g<=Lmax;g++){
    Z val=0;for(int j=0;j<g;j++)val+=((g-1-j)%2?-1:1)*choose(g-1,j)*get(all,{r,s,r+1+j});
    assert(val==get(ev,{r,s,g}));univ++;
   }
   for(int n=r+1;n<=lim;n++){
    Z val=0;for(int g=1;r+g<=Lmax;g++)val+=get(ev,{r,s,g})*choose(n-r-1,g-1);
    assert(val==get(all,{r,s,n}));
   }
  }
  if(k==2)for(int n=4;n<=lim;n++)assert(get(nonsingle,{1,n})==(Z)(n-3)*(n-2)*(n+2)/6);
  for(const Key&p:profiles){
   int r=p[0],L=0;for(int i=2;i<(int)p.size();i++)L+=p[i];int G=L-r;
   assert(G>=0);Key g(k),q(k);
   function<void(int,int)> compositions=[&](int i,int left){
    if(i==k){if(left)return;Z val=0;
     function<void(int,int,Z)> tensor=[&](int a,int excess,Z wt){
      if(a==k){val+=((G-excess)%2?-1:1)*wt*get(multi,cat(p,q));return;}
      if(g[a]==0){q[a]=0;tensor(a+1,excess,wt);}
      else for(int j=1;j<=g[a];j++){q[a]=j;tensor(a+1,excess+j,wt*choose(g[a]-1,j-1));}
     };tensor(0,0,1);assert(val==get(mev,cat(p,g)));vecs++;return;}
    for(int j=0;j<=left;j++){g[i]=j;compositions(i+1,left-j);}
   };compositions(0,G);
  }
  cout<<"k="<<k<<" n<="<<lim<<" packed="<<words<<" events="<<events<<" zero-label-gap="<<zeroGap<<" Newton="<<univ<<" vector="<<vecs<<" PASS\n";
 }
};
int main(){for(int k=1;k<=4;k++){int n=(k<=3?2*(3*k-1)-1:3*k-1);Test t(k,n);t.dfs();t.verify();}}
