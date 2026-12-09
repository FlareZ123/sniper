// Exact sparse integer Smith certificate for the nine-vertex cactus.
// g++ -O3 -std=c++17 petals_literal13.cpp -o petals_literal13
#include <bits/stdc++.h>
using namespace std;
using I=long long; using Col=unordered_map<int,I>;
using Set=unordered_set<int>;
static void rec(int n,int d,int k,int idx,int code,int powm,int m,vector<int>&out){
 if(idx==n){if(k==0)out.push_back(code);return;}
 for(int x=max(0,k-d*(n-idx-1));x<=min(d,k);x++)rec(n,d,k-x,idx+1,code+x*powm,powm*m,m,out);
}
vector<int> mons(int n,int d,int k){vector<int>v;rec(n,d,k,0,0,1,d+1,v);return v;}
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):4,d=m-1,n=9,k=5*(d-1);if(m<3||m>5)return 2;
 vector<int> p(n,1);for(int i=1;i<n;i++)p[i]=p[i-1]*m;
 auto mon=mons(n,d,k);unordered_map<int,int> id;id.reserve(mon.size()*2);for(int i=0;i<(int)mon.size();i++)id[mon[i]]=i;
 vector<pair<int,int>>edges;
 // Leaf-petal edge order only controls fill; every original edge column is present.
 for(int i=0;i<3;i++){edges.push_back({i,3+2*i});edges.push_back({3+2*i,4+2*i});edges.push_back({4+2*i,i});}
 edges.insert(edges.end(),{{0,1},{1,2},{2,0}});
 auto em=mons(n-1,d,k-d);vector<Col>cols;cols.reserve(em.size()*edges.size());
 for(auto [u,v]:edges)for(int code:em){int j=code%m;code/=m;int base=0;for(int z=0;z<n;z++)if(z!=u&&z!=v){base+=(code%m)*p[z];code/=m;}Col c;
   for(int a=j;a<=d;a++){int key=base+a*p[u]+(d+j-a)*p[v];c[id.at(key)]=1;}cols.push_back(move(c));}
 cerr<<"rows "<<mon.size()<<" cols "<<cols.size()<<"\n";
 int N=mon.size();map<I,long long>factors;I scale=1;long long totalrank=0;
 for(int stage=0;;stage++){
  vector<Set>inc(N);int active=0;long long nnz=0;
  for(int j=0;j<(int)cols.size();j++)if(!cols[j].empty()){active++;nnz+=cols[j].size();for(auto [r,x]:cols[j])inc[r].insert(j);}
  if(!active)break;
  using P=pair<int,int>;priority_queue<P,vector<P>,greater<P>>q;
  for(int j=0;j<(int)cols.size();j++)if(!cols[j].empty())q.push({(int)cols[j].size(),j});
  long long piv=0;
  while(!q.empty()){
    auto [sz,j]=q.top();q.pop();auto&c=cols[j];if(c.empty()||sz!=(int)c.size())continue;
    int r=-1;size_t best=SIZE_MAX;for(auto [u,x]:c)if((x==1||x==-1)&&inc[u].size()<best){r=u;best=inc[u].size();}
    if(r<0)continue;I a=c.at(r);vector<int>js(inc[r].begin(),inc[r].end());
    for(int j2:js)if(j2!=j){auto &cc=cols[j2];I v=cc.at(r)*a;
      for(auto [s,w]:c){auto it=cc.find(s);I old=(it==cc.end()?0:it->second);__int128 tmp=(__int128)old-(__int128)v*w;
        if(tmp<LLONG_MIN||tmp>LLONG_MAX){cerr<<"overflow\n";return 3;}I x=(I)tmp;
        if(x){if(it==cc.end()){cc.emplace(s,x);inc[s].insert(j2);nnz++;}else it->second=x;}
        else if(it!=cc.end()){cc.erase(it);inc[s].erase(j2);nnz--;}}
      if(!cc.empty())q.push({(int)cc.size(),j2});
    }
    for(auto [s,w]:c)inc[s].erase(j);nnz-=c.size();c.clear();piv++;
    if(piv%5000==0)cerr<<"stage "<<stage<<" piv "<<piv<<" nnz "<<nnz<<"\n";
  }
  factors[scale]+=piv;totalrank+=piv;
  I g=0;active=0;for(auto &c:cols)if(!c.empty()){active++;for(auto [r,x]:c){if(x==LLONG_MIN){cerr<<"overflow abs\n";return 3;}g=gcd(g,llabs(x));}}
  cerr<<"stage "<<stage<<" scale "<<scale<<" piv "<<piv<<" remaining "<<active<<" nnz "<<nnz<<" gcd "<<g<<"\n";
  if(!active)break;
  if(g<=1){cerr<<"nonunit residual requires separate Smith\n";return 4;}
  if((__int128)scale*g>LLONG_MAX)return 3;scale*=g;
  for(auto &c:cols)for(auto &entry:c)entry.second/=g;
 }
 cout<<"free "<<N-totalrank<<"; factors";for(auto [a,b]:factors)if(a>1&&b)cout<<" "<<a<<":"<<b;cout<<"\n";
 if(m==4){if(N-totalrank!=810||factors[4]!=284||factors[8]!=1)return 5;for(auto [a,b]:factors)if(a!=1&&a!=4&&a!=8&&b)return 5;}
}
