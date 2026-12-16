#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std; using ll=long long; using V=vector<int>;using Mat=vector<vector<ll>>;
ll det(Mat a){int n=a.size();ll sign=1,prev=1;for(int j=0;j<n-1;j++){int r=j;while(r<n&&!a[r][j])r++;if(r==n)return 0;if(r!=j){swap(a[r],a[j]);sign=-sign;}ll pivot=a[j][j];for(int i=j+1;i<n;i++)for(int k=j+1;k<n;k++){ll x=a[i][k]*pivot-a[i][j]*a[j][k];assert(x%prev==0);a[i][k]=x/prev;}for(int i=j+1;i<n;i++)a[i][j]=0;prev=pivot;}return sign*a[n-1][n-1];}
bool solve(const V&rows,int k,V&u,ll&d){Mat G(k,vector<ll>(k));vector<ll>b(k);for(int r:rows)for(int i=0;i<k;i++)if(r>>i&1){b[i]++;for(int j=0;j<k;j++)if(r>>j&1)G[i][j]++;}d=det(G);if(!d)return false;assert(d>0);u.clear();for(int j=0;j<k;j++){Mat H=G;for(int i=0;i<k;i++)H[i][j]=b[i];ll z=det(H);if(z<=0)return false;u.push_back(z);}for(int r:rows){ll z=0;for(int j=0;j<k;j++)if(r>>j&1)z+=u[j];if(z!=d)return false;}return true;}
V canon(const V&rows,int k){V p(k),best=rows;for(int i=0;i<k;i++)p[i]=i;do{V t;for(int r:rows){int z=0;for(int i=0;i<k;i++)if(r>>i&1)z|=1<<p[i];t.push_back(z);}sort(t.begin(),t.end());best=min(best,t);}while(next_permutation(p.begin(),p.end()));return best;}
set<V> seen;ll checked=0,positive=0;ll hist[5]={};
int pc(int m){return __builtin_popcount((unsigned)m);}
bool cert(const V&rows,int k,const V&u,ll d){
 V cov;for(int m=1;m<(1<<k);m++){
   bool ok=true;for(int r:rows)if(!(r&m)){ok=false;break;}if(!ok)continue;
   bool minimal=true;for(int i=0;i<k;i++)if(m>>i&1){bool needed=false;for(int r:rows)if((r&m)==(1<<i)){needed=true;break;}if(!needed){minimal=false;break;}}
   if(minimal)cov.push_back(m);
 }
 for(int j=1;j<=4;j++){
   V a(k);auto rec=[&](auto&&self,int start,int left)->bool{
     if(!left){for(int i=0;i<k;i++)if(3*d*a[i]>20ll*j*u[i])return false;return true;}
     for(int z=start;z+left<=(int)cov.size();z++){
       int m=cov[z],size=pc(m);for(int i=0;i<k;i++)if(m>>i&1)a[i]+=size;
       bool ok=true;for(int i=0;i<k;i++)if(3*d*a[i]>20ll*j*u[i])ok=false;
       if(ok&&self(self,z+1,left-1))return true;
       for(int i=0;i<k;i++)if(m>>i&1)a[i]-=size;
     }return false;
   };if(rec(rec,0,j)){hist[j]++;return true;}
 }return false;
}
void check(const V&rows,int k){checked++;V u;ll d;if(!solve(rows,k,u,d))return;positive++;V t=canon(rows,k);if(!seen.insert(t).second)return;assert(solve(t,k,u,d));assert(cert(t,k,u,d));}
void gen(V&rows,int lo,int k){if(rows.size()==6){check(rows,k);return;}for(int r=lo;r<(1<<k);r++){bool ok=true;for(int s:rows)if(r!=s&&((r&s)==r||(r&s)==s)){ok=false;break;}if(!ok)continue;rows.push_back(r);gen(rows,r,k);rows.pop_back();}}
int main(){for(int k=1;k<=6;k++){V r;gen(r,1,k);cerr<<"k="<<k<<" checked="<<checked<<" positive="<<positive<<" orbits="<<seen.size()<<'\n';}assert(checked==3297143&&positive==185159&&seen.size()==583);assert(hist[1]==369&&hist[2]==192&&hist[3]==21&&hist[4]==1);cout<<"PASS 583 support orbits: "<<hist[1]<<" "<<hist[2]<<" "<<hist[3]<<" "<<hist[4]<<endl;}
