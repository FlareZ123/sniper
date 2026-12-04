#include <boost/multiprecision/cpp_int.hpp>
#include <bits/stdc++.h>
using namespace std; using Z=boost::multiprecision::cpp_int;
struct Cert {
 int n,d,N; vector<vector<int>> ex; map<vector<int>,int> ids; vector<long long> wt; vector<pair<int,int>> pairs; vector<vector<vector<pair<int,int>>>> trans;
 long long fact(int k){long long f=1;for(int i=1;i<=k;i++)f*=i;return f;}
 int comb(int a,int b){return int(fact(a)/fact(b)/fact(a-b));}
 void build(vector<int>&a,int left,int pos){if(pos==n-1){a[pos]=left;ids[a]=ex.size();ex.push_back(a);return;}for(int k=0;k<=left;k++){a[pos]=k;build(a,left-k,pos+1);}}
 Cert(int n0,int d0):n(n0),d(d0){vector<int>a(n);build(a,d,0);N=ex.size();for(auto&e:ex){long long w=1;for(int x:e)w*=fact(x);wt.push_back(w);}
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){pairs.push_back({i,j});for(int z=0;z<2;z++){int ii=z?j:i,jj=z?i:j;vector<vector<pair<int,int>>> mp(N);for(int k=0;k<N;k++){auto e=ex[k];int a=e[ii],b=e[jj];for(int l=0;l<=a;l++){auto f=e;f[ii]-=l;f[jj]+=l;mp[k].push_back({ids.at(f),comb(a,l)*(1<<(d-b-l))});}}trans.push_back(move(mp));}}
 }
 vector<Z> split(const vector<Z>&f,int p){vector<Z>g(N);for(int i=0;i<N;i++)if(f[i]!=0)for(auto [k,c]:trans[p][i])g[k]+=f[i]*c;return g;}
 tuple<bool,int,int> verify(vector<Z> f,int maxnodes=100000,int maxdepth=100){
  vector<pair<vector<Z>,int>> st;st.emplace_back(move(f),0);int nodes=0,md=0;
  while(!st.empty()){auto [f,dep]=move(st.back());st.pop_back();nodes++;md=max(md,dep);int m=-1;Z minv=0;for(int i=0;i<N;i++)if(f[i]<0){Z val=f[i]*wt[i];if(m<0||val<minv){m=i;minv=val;}}if(m<0)continue;if(nodes>maxnodes||dep>maxdepth){return {false,nodes,md};}
   Z best;bool found=false;vector<Z> bg,bh;
   for(int p=0;p<(int)pairs.size();p++){auto [i,j]=pairs[p];if(ex[m][i]==0||ex[m][j]==0)continue;
    auto g=split(f,2*p),h=split(f,2*p+1);Z sc=0;for(int q=0;q<N;q++){if(g[q]<0)sc-=g[q]*wt[q];if(h[q]<0)sc-=h[q]*wt[q];}
    if(!found||sc<best){found=true;best=move(sc);bg=move(g);bh=move(h);}
   }
   if(!found){return {false,nodes,md};} st.emplace_back(move(bg),dep+1);st.emplace_back(move(bh),dep+1);
  }
  return {true,nodes,md};
 }
};
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int n,d;cin>>n>>d;Cert C(n,d);int k;while(cin>>k){int caseid,conf;cin>>caseid>>conf;vector<Z>f(C.N);for(int i=0;i<k;i++){vector<int>a(n);for(int&j:a)cin>>j;Z c;cin>>c;f[C.ids.at(a)]=c;}auto [ok,nodes,depth]=C.verify(move(f));cout<<caseid<<" "<<conf<<" "<<ok<<" "<<nodes<<" "<<depth<<endl;if(!ok)return 1;}return 0;}
