// Exhaustive sorted rational vertex spectrum, q=2 and p<=7.
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <numeric>
#include <set>
#include <utility>
using namespace std;
using V=array<int,7>;
int p,D; V w; long long visited,full; set<pair<int,int>> ratios;
int rank101(vector<V> a){int r=0; for(int j=0;j<p && r<(int)a.size();j++){int i=r;while(i<(int)a.size()&&!a[i][j])i++;if(i==(int)a.size())continue;swap(a[i],a[r]);for(i=r+1;i<(int)a.size();i++)if(a[i][j]){int u=a[i][j],v=a[r][j];for(int c=j;c<p;c++)a[i][c]=(a[i][c]*v-a[r][c]*u+101*101)%101;}r++;}return r;}
void check(int total){visited++;int g=D;for(int j=0;j<p;j++)g=gcd(g,w[j]);if(g!=1)return;int n=1<<p;int s[128]={0};vector<int> masks;for(int m=1;m<n;m++){int j=__builtin_ctz(m);s[m]=s[m&(m-1)]+w[j];if(s[m]==D)masks.push_back(m);}if(masks.size()<(size_t)p)return;vector<V> rows;for(int m:masks){V v{};for(int c=0;c<p;c++)v[c]=(m>>c)&1;rows.push_back(v);}if(rank101(rows)!=p)return;full++;int a=total-2*D;int h=gcd(a,D);ratios.insert({a/h,D/h});cout<<p<<' '<<D<<' '<<total;for(int i=0;i<p;i++)cout<<' '<<w[i];cout<<' '<<masks.size();for(int m:masks)cout<<' '<<m;cout<<'\n';}
void rec(int i,int lo,int sum){if(i==p){if(sum>2*D&&sum<3*D)check(sum);return;}for(int x=lo;x<=D&&sum+(p-i)*x<3*D;x++){if(sum+x+(p-i-1)*D<=2*D)continue;w[i]=x;rec(i+1,x,sum+x);}}
int main(){const int cap[]={0,1,1,2,3,6,14,32};const long long nv[]={0,0,0,1,6,146,22690,12246960},nf[]={0,0,0,0,1,5,32,464};for(p=3;p<=7;p++){long long v=0,f=0;for(D=2;D<=cap[p];D++){visited=full=0;rec(0,1,0);cerr<<p<<' '<<D<<' '<<visited<<' '<<full<<'\n';v+=visited;f+=full;}assert(v==nv[p]&&f==nf[p]);}const set<pair<int,int>> expected={{1,17},{1,16},{1,15},{1,14},{1,13},{1,12},{1,11},{1,10},{1,9},{1,8},{2,15},{1,7},{2,13},{1,6},{2,11},{1,5},{3,14},{2,9},{3,13},{1,4},{3,11},{2,7},{3,10},{4,13},{1,3},{4,11},{3,8},{5,13},{2,5},{5,12},{3,7},{4,9},{5,11},{1,2},{6,11},{5,9},{4,7},{3,5},{5,8},{7,11},{2,3},{7,10},{5,7},{3,4},{7,9},{4,5},{5,6},{6,7},{7,8},{8,9}};assert(ratios==expected);cerr<<"PASS 50 ratios\n";}
