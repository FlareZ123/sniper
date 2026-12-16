#include <bits/stdc++.h>
using namespace std;
int k, M; vector<int> w,used,first,last; vector<long long> ans,cnt; vector<vector<int>> best;
long long trials=0;
long long pole(int k,int m){int q=k==1?0:k==2?1:k==3?3:3*k-7;return 3*k-2+(m-2)*q;}
void check(){
 trials++;
 int n=w.size(),g=0; for(int t=0;t<n-1;t++){for(int b=0;b<k;b++)if(first[b]<=t&&t<last[b]){g++;break;}}
 for(int m=2;m<=M;m++){
  int total=g;bool legal=true;
  for(int b=0;b<k;b++){
   vector<int> cap(b);for(int a=0;a<b;a++){int endpoints=(first[a]<first[b]&&first[b]<last[a]); if(first[b]!=last[b])endpoints+=(first[a]<last[b]&&last[b]<last[a]);cap[a]=m-1-endpoints;if(cap[a]<0){legal=false;break;}}
   if(!legal)break;
   for(int t=first[b];t<last[b];t++){
    int c=INT_MAX;for(int a=0;a<b;a++)if(first[a]<=t&&t<last[a])c=min(c,cap[a]);if(c==INT_MAX||c==0)continue;total+=c;for(int a=0;a<b;a++)if(first[a]<=t&&t<last[a])cap[a]-=c;
   }
  }
  if(!legal)continue;
  if(total>ans[m]){ans[m]=total;cnt[m]=1;best[m]=w;}else if(total==ans[m])cnt[m]++;
 }
}
void rec(){bool any=false;for(int i=0;i<k;i++){if(used[i]==2)continue;any=true;if(used[i]==0){first[i]=w.size();w.push_back(i);used[i]=1;rec();used[i]=0;w.pop_back();
 last[i]=w.size();w.push_back(i);used[i]=2;rec();used[i]=0;w.pop_back();}else{last[i]=w.size();w.push_back(i);used[i]=2;rec();used[i]=1;w.pop_back();}}if(!any)check();}
int main(int argc,char**argv){k=atoi(argv[1]);M=atoi(argv[2]);used.resize(k);first.resize(k);last.resize(k);ans.resize(M+1);cnt.resize(M+1);best.resize(M+1);rec();for(int m=2;m<=M;m++){assert(ans[m]==pole(k,m));cout<<k<<" "<<m<<" "<<ans[m]<<" "<<cnt[m]<<" ";for(int x:best[m])cout<<x+1;cout<<"\n";}cout<<"PASS "<<trials<<" endpoint words\n";}
