#include <bits/stdc++.h>
using namespace std; using A=array<int,7>;using Mat=array<A,7>;
constexpr int a=12,m=7,S=7,ALL=(1<<a)-1;
A H;Mat g,G;
struct Edge{int r,u,w;};vector<Edge> neg,zero;
struct O{int h,mask,diag,U,ranks;};vector<O> opts[7];int sixRanks[7],supported[7];
using Key=array<int,4>;map<Key,int> local;
int ph[7];
void prof(int z,const A& unused,const array<int,7>&mixed,int mc,int omit,int zer,int d1){
 int c=mc;int p[a]={},cm[a]={};for(int b=0;b<m;b++)for(int r=0;r<a;r++)if(mixed[b]>>r&1){p[r]++;cm[r]|=1<<b;}
 p[0]++;p[1]+=d1;for(int j=0;j<(int)neg.size();j++){auto e=neg[j];if(omit>>j&1)c+=e.w;else{p[e.r]++;p[e.u]++;}}
 if(c!=(z?0:S))return;for(int j=0;j<(int)zero.size();j++)if(zer>>j&1){auto e=zero[j];p[e.r]++;p[e.u]++;}
 for(int r=1;r<a;r++)if(p[r-1]<p[r])return;if(!z&&(p[0]!=6||p[1]>3))return;
 int want=0;for(int b=0;b<m;b++)if(ph[b]==z)want|=1<<b;int sr=0;
 for(int r=0;r<a;r++)if(p[r]==H[z]&&cm[r]==want&&((r==0||(r==1&&d1))==!z)&& (z||r==0))sr|=1<<r;
 if(!sr)return;sixRanks[z]|=sr;
 for(int r=0;r<a;r++)if((sr&~(1<<r))&& (z||r>0)){
  int U=-p[r];for(int u=0;u<a;u++)U+=min(p[r],p[u]);Key k{p[r],cm[r],r==0||(r==1&&d1),U};local[k]|=1<<r;
 }
}
void mixstar(int z,int b,array<int,7>&mixed,int mc){if(mc>S)return;if(b==7){A dummy{};for(int om=0;om<(1<<(int)neg.size());om++)for(int zz=0;zz<(1<<(int)zero.size());zz++)for(int d=0;d<=1;d++)prof(z,dummy,mixed,mc,om,zz,d);return;}
 int q=g[b][z],base=(1<<q)-1;bool need=ph[b]==z;
 if((bool)(base&1)==need){mixed[b]=base;mixstar(z,b+1,mixed,mc);}if(q<a)for(int r=0;r<q;r++){int k=(base^(1<<r))|(1<<q);if((bool)(k&1)==need){mixed[b]=k;mixstar(z,b+1,mixed,mc+q-r);}}}
void gen(int z){local.clear();sixRanks[z]=0;array<int,7> mixed{};if(z){for(int b=0;b<7;b++)mixed[b]=(1<<g[b][z])-1;A dummy{};for(int zz=0;zz<(1<<(int)zero.size());zz++)for(int d=0;d<=1;d++)prof(z,dummy,mixed,0,0,zz,d);}else mixstar(z,0,mixed,0);
 opts[z].clear();for(auto&[k,r]:local)opts[z].push_back({k[0],k[1],k[2],k[3],r});}
int order[7],minH[8],maxH[8],minU[8],maxU[8],minO[8],maxO[8];O chosen[7];long long nodes,rows;bool stop;
bool supportedAll(){for(int z=0;z<7;z++){int miss=ALL^supported[z];if(miss&~sixRanks[z])return false;if(__builtin_popcount(miss)>1)return false;}return true;}
void dfs(int i,int h,int U,int overlap,int mask,int diag,A &bs){++nodes;if(stop)return;if(h+minH[i]>19||h+maxH[i]<19||U+minU[i]>99||U+maxU[i]<99||overlap+minO[i]>9||overlap+maxO[i]<9)return;
 if(i==7){if(h!=19||U!=99||overlap!=9||mask!=127||diag!=1)return;rows++;for(int z=0;z<7;z++)supported[z]|=chosen[z].ranks;if(supportedAll())stop=true;return;}
 int z=order[i];for(auto v:opts[z]){if((v.mask&mask)||diag+v.diag>1)continue;bool good=true;A ns=bs;for(int b=0;b<7;b++){ns[b]+=min(v.h,G[b][z]);if(ns[b]>9){good=false;break;}}if(!good)continue;chosen[z]=v;dfs(i+1,h+v.h,U+v.U,overlap+min(H[z],v.h),mask|v.mask,diag+v.diag,ns);if(stop)return;}}
bool check(){for(int b=0;b<7;b++)ph[b]=b;ph[1]=0;G=g;for(int b=0;b<7;b++)G[b][0]+=7;for(int z=0;z<7;z++){gen(z);if(opts[z].empty())return false;order[z]=z;supported[z]=0;}
 sort(order,order+7,[](int a,int b){return opts[a].size()<opts[b].size();});minH[7]=maxH[7]=minU[7]=maxU[7]=minO[7]=maxO[7]=0;for(int i=6;i>=0;i--){int z=order[i],lh=99,hh=0,lu=999,hu=0,lo=99,ho=0;for(auto v:opts[z]){lh=min(lh,v.h);hh=max(hh,v.h);lu=min(lu,v.U);hu=max(hu,v.U);lo=min(lo,min(H[z],v.h));ho=max(ho,min(H[z],v.h));}minH[i]=minH[i+1]+lh;maxH[i]=maxH[i+1]+hh;minU[i]=minU[i+1]+lu;maxU[i]=maxU[i+1]+hu;minO[i]=minO[i+1]+lo;maxO[i]=maxO[i+1]+ho;}
 A bs{};nodes=rows=0;stop=false;dfs(0,0,0,0,0,0,bs);return stop;}
int main(){for(int r=0;r<a;r++)for(int u=r+1;u<a;u++)if(r+u<6)neg.push_back({r,u,6-r-u});else if(r+u==6)zero.push_back({r,u,0});int n=0,pass=0;long long total=0;while(cin>>H[0]){for(int z=1;z<7;z++)cin>>H[z];for(auto&r:g)for(int&x:r)cin>>x;++n;bool ok=check();total+=nodes;if(ok){pass++;for(int x:H)cout<<x<<' ';for(auto&r:g)for(int x:r)cout<<x<<' ';cout<<'\n';}if(n%100==0)cerr<<"n="<<n<<" pass="<<pass<<" nodes="<<total<<endl;}cerr<<"DONE n="<<n<<" pass="<<pass<<" nodes="<<total<<endl;}
