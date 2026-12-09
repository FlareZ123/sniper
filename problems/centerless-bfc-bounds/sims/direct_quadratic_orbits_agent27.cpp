#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <queue>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint64_t;
int M[4][4],I[4];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&4)a^=7;}return z;}
int get(int v,int i){return (v>>(2*i))&3;}
int scale(int v,int s,int n){int w=0;for(int i=0;i<n;++i)w|=M[get(v,i)][s]<<(2*i);return w;}
int n,k,mask;
Key rref(vector<int> a){int r=0;for(int j=0;j<n;++j){int p=r;while(p<k&&!get(a[p],j))++p;if(p==k)continue;swap(a[p],a[r]);a[r]=scale(a[r],I[get(a[r],j)],n);for(int i=0;i<k;++i)if(i!=r)a[i]^=scale(a[r],get(a[i],j),n);++r;if(r==k)break;}assert(r==k);Key z=0;for(int i=0;i<k;++i)z|=Key(a[i])<<(2*n*i);return z;}
vector<vector<int>> maps(int a){vector<pair<int,int>> pairs;for(int i=0;i<a;++i)for(int j=i;j<a;++j)pairs.push_back({i,j});n=pairs.size();mask=(1<<(2*n))-1;
 vector<vector<vector<int>>> gs;vector<vector<int>> id(a,vector<int>(a));for(int i=0;i<a;++i)id[i][i]=1;
 auto d=id;d[0][0]=2;gs.push_back(d);
 if(a>=2){auto g=id;g[0][1]=1;gs.push_back(g);g=id;swap(g[0],g[1]);gs.push_back(g);g=id;rotate(g.begin(),g.begin()+1,g.end());gs.push_back(g);}
 vector<vector<int>> ret;for(auto &g:gs){vector<int> col(n);for(int c=0;c<n;++c){auto [i,j]=pairs[c];for(int l=0;l<n;++l){auto [u,v]=pairs[l];int z=M[g[u][i]][g[v][j]];if(u!=v)z^=M[g[v][i]][g[u][j]];col[c]|=z<<(2*l);}}
 vector<int> table(mask+1);for(int v=0;v<=mask;++v)for(int i=0;i<n;++i)table[v]^=scale(col[i],get(v,i),n);ret.push_back(move(table));}
 vector<int> sigma(mask+1);for(int v=0;v<=mask;++v)for(int i=0;i<n;++i)sigma[v]|=M[get(v,i)][get(v,i)]<<(2*i);ret.push_back(move(sigma));return ret;}
int main(){for(int i=0;i<4;++i)for(int j=0;j<4;++j){M[i][j]=mul(i,j);if(M[i][j]==1)I[i]=j;}
 for(int a=1;a<=3;++a){auto tab=maps(a);for(k=1;k<=n/2;++k){unordered_set<Key> unseen;vector<int> piv(k);function<void(int,int)> choose=[&](int h,int start){if(h<k){for(int i=start;i<=n-k+h;++i){piv[h]=i;choose(h+1,i+1);}return;}vector<int> row(k);vector<pair<int,int>> free;for(int i=0;i<k;++i){row[i]=1<<(2*piv[i]);for(int j=piv[i]+1;j<n;++j)if(find(piv.begin(),piv.end(),j)==piv.end())free.push_back({i,j});}for(unsigned m=0;m<(1u<<(2*free.size()));++m){auto r=row;for(unsigned i=0;i<free.size();++i)r[free[i].first]|=((m>>(2*i))&3)<<(2*free[i].second);Key z=0;for(int i=0;i<k;++i)z|=Key(r[i])<<(2*n*i);unseen.insert(z);}};choose(0,0);size_t mass=unseen.size();int orbits=0;vector<Key> q;while(!unseen.empty()){q.clear();Key z=*unseen.begin();unseen.erase(z);q.push_back(z);++orbits;for(size_t h=0;h<q.size();++h){for(auto &g:tab){vector<int> row(k);for(int i=0;i<k;++i)row[i]=g[(q[h]>>(2*n*i))&mask];Key w=rref(row);if(unseen.erase(w))q.push_back(w);}}}cout<<"a="<<a<<" rank="<<k<<" subspaces="<<mass<<" GammaL_orbits="<<orbits<<endl;}}
}
